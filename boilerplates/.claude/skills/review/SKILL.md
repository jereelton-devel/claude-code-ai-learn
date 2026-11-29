---
name: review
description: Checklist de revisão antes de commit ou PR – roda testes/lint, revisa o diff e sugere a mensagem de commit. Use quando o usuário pedir revisão, "está pronto?", ou antes de commitar.
argument-hint: <base opcional, ex. main>
---

# Revisão pré-commit

Base de comparação: $ARGUMENTS (se vazio, revise as mudanças não commitadas)

## Passos
1. **Panorama:** `git status` e `git diff --stat` (ou `git diff $ARGUMENTS...HEAD`). Liste os arquivos alterados.
2. **Higiene:** verifique se há:
   - segredos (`.env`, tokens, chaves)
   - arquivos de debug, `console.log`/`print` temporários, código comentado
   - arquivos gerados ou grandes adicionados por engano
3. **Qualidade automática:** rode o lint, os testes e o build (comandos no CLAUDE.md).
4. **Revisão lógica:** delegue ao subagente `code-reviewer`.
5. **Documentação:** README, changelog ou docs precisam de atualização?
6. **Veredito e commit.**

## Formato da saída
```
## Veredito: ✅ pronto | ⚠️ ressalvas | ❌ não commitar
| Verificação | Resultado |
|---|---|
| Higiene | |
| Lint | |
| Testes | |
| Build | |
| Revisão | <n achados> |

## Itens a corrigir
1. ...

## Commit sugerido
<tipo>(<escopo>): <resumo>

<corpo: o quê e por quê>
```
Não faça o commit: apenas sugira.
