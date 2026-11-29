# Design de RAG: <nome do sistema>

> Preencha em ordem. Cada seção depende da anterior.
> Antes de começar, responda à seção 0: talvez você não precise de RAG.

## 0. Precisa mesmo de RAG?
| Pergunta | Resposta | Se sim |
|---|---|---|
| A base inteira cabe em ~500 mil tokens e muda pouco? | | Use **contexto longo + prompt caching** (mais simples) |
| A fonte é código ou arquivos navegáveis? | | Use **busca agêntica** (ferramentas grep/read ou um servidor MCP) |
| A base é grande, muda sempre e há muitas consultas? | | **RAG** ✅ |

## 1. Objetivo
- **Usuários:** <quem pergunta>
- **Perguntas típicas (5 a 10 exemplos reais):**
  1. <...>
- **Resposta ideal:** <curta, com citação da fonte, em português...>
- **Métrica de sucesso:** <ex.: 90% das respostas corretas no conjunto de avaliação>

## 2. Fontes de dados
| Fonte | Formato | Volume | Frequência de atualização | Permissões |
|---|---|---|---|---|
| <wiki> | HTML | <n docs> | diária | <quem pode ver> |

## 3. Ingestão
1. **Extrair:** <PDF → texto, HTML → markdown>
2. **Limpar:** remover menus, rodapés e duplicatas
3. **Metadados:** `fonte`, `título`, `url`, `data`, `permissão`, `seção`
4. **Agendamento:** <cron / evento de atualização>

## 4. Chunking
| Parâmetro | Valor | Justificativa |
|---|---|---|
| Estratégia | <por seção / parágrafo / função> | |
| Tamanho | <300–1000 tokens> | |
| Sobreposição | <10–20%> | |
| Contexto do chunk | <prefixar com título e seção do documento> | melhora a recuperação |

## 5. Embeddings e armazenamento
- **Modelo de embedding:** <ex.: Voyage AI, sentence-transformers>
- **Vector DB:** <pgvector, Qdrant, Chroma, FAISS>
- **Índice / dimensões:** <...>

## 6. Recuperação
- [ ] Busca vetorial (top-k = <20>)
- [ ] Busca por palavra-chave (BM25), num esquema **híbrido**
- [ ] Filtro por metadados (permissão, data)
- [ ] Re-ranking → top <5>
- [ ] Reescrita da pergunta (opcional)

## 7. Geração
- **Modelo:** <claude-sonnet-5-5 (padrão) / claude-haiku-5-5 (alto volume)>
- **Prompt de sistema:**
```text
Responda apenas com base nos documentos fornecidos.
Cite a fonte de cada afirmação. Se a resposta não estiver nos documentos, diga que não sabe.
```
- **Citações:** <ativar `citations` nos blocos de documento>
- **Prompt caching:** <instruções fixas primeiro, trechos variáveis depois>

## 8. Avaliação
| Conjunto | Tamanho | Métrica |
|---|---|---|
| Recuperação | <50 perguntas com o documento correto esperado> | recall@k |
| Resposta | <50 perguntas com a resposta de referência> | % corretas (revisão humana ou LLM-juiz) |
| Alucinação | <perguntas sem resposta na base> | % de "não sei" |

## 9. Operação
- **Custo estimado por consulta:** <tokens de entrada × preço + saída>
- **Latência alvo:** <segundos>
- **Monitoramento:** <logs de pergunta, trechos e feedback 👍👎>
- **Segurança:** <filtragem por permissão antes da geração; sem dados sensíveis nos logs>

## 10. Próximos passos
- [ ] Protótipo com 1 fonte
- [ ] Avaliação base
- [ ] Iterar no chunking e na recuperação
- [ ] Produção
