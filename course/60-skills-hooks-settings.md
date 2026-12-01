# Nível 60: Skills, hooks e settings

**Duração:** 1–2 semanas · **Pré-requisito:** nível 50 · **Material:** [`../claude-ai-learn.md §8 e §10`](../claude-ai-learn.md), [`../boilerplates/.claude/skills/`](../boilerplates/.claude/skills/), [`../boilerplates/.claude/settings.json`](../boilerplates/.claude/settings.json)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
- [ ] Transformar rotinas repetidas em **skills** (`/comando`)
- [ ] Configurar **permissões** (allow / ask / deny) para trabalhar com menos interrupções e mais segurança
- [ ] Criar **hooks** que garantem comportamento automático (formatar, bloquear, notificar)
- [ ] Saber a diferença entre CLAUDE.md, skill, agente e hook

## Teoria essencial
| Recurso | Quando carrega | Quem executa | Use para |
|---|---|---|---|
| CLAUDE.md | Sempre | Modelo (lê) | Regras gerais e curtas |
| Skill | Sob demanda (`/nome` ou pela description) | Modelo, seguindo os passos | Procedimentos repetíveis |
| Subagente | Quando delegado | Outro contexto | Trabalho especializado e isolado |
| Hook | Em eventos (antes ou depois de uma ferramenta, ao parar...) | **O Claude Code, de forma determinística** | Garantias: o modelo não pode "esquecer" |

- **"Sempre que X, faça Y"** é trabalho para um hook, não para o CLAUDE.md.
- **Hooks recebem JSON no stdin** (ferramenta, entrada). O código de saída pode **bloquear** a ação (exit 2 = bloqueio, com a mensagem devolvida ao Claude).
- **Settings:** `~/.claude/settings.json` (global), `.claude/settings.json` (time), `.claude/settings.local.json` (você).

## Exercícios
### E60.1: Skills base
Instale `/task`, `/spec`, `/review` e `/parallel` no TaskFlow (se ainda não estiverem) e use cada uma pelo menos uma vez.

#### ✍️ Resposta

| Skill | Onde usei | Resultado |
|---|---|---|
| /task |  |  |
| /spec |  |  |
| /review |  |  |
| /parallel |  |  |

### E60.2: Sua primeira skill
A partir de `skills/_template/SKILL.md`, crie uma skill para uma rotina **sua**. Sugestões:
- `/release`: atualiza a versão, gera o CHANGELOG a partir dos commits e cria a tag
- `/endpoint <recurso>`: cria rota, validação, teste e documentação no padrão do projeto
- `/daily`: resume o que mudou desde ontem (`git log`) e os próximos passos

Inclua um script em `scripts/` dentro da pasta da skill.

#### ✍️ Resposta

- **Nome e rotina que automatiza:** 
- **Script incluído:** 
- **Funciona via `/nome`? E via pedido em linguagem natural?:** 

### E60.3: Permissões
1. Rode `/permissions` e veja o que já está liberado.
2. Configure `.claude/settings.json`: liberar testes, lint e git de leitura; pedir confirmação para push e install; negar `.env` e `rm -rf`.
3. Teste se o `deny` realmente bloqueia: peça para ler o `.env`.

#### ✍️ Resposta

- **O que já estava liberado:** 
- **Regras de `allow`, `ask` e `deny`:** 
- **O `deny` bloqueou a leitura do `.env`?:** 

### E60.4: Hooks
Implemente e teste:
- **PostToolUse:** formatar o arquivo após Edit ou Write (veja o boilerplate)
- **PreToolUse:** um script que **bloqueia** edições em `migrations/` já aplicadas (exit 2 com mensagem)
- **Stop:** uma notificação no desktop ao terminar

Use `claude --debug=hooks` para depurar.

#### ✍️ Resposta

| Hook | Evento | Como testei | Funcionou? |
|---|---|---|---|
| Formatar |  |  |  |
| Bloquear migrations |  |  |  |
| Notificar |  |  |  |

### E60.5: Auditoria
Responda: quais regras do seu CLAUDE.md deveriam virar hook? Migre pelo menos uma.

#### ✍️ Resposta

- **Regras do CLAUDE.md que deveriam virar hook:** 
- **Regra migrada:** 

## Entregável
TaskFlow com 4 skills do boilerplate + 1 skill própria (com script), `settings.json` com permissões e 3 hooks funcionando. Tag `nivel-60`.

## Critérios de aprovação
- [ ] Escolher entre CLAUDE.md, skill, agente e hook para cada necessidade
- [ ] A skill própria funciona via `/nome` e via pedido em linguagem natural
- [ ] Um hook PreToolUse bloqueia uma ação proibida
- [ ] Menos pedidos de permissão, sem perder a segurança

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Por que "sempre formate o código" deve ser um hook e não uma regra no CLAUDE.md?

- **Resposta:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C7):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
