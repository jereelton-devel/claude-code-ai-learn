# Claude Code AI: Estudos e Treinamento

Repositório de estudo e prática para quem quer se tornar **proficiente em desenvolvimento de software com IA**, usando o [Claude Code](https://code.claude.com/docs) como ferramenta principal.

## Por que este repositório existe
Ferramentas de IA para programação evoluem rápido, e usá-las bem exige mais do que "pedir código". Exige entender **custo, contexto, agentes, MCP, specs, paralelismo e verificação**. Este repositório organiza esse conhecimento em três partes:

1. **Referência:** o que é cada recurso, quanto custa e como usar.
2. **Boilerplates:** modelos prontos para copiar em qualquer projeto.
3. **Curso:** um plano prático do nível 0 (iniciante) ao 100 (especialista).

Todo o conteúdo está em português e em Markdown.

## Mapa dos componentes

![Anatomia de um assistente de IA para desenvolvimento: fundamentos, LLM, agente, extensões, contexto e resultado](diagrams/ia-componentes.drawio.svg)

Leia o diagrama de cima para baixo. Cada camada se apoia na anterior. As extensões (specs, skills, MCP, memória) só têm efeito quando entram no **contexto**, e é o contexto que alimenta cada chamada ao modelo.

> O arquivo `diagrams/ia-componentes.drawio.svg` traz o modelo do draw.io embutido. Abra-o no [draw.io](https://app.diagrams.net) ou na extensão *Draw.io Integration* do VS Code para editar. Ao salvar, o SVG é atualizado e o README passa a mostrar a nova versão.

## Estrutura

```
.
├── README.md                  ← você está aqui
├── claude-ai-cost.md          ← custos, planos (Pro/Max/Ultra/API), tokens e custo-benefício
├── claude-ai-learn.md         ← guia: modelos, comandos, memória, agents, MCP, skills, specs, worktrees, RAG
├── mcp-servers-examples.md    ← catálogo de servidores MCP úteis para desenvolvimento
├── boilerplates/              ← modelos reutilizáveis
│   ├── CLAUDE.md · AGENTS.md · CLAUDE.local.md
│   ├── .claude/agents/        ← explorer, planner, implementer, test-writer, code-reviewer, debugger
│   ├── .claude/skills/        ← /task, /spec, /parallel, /review + template
│   ├── .claude/settings.json  ← permissões e hooks
│   ├── .mcp.json              ← servidores MCP de exemplo
│   ├── specs/                 ← spec-template, task-template
│   ├── prompts/               ← prompts prontos para o dia a dia
│   ├── scripts/worktree.sh    ← gerenciador de git worktrees
│   └── rag/                   ← modelo de design de RAG
├── course/                    ← curso do 0 ao 100 (11 níveis + projeto prático)
├── diagrams/                  ← diagramas editáveis no draw.io (.drawio.svg)
└── sessions.md                ← registro das sessões do Claude Code usadas aqui
```

## Como usar

### 1. Para aprender (comece aqui)
1. Leia [`claude-ai-cost.md`](claude-ai-cost.md) para entender custos e limites.
2. Leia [`claude-ai-learn.md`](claude-ai-learn.md) para ter uma visão geral de todos os recursos.
3. Siga o curso a partir de [`course/README.md`](course/README.md), nível por nível, respondendo nos próprios módulos e acompanhando o andamento em [`course/progresso.md`](course/progresso.md).

### 2. Para usar os boilerplates num projeto
```bash
# copie o que fizer sentido para a raiz do seu projeto
cp -r boilerplates/{CLAUDE.md,AGENTS.md,.claude,.mcp.json,specs} /caminho/do/projeto/
```
Depois substitua os campos `<...>` e remova o que não se aplicar. Detalhes em [`boilerplates/README.md`](boilerplates/README.md).

Fluxo recomendado, segundo o tamanho da tarefa:

| Tarefa | Fluxo |
|---|---|
| Pequena | `/task <pedido>` |
| Média | `/spec` → revisar → `/task implemente docs/specs/x.md` → `/review` |
| Grande | `/spec` → `/parallel docs/specs/x.md` → revisar → merge |

### 3. Para configurar MCP
Consulte [`mcp-servers-examples.md`](mcp-servers-examples.md) e comece pelo kit básico: **GitHub + Context7 + Playwright**.

## O curso em resumo

| Nível | Tema |
|---|---|
| 0 | Fundamentos: tokens, custo, modelos |
| 10 | Prompts e controle da conversa |
| 20 | Memória (CLAUDE.md / AGENTS.md) e contexto |
| 30 | Fluxo profissional: TDD, bugs, revisão |
| 40 | Desenvolvimento guiado por spec |
| 50 | Subagentes |
| 60 | Skills, hooks e permissões |
| 70 | MCP, incluindo criar um servidor próprio |
| 80 | Paralelismo com worktrees |
| 90 | Claude API, RAG e evals |
| 100 | CI/CD, plugins, governança e projeto final |

Cada nível tem objetivos, teoria, exercícios, um entregável no projeto prático **TaskFlow** e critérios de aprovação.

## Pré-requisitos
- [Claude Code](https://code.claude.com/docs) instalado e um plano com acesso a ele (o material toma como referência o plano **Pro**)
- Git e terminal (Linux, macOS ou WSL)
- Conhecimento básico de programação em uma linguagem

## Observações
- Preços e recursos refletem **novembro de 2026** e mudam com frequência. Confira sempre a documentação oficial e `claude --help`.
- Os servidores MCP listados são sugestões. Verifique a origem e a manutenção de cada um antes de usar.
- Nenhum arquivo deste repositório contém credenciais. Mantenha segredos em variáveis de ambiente.

## Licença
Uso pessoal e educacional. Sinta-se à vontade para usar como base para os seus próprios estudos.
