# Nível 100: Especialista

**Duração:** 3–4 semanas · **Pré-requisito:** nível 90 · **Material:** todo o repositório

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
- [ ] Levar a IA para o **ciclo de entrega** (CI/CD, revisão automática, modo headless)
- [ ] Empacotar o seu conhecimento em um **plugin** reutilizável pelo time
- [ ] Definir **governança**: segurança, permissões, custos e qualidade em escala
- [ ] Medir o impacto real da IA (métricas)
- [ ] Concluir e apresentar o **projeto final**

## Teoria essencial
- **Headless:** `claude -p "<prompt>"` roda sem interação, e `--output-format json` dá uma saída legível por scripts. É a base para CI, cron e automações.
- **IA no CI:** revisão de PR, triagem de issues e geração de changelog. Há uma GitHub Action oficial (`anthropics/claude-code-action`). Em CI, prefira **chave de API com limite de gastos** e permissões mínimas.
- **Plugins:** empacotam skills, agentes, hooks, comandos e MCPs para instalar com um comando (`claude plugin`).
- **Governança para times:** settings de projeto versionados, `deny` para segredos, hooks de proteção, revisão humana obrigatória para merge, orçamento de tokens, servidores MCP aprovados.
- **Métricas que importam:** lead time (ideia → produção), taxa de defeitos, % do código revisado, custo por feature, retrabalho. **Não meça "linhas geradas pela IA".**

## Exercícios
### E100.1: Headless
Crie `scripts/ai-daily.sh`, que roda `claude -p` para gerar um resumo diário do repositório (commits, PRs, issues) em `docs/daily/<data>.md`. Agende com cron ou `/schedule`.

#### ✍️ Resposta

- **Script:** 
- **Agendamento (cron ou `/schedule`):** 
- **Exemplo de resumo gerado:** 

### E100.2: IA no CI
Configure no GitHub Actions do TaskFlow:
- Testes, lint e build (base)
- Revisão de PR por IA (Action oficial ou `claude -p` com o seu agente `code-reviewer`)
- Regras: a IA **comenta**, e um humano **aprova o merge**

Abra 3 PRs e avalie a qualidade das revisões.

#### ✍️ Resposta

- **Arquivo do workflow:** 

| PR | Comentários da IA | Foram úteis? |
|---|---|---|
| 1 |  |  |
| 2 |  |  |
| 3 |  |  |

### E100.3: Plugin do time
Empacote num plugin `taskflow-devkit`: seus agentes, skills (`/task`, `/spec`, `/review`, `/parallel` e a sua), hooks e o `taskflow-mcp`. Instale-o num **projeto novo e vazio** e verifique se tudo funciona.

#### ✍️ Resposta

- **O que o plugin contém:** 
- **Funcionou no projeto vazio? Problemas encontrados:** 

### E100.4: Governança
Escreva `docs/ai-policy.md` para um time hipotético de 5 pessoas:
- Plano e orçamento (use `claude-ai-cost.md`)
- Permissões e hooks obrigatórios
- MCPs aprovados e proibidos
- Fluxo obrigatório (spec → implementação → revisão por IA → revisão humana)
- Dados que nunca podem ir para a IA

#### ✍️ Resposta

- **Link para `docs/ai-policy.md`:** 
- **Decisão mais difícil e por quê:** 

### E100.5: Métricas
Compare os níveis 30 e 80 a partir das suas respostas dos níveis 30 e 80, do `progresso.md` e do git: tempo por feature, bugs encontrados depois, consumo de cota. Monte um relatório curto com as conclusões.

#### ✍️ Resposta

| Métrica | Nível 30 | Nível 80 |
|---|---|---|
| Tempo por feature |  |  |
| Bugs encontrados depois |  |  |
| Consumo de cota |  |  |

- **Conclusões:** 

### E100.6: Ensinar
Prepare uma apresentação de 20 minutos ("Como desenvolvo software com IA") usando o TaskFlow como demo. Ensinar consolida o domínio.

#### ✍️ Resposta

- **Roteiro ou link da apresentação:** 
- **Feedback recebido:** 

## 🎓 Projeto final (capstone)
Construa **do zero, sozinho e com IA**, um sistema novo (fora do TaskFlow) em **no máximo 2 semanas**, aplicando tudo:

| Requisito | Evidência |
|---|---|
| Spec de produto + specs por feature | `docs/specs/` |
| CLAUDE.md/AGENTS.md, agentes, skills e hooks | `.claude/` |
| Pelo menos 1 servidor MCP útil | `.mcp.json` |
| Pelo menos 1 rodada de desenvolvimento paralelo com worktrees | histórico do git |
| Funcionalidade com a Claude API (RAG, tool use ou classificação) + eval | `ai/`, `evals/` |
| CI com testes e revisão por IA | `.github/workflows/` |
| Cobertura ≥ 80% e documentação completa | README, relatório de cobertura |
| Relatório final: custo, tempo, decisões, o que a IA errou | `docs/relatorio-final.md` |

Sugestões de tema: sistema de reservas, controle financeiro pessoal com categorização por IA, base de conhecimento interna com RAG, monitor de preços.

#### ✍️ Resposta (projeto final)

- **Tema:** 
- **Repositório:** 
- **Link do `docs/relatorio-final.md`:** 

## Critérios de aprovação (proficiência)
- [ ] Entregar software confiável com IA de forma **previsível e repetível**
- [ ] IA automatizada no CI com controle de custo e segurança
- [ ] O plugin funciona em um projeto novo
- [ ] Política de IA aplicável a um time escrita
- [ ] Projeto final concluído e apresentado
- [ ] Pontuação ≥ 4 em todas as competências da [`avaliacao.md`](avaliacao.md)

## Depois do 100
- Contribua com um servidor MCP ou skill open source.
- Acompanhe as notas de versão do Claude Code (`claude update`, changelog) e revise seus boilerplates a cada trimestre.
- Mentore outras pessoas pelo curso: ensinar consolida o aprendizado.

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Que métricas mostram se a IA está ajudando um time? Por que "linhas geradas" é uma métrica ruim?

- **Resposta:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C1 a C12):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
