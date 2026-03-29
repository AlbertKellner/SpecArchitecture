# Premissas de Negócio

## Propósito

Este documento registra premissas de negócio — suposições sobre o domínio, mercado, usuários ou regras que foram assumidas como verdadeiras durante o design do sistema, mas que ainda não foram (ou não podem ser) formalmente confirmadas.

### Diferença entre premissas de negócio e premissas operacionais

| Aspecto | Premissas de Negócio (este documento) | Premissas Operacionais (`assumptions-log.md`) |
|---|---|---|
| **Escopo** | Domínio, regras, comportamento de usuários, mercado | Decisões técnicas, infraestrutura, processo de desenvolvimento |
| **Exemplo** | "O usuário sempre terá acesso a internet ao usar o sistema" | "O CI executará em menos de 10 minutos" |
| **Impacto de invalidação** | Pode exigir mudança em regras de negócio, workflows, modelo de domínio | Pode exigir mudança em arquitetura, tooling, processo |
| **Quem invalida** | Stakeholders, pesquisa de mercado, feedback de usuários | Equipe técnica, métricas, incidentes |

Se a premissa é sobre **o que o sistema faz ou por que**, ela pertence aqui. Se é sobre **como o sistema é construído ou operado**, ela pertence em `assumptions-log.md`.

---

## Instruções Operacionais

### Como adicionar uma nova premissa

1. Atribua o próximo identificador sequencial disponível no formato `PN-NNN`.
2. Preencha todos os campos obrigatórios do template abaixo.
3. Ao adicionar, avalie:
   - Existe algum artefato (regra de negócio, workflow, contrato) que depende desta premissa? Se sim, registre em `Artefatos dependentes`.
   - É possível confirmar ou invalidar esta premissa agora? Se sim, já registre o status correto.

### Como alterar o status de uma premissa

1. Atualize o campo `Status` para o valor correto:
   - **Ativa:** ainda não confirmada nem invalidada. O sistema opera assumindo que é verdadeira.
   - **Confirmada:** validada por evidência (stakeholder, pesquisa, dados). Registre a evidência.
   - **Invalidada:** comprovadamente falsa. Registre o motivo e avalie o impacto nos artefatos dependentes.
2. Quando uma premissa é **invalidada**, revise imediatamente todos os artefatos dependentes:
   - Regras de negócio que dependem dela podem precisar ser alteradas ou removidas.
   - Workflows que a pressupõem podem precisar de novos passos ou caminhos alternativos.
   - Cenários BDD baseados nela podem se tornar inválidos.

### Quando remover uma premissa

Premissas não devem ser deletadas. Manter o registro de premissas invalidadas é tão importante quanto manter as ativas — ele documenta decisões que pareciam corretas e depois se mostraram incorretas.

---

## Template de Premissa de Negócio

```
### PN-NNN — [Nome curto da premissa]

- **Premissa:** [Declaração clara do que está sendo assumido como verdadeiro]
- **Origem:** [De onde veio esta premissa — reunião, stakeholder, inferência, documento]
- **Justificativa:** [Por que esta premissa foi considerada razoável no momento]
- **Impacto se invalidada:** [O que precisaria mudar no sistema se esta premissa se provar falsa]
- **Status:** ativa | confirmada | invalidada
- **Evidência (se confirmada/invalidada):** [Referência à evidência que mudou o status]
- **Artefatos dependentes:** [Regras de negócio, workflows, contratos, cenários BDD que dependem desta premissa]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
```

---

## Premissas

_Nenhuma premissa registrada ainda. Utilize o template acima para adicionar a primeira premissa._
