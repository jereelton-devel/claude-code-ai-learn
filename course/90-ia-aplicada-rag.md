# Nível 90: IA aplicada (Claude API, RAG e evals)

**Duração:** 2–3 semanas · **Pré-requisito:** nível 80 · **Material:** [`../claude-ai-learn.md §11`](../claude-ai-learn.md), [`../boilerplates/rag/rag-design-template.md`](../boilerplates/rag/rag-design-template.md), [`../claude-ai-cost.md §3`](../claude-ai-cost.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

> 💰 A API é cobrada **à parte do Pro** (console.anthropic.com). Com Haiku e Sonnet e pouco volume, este nível custa poucos dólares. Defina um limite de gastos no Console.

## Objetivos
- [ ] Usar a Claude API pelo SDK oficial (mensagens, streaming, tool use, saída estruturada, prompt caching)
- [ ] Projetar e implementar um RAG com busca híbrida e citações
- [ ] **Avaliar** sistemas de IA com evals (sem eval, não há melhoria mensurável)
- [ ] Estimar e controlar custo em produção

## Teoria essencial
- **Claude Code × Claude API:** o Claude Code é *você usando a IA para programar*. A API é *o seu produto usando a IA*.
- **Elementos da API:** `messages`, `system`, `tools` (o modelo pede para chamar suas funções), `output_config.format` (JSON garantido), `cache_control` (reaproveitar o prefixo e economizar).
- **Escolha de modelo no produto:** Haiku 5.5 para volume e classificação, Sonnet 5.5 como padrão, Opus 5.5 para raciocínio difícil.
- **RAG:** veja `learn §11`. Comece pela seção 0 do template: talvez contexto longo com cache resolva.
- **Evals:** um conjunto fixo de entradas, saídas esperadas e uma métrica. Mudou o prompt? Rode o eval. Melhorou? Só agora é verdade.

## Exercícios
### E90.1: Primeira chamada
Crie uma chave no Console, guarde-a em variável de ambiente e peça ao Claude Code:
*"Usando o SDK oficial da Anthropic em `<linguagem>`, crie `taskflow/ai/client` com uma função que resume uma tarefa."*
Rode e confira o `usage` retornado (tokens de entrada e saída).

#### ✍️ Resposta

- **Modelo usado:** 
- **`usage` retornado (tokens de entrada e saída):** 
- **Custo estimado da chamada:** 

### E90.2: Saída estruturada + tool use
- **Classificador:** dado o texto de uma nova tarefa, retornar em JSON `{prioridade, etiquetas[], estimativa_horas}`.
- **Tool use:** um assistente que responde *"quais tarefas estão atrasadas?"* chamando uma ferramenta `listar_tarefas` do TaskFlow.

#### ✍️ Resposta

- **Exemplo de entrada e saída do classificador:** 
- **Pergunta ao assistente e ferramentas chamadas:** 

### E90.3: Projeto do RAG
Preencha `rag-design-template.md` para "**perguntar sobre o histórico do projeto**" (tarefas, comentários e specs em `docs/specs/`). Decida na seção 0: RAG, contexto longo ou busca agêntica? Justifique.

#### ✍️ Resposta

- **Decisão da seção 0 (RAG, contexto longo ou busca agêntica) e justificativa:** 
- **Arquivo do design:** 

### E90.4: Implementar o RAG
1. Ingestão: tarefas, comentários e specs → chunks com metadados
2. Embeddings + pgvector (no Postgres que você já tem)
3. Busca híbrida (vetor + texto completo do Postgres)
4. Geração com citações e "não sei" quando não houver resposta
5. Endpoint `/ask` e comando de CLI `taskflow ask "..."`

#### ✍️ Resposta

- **Decisões (tamanho do chunk, embedding, top-k):** 
- **Exemplo de resposta com citação:** 
- **Exemplo de "não sei":** 

### E90.5: Evals
1. Crie 30 perguntas com a resposta e a fonte esperadas (incluindo 5 **sem resposta** na base).
2. Script de eval: mede recall@5 (a fonte certa veio?) e % de respostas corretas (revisão manual ou LLM-juiz).
3. Rode a linha de base, mude **uma** coisa (tamanho do chunk, top-k, prompt), rode de novo e registre numa tabela.

#### ✍️ Resposta

| Rodada | Mudança | recall@5 | % corretas |
|---|---|---|---|
| 1 | linha de base |  |  |
| 2 |  |  |  |

### E90.6: Custo
Calcule o custo por pergunta (tokens × preço) e projete para 1.000 perguntas/dia. Aplique prompt caching e meça a economia.

#### ✍️ Resposta

- **Custo por pergunta:** 
- **Projeção para 1.000 perguntas/dia (por mês):** 
- **Economia com cache:** 

### E90.7: RAG via MCP
Exponha `/ask` como ferramenta no seu `taskflow-mcp` (nível 70) e use-o dentro do Claude Code.

#### ✍️ Resposta

- **Ferramenta exposta:** 
- **Exemplo de uso no Claude Code:** 

## Entregável
TaskFlow com classificador, assistente com tool use, `/ask` com RAG e citações, suíte de eval com histórico de resultados e uma planilha de custo. Tag `nivel-90`.

## Critérios de aprovação
- [ ] Fazer chamadas à API com streaming, tools, saída estruturada e cache
- [ ] Justificar RAG, contexto longo ou busca agêntica para um caso real
- [ ] O RAG cita fontes e responde "não sei" quando apropriado
- [ ] Toda mudança no RAG foi medida pelo eval
- [ ] Estimar o custo mensal de uma funcionalidade de IA

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Quando **não** usar RAG? Como você provaria que uma mudança melhorou o RAG?

- **Resposta:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C10):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
