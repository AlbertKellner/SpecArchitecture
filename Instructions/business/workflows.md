# Workflows do Domínio

## Propósito

Este documento descreve os fluxos de trabalho do domínio — sequências de passos que representam processos de negócio completos. Cada workflow conecta atores, ações, regras de negócio e resultados esperados em uma narrativa operacional coerente.

Workflows são diferentes de cenários BDD: um workflow descreve o processo completo de ponta a ponta; cenários BDD validam comportamentos específicos dentro desse processo.

---

## Instruções Operacionais

### Como adicionar um novo workflow

1. Atribua o próximo identificador sequencial disponível no formato `WF-NNN`.
2. Preencha todos os campos obrigatórios do template abaixo.
3. Antes de adicionar, verifique:
   - O workflow já não está parcialmente descrito em outro workflow existente? Se estiver, considere se é um sub-fluxo ou uma variação.
   - Todas as regras de negócio referenciadas existem em `business-rules.md`? Se não, crie-as primeiro.
4. Após adicionar:
   - Verifique se existem cenários BDD que cobrem os passos críticos do workflow.
   - Verifique se os contratos necessários estão definidos em `Instructions/contracts/`.
   - Atualize o modelo de domínio (`domain-model.md`) se o workflow revelar entidades ou comportamentos ainda não registrados.

### Como alterar um workflow existente

1. Atualize o campo `Última atualização` com a data corrente.
2. Revise todas as regras de negócio referenciadas — elas ainda se aplicam?
3. Revise os cenários BDD relacionados — eles ainda são válidos?
4. Se o workflow mudou significativamente, considere criar um novo workflow e marcar o anterior como obsoleto.

### Quando remover um workflow

Workflows não devem ser deletados. Marque como `Status: obsoleto` e registre o motivo.

---

## Template de Workflow

```
### WF-NNN — [Nome do Workflow]

- **Descrição:** [Resumo do que este workflow realiza]
- **Ator/Gatilho:** [Quem ou o que inicia este workflow]
- **Passos:**
  1. [Passo 1]
  2. [Passo 2]
  3. [Passo N]
- **Regras de negócio envolvidas:** [Referências a regras em business-rules.md, ex: RN-001, RN-003]
- **Exceções:** [Caminhos alternativos, erros esperados, condições de aborto]
- **Resultado esperado:** [O que deve ser verdade ao final do workflow bem-sucedido]
- **BDD relacionado:** [Referência a cenários BDD que validam este workflow]
- **Contratos relacionados:** [Referência a contratos afetados]
- **Data de criação:** AAAA-MM-DD
- **Última atualização:** AAAA-MM-DD
- **Status:** ativo | obsoleto
```

---

## Workflows

_Nenhum workflow registrado ainda. Utilize o template acima para adicionar o primeiro workflow._
