# Nível 30: Fluxo profissional

**Duração:** 1–2 semanas · **Pré-requisito:** nível 20 · **Material:** [`../boilerplates/specs/task-template.md`](../boilerplates/specs/task-template.md), [`../boilerplates/.claude/skills/task/SKILL.md`](../boilerplates/.claude/skills/task/SKILL.md), [`../boilerplates/.claude/skills/review/SKILL.md`](../boilerplates/.claude/skills/review/SKILL.md), [`prompts §3–6`](../boilerplates/prompts/prompt-templates.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
- [ ] Aplicar o ciclo **Entender → Investigar → Planejar → Executar → Verificar → Entregar** em qualquer tarefa
- [ ] Corrigir bugs pela causa raiz, com teste de regressão
- [ ] Fazer TDD com IA (teste primeiro)
- [ ] Refatorar com segurança
- [ ] Revisar e commitar com qualidade

## Teoria essencial
- **A IA acelera, os testes garantem.** Sem verificação automática, você só tem a palavra do modelo.
- **TDD com IA:** você (ou a IA) escreve o teste que falha, você confere se o teste expressa o requisito, e só então a IA implementa até passar. O teste é a **especificação executável**.
- **Bug:** reproduzir → hipóteses → causa raiz → correção mínima → teste de regressão.
- **Refatoração:** testes verdes antes, mudança, testes verdes depois. Sem testes, escreva-os **antes**.
- **Commits:** pequenos, atômicos, em Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`).

## Exercícios
### E30.1: Instalar as skills base
Copie `../boilerplates/.claude/skills/{task,review}` para o TaskFlow. Teste `/task` e `/review`.

#### ✍️ Resposta

- **Resultado do `/task`:** 
- **Resultado do `/review`:** 

### E30.2: TDD
Para a feature "marcar tarefa como concluída registra `completed_at`":
1. Peça **só os testes**: *"Escreva testes que falham para ... Não implemente."*
2. Revise os testes: eles cobrem o requisito? Faltam casos limite?
3. Peça a implementação até passar.

#### ✍️ Resposta

- **Testes gerados (lista):** 
- **Casos limite que faltaram e você acrescentou:** 
- **Resultado final dos testes:** 

### E30.3: Caça a bugs (3 bugs)
Peça a um amigo, ou ao Claude numa sessão separada: *"Introduza 3 bugs sutis no TaskFlow sem me dizer onde, e faça commit numa branch `bugs`."* Depois, em sessão limpa e para cada bug:
- Escreva um `task-template.md` com os sintomas.
- Use `/task` e exija a causa raiz e o teste de regressão.

#### ✍️ Resposta

| Bug | Sintoma | Causa raiz | Teste de regressão |
|---|---|---|---|
| 1 |  |  |  |
| 2 |  |  |  |
| 3 |  |  |  |

### E30.4: Refatoração segura
Escolha o arquivo mais "feio" do projeto. Meça a cobertura dele, complete os testes se precisar e então refatore com `prompts §5`.

#### ✍️ Resposta

- **Arquivo escolhido e por quê:** 
- **Cobertura antes e depois:** 
- **O que mudou na estrutura:** 

### E30.5: Qualidade automática
Configure lint, formatador e um comando de cobertura. Atualize a tabela de comandos no CLAUDE.md. Rode `/review` antes de cada commit desta semana.

#### ✍️ Resposta

- **Comandos configurados (lint, formatação, cobertura):** 
- **O que o `/review` encontrou durante a semana:** 

### E30.6: Revisão crítica
Escolha uma resposta da IA nesta semana que estava **errada ou subótima** e documente na resposta (e no banco de erros do `progresso.md`): o que estava errado, como percebeu e como corrigiu o prompt.

#### ✍️ Resposta

- **O que estava errado:** 
- **Como percebeu:** 
- **Como corrigiu o prompt:** 

## Entregável
TaskFlow com cobertura ≥ 80% no domínio, lint configurado, 3 bugs corrigidos com testes de regressão e histórico de commits em Conventional Commits. Tag `nivel-30`.

## Critérios de aprovação
- [ ] Seguir as 6 fases sem pular "Verificar"
- [ ] Todo bug corrigido tem teste de regressão
- [ ] Conduzir TDD com a IA
- [ ] `/review` faz parte da rotina antes do commit
- [ ] Pelo menos 1 erro da IA identificado e documentado

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Como provar que um bug foi corrigido? Por que o teste vem antes no TDD?

- **Resposta:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C4):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
