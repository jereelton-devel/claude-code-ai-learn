---
name: spec
description: Cria uma especificação (spec) de feature ou mudança a partir de um pedido, usando o modelo do projeto. Use antes de implementar features médias ou grandes, ou quando o usuário pedir spec, especificação ou planejamento.
argument-hint: <nome ou descrição da feature>
---

# Criar spec: $ARGUMENTS

## Passos
1. **Escolher o modelo**
   - Feature média ou grande: `specs/spec-template.md`
   - Bug ou tarefa pequena: `specs/task-template.md`
2. **Coletar requisitos:** extraia do pedido o objetivo, os usuários afetados e as restrições. Liste as ambiguidades e **pergunte as essenciais** (no máximo 3 a 5 perguntas).
3. **Investigar o código:** use o subagente `explorer` para mapear os módulos afetados, os padrões e os utilitários reutilizáveis.
4. **Planejar:** para mudanças grandes, use o subagente `planner` para a decomposição em passos (marcando os paralelizáveis).
5. **Escrever:** crie `docs/specs/<AAAA-MM-DD>-<nome-kebab>.md` preenchendo **todas** as seções do modelo. Remova as seções que não se aplicam e escreva "N/A" quando fizer sentido mantê-las.
6. **Revisar:** confira se cada requisito tem critério de aceite e teste correspondente.
7. **Entregar:** mostre o caminho do arquivo, um resumo de 3 linhas e as perguntas em aberto.

## Regras
- **Não implemente nada** nesta skill.
- Critérios de aceite devem ser verificáveis (Dado / Quando / Então).
- Indique os arquivos afetados com caminhos reais.

## Próximo passo sugerido
`/task implemente docs/specs/<arquivo>.md`, ou `/parallel docs/specs/<arquivo>.md` se houver passos independentes.
