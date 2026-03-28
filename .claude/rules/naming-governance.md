# Governança de Nomenclatura

## Propósito
Esta regra define como convenções de nomenclatura são introduzidas, mantidas e propagadas neste repositório.

---

## Introdução de Convenções

Convenções de nomenclatura podem ser introduzidas quando o usuário:
- Definir explicitamente uma convenção de nomes
- Escolher um estilo de nomenclatura durante decisão técnica
- Estabelecer terminologia de domínio que implique nomenclatura

Quando uma nova convenção for introduzida:
1. Registrar em `Instructions/architecture/naming-conventions.md`
2. Se envolver terminologia de domínio, registrar também em `Instructions/glossary/ubiquitous-language.md`
3. Verificar se a convenção conflita com convenções existentes

---

## Propagação de Mudanças de Nomenclatura

Quando uma convenção de nomenclatura for alterada:
1. Atualizar `Instructions/architecture/naming-conventions.md`
2. Avaliar impacto em:
   - `Instructions/glossary/ubiquitous-language.md`
   - Cenários BDD existentes
   - Contratos existentes
   - Código existente
   - Artefatos de infraestrutura
3. Propagar a mudança para todos os artefatos afetados
4. Registrar a mudança como decisão se for significativa

---

## Distinção entre Terminologia de Negócio e Nomenclatura Técnica

- **Terminologia de negócio** pertence ao glossário (`Instructions/glossary/ubiquitous-language.md`) e deve ser usada consistentemente em BDD, contratos, regras de negócio e interfaces
- **Nomenclatura técnica** pertence a `Instructions/architecture/naming-conventions.md` e governa nomes de arquivos, pastas, variáveis, classes, funções, endpoints, schemas, etc.
- Mudanças em terminologia de negócio devem ser propagadas para a nomenclatura técnica quando afetarem nomes visíveis no código
- Mudanças em nomenclatura técnica **não devem** alterar significado de termos de negócio

---

## Consistência Terminológica

Para manter consistência entre artefatos:
- Usar os termos do glossário em todo o repositório
- Não criar sinônimos não autorizados
- Quando um termo for usado pela primeira vez, verificar se ele existe no glossário
- Se não existir e for relevante: registrar no glossário antes de usar

---

## Prevenção de Deriva Vocabular

- Não usar termos diferentes para o mesmo conceito em artefatos diferentes
- Se dois artefatos usarem termos diferentes para o mesmo conceito, corrigir e padronizar
- Registrar termos proibidos no glossário quando houver risco de confusão
- Reportar ao usuário quando detectar inconsistência terminológica

---

## Documentos Relacionados
- [Instructions/architecture/naming-conventions.md](../../Instructions/architecture/naming-conventions.md)
- [Instructions/glossary/ubiquitous-language.md](../../Instructions/glossary/ubiquitous-language.md)
- [change-propagation.md](./change-propagation.md)
