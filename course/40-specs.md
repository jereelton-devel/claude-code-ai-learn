# Nível 40: Desenvolvimento guiado por spec

**Duração:** 1–2 semanas · **Pré-requisito:** nível 30 · **Material:** [`../claude-ai-learn.md §9`](../claude-ai-learn.md), [`../boilerplates/specs/spec-template.md`](../boilerplates/specs/spec-template.md), [`../boilerplates/.claude/skills/spec/SKILL.md`](../boilerplates/.claude/skills/spec/SKILL.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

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

#### ✍️ Resposta

- **Estrutura criada (pastas e arquivos):** 

### E40.2: Feature "Projetos"
1. `/spec tarefas podem pertencer a projetos; listar tarefas por projeto; excluir projeto com regra para as tarefas`
2. Responda às perguntas que o Claude fizer.
3. **Revise a spec como se fosse de outra pessoa:** há critérios vagos? Faltam casos de erro? O que acontece com as tarefas ao excluir um projeto?
4. Ajuste e marque como ✅ Aprovada.
5. `/task implemente docs/specs/<arquivo>.md, marcando cada passo concluído`
6. `/review`

#### ✍️ Resposta

- **Arquivo da spec:** 
- **Perguntas que o Claude fez:** 
- **Problemas que encontrei ao revisar a spec:** 
- **Resultado do `/review`:** 

### E40.3: Feature "Prioridade e prazo"
Repita o fluxo, mas **escreva a spec você mesmo, à mão**, e só depois peça ao Claude para criticá-la: *"Critique esta spec: ambiguidades, casos não cobertos, riscos."*

#### ✍️ Resposta

- **Arquivo da spec:** 
- **Críticas do Claude que aceitei:** 
- **Críticas que rejeitei e por quê:** 

### E40.4: Rastreabilidade
Peça: *"Gere uma matriz RF → CA → teste para docs/specs/<x>.md e aponte os critérios sem teste."* Feche as lacunas.

#### ✍️ Resposta

- **Critérios sem teste encontrados:** 
- **Como fechei as lacunas:** 

### E40.5: Mudança de requisito
No meio da feature 2, invente uma mudança de requisito ("prazo agora tem hora, não só data"). Atualize **primeiro a spec** (histórico de decisões), depois o código.

#### ✍️ Resposta

- **Mudança de requisito:** 
- **O que mudou na spec:** 
- **O que mudou no código:** 

## Entregável
Duas specs em `docs/specs/` com status 🏁 Concluída, as features implementadas e 100% dos critérios de aceite com teste. Tag `nivel-40`.

## Critérios de aprovação
- [ ] As specs não têm critérios vagos ("deve ser rápido" → "p95 < 200 ms")
- [ ] Todo critério de aceite tem teste
- [ ] A spec é atualizada antes do código quando o requisito muda
- [ ] Decidir quando usar task-template e quando usar spec-template

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> O que torna um critério de aceite verificável? Dê um exemplo ruim e um bom.

- **Resposta:** 

**Explique com suas palavras:**

- **Quando usar task-template e quando usar spec-template:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C5):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
