# Rubrica de proficiência

Avalie-se ao final de cada nível (de 1 a 5) em cada competência. Seja honesto: a nota serve para orientar o estudo, não para julgar.

## Escala
| Nota | Significado |
|---|---|
| 1 | Nunca praticado / sem entendimento |
| 2 | Executado com o material aberto, passo a passo |
| 3 | Executa com autonomia em casos simples |
| 4 | Executa com autonomia em casos reais e explica o porquê |
| 5 | Ensina, adapta e resolve problemas novos |

## Competências e nível alvo

| # | Competência | Nível onde é ensinada | Nota alvo ao concluir esse nível | Nota alvo no 100 |
|---|---|---|---|---|
| C1 | Tokens, custo e escolha de modelo | 0 | 3 | 5 |
| C2 | Prompts e controle da conversa | 10 | 3 | 5 |
| C3 | Memória e gestão de contexto | 20 | 3 | 5 |
| C4 | Verificação (testes, TDD, revisão) | 30 | 3 | 5 |
| C5 | Specs e requisitos | 40 | 3 | 4 |
| C6 | Subagentes e delegação | 50 | 3 | 4 |
| C7 | Skills, hooks e permissões | 60 | 3 | 4 |
| C8 | MCP (uso, segurança, criação) | 70 | 3 | 4 |
| C9 | Paralelismo e worktrees | 80 | 3 | 4 |
| C10 | Claude API, RAG e evals | 90 | 3 | 4 |
| C11 | Automação, CI e governança | 100 | 3 | 4 |
| C12 | **Senso crítico sobre a IA** (detectar erros, não aceitar sem verificar) | todos | 3 | 5 |

## Ficha de autoavaliação
A autoavaliação de cada nível fica na seção **✍️ Fechamento do nível**, no fim do módulo. Para uma visão completa, use a ficha abaixo:
```
Nível: __  Data: ____
C1 _ C2 _ C3 _ C4 _ C5 _ C6 _ C7 _ C8 _ C9 _ C10 _ C11 _ C12 _
Competência mais fraca: ____  Plano para melhorar: ____
```

## Perguntas de verificação por nível
Responda em voz alta, sem consultar. Em caso de dúvida, revise o nível.

| Nível | Pergunta |
|---|---|
| 0 | Por que uma conversa longa gasta mais cota do que várias curtas? |
| 10 | Quando usar `/compact` e quando usar `/clear`? Qual é a estrutura de um bom prompt? |
| 20 | O que **não** deve ir no CLAUDE.md? Qual é a diferença entre CLAUDE.md, AGENTS.md e CLAUDE.local.md? |
| 30 | Como provar que um bug foi corrigido? Por que o teste vem antes no TDD? |
| 40 | O que torna um critério de aceite verificável? Dê um exemplo ruim e um bom. |
| 50 | Quando delegar a um subagente **não** compensa? Como a `description` influencia? |
| 60 | Por que "sempre formate o código" deve ser um hook e não uma regra no CLAUDE.md? |
| 70 | Quais os 3 principais riscos de um servidor MCP e como mitigá-los? |
| 80 | Como saber se duas tarefas podem rodar em paralelo? O que é a matriz de conflito? |
| 90 | Quando **não** usar RAG? Como você provaria que uma mudança melhorou o RAG? |
| 100 | Que métricas mostram se a IA está ajudando um time? Por que "linhas geradas" é uma métrica ruim? |
