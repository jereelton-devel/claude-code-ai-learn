# Nível 0: Fundamentos

**Duração:** 3–4 dias · **Pré-requisito:** nenhum · **Material:** [`../claude-ai-cost.md`](../claude-ai-cost.md), [`../claude-ai-learn.md §1`](../claude-ai-learn.md)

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
Registre a versão no `progresso.md`.

### E0.2: Primeira sessão
1. Crie `~/Documents/Devel/taskflow`, rode `git init` e depois `claude`.
2. Peça: *"Explique o que você consegue fazer neste diretório e quais ferramentas você tem."*
3. Rode `/help` e leia a lista de comandos.
4. Rode `/status` e `/usage`, e anote o que cada um mostra.

### E0.3: Tokens na prática
1. Rode `/context` no início da sessão. Quanto o sistema já ocupa antes de você falar algo?
2. Peça para o Claude ler 3 arquivos grandes quaisquer e rode `/context` de novo.
3. Rode `/clear` e `/context` mais uma vez. Explique a diferença no diário.

### E0.4: Modelos
1. Com `/model`, escolha **Haiku** e peça: *"Escreva uma função que valida e-mail com testes."*
2. Repita com **Sonnet** e **Opus**, numa sessão limpa de cada vez.
3. Compare a qualidade, o tempo e o consumo em uma tabela no diário.

### E0.5: Hello TaskFlow
Peça ao Claude: *"Crie a estrutura mínima de um projeto `<sua stack>` chamado taskflow com um endpoint /health e um teste."* Depois:
- Leia **todo** o código gerado e entenda cada linha.
- Rode o teste.
- Faça o commit e `git tag nivel-00`.

## Entregável
Repositório `taskflow` com `/health`, um teste passando e a tag `nivel-00`.

## Critérios de aprovação
- [ ] Explicar com as próprias palavras: token, contexto, agente, cache, limite de 5h
- [ ] Escolher o modelo para tarefas simples e para complexas, justificando a escolha
- [ ] Consultar o próprio consumo
- [ ] Projeto inicial commitado e funcionando

## Erros comuns
- Aceitar código sem ler → **sempre leia**.
- Usar Opus para tudo → a cota acaba rápido.
- Uma única conversa gigante para o dia todo → use `/clear`.
