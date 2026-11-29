# AGENTS.md

<!--
  Convenção aberta lida por vários agentes de código (Codex, Cursor, Copilot, Gemini...).
  O Claude Code lê o CLAUDE.md, que importa este arquivo com a linha `@AGENTS.md`.
  Assim as regras ficam num único lugar e valem para qualquer ferramenta.
-->

## Visão geral do projeto
<2–3 frases: o que o sistema faz, para quem, e os principais módulos.>

## Setup
```bash
<comando de instalação>
<comando para subir dependências, ex.: docker compose up -d>
```

## Build e testes
```bash
<build>
<teste completo>
<teste de um arquivo>
<lint>
```
Toda mudança deve passar no teste e no lint antes de ser considerada pronta.

## Arquitetura
| Camada | Pasta | Responsabilidade |
|---|---|---|
| <API> | `<src/api>` | <rotas, validação de entrada> |
| <Domínio> | `<src/domain>` | <regras de negócio, sem I/O> |
| <Infra> | `<src/infra>` | <banco, filas, clientes externos> |

Regra de dependência: `<api → domain ← infra>` (o domínio não importa infra).

## Estilo de código
- <formatador e configuração>
- <padrões de nomes>
- <padrão de tratamento de erros>
- <padrão de testes: nome, localização, fixtures>

## Protocolo para qualquer tarefa
1. **Entender:** reformule o pedido e liste as dúvidas antes de agir.
2. **Investigar:** encontre o código relacionado e os padrões existentes; reutilize em vez de duplicar.
3. **Planejar:** liste os passos e os arquivos afetados.
4. **Executar:** um passo de cada vez, com mudanças mínimas.
5. **Verificar:** testes, lint e build; teste manual quando houver interface.
6. **Reportar:** o que mudou, como foi verificado, riscos e pendências.

## Segurança
- Nunca expor segredos, tokens ou dados pessoais em código, logs ou commits.
- Validar toda entrada externa.
- <regras específicas: LGPD, PCI etc.>

## Pull requests
- Título: `<tipo>: <resumo>` (Conventional Commits).
- Descrição: contexto, mudança, como testar, riscos.
