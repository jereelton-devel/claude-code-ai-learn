# Nível 0: Fundamentos

**Duração:** 3–4 dias · **Pré-requisito:** nenhum · **Material:** [`../claude-ai-cost.md`](../claude-ai-cost.md), [`../claude-ai-learn.md §1`](../claude-ai-learn.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
Ao final, você saberá:
- [ ] O que é um LLM, um agente de código e o que o Claude Code faz de diferente de um chat
- [ ] Instalar, autenticar, atualizar e diagnosticar o Claude Code
- [ ] O que são tokens, contexto, cache e como isso vira custo e limite de uso
- [ ] Ler o próprio consumo e escolher o modelo certo

## Teoria essencial
1. **LLM:** prevê o próximo token. Não "sabe": gera texto provável a partir do contexto. Por isso **o contexto que você dá define a qualidade**.
2. **Agente:** é um LLM em loop com **ferramentas** (ler arquivo, editar, rodar comando). O Claude Code é um agente: ele decide qual ferramenta usar, observa o resultado e continua.
3. **Janela de contexto:** tudo que o modelo "vê" num momento (1M de tokens nos modelos atuais). Cada passo do agente reenvia o contexto.
4. **Custo:** entrada + saída. No Pro você não paga por token, mas tem **limites a cada 5h e por semana**. Opus gasta mais cota que Sonnet.
5. **Permissões:** o Claude pede autorização antes de editar arquivos e rodar comandos. Você está sempre no controle.

## Exercícios
### E0.1: Instalação e diagnóstico
```bash
claude --version
claude doctor
claude update
```

#### ✍️ Resposta

- **Versão instalada:** 2.1.333 (Claude Code), instalação nativa, linux-x64
- **O `claude doctor` apontou algum problema?** Não ("No installation issues found"). API e login responderam HTTP 200.
- **O `claude update` atualizou?** Já estava na última versão (auto-update ativo, última tentativa: sucesso em 2026-12-01).

<details><summary>Saída do <code>claude doctor</code></summary>

```text
Claude Code doctor

Running: native (2.1.333)
Commit: 33658db2733e
Platform: linux-x64
Path: /home/user/.local/share/claude/versions/2.1.333
Config install method: native
Search: OK (bundled)
Auto-updates: enabled
Auto-update channel: latest
Last update attempt: success → 2.1.333 (2026-12-01)
Managed settings (remote): not fetched — requires an Enterprise or Team subscription
Organization policy: not applicable to individual subscription plans

API connectivity
- API (api.anthropic.com): answered HTTP 200 in 168 ms
- Sign-in (platform.claude.com): answered HTTP 200 in 205 ms
- ANTHROPIC_BASE_URL: not set · NODE_EXTRA_CA_CERTS: not set · CLAUDE_CODE_CLIENT_CERT: not set

Remote Control
Control this session from claude.ai/code or the Claude mobile app

✔ No installation issues found.
```
</details>

### E0.2: Primeira sessão
1. Crie `~/Documents/Devel/taskflow`, rode `git init` e depois `claude`.
2. Peça: *"Explique o que você consegue fazer neste diretório e quais ferramentas você tem."*
3. Rode `/help` e leia a lista de comandos.
4. Rode `/status` e `/usage`, e anote o que cada um mostra.

#### ✍️ Resposta

- **O que o Claude disse que consegue fazer (resumo em 2–3 linhas):** ⚠️ pendente
- **3 comandos do `/help` que achei mais úteis e para que servem:** ⚠️ pendente
- **O que o `/status` mostra (com suas palavras):** ⚠️ pendente. Dica: versão, sessão, diretório, conta e plano, modelo em uso, MCPs conectados.
- **O que o `/usage` mostra (com suas palavras):** ⚠️ pendente. Dica: % usado na sessão de 5h e na semana, quando cada um reinicia, o que mais consome.

<details><summary>Saída do <code>/status</code></summary>

```text
Version:           2.1.333
Session name:      /rename to add a name
Session ID:        31e47334-7412-4662-8e60-f34961750407
Session kind:      interactive
Peer address:      uds:/run/user/1000/cc-socks/21203.sock
cwd:               /home/user/Documents/Devel/taskflow
Login method:      Claude Pro account
Organization:      userdevel@gmail.com's Organization
Email:             userdevel@gmail.com
Cloud sessions:    Not set up · /web-setup to connect GitHub

Model:             Default (Opus 5.5 · Best for everyday, complex tasks)
MCP servers:       2 connected · /mcp
Setting sources:   User settings
Auto mode server:  Enabled
```
</details>

<details><summary>Saída do <code>/usage</code></summary>

```text
Current session
                                                   0% used
Resets 2:30pm (America/Sao_Paulo)

Current week (all models)
                                                   0% used
Resets Dec 7, 2am (America/Sao_Paulo)

What's contributing to your usage?
Approximate · sessions on this computer only

Last 24h · shares overlap

13%  Turn off skills you don't use · 10k tokens per request

Skills, subagents, plugins, and MCP servers
No attribution data yet
Attribution builds up as you use Claude

Usage credits
Usage credits are off · /usage-credits to turn them on

Session
Estimated cost:         $0.0000
Total duration (API):   0s
Total duration (wall):  34s
Total code changes:     0 lines added, 0 lines removed
Usage:                  0 input, 0 output, 0 cache read, 0 cache write
```
</details>

### E0.3: Tokens na prática
1. Rode `/context` no início da sessão. Quanto o sistema já ocupa antes de você falar algo?
2. Peça para o Claude ler 3 arquivos grandes quaisquer e rode `/context` de novo.
3. Rode `/clear` e `/context` mais uma vez. Explique a diferença na resposta.

#### ✍️ Resposta

| Momento | Total | Messages | Observação |
|---|---|---|---|
| Início da sessão | 36.9k (4%) | 1.7k | Antes de qualquer pergunta |
| Depois de ler 3 arquivos | 53.5k (5%) | 18.1k | |
| Depois do `/clear` | 37.1k (4%) | 1.8k | |

- **O que ocupa o contexto antes de eu digitar algo:** ⚠️ complete. Some as categorias: system prompt, tools, MCP, skills.
- **Qual categoria cresceu ao ler os arquivos e por quê:** ⚠️ complete
- **O que o `/clear` apaga e o que ele mantém:** ⚠️ complete
- **Minha explicação da diferença:** O contexto começou com o custo inicial. Ler os arquivos fez o uso de tokens aumentar. Depois de `/clear` e `/context`, o contexto voltou ao estado inicial. ⚠️ Aprofunde: por que o estado inicial não é zero? Como isso se relaciona com o cache e com a cota?

<details><summary>Saídas do <code>/context</code></summary>

```text
/context (1ª vez)
Opus 5.5 · claude-opus-5-5 · 36.9k/1m tokens (4%)
  System prompt: 3.2k (0.3%)
  System tools: 24k (2%)
  MCP tools: 673 (0.1%)
  MCP server instructions: 749 (0.1%)
  Skills: 6.6k (0.7%)
  Messages: 1.7k (0.2%)
  Free space: 930.1k (93%)
  Autocompact buffer: 33k (3%)
9 MCP tools (loaded on-demand) · 34 skills

/context (2ª vez, depois de ler 3 arquivos)
Opus 5.5 · claude-opus-5-5 · 53.5k/1m tokens (5%)
  System prompt: 3.2k (0.3%)
  System tools: 24.8k (2%)
  MCP server instructions: 749 (0.1%)
  Skills: 6.6k (0.7%)
  Messages: 18.1k (2%)
  Free space: 913.5k (91%)
  Autocompact buffer: 33k (3%)
Suggestions
  ℹ Read results using 206.6k tokens (21%) → save ~62k
    Use offset and limit parameters to read only the sections you need.

/clear → /context (3ª vez)
Opus 5.5 · claude-opus-5-5 · 37.1k/1m tokens (4%)
  System prompt: 3.2k (0.3%)
  System tools: 24.1k (2%)
  MCP tools: 673 (0.1%)
  MCP server instructions: 749 (0.1%)
  Skills: 6.6k (0.7%)
  Messages: 1.8k (0.2%)
  Free space: 929.9k (93%)
  Autocompact buffer: 33k (3%)
```
</details>

### E0.4: Modelos
1. Com `/model`, escolha **Haiku** e peça: *"Escreva uma função que valida e-mail com testes."*
2. Repita com **Sonnet** e **Opus**, numa sessão limpa de cada vez.
3. Compare a qualidade, o tempo e o consumo na tabela da resposta.

#### ✍️ Resposta

Código gerado: `taskflow/old/{haiku,sonnet,opus}/`. Meça o consumo com `/usage` ou `/context` ao final de cada sessão.

| Modelo | Qualidade (1–5) | Tempo | Consumo | Observações |
|---|---|---|---|---|
| Haiku | ⚠️ | ⚠️ | ⚠️ | Perfil iniciante |
| Sonnet | ⚠️ | ⚠️ | ⚠️ | Perfil avançado |
| Opus | ⚠️ | ⚠️ | ⚠️ | Perfil avançado, um pouco melhor que o Sonnet |

- **Conclusão:** O Haiku gerou um código de perfil iniciante. Sonnet e Opus geraram código de perfil mais avançado, com o Opus um pouco melhor. Não percebi muita diferença no tempo; a diferença ficou na qualidade da entrega.
- **Que modelo eu usaria para tarefas simples e para complexas, e por quê:** ⚠️ pendente

### E0.5: Hello TaskFlow
Peça ao Claude: *"Crie a estrutura mínima de um projeto `<sua stack>` chamado taskflow com um endpoint /health e um teste."* Depois:
- Leia **todo** o código gerado e entenda cada linha.
- Rode o teste.
- Faça o commit e `git tag nivel-00`.

#### ✍️ Resposta

- **Stack:** Python 3.12 + FastAPI, com pytest e httpx
- **Prompt usado:** *"Crie a estrutura mínima de um projeto Python chamado taskflow com um endpoint /health e um teste. (use a pasta atual)"*
- **O que cada arquivo faz (com suas palavras):** ⚠️ pendente. Cubra `pyproject.toml`, `src/taskflow/main.py` e `tests/test_health.py`.
- **Resultado do teste:** `.venv/bin/pytest -q` → `1 passed` ⚠️ cole aqui a sua execução
- **Teste manual:** `GET /health` → `200 OK` (uvicorn)
- **Commit e tag:** `36c9275 fundamentos` · tag `nivel-00`
- **Problemas e erros (meus e da IA):** O Python do sistema estava sem `pip` e `venv`, então o Claude não conseguiu rodar o teste e deixou a instalação para mim (`sudo apt install python3.12-venv`). O commit incluiu `.idea/` e `old/`, que não deveriam ser versionados.

<details><summary>Resposta do Claude e execução</summary>

```text
Criei a estrutura mínima do projeto, mas ainda não rodei o teste: o Python do sistema está sem pip e sem venv,
então não deu para instalar as dependências.

taskflow/
├── .gitignore
├── pyproject.toml          # FastAPI + uvicorn; extras de dev: pytest + httpx
├── src/taskflow/
│   ├── __init__.py
│   └── main.py             # app FastAPI com GET /health → {"status": "ok"}
└── tests/
    └── test_health.py      # usa TestClient e confere status 200 e o JSON

Para rodar:
sudo apt install python3.12-venv
python3 -m venv .venv
.venv/bin/pip install -e ".[dev]"
.venv/bin/pytest -q                          # roda o teste
.venv/bin/uvicorn taskflow.main:app --reload # sobe o servidor; acesse /health

$ .venv/bin/uvicorn taskflow.main:app --reload
INFO:     Uvicorn running on http://127.0.0.1:8000 (Press CTRL+C to quit)
INFO:     127.0.0.1:44286 - "GET / HTTP/1.1" 404 Not Found
INFO:     127.0.0.1:55388 - "GET /health HTTP/1.1" 200 OK

$ git commit -m "fundamentos"
[master (root-commit) 36c9275] fundamentos
 16 files changed, 348 insertions(+)
 (.gitignore, .idea/*, old/{haiku,opus,sonnet}/*, pyproject.toml, src/taskflow/*, tests/test_health.py)
$ git tag nivel-00
```
</details>

## Entregável
Repositório `taskflow` com `/health`, um teste passando e a tag `nivel-00`.

## Critérios de aprovação
- [ ] Explicar com as próprias palavras: token, contexto, agente, cache, limite de 5h (no Fechamento abaixo)
- [ ] Escolher o modelo para tarefas simples e para complexas, justificando a escolha (E0.4)
- [x] Consultar o próprio consumo (E0.2 e E0.3)
- [x] Projeto inicial commitado e funcionando (E0.5)

## Erros comuns
- Aceitar código sem ler → **sempre leia**.
- Usar Opus para tudo → a cota acaba rápido.
- Uma única conversa gigante para o dia todo → use `/clear`.

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Por que uma conversa longa gasta mais cota do que várias curtas?

- **Resposta:** 

**Explique com suas palavras:**

- **Token:** 
- **Contexto:** 
- **Agente:** 
- **Cache:** 
- **Limite de 5h (e semanal):** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C1):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? sim (`nivel-00`) · painel do [`progresso.md`](progresso.md) atualizado? ____
