# Prompts prontos para o dia a dia

Copie, preencha os campos `<...>` e cole no Claude Code. Todos seguem a estrutura **Contexto → Tarefa → Restrições → Verificação → Formato**.

---

## 0. Estrutura universal (serve para qualquer pedido)
```text
CONTEXTO: <o que existe hoje / onde está o código: @arquivo>
TAREFA: <o que fazer, em 1–2 frases>
RESTRIÇÕES: <o que não mudar, padrões a seguir, limites>
PRONTO QUANDO: <critério verificável>
VERIFIQUE COM: <comando de teste/lint/build>
RESPOSTA: <resumo curto | plano antes de executar | só análise, sem editar>
```

---

## 1. Rotina de sessão
| Momento | Comando / prompt |
|---|---|
| Início em um projeto novo | `/init` e depois revise o CLAUDE.md gerado |
| Começar uma tarefa nova | `/clear`, depois `/task <pedido>` |
| Conversa longa, mesmo assunto | `/compact mantenha: decisões, arquivos alterados e próximos passos` |
| Ver o que pesa no contexto | `/context` |
| Voltar atrás | `/rewind` |
| Retomar o trabalho de ontem | `claude -c` ou `/resume` |
| Antes de commitar | `/review` |
| Fim do dia | "Resuma o estado atual, o que falta e os próximos passos em `docs/notes/<data>.md`" |

---

## 2. Entender código (sem editar)
```text
Sem editar nada, explique como funciona <funcionalidade> em @<pasta>.
Mostre o fluxo (entrada → processamento → saída) com arquivo:linha,
os pontos de extensão e os riscos. Use o subagente explorer se precisar ler muitos arquivos.
```

## 3. Corrigir bug
```text
Bug: <descrição>. Erro:
<cole o stacktrace>
Reproduza primeiro, encontre a causa raiz (não o sintoma), aplique a correção mínima
e adicione um teste de regressão que falhava antes. Rode <comando de teste>.
```

## 4. Nova feature (fluxo com spec)
```text
1) /spec <descrição da feature>
2) (revise o arquivo gerado)
3) /task implemente docs/specs/<arquivo>.md passo a passo, marcando cada passo concluído na spec
4) /review
```

## 5. Refatoração segura
```text
Refatore @<arquivo> para <objetivo: legibilidade, extrair módulo, remover duplicação>.
Sem mudar o comportamento: rode os testes antes (linha de base) e depois.
Se não houver testes cobrindo, escreva-os ANTES de refatorar.
```

## 6. Escrever testes
```text
Use o subagente test-writer para cobrir @<arquivo>: caminho feliz, limites e erros.
Siga o padrão dos testes existentes em <pasta de testes>.
```

## 7. Agentes em paralelo (investigação)
```text
Investigue EM PARALELO com 3 subagentes explorer (na mesma mensagem):
1. <pergunta A>
2. <pergunta B>
3. <pergunta C>
Depois consolide em um relatório único com as conclusões e conflitos entre as respostas.
```

## 8. Agentes em paralelo (implementação com worktrees)
```text
/parallel docs/specs/<arquivo>.md
```
Ou manualmente, em terminais separados:
```bash
claude -w parte-a --tmux   # "Implemente o passo 1 da spec docs/specs/x.md"
claude -w parte-b --tmux   # "Implemente o passo 2 da spec docs/specs/x.md"
```

## 9. Tarefa em background
```bash
claude --bg "Rode a suíte de testes, corrija as falhas e me reporte o que mudou"
claude agents            # acompanhar
claude attach <id>       # interagir
```

## 10. Code review de um PR/branch
```text
Revise as mudanças de `git diff main...HEAD` com o subagente code-reviewer.
Liste os achados por severidade, com arquivo:linha e cenário de falha.
```

## 11. Pesquisa técnica / decisão
```text
Preciso decidir entre <opção A> e <opção B> para <problema>.
Compare em: complexidade, desempenho, custo, manutenção e compatibilidade com o nosso stack (@package.json).
Termine com uma recomendação e o porquê. Não implemente.
```

## 12. Documentação
```text
Atualize o README com: o que é, setup, comandos, arquitetura (diagrama mermaid) e como contribuir.
Baseie-se no código real; não invente comandos.
```

## 13. Economia de tokens (lembretes)
- Cite arquivos com `@caminho` em vez de "procure no projeto".
- Use `/clear` ao trocar de assunto e `/compact` em conversas longas.
- Use `/model` com Sonnet ou esforço baixo em tarefas simples, e subagentes Haiku para buscas.
