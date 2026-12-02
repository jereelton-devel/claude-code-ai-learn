# Nível 0: Fundamentos

**Duração:** 3–4 dias · **Pré-requisito:** nenhum · **Material:** [`../claude-ai-cost.md`](../claude-ai-cost.md), [`../claude-ai-learn.md §1`](../claude-ai-learn.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
Ao final, você saberá:
- [x] O que é um LLM, um agente de código e o que o Claude Code faz de diferente de um chat
- [x] Instalar, autenticar, atualizar e diagnosticar o Claude Code
- [x] O que são tokens, contexto, cache e como isso vira custo e limite de uso
- [x] Ler o próprio consumo e escolher o modelo certo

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

- **Versão instalada:** 
```text
2.1.334 (Claude Code)
```

- **O `claude doctor` apontou algum problema?**  Nao

```text
Claude Code doctor

Running: native (2.1.334)
Commit: 7b0da60fc41d
Platform: linux-x64
Path: /home/user/.local/share/claude/versions/2.1.334
Config install method: native
Search: OK (bundled)
Auto-updates: enabled
Auto-update channel: latest
Last update attempt: success → 2.1.334 (2026-12-01)
Managed settings (remote): not fetched — requires an Enterprise or Team subscription
Organization policy: not applicable to individual subscription plans

API connectivity
- API (api.anthropic.com): answered HTTP 200 in 204 ms
- Sign-in (platform.claude.com): answered HTTP 200 in 203 ms
- ANTHROPIC_BASE_URL: not set · NODE_EXTRA_CA_CERTS: not set · CLAUDE_CODE_CLIENT_CERT: not set

Remote Control
Control this session from claude.ai/code or the Claude mobile app

✔ No installation issues found.

For a full setup checkup that can also fix issues, run /doctor in a Claude Code session on this machine.

```

- **O `claude update` atualizou?** 

```text
Nao (ja esta atualizado)
```

```text
Current version: 2.1.334
Checking for updates to latest version…
✔ Claude Code is up to date (2.1.334)
```

### E0.2: Primeira sessão
1. Crie `~/Documents/Devel/taskflow`, rode `git init` e depois `claude`.
2. Peça: *"Explique o que você consegue fazer neste diretório e quais ferramentas você tem."*
3. Rode `/help` e leia a lista de comandos.
4. Rode `/status` e `/usage`, e anote o que cada um mostra.

#### ✍️ Resposta

- **O que o Claude disse que consegue fazer (resumo em 2–3 linhas):** 

```text
Como eu ja tenho o diretorio criado, o Claude deu uma resposta mais focada no repositorio atual, veja a resposta abaixo:
```

```text
No diretório taskflow eu consigo:

- Ler e editar código: criar, alterar e apagar arquivos e procurar por nome ou conteúdo.
- Rodar comandos no shell (Bash): testes, scripts, servidores e git (status, diff, commits e branches quando você pedir). Ações difíceis de desfazer, como apagar arquivos, dar push ou publicar algo, eu confirmo com você antes.
- Rodar e testar o app: subir o servidor e chamar /health, por exemplo. Isso depende das dependências estarem instaladas.
- Revisar código: procurar bugs no diff atual com /code-review, fazer limpeza com /simplify e revisão de segurança com /security-review.
- Trabalhar com o GitHub: abrir PRs e acompanhar CI pelo CLI gh, se ele estiver configurado.
- Lembrar coisas entre sessões: guardo preferências e decisões do projeto em arquivos de memória.

Limitação agora: não tenho sudo, e o Python do sistema está sem pip e sem venv. Por isso não consegui instalar o FastAPI nem rodar o teste. Isso se resolve com sudo apt install python3.12-venv, rodado por você (pode digitar ! <comando> aqui no prompt), ou instalando o uv.

Ferramentas

┌────────────────────────────┬──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│         Ferramenta         │                                                                    Para que serve                                                                    │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Bash                       │ Comandos de shell. É a principal que uso aqui.                                                                                                       │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Read / Edit / Write        │ Ler e editar arquivos de forma precisa. Também leio imagens, PDFs e notebooks.                                                                       │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Agent                      │ Subagentes para buscas grandes no código, planejamento ou ler páginas da web. Só uso se você pedir, exceto para ler páginas.                         │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ WebSearch / web-fetch      │ Pesquisar na web e ler documentação pública.                                                                                                         │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Artifact                   │ Publicar páginas HTML privadas no claude.ai, como relatórios, diagramas ou dashboards, para você ver ou compartilhar.                                │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Claude Docs                │ Criar e editar documentos compartilháveis, como specs e planos, quando você pedir um documento.                                                      │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Skills                     │ Fluxos prontos: /code-review, /simplify, /security-review, /init (gera o CLAUDE.md), /run, /loop, /schedule (tarefas agendadas na nuvem), /ship e    │
│                            │ /steward (cuidam de PRs; só você pode iniciar esses dois), além de geração de .docx, .xlsx, .pptx e .pdf.                                            │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ AskUserQuestion            │ Perguntar quando uma decisão realmente depende de você.                                                                                              │
├────────────────────────────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ Agendamento                │ Repetir uma tarefa ou verificar algo periodicamente.                                                                                                 │
│ (ScheduleWakeup, cron)     │                                                                                                                                                      │
└────────────────────────────┴──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

Um próximo passo útil seria rodar /init para criar um CLAUDE.md com as convenções do projeto. Também posso continuar o taskflow assim que o ambiente Python estiver pronto.
```

```text
Resumindo ele diz que consegue criar codigos, editar, rodar comandos no shell, revisar código, trabalhar com GitHub, 
lembrar coisas entre sessões e usar várias ferramentas como Bash, Read/Edit/Write, Agent, WebSearch, Artifact, 
Claude Docs, Skills e Agendamento.
```

- **3 comandos do `/help` que achei mais úteis e para que servem:** 

```text
Ao executar o comando /help, ele me mostrou uma lista de comandos que posso usar no Claude Code.
- /code-review: para revisar o código e procurar bugs no diff atual.
- /simplify: para simplificar o código e torná-lo mais legível.
- /security-review: para revisar o código e procurar vulnerabilidades de segurança.
```

- **O que o `/status` mostra (com suas palavras):** 

```text
O resultado do comando status esta mostrado abaixo
```

```text
Settings  Status   Config   Usage   Stats

  Version:           2.1.333
  Session name:      Projeto taskflow com endpoint /health
  Session ID:        80e644c1-aa05-4e62-83bb-e6c78063f3bf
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

```text
O comando /status mostra informações sobre a sessão atual, incluindo a versão do Claude Code, o nome e ID da sessão, 
o diretório de trabalho atual, o método de login, a organização e email associados, o modelo de IA em uso (Opus 5.5), 
servidores MCP conectados e se o servidor de modo automático está habilitado.

Tambem oferece um menu de opções para acessar configurações, status, configuração, uso e estatísticas.
```

- **O que o `/usage` mostra (com suas palavras):** 

```text
O resultado do comando usage esta mostrado abaixo
```

```text
 Settings  Status   Config   Usage   Stats

  Current session
                                                     0% used
  Resets 1:29am (America/Sao_Paulo)

  Current week (all models)
  █▌                                                 3% used
  Resets Dec 7, 1:59am (America/Sao_Paulo)

  What's contributing to your usage?
  Approximate · sessions on this computer only

  Last 24h · shares overlap

  10%  Check which model "Explore" subagents use

  Skills                  % of usage
  /simplify                       1%

  Subagents               % of usage
  Explore                        10%

  Usage credits
  Usage credits are off · /usage-credits to turn them on

  Session
  Estimated cost:         $0.3782
  Total duration (API):   36s
  Total duration (wall):  8h 29m 12s
  Total code changes:     0 lines added, 0 lines removed
  Usage by model:
  claude-opus-5-5:        618 input, 3.1k output, 341.3k cache read, 30.6k cache write ($0.3779)
  claude-haiku-5-5:       1.2k input, 352 output, 0 cache read, 0 cache write ($0.0003)
  Prompt cache (main):    7 requests · 90% of input tokens from cache · 1 miss (last 10m 42s ago — likely cause: idle past the 1h TTL, 16.4k tokens re-cached) · warm (1h TTL, last activity 10m 42s ago)
```

```text
O resultado do comando usage mostra informações sobre o uso da sessão atual e da semana, incluindo a porcentagem de 
cota usada, o tempo estimado de uso, a duração total da sessão, o número de linhas de código alteradas, o uso por 
modelo e informações sobre o cache de prompt. Ele também mostra quais habilidades e subagentes estão contribuindo 
para o uso, bem como a quantidade de créditos de uso disponíveis.
```

### E0.3: Tokens na prática
1. Rode `/context` no início da sessão. Quanto o sistema já ocupa antes de você falar algo?
2. Peça para o Claude ler 3 arquivos grandes quaisquer e rode `/context` de novo.
3. Rode `/clear` e `/context` mais uma vez. Explique a diferença na resposta.

#### ✍️ Resposta

```text
O resultado comando context na primeira vez o seguinte:
```

```text
Context usage
⛀ ⛁ ⛁ ⛁ ⛁ ⛁ ⛀ ⛁ ⛁ ⛀ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   Opus 5.5
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   claude-opus-5-5
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   43.2k/1m tokens (4%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   Estimated tokens by category
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ System prompt: 3.2k (0.3%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ System tools: 24.8k (2%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ MCP server instructions: 749 (0.1%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ Skills: 6.6k (0.7%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛝ ⛝ ⛝ ⛝ ⛝ ⛝ ⛝   ⛁ Messages: 7.8k (0.8%)
⛶ Free space: 923.8k (92%)
⛝ Autocompact buffer: 33k (3%)

Auto-compact window:  1m tokens

9 MCP tools (loaded on-demand) · 34 skills
/context all to expand
```

```text
O resultado comando context na segunda vez o seguinte:
```

```text
Context usage
⛀ ⛁ ⛁ ⛁ ⛁ ⛁ ⛀ ⛁ ⛁ ⛁ ⛁ ⛀ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   Opus 5.5
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   claude-opus-5-5
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   52.9k/1m tokens (5%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   Estimated tokens by category
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ System prompt: 3.2k (0.3%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ System tools: 24.8k (2%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ MCP server instructions: 749 (0.1%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ Skills: 6.6k (0.7%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛝ ⛝ ⛝ ⛝ ⛝ ⛝ ⛝   ⛁ Messages: 17.6k (2%)
                                          ⛶ Free space: 914.1k (91%)
                                          ⛝ Autocompact buffer: 33k (3%)

Auto-compact window:  1m tokens

9 MCP tools (loaded on-demand) · 34 skills
/context all to expand
```

```text
O resultado comando context apos executar o comando /clear o seguinte:
```

```text
Context usage
⛀ ⛁ ⛁ ⛁ ⛁ ⛁ ⛀ ⛀ ⛁ ⛀ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   Opus 5.5
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   claude-opus-5-5
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   37k/1m tokens (4%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   Estimated tokens by category
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ System prompt: 3.2k (0.3%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ System tools: 24k (2%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ MCP tools: 673 (0.1%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶   ⛁ MCP server instructions: 749 (0.1%)
⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛶ ⛝ ⛝ ⛝ ⛝ ⛝ ⛝ ⛝   ⛁ Skills: 6.6k (0.7%)
                                          ⛁ Messages: 1.8k (0.2%)
                                          ⛶ Free space: 930k (93%)
                                          ⛝ Autocompact buffer: 33k (3%)

Auto-compact window:  1m tokens

9 MCP tools (loaded on-demand) · 34 skills
/context all to expand
```

Segue abaixo a tabela preenchida com os números de tokens antes e depois de ler os arquivos e depois do `/clear`:

| Momento | Total | Messages | Observação |
|---|---|---|---|
| Início da sessão | 43.2k | 7.8k | Esse é o contexto inicial |
| Depois de ler 3 arquivos | 52.9k | 17.6k | As mensagens foram adicionadas |
| Depois do `/clear` | 37k | 1.8k | As mensagens foram removidas |

- **O que ocupa o contexto antes de eu digitar algo:**

```text
O contexto inicial é ocupado pelo sistema, ferramentas e instruções do servidor MCP, totalizando 43.2k 
tokens (4% da janela de contexto de 1M tokens). Isso inclui o prompt do sistema, ferramentas do sistema, 
instruções do servidor MCP, habilidades e mensagens.
```

- **Qual categoria cresceu ao ler os arquivos e por quê:** 

```text
A categoria que cresceu ao ler os arquivos foi a de "Messages", que aumentou de 7.8k tokens (0.8%) para 17.6k tokens (2%).
Isso aconteceu porque ao ler os arquivos, o Claude Code armazenou o conteúdo dos arquivos como mensagens no contexto, 
aumentando o número total de tokens utilizados.
```

- **O que o `/clear` apaga e o que ele mantém:** 

```text
O comando /clear apaga as mensagens do contexto, reduzindo o número total de tokens utilizados, mas mantém o prompt 
do sistema, ferramentas do sistema, instruções do servidor MCP e habilidades, e é útil usar esse comando quando o 
contexto estiver muito cheio ou quando quiser começar uma nova conversa sem perder as configurações e 
ferramentas do sistema.
```

- **Minha explicação da diferença:** 

```text
O comando /clear limpa as mensagens do contexto, reduzindo o número total de tokens utilizados, mas mantém o prompt do 
sistema, ferramentas do sistema, instruções do servidor MCP e habilidades. Isso é útil para começar uma nova conversa 
sem perder as configurações e ferramentas do sistema, especialmente quando o contexto estiver muito cheio. 
A diferença é que, ao ler os arquivos, o número de tokens aumentou devido ao armazenamento do conteúdo dos 
arquivos como mensagens no contexto, enquanto o comando /clear remove essas mensagens, liberando espaço no contexto.
```

### E0.4: Modelos
1. Com `/model`, escolha **Haiku** e peça: *"Escreva uma função que valida e-mail com testes."*
2. Repita com **Sonnet** e **Opus**, numa sessão limpa de cada vez.
3. Compare a qualidade, o tempo e o consumo na tabela da resposta.

#### ✍️ Resposta

```text
┌────────────┬─────────────────────┬──────────────────┬──────────────────┬───────┬─────────┐
│   Modelo   │ Entrada (sem cache) │ Escrita em cache │ Leitura de cache │ Saída │  Total  │
├────────────┼─────────────────────┼──────────────────┼──────────────────┼───────┼─────────┤
│ Haiku 5.5  │                  20 │           42.431 │          353.987 │ 5.779 │ 402.217 │
├────────────┼─────────────────────┼──────────────────┼──────────────────┼───────┼─────────┤
│ Sonnet 5.5 │                   8 │           16.598 │          127.893 │ 1.865 │ 146.364 │
├────────────┼─────────────────────┼──────────────────┼──────────────────┼───────┼─────────┤
│ Opus 5.5   │                  10 │           17.365 │          166.868 │ 3.572 │ 187.815 │
└────────────┴─────────────────────┴──────────────────┴──────────────────┴───────┴─────────┘
```

> NOTA: Haiku esta com uma janela de contexto maior porque houve contaminacao de contexto, por isso o consumo de 
> tokens foi maior. O Sonnet foi mais rápido e consumiu menos tokens, mas a qualidade do código gerado foi menor. 
> O Opus foi o mais lento e consumiu mais tokens, mas a qualidade do código gerado foi a melhor.

```text
haiku: Cogitated for 25s · done 9:10 PM
sonnet: Brewed for 21s · done 9:12 PM
opus: Cogitated for 31s · done 9:14 PM
```

Meça o consumo com `/usage` ou `/context` ao final de cada sessão.

| Modelo | Qualidade (1–5) | Tempo | Consumo | Observações |
|---|---|---|---|---|
| Haiku | 2 | 25s | 5.7k | A medida do haiku nao e justa pois houve contaminacao de contexto |
| Sonnet | 3 | 21s | 1.8k |  |
| Opus | 5 | 31s | 3.5k |  |

- **Conclusão:** 

```text
O modelo Opus 5.5 é o mais adequado para tarefas complexas, pois gera código de alta qualidade, mesmo que seja 
mais lento e consuma mais tokens. Para tarefas simples, o modelo Sonnet 5.5 é suficiente, pois é mais rápido e 
consome menos tokens, embora a qualidade do código gerado seja menor. O modelo Haiku 5.5 não é recomendado 
devido à sua baixa qualidade e maior consumo de tokens, a nao ser que seja necessário um modelo com uma janela 
de contexto maior, mas isso deve ser feito com cuidado devido a baixa qualidade do código gerado.
```

> 🔎 **Para verificar depois:** a ideia de que o Haiku teria "uma janela de contexto maior" não foi confirmada. O total maior de tokens veio da contaminação de contexto, não do tamanho da janela. Rever ao estudar contexto no [Nível 20](20-memoria-e-contexto.md). Não conta para a aprovação do Nível 0.

- **Que modelo eu usaria para tarefas simples e para complexas, e por quê:** 

```text
Para tarefas simples, eu usaria o modelo Sonnet 5.5, pois ele é mais rápido e consome menos tokens, 
o que é ideal para tarefas que não exigem alta qualidade de código. Para tarefas complexas, eu usaria 
o modelo Opus 5.5, pois ele gera código de alta qualidade, mesmo que seja mais lento e consuma mais tokens. 
O modelo Haiku 5.5 não é recomendado devido à sua baixa qualidade a nao ser para estudos.
```

### E0.5: Hello TaskFlow
Peça ao Claude: *"Crie a estrutura mínima de um projeto `<sua stack>` chamado taskflow com um endpoint /health e um teste."* Depois:
- Leia **todo** o código gerado e entenda cada linha.
- Rode o teste.
- Faça o commit e `git tag nivel-00`.

#### ✍️ Resposta

- **Stack:** 

```text
Python
```

- **Prompt usado:** 

```text
Crie a estrutura mínima de um projeto Python chamado taskflow com um endpoint /health e um teste, suba na porta 38080
```

- **O que cada arquivo faz (com suas palavras):** 

```text
Existem 4 arquivos principais no projeto taskflow:
1. main.py: Este arquivo contém o código principal do aplicativo FastAPI. Ele define o endpoint `/health`, que retorna um status de saúde do aplicativo. Quando uma solicitação GET é feita para `/health`, ele responde com um JSON indicando que o serviço está saudável.
2. test_health.py: Este arquivo contém os testes para o aplicativo FastAPI. Ele utiliza o `TestClient` do FastAPI para simular solicitações HTTP ao aplicativo. O teste verifica se o endpoint `/health` retorna o status correto e se a resposta é um JSON com a chave "status" igual a "healthy".
3. pyproject.toml: Este arquivo é usado para gerenciar as dependências do projeto e outras configurações relacionadas ao ambiente Python. Ele especifica que o projeto requer o FastAPI e o pytest como dependências.
4. .gitignore: Este arquivo especifica quais arquivos e diretórios devem ser ignorados pelo Git. Ele inclui padrões para ignorar arquivos de cache do Python, diretórios de ambiente virtual, arquivos de log e outros arquivos temporários que não devem ser versionados.
```

- **Resultado do teste:** 

```text
O teste passou com sucesso, indicando que o endpoint `/health` está funcionando corretamente e retornando o status esperado.
```

Output

```text
/home/user/Documents/Devel/taskflow/.venv/bin/python /home/user/Documents/Softwares/PyCharm/pycharm-2026.2.3/plugins/python-ce/helpers/pycharm/_jb_pytest_runner.py --target tests/test_health.py::test_health_returns_ok --jb-skippassedoutput-default --jb-report-logs-as-test-log
Testing started at 10:08 PM ...
Launching pytest with arguments tests/test_health.py::test_health_returns_ok --no-header --no-summary -q in /home/user/Documents/Devel/taskflow

============================= test session starts ==============================
collecting ... collected 1 item

tests/test_health.py::test_health_returns_ok PASSED                      [100%]

========================= 1 passed, 1 warning in 0.28s =========================

Process finished with exit code 0

```

- **Commit e tag:** 

```text
jereelton@nitro:~/Documents/Devel/taskflow$ git commit -m "initial commit - fundamentos"
[master (root-commit) 0430fcf] initial commit - fundamentos
 11 files changed, 389 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 old/haiku/email_check.py
 create mode 100644 old/haiku/opus/email_validator.py
 create mode 100644 old/haiku/opus/test_email_validator.py
 create mode 100644 old/haiku/sonnet/email_validator.py
 create mode 100644 old/haiku/sonnet/test_email_validator.py
 create mode 100644 old/haiku/test_email_check.py
 create mode 100644 pyproject.toml
 create mode 100644 src/taskflow/__init__.py
 create mode 100644 src/taskflow/main.py
 create mode 100644 tests/test_health.py
jereelton@nitro:~/Documents/Devel/taskflow$ git tag nivel-00
jereelton@nitro:~/Documents/Devel/taskflow$ git status
On branch master
nothing to commit, working tree clean
```

- **Problemas e erros (meus e da IA):** 

```text
Nao houve problemas ou erros durante a criação do projeto, execução do teste ou commit. 
O projeto foi criado com sucesso, o teste passou e o commit foi realizado corretamente.
```

## Entregável
Repositório `taskflow` com `/health`, um teste passando e a tag `nivel-00`.

## Critérios de aprovação
- [x] Explicar com as próprias palavras: token, contexto, agente, cache, limite de 5h (no Fechamento abaixo)
- [x] Escolher o modelo para tarefas simples e para complexas, justificando a escolha (E0.4)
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

```text
Uma conversa longa gasta mais cota do que várias curtas porque o modelo precisa manter o contexto de toda a conversa, 
incluindo todas as mensagens anteriores, para gerar respostas coerentes. Isso aumenta o número de tokens processados, 
resultando em maior consumo de cota. Em conversas curtas, o contexto é limitado, reduzindo o número de tokens utilizados 
e, consequentemente, o gasto de cota.
```

> 🔎 **Para verificar depois:** o fator principal é que **a cada turno o contexto inteiro é reenviado**. Numa conversa longa, cada nova mensagem paga de novo por todo o histórico, então o custo cresce mais rápido que o tamanho da conversa. Não conta para a aprovação do Nível 0.

**Explique com suas palavras:**

- **Token:** 

```text
Token é a menor unidade de texto que o modelo de linguagem processa. Pode ser uma palavra, parte de uma 
palavra ou até mesmo um caractere, dependendo do idioma e do contexto. O número de tokens influencia diretamente o 
consumo de cota, pois cada token processado pelo modelo consome recursos.
```

- **Contexto:** 

```text
Contexto refere-se às informações das mensagens anteriores em uma conversa que o modelo utiliza para gerar 
respostas coerentes. Quanto mais longo o contexto, mais tokens são processados, aumentando o consumo de cota.
```

- **Agente:** 

```text
Agente é o modelo de linguagem ou sistema em loop com ferramentas de manipulcao de arquivos e dados e que interage com 
o usuário, processando entradas e gerando respostas com base no contexto e nos tokens fornecidos.
```

- **Cache (de prompt):** 

```text
O cache de prompt em IA e um mecanismo que armazena respostas anteriores do modelo para entradas semelhantes, 
permitindo que o modelo recupere rapidamente essas respostas sem precisar processar novamente todo o contexto. 
Isso reduz o consumo de tokens e melhora a eficiência, especialmente em conversas longas ou repetitivas.
O inicio do contexto previamente processado e reaproveitado, economizando recursos e tempo de processamento.
```

> 🔎 **Para verificar depois:** o cache de prompt não guarda respostas e não serve para entradas "semelhantes". Ele reaproveita o **prefixo idêntico** da entrada (system prompt, ferramentas, mensagens anteriores). Os tokens continuam sendo contados, mas os lidos do cache custam bem menos. Rever no [Nível 20](20-memoria-e-contexto.md). Não conta para a aprovação do Nível 0.

- **Limite de 5h (e semanal):**

```text
O limite de 5h é uma cota de consumo que se aplica a cada janela de 5 horas, reiniciando após esse período.
Isso significa que o usuário tem um limite de tokens que pode ser utilizado dentro dessas 5 horas, e após esse 
período, a cota é resetada, permitindo que o usuário continue utilizando o modelo sem restrições adicionais. 
O limite semanal funciona de forma semelhante, mas se aplica a um período de 7 dias, garantindo que o consumo 
de tokens seja controlado ao longo do tempo, para atender ao plano contratado e evitar uso excessivo.
``` 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C1):** 3
- **C12, senso crítico:** 4
- **Ponto mais fraco e plano para melhorar:** 

```text
Ainda nao consigo usar o Claude Code de forma eficiente, pois ainda estou aprendendo a usar os comandos e ferramentas disponíveis.
Meu plano para melhorar é praticar mais, ler a documentação e explorar os comandos e ferramentas do Claude Code para me tornar mais eficiente.
```

**Conclusão:** data 01/12/2026 · tag criada? sim · painel do [`progresso.md`](progresso.md) atualizado? sim (nível ✅ aprovado em 01/12/2026)
