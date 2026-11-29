# Nível 40: Desenvolvimento guiado por spec

**Duração:** 1–2 semanas · **Pré-requisito:** nível 30 · **Material:** [`../claude-ai-learn.md §9`](../claude-ai-learn.md), [`../boilerplates/specs/spec-template.md`](../boilerplates/specs/spec-template.md), [`../boilerplates/.claude/skills/spec/SKILL.md`](../boilerplates/.claude/skills/spec/SKILL.md)

## Objetivos
- [ ] Transformar uma ideia vaga em uma spec com requisitos, critérios de aceite e plano
- [ ] Escrever critérios **verificáveis** (Dado / Quando / Então)
- [ ] Implementar uma spec passo a passo com a IA, mantendo-a atualizada
- [ ] Rastrear requisito → critério → teste

## Teoria essencial
- **Por que spec?** Em tarefas médias e grandes, o maior risco não é codar errado: é **construir a coisa errada**. A spec é barata de mudar, o código não.
- **Uma boa spec** tem: problema, objetivo, escopo dentro e fora, requisitos com ID, critérios de aceite testáveis, arquivos afetados, passos ordenados, plano de testes, riscos e perguntas em aberto.
- **Rastreabilidade:** RF1 → CA1 → teste `deve_..._RF1`. Se um critério não tem teste, ele não está garantido.
- **A spec é viva:** atualize o status dos passos e o histórico de decisões durante a implementação.

## Exercícios
### E40.1: Instalar a skill `/spec`
Copie `skills/spec` e `specs/` para o TaskFlow, criando `docs/specs/`.

### E40.2: Feature "Projetos"
1. `/spec tarefas podem pertencer a projetos; listar tarefas por projeto; excluir projeto com regra para as tarefas`
2. Responda às perguntas que o Claude fizer.
3. **Revise a spec como se fosse de outra pessoa:** há critérios vagos? Faltam casos de erro? O que acontece com as tarefas ao excluir um projeto?
4. Ajuste e marque como ✅ Aprovada.
5. `/task implemente docs/specs/<arquivo>.md, marcando cada passo concluído`
6. `/review`

### E40.3: Feature "Prioridade e prazo"
Repita o fluxo, mas **escreva a spec você mesmo, à mão**, e só depois peça ao Claude para criticá-la: *"Critique esta spec: ambiguidades, casos não cobertos, riscos."*

### E40.4: Rastreabilidade
Peça: *"Gere uma matriz RF → CA → teste para docs/specs/<x>.md e aponte os critérios sem teste."* Feche as lacunas.

### E40.5: Mudança de requisito
No meio da feature 2, invente uma mudança de requisito ("prazo agora tem hora, não só data"). Atualize **primeiro a spec** (histórico de decisões), depois o código.

## Entregável
Duas specs em `docs/specs/` com status 🏁 Concluída, as features implementadas e 100% dos critérios de aceite com teste. Tag `nivel-40`.

## Critérios de aprovação
- [ ] Minhas specs não têm critérios vagos ("deve ser rápido" → "p95 < 200 ms")
- [ ] Todo critério de aceite tem teste
- [ ] Atualizo a spec antes do código quando o requisito muda
- [ ] Sei decidir quando usar task-template e quando usar spec-template
