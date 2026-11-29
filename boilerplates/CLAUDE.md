# <Nome do Projeto>

<!--
  Lido em TODA sessão: mantenha curto (ideal < 100 linhas).
  Coloque aqui só o que o Claude não descobre sozinho lendo o código.
  Instruções compartilhadas com outras ferramentas de IA ficam no AGENTS.md (importado abaixo).
-->

@AGENTS.md

## 1. Contexto
- **O que é:** <uma frase sobre o propósito do sistema>
- **Stack:** <linguagem + versão>, <framework>, <banco>, <infra>
- **Estrutura:**
  - `src/` – <código da aplicação>
  - `tests/` – <testes>
  - `docs/specs/` – specs de features

## 2. Comandos
| Ação | Comando |
|---|---|
| Instalar | `<npm install / pip install -e . / mvn install>` |
| Rodar | `<npm run dev>` |
| Testar (tudo) | `<npm test>` |
| Testar (um arquivo) | `<npm test -- caminho>` |
| Lint / formatar | `<npm run lint && npm run format>` |
| Build | `<npm run build>` |

## 3. Fluxo de trabalho obrigatório
1. **Entender:** leia os arquivos relevantes antes de editar. Se o pedido for ambíguo, pergunte.
2. **Planejar:** para mudanças em mais de 3 arquivos, apresente um plano antes de executar.
3. **Executar:** faça mudanças pequenas e focadas, seguindo os padrões existentes.
4. **Verificar:** rode testes e lint. Não declare concluído sem verificar.
5. **Entregar:** faça um resumo curto do que mudou, do que foi verificado e do que ficou pendente.

## 4. Convenções
- <Ex.: funções pequenas, nomes descritivos, sem `any`>
- <Ex.: erros tratados com tipo próprio `AppError`>
- <Ex.: commits no padrão Conventional Commits: `feat:`, `fix:`, `docs:`>

## 5. Limites (nunca fazer)
- Não editar `<migrations/ já aplicadas>`, `<arquivos gerados>`.
- Não ler nem commitar `.env` e outros segredos.
- Não adicionar dependências sem perguntar.
- Não fazer `push` ou `force` sem autorização.

## 6. Armadilhas conhecidas
- <Ex.: testes de integração precisam do Docker rodando (`docker compose up -d`)>
- <Ex.: o módulo X tem cache; limpar com `<comando>`>
