# Nível 10: Conversando com o código

**Duração:** 1 semana · **Pré-requisito:** nível 0 · **Material:** [`../claude-ai-learn.md §2`](../claude-ai-learn.md), [`../boilerplates/prompts/prompt-templates.md`](../boilerplates/prompts/prompt-templates.md)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

## Objetivos
- [ ] Escrever prompts claros usando a estrutura **Contexto → Tarefa → Restrições → Pronto quando → Verificação → Formato**
- [ ] Usar `@arquivo`, `!comando`, plan mode (Shift+Tab), `/clear`, `/compact`, `/context`, `/rewind`, `/resume`
- [ ] Usar a IA para **entender** código antes de alterá-lo

## Teoria essencial
- **Prompt vago = resultado vago.** "Melhore isso" leva a qualquer coisa. "Extraia a validação para `validators.ts`, sem mudar o comportamento, e rode os testes" leva ao que você quer.
- **Plan mode:** o Claude investiga e propõe, sem editar. É a forma mais barata de corrigir o rumo.
- **Gestão de conversa:**
  | Situação | Ação |
  |---|---|
  | Mudou de assunto | `/clear` |
  | Mesmo assunto, conversa longa | `/compact <o que manter>` |
  | O Claude seguiu um caminho ruim | `/rewind` ou Esc Esc |
  | Continuar ontem | `claude -c` / `/resume` |

## Exercícios
### E10.1: Prompt ruim × prompt bom
Implemente o "CRUD de tarefas em memória" duas vezes, em branches diferentes:
- Branch `prompt-vago`: *"Faça um CRUD de tarefas."*
- Branch `prompt-estruturado`: use o template universal (`prompts §0`) com os campos, as regras e o critério de pronto.
Compare: qualidade, testes, aderência e quantidade de idas e vindas. Registre na resposta. Faça o merge só da melhor versão.

#### ✍️ Resposta

| Critério | prompt-vago | prompt-estruturado |
|---|---|---|
| Qualidade do código |  |  |
| Testes gerados |  |  |
| Aderência ao pedido |  |  |
| Idas e vindas |  |  |

- **Prompt estruturado que usei:** 
- **Versão que entrou no merge e por quê:** 

### E10.2: Plan mode
1. Ative o plan mode (Shift+Tab).
2. Peça: *"Planeje adicionar o campo `status` (todo/doing/done) com transições válidas."*
3. Critique o plano e peça ajustes **pelo menos uma vez**. Só então aprove e deixe implementar.

#### ✍️ Resposta

- **Resumo do plano inicial:** 
- **Críticas que fiz:** 
- **O que mudou no plano:** 

### E10.3: Referências e shell
- Use `@src/<arquivo>` para fazer uma pergunta sobre um arquivo específico.
- Use `! npm test` (ou o equivalente) e depois peça ao Claude para analisar a saída.

#### ✍️ Resposta

- **Pergunta feita com `@` e resumo da resposta:** 
- **Comando rodado com `!` e o que o Claude concluiu:** 

### E10.4: Controle da conversa
1. Peça uma mudança, deixe-a acontecer e depois use `/rewind` para voltar antes dela.
2. Numa conversa longa, use `/compact mantenha só decisões e arquivos alterados` e verifique com `/context` quanto liberou.
3. Feche o terminal, abra com `claude -c` e confirme que o contexto foi retomado.

#### ✍️ Resposta

- **O que o `/rewind` desfez:** 
- **Contexto antes e depois do `/compact` (tokens):** 
- **O `claude -c` retomou a conversa? O que você notou:** 

### E10.5: Entender antes de mudar
Escolha um projeto open source pequeno (no GitHub) e, **sem editar**, peça:
*"Explique a arquitetura, o fluxo de uma requisição e onde a feature X deveria ser adicionada. Cite arquivo:linha."*
Confira as citações abrindo os arquivos: a IA acertou?

#### ✍️ Resposta

- **Projeto analisado (link):** 
- **Citações conferidas: quantas certas e quantas erradas:** 
- **Erro encontrado e como corrigiu (copie também para o banco de erros do `progresso.md`):** 

## Entregável
TaskFlow com CRUD de tarefas em memória e campo `status`, com testes. Tag `nivel-10`.

## Critérios de aprovação
- [ ] Usar o template de prompt sem consultá-lo
- [ ] Usar o plan mode naturalmente antes de mudanças com mais de 2 arquivos
- [ ] Saber quando usar `/clear`, `/compact` e `/rewind`
- [ ] Ter identificado e corrigido pelo menos um erro de citação ou explicação da IA

## Desafio extra
Escreva 5 prompts próprios para tarefas que você faz no trabalho e acrescente-os ao `prompt-templates.md`.

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Quando usar `/compact` e quando usar `/clear`? Qual é a estrutura de um bom prompt?

- **Resposta:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C2):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
