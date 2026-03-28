# Invariantes do Sistema

## Propósito

Este documento registra as invariantes do sistema — condições que **sempre** devem ser verdadeiras, independentemente do estado, operação ou fluxo em execução. Invariantes são garantias fundamentais do domínio. Sua violação indica um defeito grave ou uma falha de entendimento do negócio.

Invariantes são diferentes de regras de negócio: uma regra descreve um comportamento condicional; uma invariante descreve uma verdade incondicional.

---

## Instruções Operacionais

### Como adicionar uma nova invariante

1. Atribua o próximo identificador sequencial disponível no formato `INV-NNN`.
2. Preencha todos os campos obrigatórios do template abaixo.
3. Antes de adicionar, valide:
   - A condição é realmente **incondicional**? Se existir qualquer exceção, ela é uma regra de negócio, não uma invariante.
   - A invariante já não é consequência lógica de outra invariante existente? Se for, registre a relação em vez de duplicar.
4. Após adicionar, verifique se existem testes ou verificações automatizadas que garantem a invariante. Se não existirem, registre a necessidade.

### Como alterar uma invariante existente

Alterações em invariantes são eventos de alto impacto. Antes de alterar:
1. Documente a justificativa da mudança.
2. Avalie todos os artefatos relacionados.
3. Considere se a invariante anterior deve ser marcada como obsoleta (em vez de alterada), com uma nova invariante criada em seu lugar.

### Quando remover uma invariante

Invariantes não devem ser deletadas. Marque como `Status: obsoleta` e registre o motivo. Se uma invariante se tornou condicional, migre-a para `business-rules.md` como regra de negócio.

---

## Template de Invariante

```
### INV-NNN — [Nome da Invariante]

- **Descrição:** [Condição que sempre deve ser verdadeira]
- **Justificativa:** [Por que esta condição é fundamental para o domínio]
- **Consequência de violação:** [O que acontece ou pode acontecer se esta invariante for violada]
- **Como verificar:** [Como confirmar que a invariante está sendo mantida — testes, validações, monitoramento]
- **Artefatos relacionados:** [Regras de negócio, contratos, workflows, entidades do modelo que dependem desta invariante]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
- **Status:** ativa | obsoleta
```

---

## Invariantes

_Nenhuma invariante registrada ainda. Utilize o template acima para adicionar a primeira invariante._
