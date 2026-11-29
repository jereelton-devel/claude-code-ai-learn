---
# Nome = nome da pasta = comando /<nome>. Em kebab-case.
name: <nome-da-skill>
# A description decide QUANDO a skill é carregada automaticamente: diga o que faz e os gatilhos.
description: <Faz X. Use quando o usuário pedir Y, Z ou mencionar W.>
# (opcional) dica de argumento mostrada no autocomplete de /<nome>
argument-hint: <argumento>
# (opcional) true = só roda quando você digitar /<nome>, nunca automaticamente
# disable-model-invocation: true
---

# <Título da skill>

Pedido recebido: $ARGUMENTS

## Quando usar
- <situação 1>
- <situação 2>

## Pré-requisitos
- <ferramenta, arquivo ou acesso necessário>

## Passos
1. **Entender:** <o que verificar antes de começar; quando parar e perguntar>
2. **Coletar:** <quais arquivos ler / comandos rodar>. Ex.: `scripts/<script>.sh`
3. **Executar:** <a transformação principal>
4. **Verificar:** <como confirmar que deu certo>
5. **Entregar:** <formato do resultado>

## Regras
- <restrição importante>
- <o que nunca fazer>

## Formato da saída
```
<modelo do resultado>
```

## Arquivos de apoio (opcionais, na mesma pasta)
- `scripts/` – scripts executados pela skill
- `reference.md` – documentação extra, lida só quando necessário
- `templates/` – modelos que a skill preenche
