# Dúvidas e Ambiguidades Abertas

> **Regra operacional:** Este arquivo deve conter **apenas** dúvidas e ambiguidades que ainda estão **abertas** — ou seja, sem resolução definitiva.
>
> - Quando uma dúvida ou ambiguidade for **resolvida**, ela deve ser **removida da lista ativa** imediatamente.
> - A resolução deve ser **refletida nos artefatos definitivos** correspondentes (governança, arquitetura, negócio, glossário, etc.).
> - Se houver necessidade de manter rastreabilidade, a resolução pode ser registrada na seção **Histórico de Resoluções** ao final deste arquivo, mas **nunca deve permanecer como item pendente** na lista ativa.
> - Itens bloqueantes devem ser tratados com prioridade. Nenhum artefato dependente deve avançar enquanto um bloqueante estiver aberto.

---

## Dúvidas Ativas

<!-- Registre aqui dúvidas concretas que surgiram durante a especificação e ainda não possuem resposta definitiva. -->

| Campo | Descrição |
|---|---|
| **ID** | Formato `QA-NNN` (sequencial) |
| **Data** | Data de registro (AAAA-MM-DD) |
| **Origem** | Resumo da solicitação ou artefato de origem |
| **Dúvida** | Descrição clara e objetiva da dúvida |
| **Por que importa** | Impacto caso a dúvida não seja resolvida |
| **Artefatos impactados** | Lista de artefatos que dependem da resposta |
| **Bloqueante** | Sim / Não |
| **Status** | Aberta / Em investigação |
| **Premissas relacionadas** | IDs de premissas em `assumptions-log.md` (se houver) |

### Modelo de registro

```
### QA-NNN — [Resumo curto da dúvida]

- **Data:** AAAA-MM-DD
- **Origem:** [solicitação ou artefato de onde surgiu]
- **Dúvida:** [descrição clara]
- **Por que importa:** [consequência de não resolver]
- **Artefatos impactados:** [lista]
- **Bloqueante:** Sim / Não
- **Status:** Aberta
- **Premissas relacionadas:** AP-NNN (ou "Nenhuma")
```

<!-- Inserir dúvidas ativas abaixo desta linha -->

_Nenhuma dúvida ativa no momento._

---

## Ambiguidades Ativas

<!-- Registre aqui trechos de requisitos, regras ou definições que admitem mais de uma interpretação e ainda não foram esclarecidos. -->

| Campo | Descrição |
|---|---|
| **ID** | Formato `QA-NNN` (mesmo sequencial das dúvidas) |
| **Data** | Data de registro (AAAA-MM-DD) |
| **Origem** | Resumo da solicitação ou artefato de origem |
| **Ambiguidade** | Descrição das interpretações possíveis |
| **Por que importa** | Impacto caso a ambiguidade não seja resolvida |
| **Artefatos impactados** | Lista de artefatos afetados |
| **Bloqueante** | Sim / Não |
| **Status** | Aberta / Em investigação |
| **Premissas relacionadas** | IDs de premissas em `assumptions-log.md` (se houver) |

### Modelo de registro

```
### QA-NNN — [Resumo curto da ambiguidade]

- **Data:** AAAA-MM-DD
- **Origem:** [solicitação ou artefato de onde surgiu]
- **Ambiguidade:** [descrição das interpretações possíveis]
- **Por que importa:** [consequência de não resolver]
- **Artefatos impactados:** [lista]
- **Bloqueante:** Sim / Não
- **Status:** Aberta
- **Premissas relacionadas:** AP-NNN (ou "Nenhuma")
```

<!-- Inserir ambiguidades ativas abaixo desta linha -->

_Nenhuma ambiguidade ativa no momento._

---

## Histórico de Resoluções

<!-- Quando uma dúvida ou ambiguidade for resolvida e removida da lista ativa, registre aqui apenas a referência para rastreabilidade. -->

| ID | Data resolução | Resumo | Onde foi consolidada |
|---|---|---|---|

_Nenhuma resolução registrada ainda._
