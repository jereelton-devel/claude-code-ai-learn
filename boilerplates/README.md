# Boilerplates do Claude Code

Modelos genéricos e reutilizáveis para qualquer projeto. Todos seguem o mesmo ciclo:

```
1. ENTENDER → 2. PLANEJAR → 3. EXECUTAR → 4. VERIFICAR → 5. ENTREGAR
```

Uma tarefa simples percorre o ciclo em poucos minutos. Uma complexa ganha uma spec, subagentes e worktrees, mas a sequência é a mesma.

## Como usar
Copie para a raiz do seu projeto apenas o que fizer sentido:
```bash
cp -r boilerplates/{CLAUDE.md,AGENTS.md,.claude,.mcp.json,specs} /caminho/do/projeto/
```
Depois substitua os campos `<...>` e apague as seções que não se aplicam.

## Índice

| Arquivo | Tópico do guia | Para que serve |
|---|---|---|
| [`CLAUDE.md`](CLAUDE.md) | §3 Memória | Regras do projeto, lidas em toda sessão |
| [`CLAUDE.local.md`](CLAUDE.local.md) | §3 Memória | Preferências pessoais do projeto (fora do git) |
| [`AGENTS.md`](AGENTS.md) | §3 / §4 | Instruções neutras de ferramenta (Claude, Codex, Cursor...), importadas pelo CLAUDE.md |
| [`.claude/agents/_agent-template.md`](.claude/agents/_agent-template.md) | §4 Agents | Modelo genérico de subagente |
| [`.claude/agents/explorer.md`](.claude/agents/explorer.md) | §4 | Pesquisa no código (só leitura, barato) |
| [`.claude/agents/planner.md`](.claude/agents/planner.md) | §4 / §9 | Transforma um pedido em plano ou spec |
| [`.claude/agents/implementer.md`](.claude/agents/implementer.md) | §4 / §5 | Implementa um passo da spec |
| [`.claude/agents/test-writer.md`](.claude/agents/test-writer.md) | §4 | Escreve e roda testes |
| [`.claude/agents/code-reviewer.md`](.claude/agents/code-reviewer.md) | §4 | Revisa o diff (só leitura) |
| [`.claude/agents/debugger.md`](.claude/agents/debugger.md) | §4 | Encontra a causa raiz de bugs |
| [`.claude/skills/_template/SKILL.md`](.claude/skills/_template/SKILL.md) | §8 Skills | Modelo genérico de skill |
| [`.claude/skills/task/SKILL.md`](.claude/skills/task/SKILL.md) | §8 | `/task <pedido>`: o ciclo completo para qualquer tarefa |
| [`.claude/skills/spec/SKILL.md`](.claude/skills/spec/SKILL.md) | §8 / §9 | `/spec <feature>`: gera a spec a partir do modelo |
| [`.claude/skills/parallel/SKILL.md`](.claude/skills/parallel/SKILL.md) | §5 / §6 | `/parallel <objetivo>`: divide o trabalho entre agentes e worktrees |
| [`.claude/skills/review/SKILL.md`](.claude/skills/review/SKILL.md) | §8 | `/review`: checklist de revisão antes do commit |
| [`.claude/settings.json`](.claude/settings.json) | §10 Hooks | Permissões e hooks do projeto |
| [`.mcp.json`](.mcp.json) | §7 MCP | Servidores MCP do projeto |
| [`specs/spec-template.md`](specs/spec-template.md) | §9 Specs | Spec completa (features médias e grandes) |
| [`specs/task-template.md`](specs/task-template.md) | §9 | Spec curta (tarefas pequenas, bugs) |
| [`prompts/prompt-templates.md`](prompts/prompt-templates.md) | §2 / §5 | Prompts prontos para o dia a dia |
| [`scripts/worktree.sh`](scripts/worktree.sh) | §6 Worktree | Cria, lista e remove worktrees para agentes |
| [`rag/rag-design-template.md`](rag/rag-design-template.md) | §11 RAG | Modelo de documento de design de um RAG |
| [`../mcp-servers-examples.md`](../mcp-servers-examples.md) | §7 MCP | Catálogo de servidores MCP úteis |

## Escolhendo o nível de processo

| Tamanho da tarefa | Fluxo |
|---|---|
| Trivial (typo, renomear) | Prompt direto |
| Pequena (bug, ajuste) | `/task <pedido>` |
| Média (feature) | `/spec` → revisar → `/task implemente specs/<x>.md` → `/review` |
| Grande (vários módulos) | `/spec` → `/parallel specs/<x>.md` → `/review` por branch → merge |
