# Curso: Desenvolvimento de Software com IA, do 0 ao 100

> Treinamento prático para sair de **iniciante (0)** e chegar a **especialista (100)** em desenvolvimento de software com o Claude Code.
> Cada nível tem teoria curta, exercícios, um entregável no projeto prático e critérios de aprovação. **Só avance quando todos os critérios estiverem cumpridos.**

## Mapa do curso

| Nível | Módulo | Você será capaz de... | Material de apoio | Duração |
|---|---|---|---|---|
| **0** | [Fundamentos](00-fundamentos.md) | Instalar, autenticar, entender tokens, custo e limites do Pro | `claude-ai-cost.md` | 3–4 dias |
| **10** | [Conversando com o código](10-conversando-com-o-codigo.md) | Escrever bons prompts, usar `@`, plan mode, `/clear`, `/compact`, `/rewind` | `learn §1–2`, `prompts/` | 1 semana |
| **20** | [Memória e contexto](20-memoria-e-contexto.md) | Criar CLAUDE.md/AGENTS.md eficazes e gerenciar a janela de contexto | `learn §3`, `CLAUDE.md`, `AGENTS.md` | 1 semana |
| **30** | [Fluxo profissional](30-fluxo-profissional.md) | Aplicar o ciclo de 5 fases: bugs, TDD, refatoração, revisão, commits | `task-template`, `/task`, `/review` | 1–2 semanas |
| **40** | [Desenvolvimento guiado por spec](40-specs.md) | Escrever specs com critérios de aceite e implementá-las com IA | `learn §9`, `spec-template`, `/spec` | 1–2 semanas |
| **50** | [Subagentes](50-subagentes.md) | Delegar a agentes especializados e criar os seus | `learn §4`, `.claude/agents/` | 1–2 semanas |
| **60** | [Skills, hooks e settings](60-skills-hooks-settings.md) | Automatizar rotinas e criar guardrails de segurança | `learn §8 e §10`, `skills/`, `settings.json` | 1–2 semanas |
| **70** | [MCP](70-mcp.md) | Conectar o Claude a GitHub, docs, navegador e banco, e criar um servidor MCP | `learn §7`, `mcp-servers-examples.md` | 2 semanas |
| **80** | [Paralelismo e orquestração](80-paralelismo.md) | Rodar vários agentes com worktrees e background, e integrar o resultado | `learn §5–6`, `/parallel`, `worktree.sh` | 2 semanas |
| **90** | [IA aplicada: API, RAG e evals](90-ia-aplicada-rag.md) | Construir funcionalidades com a Claude API, RAG e avaliações | `learn §11`, `rag-design-template` | 2–3 semanas |
| **100** | [Especialista](100-especialista.md) | IA em CI/CD, plugins, governança, métricas e projeto final | todo o material | 3–4 semanas |

**Total estimado:** 4 a 6 meses estudando ~1h por dia em dias úteis.

## Arquivos do curso
- [`projeto-pratico.md`](projeto-pratico.md): o projeto **TaskFlow**, que você constrói e evolui do nível 0 ao 100.
- [`progresso.md`](progresso.md): painel geral, registro de consumo, banco de erros da IA e diário de sessões. É só o resumo: as respostas ficam nos módulos.
- [`avaliacao.md`](avaliacao.md): rubrica de proficiência e autoavaliação por nível.

## Como estudar (método)
1. **Leia** a teoria do nível e o material de apoio indicado (30 min no máximo).
2. **Pratique** os exercícios na ordem, sempre no projeto TaskFlow ou num repositório de testes.
3. **Entregue** o entregável do nível (commit com a tag `nivel-XX`).
4. **Avalie-se** com os critérios de aprovação e a rubrica em `avaliacao.md`.
5. **Registre:** responda nos blocos ✍️ do módulo e atualize o `progresso.md` (painel, consumo, erros da IA, diário). Veja [Como responder](#como-responder).
6. **Revise** antes de avançar: explique o nível em voz alta, ou para o Claude, em 2 minutos.

## Como responder
Cada coisa tem um único lugar:

| O quê | Onde |
|---|---|
| Resposta de um exercício | No próprio módulo, no bloco **✍️ Resposta** logo abaixo do enunciado |
| Pergunta de verificação, explicações e autoavaliação | No fim do módulo, na seção **✍️ Fechamento do nível** |
| Painel, consumo semanal, erros da IA e diário de sessões | [`progresso.md`](progresso.md) |

Regras para responder:
- Escreva **depois dos dois-pontos** de cada campo e preencha as tabelas. Campos com ⚠️ estão pendentes.
- Escreva **com suas palavras** primeiro. A saída do comando é a evidência, não a resposta.
- Cole saídas longas dentro de um bloco recolhível, para não poluir a página:

  ````markdown
  <details><summary>Saída do /context</summary>

  ```text
  (cole aqui)
  ```
  </details>
  ````
- Nunca cole segredos (chaves de API, tokens, senhas). Este repositório pode ser público.
- Marque um critério de aprovação `[x]` só quando a evidência estiver nas respostas.

## Regras do treinamento
- 🧠 **Você é o engenheiro; a IA é a ferramenta.** Leia e entenda todo código antes de aceitá-lo.
- ✅ **Nada está pronto sem verificação**: testes, lint e build passando.
- 💰 **Custo também é aprendizado.** Anote o consumo (`/usage`) e busque fazer mais com menos.
- 📝 **Commits pequenos e frequentes**: é possível desfazer qualquer passo.
- 🔒 **Segurança sempre**: nunca coloque segredos em prompts, código ou commits.
- 🔁 **Errou? Ótimo.** Registre o erro no banco de erros do `progresso.md`: é o que mais ensina.

## Uso da cota do plano Pro
| Níveis | Consumo esperado | Dica |
|---|---|---|
| 0–40 | Baixo/médio | Sonnet como padrão, `/clear` entre exercícios |
| 50–70 | Médio | Subagentes Haiku para busca |
| 80 | **Alto** (vários agentes) | Faça os exercícios fora dos horários de uso pesado; no máximo 2–3 agentes |
| 90 | API paga à parte | Use Haiku ou Sonnet com pouco volume: o custo fica em centavos ou poucos dólares |
| 100 | Médio/alto | Planeje bem para não refazer |

## Pré-requisitos gerais
- Saber programar o básico em **uma** linguagem (recomendado: TypeScript/Node ou Python)
- Git básico (`add`, `commit`, `branch`, `merge`)
- Terminal Linux
