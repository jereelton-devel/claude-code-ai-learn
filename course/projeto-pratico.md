# Projeto prático: TaskFlow

Um único projeto que **evolui a cada nível**, do 0 ao 100. Ao final, o resultado é um portfólio real construído com IA, com histórico de commits e tags por nível.

## O que é
**TaskFlow** é um gerenciador de tarefas e projetos para times pequenos:
- API REST (tarefas, projetos, usuários, comentários)
- CLI para uso no terminal
- Interface web simples (a partir do nível 70)
- Busca inteligente e assistente de IA sobre as tarefas (nível 90)

## Stack sugerida (escolha uma e mantenha)
| Opção | Back-end | Banco | Testes | Front-end |
|---|---|---|---|---|
| **A: TypeScript** | Node 22 + Fastify ou Express | PostgreSQL (SQLite no início) | Vitest | React ou HTML simples |
| **B: Python** | Python 3.12 + FastAPI | PostgreSQL (SQLite no início) | Pytest | React ou HTMX |
| **C: Java** | Spring Boot | PostgreSQL | JUnit | React |

> Escolher outra stack é válido. O importante é **não trocar no meio do curso**.

## Evolução por nível

| Nível | Entregável no TaskFlow | Tag |
|---|---|---|
| 0 | Repositório criado, "hello world" gerado com IA, primeiro commit | `nivel-00` |
| 10 | CRUD de tarefas em memória (criar, listar, concluir, remover) | `nivel-10` |
| 20 | CLAUDE.md + AGENTS.md do projeto; persistência em SQLite | `nivel-20` |
| 30 | Suíte de testes (≥ 80% no domínio), 3 bugs corrigidos com teste de regressão, lint configurado | `nivel-30` |
| 40 | 2 features por spec: **projetos** (tarefas agrupadas) e **prioridade/prazo** com filtros | `nivel-40` |
| 50 | Pasta `.claude/agents/` com 4+ agentes; feature **comentários** feita com delegação | `nivel-50` |
| 60 | Skills `/task`, `/spec`, `/review` + 1 skill própria; hooks de formatação e proteção | `nivel-60` |
| 70 | GitHub com issues/PRs via MCP; migração para Postgres; UI web testada com Playwright; servidor MCP do TaskFlow | `nivel-70` |
| 80 | 3 features construídas em paralelo (ex.: **usuários/autenticação**, **etiquetas**, **exportação CSV**) com worktrees | `nivel-80` |
| 90 | Busca semântica nas tarefas (RAG) + comando "assistente" que responde sobre o projeto + evals | `nivel-90` |
| 100 | CI com revisão por IA, plugin do time, documentação completa, métricas, apresentação final | `nivel-100` |

## Regras do projeto
- Repositório próprio: `~/Documents/Devel/taskflow` (fora deste repositório de estudo).
- Cada nível termina com `git tag nivel-XX`.
- Use os **boilerplates** (`../boilerplates/`) e adapte-os ao projeto.
- Mantenha um `docs/decisoes.md` com as decisões técnicas e o porquê de cada uma.

## Modelo de dados de referência
```mermaid
erDiagram
    USER ||--o{ PROJECT : possui
    PROJECT ||--o{ TASK : contém
    USER ||--o{ TASK : responsável
    TASK ||--o{ COMMENT : tem
    TASK }o--o{ TAG : marcada
    TASK {
      id int
      title string
      description text
      status enum "todo|doing|done"
      priority enum "low|medium|high"
      due_date date
    }
```
