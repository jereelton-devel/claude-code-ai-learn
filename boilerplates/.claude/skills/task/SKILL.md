---
name: task
description: Executa qualquer tarefa de desenvolvimento (bug, feature, refatoração, investigação) seguindo o ciclo entender, planejar, executar, verificar e entregar. Use para tarefas do dia a dia ou quando o usuário digitar /task.
argument-hint: <descrição da tarefa ou caminho de uma spec>
---

# Tarefa: $ARGUMENTS

Siga as fases **em ordem**. Ajuste a profundidade ao tamanho da tarefa: uma tarefa trivial passa rapidamente por cada fase, mas não pula nenhuma.

## Fase 1 · Entender
- Reformule a tarefa em uma frase e defina o **critério de pronto**.
- Se `$ARGUMENTS` for um arquivo de spec, leia-o inteiro.
- Classifique o tamanho: **trivial** (1 arquivo, óbvio), **pequena** (até 3 arquivos), **média/grande** (mais que isso).
- Se houver ambiguidade que mude o resultado, **pergunte antes de seguir**.

## Fase 2 · Investigar
- Localize o código relacionado. Em buscas amplas, delegue ao subagente `explorer`.
- Identifique os padrões e utilitários existentes para reutilizar.
- Para bugs: reproduza primeiro (ou delegue ao `debugger`).

## Fase 3 · Planejar
- Trivial ou pequena: liste os passos mentalmente e siga.
- Média ou grande: apresente o plano (passos, arquivos, testes) e **aguarde aprovação**. Se não houver spec, sugira `/spec`.
- Se houver passos independentes e grandes, sugira `/parallel`.

## Fase 4 · Executar
- Um passo por vez, com mudanças mínimas, no estilo do projeto.
- Não amplie o escopo. Anote o que encontrar fora dele.

## Fase 5 · Verificar
- Rode os testes afetados, o lint e o build (comandos no CLAUDE.md).
- Para comportamento novo: adicione ou ajuste os testes (ou use o `test-writer`).
- Em mudanças médias ou grandes: revisão pelo `code-reviewer`.
- Se algo falhar, volte à Fase 4. **Nunca declare concluído com falhas.**

## Fase 6 · Entregar
Responda neste formato:
```
## ✅ Concluído: <resumo em 1 frase>
**Mudanças:** `arquivo` – <o quê>
**Verificação:** <comando> → <resultado>
**Pendências / riscos:** <ou "nenhum">
**Commit sugerido:** `<tipo>: <mensagem>`
```
