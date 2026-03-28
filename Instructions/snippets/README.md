# Snippets Canônicos

## O que são snippets canônicos

Snippets canônicos são trechos de código, configuração ou texto fornecidos pelo usuário que possuem caráter **normativo**. Eles representam decisões deliberadas sobre como determinado artefato deve ser escrito e devem ser preservados em implementações futuras.

## Quando um trecho do usuário deve ser tratado como normativo

Um trecho é considerado normativo quando:

- O usuário **declara explicitamente** que o trecho deve ser seguido como está.
- O trecho define um **padrão, convenção ou estilo** que deve ser replicado.
- O trecho é apresentado como **a forma correta** de implementar algo, e não apenas como uma ilustração.
- O usuário registra o trecho como snippet canônico com instrução explícita.

## Quando é apenas exemplo

Um trecho é tratado como exemplo ilustrativo (e não normativo) quando:

- O usuário o apresenta como **referência ou inspiração**, sem exigir conformidade exata.
- O trecho é usado para **explicar um conceito**, sem implicar que o código final deva ser idêntico.
- O contexto indica que o trecho é **provisório, incompleto ou demonstrativo**.

Na dúvida, pergunte ao usuário se o trecho deve ser tratado como normativo ou como exemplo.

## Como snippets canônicos influenciam implementações futuras

- Ao implementar ou modificar artefatos cobertos por um snippet canônico, o conteúdo do snippet deve ser **respeitado como base**.
- Adaptações são permitidas apenas quando necessárias por razões técnicas (compatibilidade, integração), e devem ser **mínimas**.
- O snippet canônico tem **precedência** sobre convenções genéricas quando há conflito direto.

## Como mudanças em snippets canônicos são tratadas

- Snippets canônicos **não devem ser reescritos livremente**. Alterações exigem:
  - Uma **nova instrução explícita** do usuário autorizando a mudança, ou
  - Um **conflito técnico comprovado** que impossibilite a preservação, devidamente reportado ao usuário.
- Quando um snippet é atualizado, o registro em `canonical-snippets.md` deve ser atualizado com a nova versão e a justificativa.

## Regra de preservação

Snippets canônicos registrados em `canonical-snippets.md` **não devem ser alterados, removidos ou substituídos** sem autorização explícita. Eles representam decisões do usuário e devem ser tratados como artefatos protegidos.

## Referência

- [Registro de Snippets Canônicos](./canonical-snippets.md)
