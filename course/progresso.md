# Progresso

**Início:** 01/12/2026 · **Stack escolhida:** Python (FastAPI) · **Meta de conclusão:** 30/12/2026 · **Meta de conclusão real:** 30/12/2026

## Onde registrar cada coisa

| O quê | Onde | Quando |
|---|---|---|
| Respostas dos exercícios: saídas de comandos, comparações, explicações | No próprio módulo (`NN-*.md`), no bloco **✍️ Resposta** de cada exercício | Durante o exercício |
| Pergunta de verificação, explicações e autoavaliação | Seção **✍️ Fechamento do nível**, no fim do módulo | Ao terminar o nível |
| Andamento geral | [Painel](#painel), abaixo | Ao concluir um exercício ou um nível |
| Consumo da cota | [Registro de consumo](#registro-de-consumo) | 1 vez por semana (rode `/usage`) |
| Erros da IA | [Banco de erros](#banco-de-erros-da-ia-c12-senso-crítico) | Sempre que perceber um |
| Sessões de estudo | [Diário](#diário) | No fim de cada sessão: 1 linha |

> Este arquivo é só o **resumo**. Os detalhes ficam nos módulos.

## Painel

Legenda: ⬜ não iniciado · 🟡 em andamento · ✅ aprovado (todos os critérios marcados no módulo)

| Nível | Módulo | Status | Início | Fim | Exercícios | Nota na competência principal | Tag |
|---|---|---|---|---|---|---|---|
| 0 | [Fundamentos](00-fundamentos.md) | ✅ | 01/12/2026 | 01/12/2026 | 5/5 | C1: 3 | `nivel-00` |
| 10 | [Conversando com o código](10-conversando-com-o-codigo.md) | ⬜ | | | 0/5 | C2: | `nivel-10` |
| 20 | [Memória e contexto](20-memoria-e-contexto.md) | ⬜ | | | 0/5 | C3: | `nivel-20` |
| 30 | [Fluxo profissional](30-fluxo-profissional.md) | ⬜ | | | 0/6 | C4: | `nivel-30` |
| 40 | [Specs](40-specs.md) | ⬜ | | | 0/5 | C5: | `nivel-40` |
| 50 | [Subagentes](50-subagentes.md) | ⬜ | | | 0/5 | C6: | `nivel-50` |
| 60 | [Skills, hooks e settings](60-skills-hooks-settings.md) | ⬜ | | | 0/5 | C7: | `nivel-60` |
| 70 | [MCP](70-mcp.md) | ⬜ | | | 0/6 | C8: | `nivel-70` |
| 80 | [Paralelismo](80-paralelismo.md) | ⬜ | | | 0/5 | C9: | `nivel-80` |
| 90 | [IA aplicada (RAG)](90-ia-aplicada-rag.md) | ⬜ | | | 0/7 | C10: | `nivel-90` |
| 100 | [Especialista + capstone](100-especialista.md) | ⬜ | | | 0/6 | C1–C12: | `nivel-100` |

```
Níveis aprovados: [■□□□□□□□□□□] 1/11
```

## Registro de consumo
Rode `/usage` no fim da semana e copie os números.

| Semana | Modelo mais usado | % da cota semanal usada | Vezes que atingi o limite de 5h | Gasto na API (US$) | Observação |
|---|---|---|---|---|---|
| 01/12–07/12/2026 | Opus 5.5 | 3% (parcial, 01/12) | 0 | — (plano Pro) | Explore (subagente Haiku) foi 10% do uso em 24h |

## Banco de erros da IA (C12: senso crítico)
Uma linha por erro. É a fonte para o E30.6 e o E100.5.

| Data | Nível / exercício | O que a IA errou | Como percebi | Como evitar |
|---|---|---|---|---|
| | | | | |

## Diário
Uma linha por sessão, a mais recente no topo. Formato: **data** · nível/exercícios · tempo · o que aprendi · próximo passo.

- **2026-12-01** · Nível 0 aprovado (Fechamento revisado) · aprendi: agente é um LLM em loop com ferramentas; o cache reaproveita o prefixo do contexto · próximo: [Nível 10](10-conversando-com-o-codigo.md) (notas 🔎 de cache e da janela do Haiku ficam para o Nível 20)
- **2026-12-01** · Nível 0, E0.1–E0.5 · tempo: ~1 dia · aprendi: /context, /usage, /clear, comparação de modelos, projeto FastAPI com /health · próximo: completar agente e reescrever cache e limite de 5h no Fechamento (frase da janela do Haiku no E0.4 anotada para rever no Nível 20)
