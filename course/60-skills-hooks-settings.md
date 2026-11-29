# Nível 60: Skills, hooks e settings

**Duração:** 1–2 semanas · **Pré-requisito:** nível 50 · **Material:** [`../claude-ai-learn.md §8 e §10`](../claude-ai-learn.md), [`../boilerplates/.claude/skills/`](../boilerplates/.claude/skills/), [`../boilerplates/.claude/settings.json`](../boilerplates/.claude/settings.json)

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

### E60.2: Sua primeira skill
A partir de `skills/_template/SKILL.md`, crie uma skill para uma rotina **sua**. Sugestões:
- `/release`: atualiza a versão, gera o CHANGELOG a partir dos commits e cria a tag
- `/endpoint <recurso>`: cria rota, validação, teste e documentação no padrão do projeto
- `/daily`: resume o que mudou desde ontem (`git log`) e os próximos passos

Inclua um script em `scripts/` dentro da pasta da skill.

### E60.3: Permissões
1. Rode `/permissions` e veja o que já está liberado.
2. Configure `.claude/settings.json`: liberar testes, lint e git de leitura; pedir confirmação para push e install; negar `.env` e `rm -rf`.
3. Teste se o `deny` realmente bloqueia: peça para ler o `.env`.

### E60.4: Hooks
Implemente e teste:
- **PostToolUse:** formatar o arquivo após Edit ou Write (veja o boilerplate)
- **PreToolUse:** um script que **bloqueia** edições em `migrations/` já aplicadas (exit 2 com mensagem)
- **Stop:** uma notificação no desktop ao terminar

Use `claude --debug=hooks` para depurar.

### E60.5: Auditoria
Escreva no diário: quais regras do seu CLAUDE.md deveriam virar hook? Migre pelo menos uma.

## Entregável
TaskFlow com 4 skills do boilerplate + 1 skill própria (com script), `settings.json` com permissões e 3 hooks funcionando. Tag `nivel-60`.

## Critérios de aprovação
- [ ] Sei escolher entre CLAUDE.md, skill, agente e hook para cada necessidade
- [ ] Minha skill própria funciona via `/nome` e via pedido em linguagem natural
- [ ] Um hook PreToolUse bloqueia uma ação proibida
- [ ] Trabalho com menos pedidos de permissão sem perder a segurança
