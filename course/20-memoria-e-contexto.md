# Nível 20: Memória e contexto

**Duração:** 1 semana · **Pré-requisito:** nível 10 · **Material:** [`../claude-ai-learn.md §3`](../claude-ai-learn.md), [`../boilerplates/CLAUDE.md`](../boilerplates/CLAUDE.md), [`../boilerplates/AGENTS.md`](../boilerplates/AGENTS.md), [`../boilerplates/CLAUDE.local.md`](../boilerplates/CLAUDE.local.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
- [ ] Criar e manter CLAUDE.md, AGENTS.md e CLAUDE.local.md eficazes e enxutos
- [ ] Entender a hierarquia de memória (usuário → projeto → local → subpastas)
- [ ] Medir e otimizar o uso de contexto

## Teoria essencial
- O **CLAUDE.md é lido em toda requisição**, então cada linha custa tokens o tempo todo.
- **O que colocar:** comandos (testar, rodar, lint), convenções que não são óbvias, limites ("nunca faça X"), armadilhas.
- **O que não colocar:** o que o Claude descobre lendo o código, textos longos, documentação inteira (use links ou `@docs/arquivo.md` quando precisar).
- **AGENTS.md:** padrão aberto para várias ferramentas. O CLAUDE.md importa com `@AGENTS.md`.
- **Hierarquia:** `~/.claude/CLAUDE.md` (você, sempre) → `./CLAUDE.md` (time) → `./CLAUDE.local.md` (você, neste projeto) → `subpasta/CLAUDE.md` (carregado ao trabalhar ali).

## Exercícios
### E20.1: `/init` × manual
1. No TaskFlow, rode `/init` e salve o resultado como `CLAUDE.init.md`.
2. Escreva o seu a partir do boilerplate (`../boilerplates/CLAUDE.md` + `AGENTS.md`).
3. Compare os dois e fique com o melhor de cada. Meta: **menos de 80 linhas**.

#### ✍️ Resposta

- **Linhas do `CLAUDE.init.md` × do seu:** 
- **O que aproveitou de cada um:** 
- **Linhas do CLAUDE.md final:** 

### E20.2: Teste de obediência
Adicione 3 regras verificáveis ao CLAUDE.md, por exemplo:
- "Todo endpoint novo precisa de teste de integração"
- "Use o tipo `AppError` para erros"
- "Nomes de arquivos em kebab-case"

Peça uma feature **sem mencionar as regras** e verifique se foram seguidas. Se não foram, reescreva a regra (mais específica, com exemplo) e teste de novo.

#### ✍️ Resposta

| Regra | Seguida na 1ª tentativa? | Como reescreveu | Seguida depois? |
|---|---|---|---|
| 1 |  |  |  |
| 2 |  |  |  |
| 3 |  |  |  |

### E20.3: Memória pessoal
- Crie `~/.claude/CLAUDE.md` com as suas preferências (idioma, estilo de resposta, "não commitar sem pedir").
- Crie `CLAUDE.local.md` no TaskFlow e coloque-o no `.gitignore`.

#### ✍️ Resposta

- **Preferências no `~/.claude/CLAUDE.md`:** 
- **`CLAUDE.local.md` está no `.gitignore`?:** 

### E20.4: Dieta de contexto
1. Rode `/context` e anote a ocupação inicial (sistema, ferramentas, memória).
2. Desative os servidores MCP e plugins que não usa, e enxugue o CLAUDE.md.
3. Meça de novo. Registre a economia em tokens.

#### ✍️ Resposta

| Categoria (`/context`) | Antes | Depois |
|---|---|---|
| System tools |  |  |
| MCP tools |  |  |
| Memory files |  |  |
| Skills |  |  |
| Total |  |  |

- **O que desativou ou cortou:** 
- **Economia total em tokens:** 

### E20.5: Persistência
Peça (usando o CLAUDE.md atualizado): *"Migre o armazenamento em memória para SQLite seguindo as convenções do projeto."* Verifique se as regras foram aplicadas.

#### ✍️ Resposta

- **As 3 regras foram aplicadas?:** 
- **Testes passando?:** 
- **O que a IA errou:** 

## Entregável
TaskFlow com CLAUDE.md, AGENTS.md e `.gitignore` atualizados, persistência em SQLite e testes passando. Tag `nivel-20`.

## Critérios de aprovação
- [ ] CLAUDE.md com menos de 80 linhas, contendo comandos, convenções, limites e armadilhas
- [ ] As 3 regras são seguidas sem precisar lembrar o Claude
- [ ] Explicar a hierarquia de memória
- [ ] Contexto inicial medido e reduzido

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> O que **não** deve ir no CLAUDE.md? Qual é a diferença entre CLAUDE.md, AGENTS.md e CLAUDE.local.md?

- **Resposta:** 

**Explique com suas palavras:**

- **Hierarquia de memória (usuário → projeto → local → subpastas):** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C3):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
