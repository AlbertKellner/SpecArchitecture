# Registro de Premissas

> **Regra operacional:** Este arquivo deve conter **apenas** premissas que ainda estão **ativas** ou **não resolvidas**.
>
> - **Premissas confirmadas** devem ser consolidadas no artefato de governança definitivo (arquitetura, negócio, glossário, etc.) e **removidas** deste arquivo.
> - **Premissas invalidadas** devem ser **removidas** da lista ativa ou marcadas como **descartadas** antes da remoção, garantindo que nenhum artefato continue dependendo delas.
> - O objetivo é manter este arquivo enxuto: se uma premissa não é mais incerta, ela não pertence a esta lista.
> - Toda premissa marcada como "precisa de confirmação posterior = Sim" deve ser revisada antes de qualquer entrega que dependa dela.

---

## Premissas Ativas

| Campo | Descrição |
|---|---|
| **ID** | Formato `AP-NNN` (sequencial) |
| **Data** | Data de registro (AAAA-MM-DD) |
| **Premissa** | Declaração objetiva do que está sendo assumido |
| **Motivo** | Por que essa premissa foi adotada |
| **Escopo** | Área ou contexto onde a premissa se aplica |
| **Artefatos impactados** | Lista de artefatos que dependem dessa premissa |
| **Nível de risco** | Baixo / Médio / Alto |
| **Precisa de confirmação posterior** | Sim / Não |
| **Status de resolução** | Ativa / Confirmada / Invalidada / Descartada |

### Modelo de registro

```
### AP-NNN — [Resumo curto da premissa]

- **Data:** AAAA-MM-DD
- **Premissa:** [declaração objetiva]
- **Motivo:** [por que foi assumido]
- **Escopo:** [área ou contexto]
- **Artefatos impactados:** [lista]
- **Nível de risco:** Baixo / Médio / Alto
- **Precisa de confirmação posterior:** Sim / Não
- **Status de resolução:** Ativa
```

<!-- Inserir premissas ativas abaixo desta linha -->

_Nenhuma premissa ativa no momento._
