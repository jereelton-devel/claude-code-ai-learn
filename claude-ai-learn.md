# Guia de estudo do Claude Code

> Referência: Claude Code **2.1.332** (novembro de 2026). Rode `claude --help` e `/help` para ver as opções da sua versão.
> Documentação oficial: https://code.claude.com/docs

## Sumário
1. [Modelos e esforço](#1-modelos-e-esforço)
2. [Comandos essenciais](#2-comandos-essenciais)
3. [CLAUDE.md e memória](#3-claudemd-e-memória)
4. [Agents (subagentes)](#4-agents-subagentes)
5. [Vários agentes ao mesmo tempo](#5-vários-agentes-ao-mesmo-tempo)
6. [Git worktree](#6-git-worktree)
7. [MCP (Model Context Protocol)](#7-mcp-model-context-protocol)
8. [Skills](#8-skills)
9. [Specs: desenvolvimento guiado por especificação](#9-specs-desenvolvimento-guiado-por-especificação)
10. [Hooks e settings](#10-hooks-e-settings)
11. [Overview de RAG](#11-overview-de-rag)
12. [Roteiro de estudo](#12-roteiro-de-estudo)

---

## 1. Modelos e esforço

| Modelo | Quando usar |
|---|---|
| **Opus 5.5** (padrão) | Arquitetura, bugs difíceis, refatorações em vários arquivos |
| **Sonnet 5.5** | Codificação do dia a dia; rápido e mais econômico |
| **Haiku 5.5** | Subagentes de busca, tarefas simples e repetitivas |
| **Fable 5.2** | O mais capaz e o mais caro; no Pro é pago com créditos de uso |

```bash
claude --model sonnet          # inicia a sessão com o Sonnet
claude --effort low            # menos raciocínio = menos tokens
```
Dentro da sessão:
- `/model` troca o modelo e o nível de esforço (`low` → `medium` → `high` → `xhigh` → `max`).
- `/fast` liga o fast mode: mais rápido, com custo maior.

**Regra prática:** comece no Sonnet com esforço médio e suba para Opus ou `high` só quando a qualidade não for suficiente.

---

## 2. Comandos essenciais

| Comando | O que faz | Quando usar |
|---|---|---|
| `/clear` | Apaga o histórico da conversa e começa do zero | **Sempre que mudar de tarefa**; é o que mais economiza |
| `/compact [instruções]` | Resume a conversa e libera contexto | Conversa longa no mesmo assunto. Ex.: `/compact mantenha só as decisões sobre a API` |
| `/context` | Mostra o que está ocupando a janela de contexto | Entender por que algo está "pesado" |
| `/init` | Gera um `CLAUDE.md` analisando o projeto | Primeiro uso em um repositório |
| `/memory` | Edita os arquivos de memória (CLAUDE.md) | Ajustar instruções permanentes |
| `/model` | Troca o modelo e o esforço | Equilibrar custo e qualidade |
| `/agents` | (o assistente foi removido; agora só indica onde ficam os arquivos) | Para criar subagentes, ver a seção 4 |
| `/mcp` | Lista e autentica servidores MCP | Ver a seção 7 |
| `/resume` | Retoma uma conversa anterior | Continuar o trabalho de ontem |
| `/rewind` | Volta a conversa e o código a um ponto anterior | Desfazer um caminho ruim |
| `/permissions` | Define quais ferramentas e comandos são permitidos sem perguntar | Menos interrupções |
| `/hooks` | Configura hooks | Automações (seção 10) |
| `/usage` · `/status` | Mostram o consumo e os limites do plano | Controlar a cota do Pro |
| `/code-review` | Revisa o diff atual em busca de bugs | Antes de commitar |
| `/simplify` · `/security-review` | Limpeza do código e revisão de segurança | Qualidade |
| `/loop` · `/schedule` | Tarefas recorrentes, locais ou na nuvem | Monitorar CI, relatórios |
| `/help` | Lista todos os comandos | – |

Atalhos:
- **Shift+Tab** alterna os modos de permissão, incluindo o **plan mode**, em que o Claude só planeja e não edita nada.
- `@caminho/arquivo` anexa um arquivo ao prompt.
- `! comando` roda um comando de shell e a saída entra na conversa.
- **Esc** interrompe a resposta; **Esc Esc** volta para mensagens anteriores.

CLI (fora da sessão):
```bash
claude                      # sessão interativa
claude -p "explique src/"   # modo não interativo (scripts / CI)
claude -c                   # continua a última conversa
claude --bg "rode os testes e corrija"   # sessão em background
claude agents               # lista as sessões em background
claude attach <id>          # entra numa sessão em background
```

---

## 3. CLAUDE.md e memória

O `CLAUDE.md` é lido **em toda sessão**. É onde ficam as regras do projeto.

| Local | Escopo |
|---|---|
| `~/.claude/CLAUDE.md` | Todas as suas sessões (preferências pessoais) |
| `./CLAUDE.md` | O projeto (vai para o git, vale para o time) |
| `./CLAUDE.local.md` | O projeto, só para você (fica fora do git) |

Exemplo:
```markdown
# Projeto X
- Stack: Node 22 + TypeScript + Postgres
- Testes: `npm test` (rodar antes de concluir qualquer tarefa)
- Estilo: funções pequenas, sem `any`
- Nunca editar arquivos em `migrations/` já aplicadas
```
Mantenha o arquivo **curto**, porque cada linha custa tokens em toda requisição.

---

## 4. Agents (subagentes)

Um **subagente** é um Claude separado, com **contexto próprio**, que recebe uma tarefa e devolve só o resultado. Assim o contexto principal fica limpo, e é possível usar um modelo mais barato.

Agentes que já vêm prontos: `Explore` (busca no código), `Plan` (planejamento), `general-purpose`.

Para criar os seus, **peça ao Claude** (ex.: *"crie um subagente code-reviewer que..."*) ou escreva o arquivo à mão:
- `.claude/agents/<nome>.md`: só este projeto
- `~/.claude/agents/<nome>.md`: todos os projetos

Docs: https://code.claude.com/docs/en/sub-agents

Exemplo:

```markdown
---
name: test-writer
description: Escreve testes unitários para código novo ou alterado. Use após implementar features.
tools: Read, Grep, Glob, Edit, Write, Bash
model: sonnet
---
Você é especialista em testes. Para o código indicado:
1. Leia a implementação e os testes existentes.
2. Escreva testes cobrindo casos normais, limites e erros.
3. Rode a suíte e corrija até passar.
Responda com um resumo curto dos testes criados.
```

Uso: *"Use o agente test-writer nos arquivos de src/auth"*. O Claude também chama o agente sozinho quando a `description` combina com a tarefa.

Dicas:
- Use `model: haiku` em agentes de leitura e busca, que são baratos.
- Restrinja `tools`. Um revisor, por exemplo, só precisa de Read, Grep e Glob.
- `claude --agent test-writer` inicia a sessão já com esse agente.

---

## 5. Vários agentes ao mesmo tempo

Há três formas de paralelizar o trabalho:

### a) Subagentes em paralelo (na mesma sessão)
Peça explicitamente:
```text
Investigue em paralelo, com 3 subagentes Explore:
1. como funciona a autenticação em src/auth
2. onde os pagamentos são processados
3. quais testes cobrem o checkout
Depois consolide um relatório único.
```
O Claude dispara os três ao mesmo tempo, e cada um tem seu próprio contexto.

### b) Sessões em background
```bash
claude --bg "corrija os testes falhando em tests/api"
claude --bg "atualize a documentação do README"
claude agents          # acompanhe
claude logs <id>       # veja a saída
claude attach <id>     # entre para interagir
```

### c) Várias sessões em worktrees separadas (o mais robusto)
Cada agente trabalha numa **cópia isolada** do repositório, então não há conflito de arquivos (veja a seção 6):
```bash
claude -w feature-login --tmux    # terminal 1
claude -w fix-bug-123  --tmux     # terminal 2
```

### Padrão "orquestrador + especialistas"
1. **Planeje** no plan mode e divida o problema em partes independentes.
2. **Distribua** cada parte para um agente ou worktree.
3. **Revise** com `/code-review` em cada branch.
4. **Integre** com merge das branches.

> ⚠️ **Custo:** cada agente consome tokens de forma independente. Três agentes em paralelo gastam ~3x a cota. No Pro, use com moderação e prefira Haiku ou Sonnet nos subagentes.

---

## 6. Git worktree

Uma **worktree** é um diretório extra ligado ao mesmo repositório, com uma branch diferente. Permite trabalhar em várias branches **ao mesmo tempo**, sem `stash` e sem trocar de branch.

### Com git puro
```bash
git worktree add ../projeto-login -b feature/login   # cria pasta + branch
git worktree list                                    # lista
cd ../projeto-login && claude                        # agente isolado
git worktree remove ../projeto-login                 # remove ao terminar
git branch -d feature/login                          # (após merge)
```

### Com o Claude Code
```bash
claude -w                 # cria uma worktree automática para a sessão
claude -w minha-feature   # com nome
claude -w minha-feature --tmux   # e abre em uma sessão tmux
```
Dentro de uma sessão também dá para pedir: *"trabalhe nisso numa worktree"*. Subagentes podem rodar com `isolation: worktree`, e cada um recebe a própria cópia, que é limpa automaticamente se não houver mudanças.

**Pré-requisito:** o diretório precisa ser um repositório git com pelo menos um commit.

---

## 7. MCP (Model Context Protocol)

O **MCP** é um protocolo aberto que conecta o Claude a **ferramentas e dados externos**: GitHub, bancos de dados, Jira, Slack, navegador, documentação e outros. Um "servidor MCP" expõe ferramentas que o Claude passa a poder chamar.

```bash
# servidor remoto (HTTP)
claude mcp add --transport http github https://api.githubcopilot.com/mcp/

# servidor local (stdio) – roda um processo
claude mcp add postgres -- npx -y @modelcontextprotocol/server-postgres postgresql://localhost/db

claude mcp list            # listar
claude mcp remove postgres # remover
```
Dentro da sessão, `/mcp` mostra o status e faz a autenticação OAuth.

**Escopos** (`--scope`):
| Escopo | Onde fica | Para quem |
|---|---|---|
| `local` (padrão) | Configuração do usuário, só neste projeto | Você |
| `project` | `.mcp.json` na raiz (vai para o git) | O time |
| `user` | Configuração global | Você, em todos os projetos |

Exemplo de `.mcp.json`:
```json
{
  "mcpServers": {
    "postgres": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres", "postgresql://localhost/db"]
    }
  }
}
```
> Cada servidor MCP adiciona definições de ferramentas ao contexto. **Ative só os que você usa**, para economizar tokens.

---

## 8. Skills

Uma **skill** é um pacote de instruções (e opcionalmente scripts) que o Claude carrega **só quando é relevante**. Diferente do CLAUDE.md, que é sempre lido, a skill fica fora do contexto até ser necessária, o que economiza tokens.

Estrutura:
```
.claude/skills/
└── gerar-changelog/
    ├── SKILL.md
    └── scripts/coletar_commits.sh
```

`SKILL.md`:
```markdown
---
name: gerar-changelog
description: Gera CHANGELOG.md a partir dos commits desde a última tag. Use quando o usuário pedir changelog ou release notes.
---
1. Rode `scripts/coletar_commits.sh` para listar commits desde a última tag.
2. Agrupe em: Features, Correções, Outros.
3. Atualize o CHANGELOG.md no formato Keep a Changelog.
```

Uso: `/gerar-changelog`, ou peça "gere o changelog" e o Claude aciona a skill pela `description`.
- Ficam em `~/.claude/skills/` (pessoais) ou `.claude/skills/` (do projeto).
- Skills, agents, hooks e MCPs podem ser empacotados em **plugins** (`claude plugin`).

---

## 9. Specs: desenvolvimento guiado por especificação

Em vez de pedir "faça X", você escreve **o que** deve ser feito antes, e só depois o Claude implementa. O resultado tem menos retrabalho e menos tokens desperdiçados.

Fluxo recomendado:
1. **Explorar:** *"Leia o módulo de pedidos e me explique como funciona"* (sem editar).
2. **Especificar:** no **plan mode** (Shift+Tab), peça: *"Escreva uma spec em `docs/specs/cancelamento.md` com requisitos, critérios de aceite, arquivos afetados e plano de testes"*.
3. **Revisar a spec:** você ajusta o documento. É a etapa mais barata para corrigir rumo.
4. **Implementar:** *"Implemente `docs/specs/cancelamento.md`, passo a passo, rodando os testes"*.
5. **Verificar:** `/code-review`, testes e commit.

Modelo de spec:
```markdown
# Spec: Cancelamento de pedidos
## Objetivo
## Requisitos funcionais
- [ ] RF1 ...
## Fora de escopo
## Critérios de aceite
## Arquivos afetados
## Plano de testes
```

---

## 10. Hooks e settings

**Hooks** são comandos de shell que o **próprio Claude Code** executa automaticamente em eventos como antes ou depois de usar uma ferramenta, ou ao terminar. O modelo não precisa "lembrar" de rodá-los.

`.claude/settings.json`:
```json
{
  "permissions": {
    "allow": ["Bash(npm test:*)", "Bash(git status)"],
    "deny": ["Read(.env)"]
  },
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [{ "type": "command", "command": "jq -r '.tool_input.file_path' | xargs npx prettier --write" }]
      }
    ]
  }
}
```
Configure pelo `/hooks` ou `/permissions`, ou edite o arquivo diretamente.
Arquivos: `~/.claude/settings.json` (global), `.claude/settings.json` (projeto), `.claude/settings.local.json` (pessoal, fora do git).

---

## 11. Overview de RAG

**RAG (Retrieval-Augmented Generation)** quer dizer "geração aumentada por recuperação". Antes de responder, o sistema **busca trechos relevantes** numa base de conhecimento (documentos, wiki, código, PDFs) e os coloca no prompt. Assim o modelo responde com base nos **seus dados**, atualizados e citáveis, sem precisar de re-treinamento.

### Pipeline
```mermaid
flowchart LR
    subgraph Indexação [Indexação - offline]
        A[Documentos] --> B[Chunking<br/>pedaços de 300-1000 tokens]
        B --> C[Embeddings<br/>vetores numéricos]
        C --> D[(Vector DB)]
    end
    subgraph Consulta [Consulta - online]
        Q[Pergunta] --> E[Embedding da pergunta]
        E --> F[Busca por similaridade<br/>+ busca por palavra-chave]
        D --> F
        F --> G[Re-ranking<br/>top-k trechos]
        G --> H[Prompt = pergunta + trechos]
        H --> I[Claude responde<br/>com citações]
    end
```

### Componentes
| Etapa | O que é | Exemplos |
|---|---|---|
| Chunking | Divide os documentos em pedaços, com sobreposição | Por parágrafo, seção ou função |
| Embeddings | Transforma texto em vetores, de forma que significados parecidos ficam com vetores próximos | Voyage AI, modelos open-source (sentence-transformers) |
| Vector DB | Guarda os vetores e faz a busca por similaridade | pgvector (Postgres), Chroma, Qdrant, FAISS |
| Busca híbrida | Combina vetor e palavra-chave (BM25) | Melhora termos exatos, como nomes e códigos |
| Re-ranking | Reordena os resultados por relevância | Modelo de rerank |
| Geração | O LLM responde usando só os trechos | Claude com `citations` ativado |

### RAG × contexto longo × busca agêntica
| Abordagem | Como funciona | Quando usar |
|---|---|---|
| **Contexto longo** | Coloca os documentos inteiros no prompt (até 1M de tokens) com prompt caching | Base pequena ou média e estável; é a opção mais simples |
| **RAG clássico** | Busca os trechos por embeddings e envia só o relevante | Base grande (milhares de documentos), muitas consultas, custo por pergunta baixo |
| **Busca agêntica** | O agente usa ferramentas (grep, leitura de arquivos, buscas) iterativamente | **É o que o Claude Code faz no seu código**; não precisa de índice e está sempre atualizado |

O Claude Code **não usa RAG vetorial** no seu repositório: ele navega pelo código com Grep, Glob e Read. Para dar a ele acesso a uma base externa (documentação interna, tickets), conecte um **servidor MCP** que faça a busca.

### Exemplo mínimo (conceitual, em Python)
```python
# 1. indexar
chunks = dividir(documentos, tamanho=800, sobreposicao=100)
vetores = gerar_embeddings(chunks)
banco.inserir(chunks, vetores)

# 2. consultar
trechos = banco.buscar(gerar_embeddings([pergunta])[0], k=5)
prompt = f"Responda só com base nos trechos:\n{trechos}\n\nPergunta: {pergunta}"
resposta = claude.messages.create(model="claude-sonnet-5-5", ...)
```

### Boas práticas
- Avalie a qualidade com um conjunto de perguntas e respostas esperadas (eval).
- Guarde metadados (fonte, data) para citar e filtrar.
- Peça "se não estiver nos trechos, diga que não sabe" para reduzir alucinação.
- Comece simples: contexto longo com cache. Só passe para RAG quando a base não couber mais ou o custo crescer.

---

## 12. Roteiro de estudo

| Semana | Foco | Prática |
|---|---|---|
| 1 | Básico | `/init`, CLAUDE.md, `/clear`, `/compact`, `/context`, `@arquivos`, `/model` |
| 2 | Fluxo de trabalho | Plan mode, specs, `/rewind`, `/code-review`, commits com o Claude |
| 3 | Extensão | Criar um subagente, uma skill e configurar um MCP (ex.: GitHub ou Postgres) |
| 4 | Paralelismo | Subagentes paralelos, `claude --bg`, worktrees (`claude -w`), hooks |
| 5 | IA aplicada | Montar um RAG simples com pgvector + Claude API; comparar com contexto longo |

Veja também: [claude-ai-cost.md](./claude-ai-cost.md) para custos e dicas de economia.

---

## Boilerplates e exemplos
- [boilerplates/](./boilerplates/README.md): modelos prontos de CLAUDE.md, AGENTS.md, agents, skills, specs, settings, prompts, script de worktree e design de RAG.
- [mcp-servers-examples.md](./mcp-servers-examples.md): catálogo de servidores MCP para desenvolvimento.
