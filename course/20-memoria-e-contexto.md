# Nível 20: Memória e contexto

**Duração:** 1 semana · **Pré-requisito:** nível 10 · **Material:** [`../claude-ai-learn.md §3`](../claude-ai-learn.md), [`../boilerplates/CLAUDE.md`](../boilerplates/CLAUDE.md), [`../boilerplates/AGENTS.md`](../boilerplates/AGENTS.md), [`../boilerplates/CLAUDE.local.md`](../boilerplates/CLAUDE.local.md)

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

### E20.2: Teste de obediência
Adicione 3 regras verificáveis ao CLAUDE.md, por exemplo:
- "Todo endpoint novo precisa de teste de integração"
- "Use o tipo `AppError` para erros"
- "Nomes de arquivos em kebab-case"

Peça uma feature **sem mencionar as regras** e verifique se foram seguidas. Se não foram, reescreva a regra (mais específica, com exemplo) e teste de novo.

### E20.3: Memória pessoal
- Crie `~/.claude/CLAUDE.md` com as suas preferências (idioma, estilo de resposta, "não commitar sem pedir").
- Crie `CLAUDE.local.md` no TaskFlow e coloque-o no `.gitignore`.

### E20.4: Dieta de contexto
1. Rode `/context` e anote a ocupação inicial (sistema, ferramentas, memória).
2. Desative os servidores MCP e plugins que não usa, e enxugue o CLAUDE.md.
3. Meça de novo. Registre a economia em tokens.

### E20.5: Persistência
Peça (usando o CLAUDE.md atualizado): *"Migre o armazenamento em memória para SQLite seguindo as convenções do projeto."* Verifique se as regras foram aplicadas.

## Entregável
TaskFlow com CLAUDE.md, AGENTS.md e `.gitignore` atualizados, persistência em SQLite e testes passando. Tag `nivel-20`.

## Critérios de aprovação
- [ ] CLAUDE.md com menos de 80 linhas, contendo comandos, convenções, limites e armadilhas
- [ ] As 3 regras são seguidas sem precisar lembrar o Claude
- [ ] Explicar a hierarquia de memória
- [ ] Contexto inicial medido e reduzido
