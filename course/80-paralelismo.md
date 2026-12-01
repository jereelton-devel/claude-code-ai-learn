# Nível 80: Paralelismo e orquestração

**Duração:** 2 semanas · **Pré-requisito:** nível 70 · **Material:** [`../claude-ai-learn.md §5–6`](../claude-ai-learn.md), [`../boilerplates/.claude/skills/parallel/SKILL.md`](../boilerplates/.claude/skills/parallel/SKILL.md), [`../boilerplates/scripts/worktree.sh`](../boilerplates/scripts/worktree.sh)

> ✍️ **Como responder:** preencha o bloco **Resposta** de cada exercício e, ao terminar o nível, a seção **Fechamento do nível** no fim desta página. Veja [Como responder](README.md#como-responder).

> ⚠️ Este é o nível que **mais consome cota**. Use 2–3 agentes no máximo, faça os exercícios com spec pronta e evite repetir trabalho.

## Objetivos
- [ ] Dominar git worktree (criar, usar, integrar, limpar)
- [ ] Rodar agentes em paralelo de 3 formas: subagentes, `--bg` e sessões em worktrees
- [ ] **Decompor** um problema em partes realmente independentes
- [ ] Integrar o resultado de vários agentes com qualidade

## Teoria essencial
- **Paralelizar só compensa se as partes forem independentes.** Duas partes que mexem no mesmo arquivo geram conflito e retrabalho.
- **Lei de Amdahl na prática:** a integração e a revisão continuam sendo sequenciais e são **sua** responsabilidade.
- **Padrão orquestrador:** planejar (sequencial) → executar (paralelo) → revisar (paralelo) → integrar (sequencial).
- **Worktree:** cada agente com seu diretório e sua branch, sem pisar no trabalho do outro.

| Forma | Isolamento | Quando usar |
|---|---|---|
| Subagentes paralelos | Contexto (não de arquivos, a menos que usem `isolation: worktree`) | Pesquisa e leitura em paralelo |
| `claude --bg` | Sessão | Tarefas longas e independentes enquanto você faz outra coisa |
| `claude -w <nome>` / `worktree.sh` | Arquivos + branch | Implementações paralelas de verdade |

## Exercícios
### E80.1: Worktrees na mão
Com git puro: crie 2 worktrees, faça um commit em cada uma, faça o merge das duas na main, remova as worktrees e as branches. Depois repita com `scripts/worktree.sh` e com `claude -w`.

#### ✍️ Resposta

- **Comandos usados com git puro:** 
- **Diferença entre git puro, `worktree.sh` e `claude -w`:** 

### E80.2: Pesquisa paralela
*"Com 3 subagentes Explore em paralelo: (1) mapeie a autenticação necessária, (2) liste todos os pontos que precisariam de etiquetas, (3) avalie os formatos de exportação. Consolide."*
Meça o tempo e o contexto em comparação com fazer em sequência.

#### ✍️ Resposta

| Forma | Tempo | Contexto consumido |
|---|---|---|
| Paralelo (3 Explore) |  |  |
| Sequencial |  |  |

### E80.3: Background
Dispare `claude --bg "aumente a cobertura de testes do módulo X para 90%"` e, enquanto isso, trabalhe em outra coisa. Use `claude agents`, `claude logs` e `claude attach`.

#### ✍️ Resposta

- **Tarefa disparada:** 
- **O que fez enquanto isso:** 
- **Resultado:** 

### E80.4: Três features em paralelo (exercício principal)
Features: **usuários/autenticação**, **etiquetas** e **exportação CSV**.
1. Escreva uma spec para cada uma (`/spec`).
2. Faça a **matriz de conflito**: quais arquivos cada feature toca? Ajuste o plano até não haver sobreposição. Se houver um arquivo compartilhado, crie-o antes, em sequência.
3. Rode `/parallel` ou abra 3 sessões com `claude -w <feature> --tmux`.
4. Revise cada branch (`code-reviewer`).
5. Integre numa branch `integracao`, rode a suíte completa e faça o merge na main.
6. Limpe as worktrees.

#### ✍️ Resposta

| Feature | Arquivos que toca |
|---|---|
| Usuários/autenticação |  |
| Etiquetas |  |
| Exportação CSV |  |

- **Arquivos compartilhados criados antes:** 
- **Conflitos na integração:** 
- **Resultado da suíte completa:** 

### E80.5: Retrospectiva
Responda: quanto tempo economizou (ou perdeu)? Quantos conflitos houve? Quanto da cota foi consumido? O que você faria diferente?

#### ✍️ Resposta

- **Tempo economizado ou perdido:** 
- **Conflitos:** 
- **Cota consumida:** 
- **O que faria diferente:** 

## Entregável
TaskFlow com as 3 features integradas, histórico mostrando as branches paralelas e o merge, e worktrees limpas. Tag `nivel-80`.

## Critérios de aprovação
- [ ] Avaliar se uma tarefa é paralelizável
- [ ] Matriz de conflitos produzida antes de paralelizar
- [ ] 3 branches de agentes integradas com a suíte verde
- [ ] Conhecer o custo do paralelismo e saber quando **não** usar

---

## ✍️ Fechamento do nível

Preencha ao terminar. Marque os critérios de aprovação acima só quando a evidência estiver nas respostas.

**Pergunta de verificação** ([avaliacao.md](avaliacao.md)), respondida sem consultar:
> Como saber se duas tarefas podem rodar em paralelo? O que é a matriz de conflito?

- **Resposta:** 

**Autoavaliação** (escala 1–5 da [avaliacao.md](avaliacao.md)):

- **Competência principal (C9):** 
- **C12, senso crítico:** 
- **Ponto mais fraco e plano para melhorar:** 

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
