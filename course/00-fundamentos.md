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

- **Versão instalada:** 
- **O `claude doctor` apontou algum problema?** 
- **O `claude update` atualizou?** 

### E0.2: Primeira sessão
1. Crie `~/Documents/Devel/taskflow`, rode `git init` e depois `claude`.
2. Peça: *"Explique o que você consegue fazer neste diretório e quais ferramentas você tem."*
3. Rode `/help` e leia a lista de comandos.
4. Rode `/status` e `/usage`, e anote o que cada um mostra.

#### ✍️ Resposta

- **O que o Claude disse que consegue fazer (resumo em 2–3 linhas):** 
- **3 comandos do `/help` que achei mais úteis e para que servem:** 
- **O que o `/status` mostra (com suas palavras):** 
- **O que o `/usage` mostra (com suas palavras):** 

### E0.3: Tokens na prática
1. Rode `/context` no início da sessão. Quanto o sistema já ocupa antes de você falar algo?
2. Peça para o Claude ler 3 arquivos grandes quaisquer e rode `/context` de novo.
3. Rode `/clear` e `/context` mais uma vez. Explique a diferença na resposta.

#### ✍️ Resposta

| Momento | Total | Messages | Observação |
|---|---|---|---|
| Início da sessão |  |  |  |
| Depois de ler 3 arquivos |  |  |  |
| Depois do `/clear` |  |  |  |

- **O que ocupa o contexto antes de eu digitar algo:** 
- **Qual categoria cresceu ao ler os arquivos e por quê:** 
- **O que o `/clear` apaga e o que ele mantém:** 
- **Minha explicação da diferença:** 

### E0.4: Modelos
1. Com `/model`, escolha **Haiku** e peça: *"Escreva uma função que valida e-mail com testes."*
2. Repita com **Sonnet** e **Opus**, numa sessão limpa de cada vez.
3. Compare a qualidade, o tempo e o consumo na tabela da resposta.

#### ✍️ Resposta

Meça o consumo com `/usage` ou `/context` ao final de cada sessão.

| Modelo | Qualidade (1–5) | Tempo | Consumo | Observações |
|---|---|---|---|---|
| Haiku |  |  |  |  |
| Sonnet |  |  |  |  |
| Opus |  |  |  |  |

- **Conclusão:** 
- **Que modelo eu usaria para tarefas simples e para complexas, e por quê:** 

### E0.5: Hello TaskFlow
Peça ao Claude: *"Crie a estrutura mínima de um projeto `<sua stack>` chamado taskflow com um endpoint /health e um teste."* Depois:
- Leia **todo** o código gerado e entenda cada linha.
- Rode o teste.
- Faça o commit e `git tag nivel-00`.

#### ✍️ Resposta

- **Stack:** 
- **Prompt usado:** 
- **O que cada arquivo faz (com suas palavras):** 
- **Resultado do teste:** 
- **Commit e tag:** 
- **Problemas e erros (meus e da IA):** 

## Entregável
Repositório `taskflow` com `/health`, um teste passando e a tag `nivel-00`.

## Critérios de aprovação
- [ ] Explicar com as próprias palavras: token, contexto, agente, cache, limite de 5h (no Fechamento abaixo)
- [ ] Escolher o modelo para tarefas simples e para complexas, justificando a escolha (E0.4)
- [ ] Consultar o próprio consumo (E0.2 e E0.3)
- [ ] Projeto inicial commitado e funcionando (E0.5)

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

**Conclusão:** data ____ · tag criada? ____ · painel do [`progresso.md`](progresso.md) atualizado? ____
