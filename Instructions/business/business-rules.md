# Regras de Negócio

## Propósito

Este documento é o repositório central de regras de negócio do sistema. Cada regra registrada aqui representa uma restrição, política ou lógica que governa o comportamento do domínio. Regras de negócio são fatos do domínio — não são decisões técnicas nem preferências de implementação.

---

## Instruções Operacionais

### Como adicionar uma nova regra

1. Atribua o próximo identificador sequencial disponível no formato `RN-NNN`.
2. Preencha **todos** os campos obrigatórios do template abaixo. Campos opcionais podem ser deixados como `—` até que a informação esteja disponível.
3. Antes de adicionar, verifique se a regra já não está coberta (mesmo que parcialmente) por uma regra existente. Se estiver, considere estender a regra existente em vez de criar uma nova.
4. Após adicionar, propague a mudança:
   - Verifique se existe cenário BDD correspondente. Se não existir, crie ou registre a necessidade.
   - Verifique se algum contrato (`Instructions/contracts/`) é afetado.
   - Verifique se algum workflow (`workflows.md`) referencia ou deveria referenciar esta regra.
   - Verifique se alguma invariante (`invariants.md`) está relacionada.

### Como alterar uma regra existente

1. Atualize o campo `Última atualização` com a data corrente.
2. Descreva claramente o que mudou e por quê.
3. Execute a mesma verificação de propagação descrita acima.
4. Se a alteração invalida cenários BDD existentes, atualize-os ou marque-os para revisão.

### Quando propagar mudanças

Mudanças em regras de negócio **sempre** devem ser propagadas para:
- Cenários BDD que validam a regra.
- Contratos que dependem do comportamento descrito.
- Workflows que incluem a regra em seus passos.
- Invariantes que podem ser afetadas.
- Premissas de negócio (`assumptions.md`) que sustentam a regra.

### Quando remover uma regra

Regras não devem ser deletadas. Marque como `Status: obsoleta` e registre o motivo. Manter o histórico é mais valioso do que um documento enxuto.

---

## Template de Regra de Negócio

```
### RN-NNN — [Nome da Regra]

- **Descrição:** [O que esta regra estabelece]
- **Condições:** [Em que circunstâncias esta regra se aplica]
- **Comportamento esperado:** [O que deve acontecer quando as condições são satisfeitas]
- **Exceções:** [Situações em que a regra não se aplica ou tem comportamento diferente]
- **Dependências:** [Outras regras, invariantes ou artefatos dos quais esta regra depende]
- **BDD relacionado:** [Referência a cenários BDD que validam esta regra]
- **Contratos relacionados:** [Referência a contratos afetados]
- **Workflows relacionados:** [Referência a workflows que incluem esta regra]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
- **Status:** ativa | obsoleta
```

---

## Regras

_Nenhuma regra registrada ainda. Utilize o template acima para adicionar a primeira regra._
