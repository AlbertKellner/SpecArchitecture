# Ingestão de Negócio

## Propósito
Esta regra define o workflow obrigatório para ingestão de definições de negócio neste repositório.

---

## Workflow de Ingestão de Negócio

### Passo 1: Classificar a entrada de negócio

Determinar se o conteúdo pertence a:
- **Regras de negócio** → `Instructions/business/business-rules.md`
- **Invariantes** → `Instructions/business/invariants.md`
- **Workflows** → `Instructions/business/workflows.md`
- **Modelo de domínio** → `Instructions/business/domain-model.md`
- **Premissas de negócio** → `Instructions/business/assumptions.md`
- **BDD** → `Instructions/bdd/` (quando comportamento se beneficiar de cenários)
- **Contratos** → `Instructions/contracts/` (quando interfaces precisarem de formalização)
- **Glossário** → `Instructions/glossary/ubiquitous-language.md` (quando novos termos de domínio forem introduzidos)

### Passo 2: Lidar com linguagem solta

Quando o usuário descrever comportamento de negócio em linguagem solta, informal ou ditada:
1. Interpretar semanticamente a intenção
2. Normalizar para linguagem técnica clara
3. Extrair a regra, invariante, workflow ou conceito implícito
4. Registrar no artefato apropriado usando a estrutura padronizada do arquivo

**Nunca copiar formulação bruta e imperfeita para artefatos de governança.**

### Passo 3: Registrar dependências

Quando uma nova definição de negócio for registrada, identificar e documentar:
- Regras de negócio que ela depende ou que dependem dela
- Invariantes relacionados
- Workflows afetados
- Contratos que formalizam interfaces dessa regra
- Cenários BDD que especificam esse comportamento
- Termos de glossário envolvidos

### Passo 4: Propagar mudanças

Quando uma regra de negócio existente for alterada:
- Avaliar impacto em BDD existente
- Avaliar impacto em contratos existentes
- Avaliar impacto no glossário
- Avaliar impacto na implementação
- Atualizar artefatos impactados ou registrar pendência de atualização

### Passo 5: Preservar significado durável

Registrar como governança de negócio durável:
- Regras que definem comportamento obrigatório do sistema
- Invariantes que nunca podem ser violados
- Workflows que descrevem fluxos de trabalho do domínio
- Conceitos de domínio que definem a linguagem do projeto
- Premissas de negócio que fundamentam decisões

**NÃO registrar como governança de negócio:**
- Detalhes de implementação técnica (esses vão para Instructions/architecture/)
- Escolhas de UI/UX que não reflitam regras de domínio
- Configurações operacionais transitórias

---

## Critério de Classificação

Se a definição responde à pergunta **"O que o sistema DEVE fazer?"** → governança de negócio.
Se a definição responde à pergunta **"COMO o sistema deve fazer?"** → governança técnica.

Quando a definição afetar ambos os escopos, registrar em cada local apropriado com referência cruzada.

---

## Documentos Relacionados
- [Instructions/business/](../../Instructions/business/)
- [Instructions/bdd/](../../Instructions/bdd/)
- [Instructions/contracts/](../../Instructions/contracts/)
- [Instructions/glossary/ubiquitous-language.md](../../Instructions/glossary/ubiquitous-language.md)
- [source-of-truth-priority.md](./source-of-truth-priority.md)
- [change-propagation.md](./change-propagation.md)
