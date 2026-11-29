# Custo mensal do Claude / Claude Code para pesquisa e desenvolvimento

> Preços conferidos em **29/11/2026**: os planos vêm de claude.com/pricing e a API da tabela oficial de preços (cache de 03/11/2026).
> Valores em **USD**. Para ter uma ideia em reais, multiplique pela cotação do dia. O cartão internacional pode cobrar IOF.
> As estimativas de tokens, arquivos e projetos são **aproximadas** e servem para comparar cenários, não como medição exata.

---

## 1. Como a cobrança funciona

Existem duas formas de pagar pelo Claude Code:

| Modalidade | Como cobra | Vantagem | Desvantagem |
|---|---|---|---|
| **Assinatura** (Pro, Max, Ultra, Team) | Valor fixo por mês, com **limites de uso** que se renovam a cada 5 horas e a cada semana | Custo previsível; nada é cobrado por token | Ao atingir o limite, você espera a janela seguinte (ou compra créditos extras) |
| **API** (pay-as-you-go, chave do Console) | Por **token** de entrada e de saída | Sem limite de janela; escala para automações | Custo variável, que pode ficar alto rapidamente com agentes |

### O que é um token?
- É um pedaço de texto: em média **~4 caracteres**, ou ~0,75 palavra em inglês. Português e código costumam gastar um pouco mais.
- **Entrada (input)** é tudo o que o modelo lê: seu prompt, os arquivos lidos, o histórico da conversa, o CLAUDE.md e as definições de ferramentas.
- **Saída (output)** é o que o modelo escreve: respostas, código e raciocínio.
- O **prompt caching** reaproveita o contexto que se repete e cobra só ~5% do preço normal de entrada. No Claude Code a maior parte da entrada vem do cache, e é por isso que o custo real fica bem abaixo da conta "bruta".

> No Claude Code, **cada passo do agente reenvia o contexto inteiro**. Uma tarefa com 30 passos e 40 mil tokens de contexto lê ~1,2 milhão de tokens, a maior parte do cache. Por isso **contexto pequeno = custo baixo**.

---

## 2. Planos de assinatura

| Plano | Preço/mês | Uso | Claude Code | Modelos |
|---|---|---|---|---|
| Free | $0 | Limitado (5h + semanal) | ❌ | Sonnet, Haiku |
| **Pro (seu plano)** | **$20** (ou **$17/mês** no anual, $200 à vista) | Base de referência (1x) | ✅ | Opus, Sonnet, Haiku; Fable só com créditos de uso |
| Max | $100 | 5x o Pro (5h + semanal) | ✅ | + Fable até 50% do limite semanal |
| Ultra | $200 | Sem limite de 5h; 10x o Pro por semana | ✅ | + Fable até 50% do limite semanal |
| Team (assento padrão) | $25 ($20 no anual) | Um pouco mais que o Pro | ✅ | Opus, Sonnet, Haiku |
| Team (assento premium) | $125 ($100 no anual) | 5x o assento padrão | ✅ | + Fable |

A Anthropic não publica limites em número de tokens ou de mensagens. O consumo depende do **modelo** (Opus gasta a cota mais rápido que Sonnet, e Sonnet mais rápido que Haiku), do tamanho do contexto e dos arquivos.

---

## 3. Preços da API (por 1 milhão de tokens)

| Modelo | ID | Entrada | Saída | Leitura de cache | Uso ideal |
|---|---|---|---|---|---|
| Claude Fable 5.2 | `claude-fable-5-2` | $8,00 | $40,00 | $0,20 | Raciocínio extremo, tarefas longas e difíceis |
| **Claude Opus 5.5** | `claude-opus-5-5` | $4,00 | $20,00 | $0,20 | Padrão: arquitetura, bugs difíceis, refatorações grandes |
| **Claude Sonnet 5.5** | `claude-sonnet-5-5` | $2,00 | $10,00 | $0,10 | Codificação do dia a dia (melhor custo-benefício) |
| **Claude Haiku 5.5** | `claude-haiku-5-5` | $0,10 | $0,50 | – | Subagentes de busca, classificação, tarefas simples (preço para prompts até 100 mil tokens; acima disso, $0,50 / $2,50) |

Outros:
- **Batch API**: 50% de desconto em tarefas não urgentes (processamento assíncrono).
- **Fast mode** (Opus 5.5): $8 / $40, até 2,5x mais rápido e o dobro do preço.
- Todos os modelos atuais têm **1M de tokens de contexto**.

---

## 4. Custo estimado por tarefa (base dos cálculos)

**Tarefa típica**: corrigir um bug ou criar uma pequena feature. São ~30 passos do agente, ~40 mil tokens de contexto médio, ~1,2M tokens de entrada (90% do cache) e ~30 mil tokens de saída.

| Modelo | Cache (1,08M) | Entrada nova (120k)* | Saída (30k) | **Total/tarefa** |
|---|---|---|---|---|
| Sonnet 5.5 | $0,11 | $0,24 | $0,30 | **≈ $0,65** |
| Opus 5.5 | $0,22 | $0,48 | $0,60 | **≈ $1,30** |
| Haiku 5.5 | – | – | – | **≈ $0,05–0,10** |

\* A escrita de cache custa um pouco mais que a entrada normal. A tabela usa o preço de entrada como aproximação.

---

## 5. Tabela principal: cenários de uso mensal (22 dias úteis)

| Perfil | Horas/dia | Tarefas/mês | Tokens/mês (aprox.) | Arquivos de código criados/editados | Projetos | API Sonnet 5.5 | API Opus 5.5 | Plano Pro ($20) cobre? | Melhor opção |
|---|---|---|---|---|---|---|---|---|---|
| **Estudo / pesquisa leve** | ~1h | ~60 | ~75M | 30–60 | 1–2 | ~$40 | ~$80 | ✅ Sim, com folga | **Pro** |
| **Dev individual (meio período)** | 2–3h | ~150 | ~180M | 100–200 | 2–3 | ~$100 | ~$200 | ✅ Sim, se usar Sonnet e `/clear`. Às vezes chega no limite de 5h | **Pro** |
| **Dev em tempo integral** | 4–6h | ~300 | ~360M | 250–500 | 3–5 | ~$200 | ~$400 | ⚠️ Atinge o limite com frequência | **Max ($100)** |
| **Uso intenso + multiagentes** | 6–8h, 3–5 agentes em paralelo | ~1.000+ | ~1.200M+ | 800+ | 5–10 | ~$650 | ~$1.300+ | ❌ Não | **Ultra ($200)** |
| **Automação / CI / produto** (bots, pipelines) | 24/7 | variável | variável | – | – | por uso | por uso | ❌ (a assinatura é para uso interativo) | **API** (Haiku/Sonnet + Batch) |

Como ler a tabela:
- A coluna **API** mostra quanto o mesmo uso custaria pago por token. Ela mostra como a assinatura compensa: no perfil de dev em meio período, o Pro de $20 entrega o equivalente a ~$100–200 de API.
- Os números de arquivos e projetos consideram tarefas de 1 a 5 arquivos cada. Projetos grandes, com muita leitura, gastam mais.

---

## 6. Recomendação de custo-benefício para você (Pro)

**Fique no Pro ($17/mês no plano anual)**. Para estudo, pesquisa e desenvolvimento individual, é de longe a opção com melhor custo-benefício. Para render mais:

1. **Escolha o modelo pela tarefa**: use **Sonnet 5.5** no dia a dia e troque para **Opus 5.5** (`/model`) só em problemas difíceis. O Opus consome a cota bem mais rápido.
2. **Reduza o esforço**: `claude --effort low` ou `medium` resolve tarefas simples com menos tokens de raciocínio.
3. **Use `/clear` entre tarefas diferentes.** Isso evita carregar um histórico inútil, e é a dica que mais economiza.
4. **Use `/compact`** quando a conversa ficar longa e você quiser continuar o mesmo assunto.
5. **Use plan mode** (Shift+Tab) antes de mudanças grandes. Planejar custa pouco e evita retrabalho caro.
6. **Mantenha o CLAUDE.md enxuto**, porque ele é lido em toda requisição.
7. **Use subagentes com Haiku** para buscas e leituras pesadas. Assim o contexto principal fica limpo.
8. **Seja específico**: cite os arquivos com `@arquivo` em vez de pedir para "procurar no projeto inteiro".
9. **Acompanhe o uso** com `/usage` e `/status`. Se você bater no limite de 5h **várias vezes por semana**, é hora do **Max ($100)**.
10. **Use a API só para automações** (scripts, bots, pipelines), com Haiku 5.5 e Batch API (50% de desconto).

### Quando mudar de plano?
| Sinal | Ação |
|---|---|
| Raramente atinge o limite | Continue no Pro |
| Atinge o limite de 5h 2–3x por semana | Max ($100) |
| Roda vários agentes em paralelo o dia todo | Ultra ($200) |
| Precisa integrar o Claude num produto ou num pipeline | API (paga à parte) |
