---
name: parallel
description: Divide um objetivo grande (ou uma spec) em partes independentes e as executa com vários subagentes em paralelo, cada um em sua própria git worktree, depois revisa e integra. Use quando o usuário pedir paralelismo, vários agentes ou uma tarefa com módulos independentes.
argument-hint: <objetivo ou caminho da spec>
disable-model-invocation: true
---

# Execução paralela: $ARGUMENTS

> ⚠️ Cada agente consome tokens próprios: N agentes gastam cerca de N vezes a cota. Use só quando as partes forem realmente independentes.

## Fase 1 · Pré-condições
- O repositório git precisa ter pelo menos um commit e uma árvore de trabalho limpa (`git status`).
- Se não estiver limpa, pare e pergunte (commit ou stash).

## Fase 2 · Decompor
- Leia a spec (ou peça um plano ao subagente `planner`).
- Monte a tabela e **mostre ao usuário antes de executar**:

| Parte | Escopo (arquivos/módulos) | Depende de | Agente | Branch |
|---|---|---|---|---|
| A | | – | implementer | `par/<nome>-a` |
| B | | – | implementer | `par/<nome>-b` |

- Regras de divisão: **nenhum arquivo em duas partes**; as partes dependentes ficam para uma rodada seguinte; no máximo 3 a 5 agentes.

## Fase 3 · Executar em paralelo
- Dispare **na mesma mensagem** um subagente `implementer` por parte, cada um com **isolamento em worktree**.
- O prompt de cada agente deve conter: o objetivo da parte, o escopo exato, o que **não** tocar, o critério de aceite e o comando de teste.

## Fase 4 · Revisar cada parte
- Para cada branch resultante: subagente `code-reviewer` (em paralelo).
- Se houver achados críticos, devolva ao implementer da parte e repita.

## Fase 5 · Integrar
- Faça merge das branches em ordem de dependência numa branch de integração.
- Resolva os conflitos (devem ser raros se a Fase 2 foi bem feita).
- Rode a suíte completa de testes, o lint e o build.

## Fase 6 · Limpar e entregar
- Remova as worktrees e branches temporárias (`scripts/worktree.sh clean` ou `git worktree remove`).
- Relatório:
```
## Resultado paralelo
| Parte | Branch | Status | Testes |
## Integração: <branch> – testes <ok/falhas>
## Pendências
```
