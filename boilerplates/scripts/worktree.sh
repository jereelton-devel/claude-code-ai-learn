#!/usr/bin/env bash
# Gerencia git worktrees para rodar vários agentes Claude Code em paralelo.
#
# Uso:
#   scripts/worktree.sh new <nome> [base]   # cria ../<repo>-<nome> na branch wt/<nome> (base padrão: HEAD)
#   scripts/worktree.sh open <nome>         # abre o Claude Code na worktree
#   scripts/worktree.sh list                # lista as worktrees
#   scripts/worktree.sh rm <nome>           # remove a worktree (mantém a branch)
#   scripts/worktree.sh clean               # remove as worktrees wt/* sem mudanças pendentes
#
# Alternativa nativa: `claude -w <nome>` cria e abre uma worktree automaticamente.

set -euo pipefail

root="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Erro: não é um repositório git." >&2; exit 1; }
git -C "$root" rev-parse HEAD >/dev/null 2>&1 || { echo "Erro: o repositório precisa de pelo menos um commit." >&2; exit 1; }

repo="$(basename "$root")"
path_for() { echo "$(dirname "$root")/${repo}-$1"; }

cmd="${1:-}"; name="${2:-}"

case "$cmd" in
  new)
    [[ -n "$name" ]] || { echo "Uso: $0 new <nome> [base]" >&2; exit 1; }
    base="${3:-HEAD}"
    dir="$(path_for "$name")"
    git -C "$root" worktree add "$dir" -b "wt/$name" "$base"
    echo "Worktree criada: $dir (branch wt/$name)"
    echo "Abra com: cd \"$dir\" && claude"
    ;;
  open)
    [[ -n "$name" ]] || { echo "Uso: $0 open <nome>" >&2; exit 1; }
    cd "$(path_for "$name")" && exec claude
    ;;
  list)
    git -C "$root" worktree list
    ;;
  rm)
    [[ -n "$name" ]] || { echo "Uso: $0 rm <nome>" >&2; exit 1; }
    git -C "$root" worktree remove "$(path_for "$name")"
    echo "Removida. A branch wt/$name foi mantida (apague com: git branch -d wt/$name)"
    ;;
  clean)
    git -C "$root" worktree list --porcelain | awk '/^worktree /{p=$2} /^branch refs\/heads\/wt\//{print p}' |
    while read -r dir; do
      if [[ -z "$(git -C "$dir" status --porcelain)" ]]; then
        git -C "$root" worktree remove "$dir" && echo "Removida: $dir"
      else
        echo "Mantida (tem mudanças): $dir"
      fi
    done
    git -C "$root" worktree prune
    ;;
  *)
    sed -n '2,12p' "$0"; exit 1
    ;;
esac
