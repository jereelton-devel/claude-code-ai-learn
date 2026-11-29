# Nível 50: Subagentes

**Duração:** 1–2 semanas · **Pré-requisito:** nível 40 · **Material:** [`../claude-ai-learn.md §4`](../claude-ai-learn.md), [`../boilerplates/.claude/agents/`](../boilerplates/.claude/agents/)

## Objetivos
- [ ] Entender **quando** delegar (proteger o contexto, especializar, baratear)
- [ ] Usar os agentes embutidos (Explore, Plan, general-purpose)
- [ ] Criar agentes próprios com papel, ferramentas, modelo e formato de saída bem definidos
- [ ] Orquestrar um fluxo planner → implementer → test-writer → code-reviewer

## Teoria essencial
- O subagente tem **contexto próprio**: lê 50 arquivos e devolve 20 linhas. O contexto principal fica limpo.
- **A `description` decide a delegação automática.** Escreva o que o agente faz e **quando** usá-lo.
- **Privilégio mínimo:** um revisor não precisa de `Edit`, e um explorer não precisa de `Bash`.
- **Modelo por função:** Haiku para busca e leitura, Sonnet para implementar e testar, Opus para planejar e depurar.
- **Saída estruturada:** um formato de resposta fixo deixa o resultado previsível e fácil de combinar.
- **Custo:** cada agente é uma conversa à parte. Delegar tarefas triviais gasta mais do que fazer direto.

## Exercícios
### E50.1: Agentes embutidos
Peça: *"Use o agente Explore para mapear como a persistência funciona."* Compare com fazer a mesma pergunta direto e meça com `/context` quanto contexto cada forma consumiu.

### E50.2: Instalar e adaptar
Copie `../boilerplates/.claude/agents/` para o TaskFlow. Adapte cada agente às convenções do projeto (comandos de teste, padrões).

### E50.3: Criar um agente do zero
A partir de `_agent-template.md`, crie **um agente que não existe nos boilerplates**, por exemplo:
- `api-designer`: revisa contratos REST (nomes, status codes, paginação)
- `security-auditor`: procura falhas OWASP (só leitura)
- `migration-writer`: cria migrações de banco seguras

Teste: ele é chamado automaticamente quando a `description` combina com a tarefa?

### E50.4: Pipeline com delegação
Feature **comentários em tarefas**:
1. `planner` → spec e plano
2. `implementer` → um passo de cada vez
3. `test-writer` → cobertura
4. `code-reviewer` → revisão
5. Você → aprova e faz o commit

Anote no diário quem fez o quê e onde a delegação ajudou ou atrapalhou.

### E50.5: Ajuste fino
Pegue o agente que teve o pior resultado e melhore o prompt dele (processo, regras, formato). Rode a mesma tarefa de novo e compare.

## Entregável
TaskFlow com `.claude/agents/` (pelo menos 4 agentes adaptados e 1 criado do zero) e a feature comentários entregue pelo pipeline. Tag `nivel-50`.

## Critérios de aprovação
- [ ] Decidir entre fazer direto e delegar
- [ ] Os agentes têm description com gatilho, ferramentas mínimas, modelo adequado e formato de saída
- [ ] Pipeline completo de 4 agentes executado
- [ ] Pelo menos um agente melhorado com base em evidência
