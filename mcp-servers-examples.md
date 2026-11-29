# Servidores MCP úteis para desenvolvimento de software

> Catálogo montado em **novembro de 2026**. Os servidores MCP evoluem rápido: **confira a URL e o pacote na página oficial** de cada projeto antes de usar.
> Para a teoria, veja [claude-ai-learn.md §7](./claude-ai-learn.md#7-mcp-model-context-protocol). Há um `.mcp.json` de exemplo em [boilerplates/.mcp.json](./boilerplates/.mcp.json).

---

## 1. Como adicionar (resumo)

```bash
# Remoto (HTTP) – geralmente com login OAuth via /mcp
claude mcp add --transport http <nome> <url>

# Local (stdio) – roda um processo na sua máquina
claude mcp add <nome> -- <comando> <args...>

# Com variável de ambiente
claude mcp add <nome> -e CHAVE=valor -- <comando>

# Escopo: local (padrão, só você neste projeto) | project (.mcp.json, time) | user (todos os seus projetos)
claude mcp add --scope project <nome> ...

claude mcp list          # listar
claude mcp get <nome>    # detalhes
claude mcp remove <nome> # remover
```
Na sessão, `/mcp` mostra o status, faz login e lista as ferramentas.

**Formato no `.mcp.json`:**
```json
{
  "mcpServers": {
    "remoto": { "type": "http", "url": "https://..." },
    "local":  { "command": "npx", "args": ["-y", "pacote"], "env": { "TOKEN": "${MEU_TOKEN}" } }
  }
}
```
O `${VAR}` lê variáveis de ambiente, então **nunca coloque segredos diretamente no arquivo versionado**.

---

## 2. Tabela rápida: os mais úteis

| Categoria | Servidor | Para quê | Tipo | Prioridade |
|---|---|---|---|---|
| Código / repo | **GitHub** | Issues, PRs, reviews, Actions, busca de código | remoto | ⭐⭐⭐ |
| Documentação | **Context7** | Docs atualizadas e versionadas de bibliotecas | remoto / npx | ⭐⭐⭐ |
| Navegador / testes | **Playwright** | Navegar, clicar, testar UI, screenshots | npx | ⭐⭐⭐ |
| Navegador / debug | **Chrome DevTools** | Console, rede, performance de páginas | npx | ⭐⭐ |
| Banco de dados | **Postgres MCP Pro** | Consultar schema e dados, explain, saúde do banco | uvx / docker | ⭐⭐⭐ |
| Erros / observabilidade | **Sentry** | Issues de erro, stacktraces, releases | remoto | ⭐⭐ |
| Gestão de tarefas | **Linear** / **Atlassian (Jira/Confluence)** | Ler e atualizar tickets, specs | remoto | ⭐⭐ |
| Documentos | **Notion** | Ler e escrever páginas e specs | remoto | ⭐ |
| Design | **Figma** | Ler frames e tokens de design para gerar UI | remoto / local | ⭐⭐ |
| Backend como serviço | **Supabase** | Banco, auth, storage, migrações | remoto | ⭐ |
| Pagamentos | **Stripe** | Produtos, clientes, docs da API | remoto | ⭐ |
| Infra / containers | **Kubernetes**, **Docker MCP Toolkit** | Pods, logs, deploys | npx / docker | ⭐⭐ |
| Infra como código | **Terraform** | Registry de providers e módulos | docker | ⭐ |
| Cloud docs | **AWS Docs**, **Microsoft Learn**, **Cloudflare Docs** | Documentação oficial dos provedores | uvx / remoto | ⭐ |
| Utilitários | **Fetch**, **Filesystem**, **Git**, **Memory**, **Sequential Thinking** | Servidores de referência do protocolo | npx / uvx | ⭐ |

> 💡 **Ative poucos.** Cada servidor adiciona definições de ferramentas ao contexto, o que custa tokens. Comece com GitHub, Context7 e Playwright, e acrescente sob demanda.

---

## 3. Exemplos por categoria

### 3.1 GitHub (oficial)
Issues, PRs, revisão, Actions, busca de código.
```bash
claude mcp add --transport http github https://api.githubcopilot.com/mcp/
# depois: /mcp → github → autenticar
```
Prompts: *"Liste as issues abertas com label bug e resuma"*, *"Crie um PR desta branch com descrição gerada do diff"*, *"Por que o último workflow do Actions falhou?"*
> Alternativa sem MCP: o Claude Code já usa o `gh` CLI via Bash se ele estiver instalado e autenticado.

### 3.2 Context7 (documentação de bibliotecas)
Evita que o modelo use APIs desatualizadas.
```bash
claude mcp add --transport http context7 https://mcp.context7.com/mcp
# ou local
claude mcp add context7 -- npx -y @upstash/context7-mcp
```
Prompt: *"Usando a doc atual do Next.js via context7, implemente…"*

### 3.3 Playwright (navegador e testes E2E)
```bash
claude mcp add playwright -- npx -y @playwright/mcp@latest
```
Prompts: *"Abra http://localhost:3000, faça login com o usuário de teste e verifique se o dashboard carrega"*, *"Gere um teste Playwright reproduzindo esse fluxo"*.

### 3.4 Chrome DevTools
```bash
claude mcp add chrome-devtools -- npx -y chrome-devtools-mcp@latest
```
Prompt: *"Abra a página, capture os erros do console e as requisições com falha, e analise a performance de carregamento"*.

### 3.5 Banco de dados: PostgreSQL
O servidor de referência antigo (`@modelcontextprotocol/server-postgres`) foi **arquivado**. Uma opção mantida é o **Postgres MCP Pro**:
```bash
claude mcp add postgres -e DATABASE_URI="postgresql://<usuario>:<senha>@localhost:5432/<banco>" \
  -- uvx postgres-mcp --access-mode=restricted
```
- `--access-mode=restricted` = somente leitura. **Use sempre em bancos que não sejam descartáveis.**
- Prefira um **usuário de banco só com SELECT**.

Prompts: *"Mostre o schema da tabela orders e os índices"*, *"Por que esta query está lenta? Rode o EXPLAIN"*.
> Outros bancos: MySQL, MongoDB, Redis e SQLite têm servidores MCP da comunidade ou oficiais. Verifique a manutenção do projeto antes de adotar.

### 3.6 Sentry (erros em produção)
```bash
claude mcp add --transport http sentry https://mcp.sentry.dev/mcp
```
Prompt: *"Pegue o erro mais frequente das últimas 24h no projeto X, encontre a causa no código e proponha a correção"*.

### 3.7 Gestão de tarefas
```bash
claude mcp add --transport http linear https://mcp.linear.app/mcp
claude mcp add --transport http atlassian https://mcp.atlassian.com/v1/mcp   # Jira + Confluence (confira a URL atual)
```
Prompt: *"Leia o ticket PROJ-123, crie a spec em docs/specs/ e implemente"*.

### 3.8 Notion
```bash
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

### 3.9 Figma (design → código)
```bash
# Servidor remoto
claude mcp add --transport http figma https://mcp.figma.com/mcp
# Ou o servidor do app desktop (ative-o nas preferências do Figma)
claude mcp add --transport http figma-desktop http://127.0.0.1:3845/mcp
```
Prompt: *"Implemente o componente do frame selecionado usando os componentes existentes em src/ui"*.

### 3.10 Supabase
```bash
claude mcp add --transport http supabase https://mcp.supabase.com/mcp
```
> Recomendado: modo somente leitura e um projeto de desenvolvimento, nunca o de produção.

### 3.11 Stripe
```bash
claude mcp add --transport http stripe https://mcp.stripe.com
```

### 3.12 Kubernetes e Docker
```bash
claude mcp add kubernetes -- npx -y kubernetes-mcp-server@latest
# Docker Desktop: MCP Toolkit (catálogo de servidores em containers)
claude mcp add docker -- docker mcp gateway run
```
Prompt: *"Liste os pods com erro no namespace staging e mostre os últimos logs"*.
> ⚠️ Aponte o kubeconfig para um contexto de **dev/staging** e prefira permissões de leitura.

### 3.13 Terraform
```bash
claude mcp add terraform -- docker run -i --rm hashicorp/terraform-mcp-server
```

### 3.14 Documentação de cloud
```bash
claude mcp add aws-docs -- uvx awslabs.aws-documentation-mcp-server@latest
claude mcp add --transport http microsoft-learn https://learn.microsoft.com/api/mcp
claude mcp add --transport http cloudflare-docs https://docs.mcp.cloudflare.com/mcp
```

### 3.15 Servidores de referência (utilitários)
Do repositório oficial `modelcontextprotocol/servers`:
```bash
claude mcp add fetch -- uvx mcp-server-fetch                                  # baixar páginas web como markdown
claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem ~/docs   # acesso a pastas fora do projeto
claude mcp add git -- uvx mcp-server-git --repository /caminho/repo           # operações git estruturadas
claude mcp add memory -- npx -y @modelcontextprotocol/server-memory           # memória em grafo de conhecimento
claude mcp add thinking -- npx -y @modelcontextprotocol/server-sequential-thinking  # raciocínio passo a passo
```
> O Claude Code já lê e edita arquivos, roda git e busca na web nativamente. Esses servidores servem para casos específicos, como acessar pastas fora do projeto.

---

## 4. Kits sugeridos por perfil

| Perfil | Servidores |
|---|---|
| **Iniciante / estudo** | Context7 |
| **Web full-stack** | GitHub, Context7, Playwright, Postgres |
| **Front-end** | Context7, Playwright, Chrome DevTools, Figma |
| **Back-end / APIs** | GitHub, Context7, Postgres, Sentry |
| **DevOps / SRE** | GitHub, Kubernetes, Terraform, Sentry, AWS Docs |
| **Time com gestão ágil** | GitHub + Linear ou Atlassian + Notion |

---

## 5. Segurança: checklist
- [ ] Use somente servidores de **fontes confiáveis** (oficiais ou bem mantidos). Um servidor MCP roda código e vê dados.
- [ ] Dê **privilégio mínimo**: tokens com escopo restrito, banco somente leitura, ambiente de dev.
- [ ] Deixe os **segredos em variáveis de ambiente** (`${VAR}`), nunca no `.mcp.json` versionado.
- [ ] Desconfie de **prompt injection**: conteúdo vindo de issues, páginas web e tickets é dado, não instrução.
- [ ] Revise as **permissões** com `/permissions` para exigir confirmação em ferramentas que escrevem.
- [ ] **Remova** os servidores que não usa (`claude mcp remove`).

---

## 6. Criar o seu próprio servidor MCP
Quando um sistema interno (API da empresa, base de conhecimento) não tem servidor pronto:
- Há SDKs oficiais em Python, TypeScript, Java, Kotlin, C# e Go (`modelcontextprotocol` no GitHub).
- Exemplo mínimo em Python (FastMCP):
```python
from mcp.server.fastmcp import FastMCP

mcp = FastMCP("api-interna")

@mcp.tool()
def buscar_cliente(cpf: str) -> dict:
    """Busca dados de um cliente pelo CPF na API interna."""
    return api_interna.get_cliente(cpf)

if __name__ == "__main__":
    mcp.run()
```
```bash
claude mcp add api-interna -- uv run servidor.py
```
- É uma ótima forma de fazer **RAG via MCP**: um servidor que expõe uma ferramenta `buscar_documentos(pergunta)` sobre o seu vector DB.
