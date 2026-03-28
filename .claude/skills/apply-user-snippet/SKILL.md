# Skill: Aplicação de Snippet do Usuário

## Nome
apply-user-snippet

## Descrição
Orienta o comportamento do assistente quando o usuário fornecer trecho de código, configuração, contrato, artefato declarativo, template, YAML, JSON, SQL, Terraform, Helm, política IAM, definição de mensageria, schema, migration ou qualquer outro fragmento técnico.

## Quando Usar
- Quando o usuário enviar trecho de código ou configuração junto com uma solicitação
- Quando o usuário colar snippet e pedir para aplicá-lo
- Quando o usuário fornecer artefato técnico como referência
- O assistente ativa esta skill automaticamente ao detectar trecho técnico na mensagem

## Entradas Esperadas
- Trecho de código, configuração ou artefato técnico fornecido pelo usuário
- Contexto da solicitação (para que o trecho será usado)
- Indicações do usuário sobre como tratar o trecho (literal, exemplo, etc.)

## Workflow Interno

### Passo 1: Classificar o trecho

Determinar a categoria com base nos sinais do usuário:

**Snippet normativo** — quando o usuário disser:
- "copie exatamente", "preserve isso", "use na íntegra", "aplique literalmente"
- "não mude", "inclua tal qual", "esse é o trecho final"
- "incluí na íntegra", "copiado integralmente", "mantido exatamente"

**Exemplo ilustrativo** — quando o usuário disser:
- "exemplo", "referência", "base", "inspiração", "algo assim", "nessa linha"
- "mais ou menos isso", "tipo isso"

**Padrão preferencial** — quando o usuário indicar:
- "quero seguir essa abordagem", "prefiro esse estilo", "use esse padrão"

**Referência contextual** — quando o trecho servir para:
- Mostrar intenção técnica, esclarecer comportamento, contextualizar requisito

**Na ausência de sinal claro:** assumir ilustrativo ou preferencial, **nunca** normativo.

### Passo 2: Aplicar conforme classificação

**Se normativo:**
- Copiar na íntegra para o local apropriado
- Apenas ajustes estritamente necessários de encaixe estrutural
- NÃO "melhorar", "otimizar", "refatorar" ou "embelezar"
- Se adaptação mínima for necessária: documentar, justificar e reportar
- Se conflitar com governança existente: registrar conflito, explicar, NÃO substituir silenciosamente

**Se ilustrativo:**
- Interpretar à luz do contexto do projeto
- Adaptar, reestruturar ou reescrever conforme necessário
- Preservar intenção técnica, não literalidade

**Se preferencial:**
- Manter abordagem e filosofia do trecho
- Adaptações permitidas com intenção principal reconhecível
- Reportar divergências relevantes

**Se contextual:**
- Usar como apoio de entendimento
- Não copiar literalmente por obrigação

### Passo 3: Registrar como canônico (quando aplicável)
Se o snippet for normativo e relevante para governança futura:
- Registrar em `Instructions/snippets/canonical-snippets.md`
- Incluir: id (SNP-NNN), data, título, intenção, classificação, escopo, regra de preservação, conteúdo

### Passo 4: Se houver dúvida sobre classificação
- Se não for claro se o trecho é normativo ou ilustrativo: registrar ambiguidade
- Perguntar ao usuário antes de implementar de forma irreversível
- Seguir `resolve-ambiguity` skill

## Saídas Esperadas
- Trecho aplicado conforme classificação
- Relatório com:
  - Classificação atribuída ao trecho
  - O que foi copiado literalmente (normativos)
  - O que foi adaptado (ilustrativos/preferenciais)
  - Adaptações mínimas feitas em normativos (se houver)
  - Conflitos detectados (se houver)
  - Registro canônico criado (se aplicável)

## Arquivos de Governança Relacionados
- [.claude/rules/snippet-handling.md](../../rules/snippet-handling.md)
- [Instructions/snippets/README.md](../../../Instructions/snippets/README.md)
- [Instructions/snippets/canonical-snippets.md](../../../Instructions/snippets/canonical-snippets.md)
- [.claude/rules/ambiguity-handling.md](../../rules/ambiguity-handling.md)

## Comportamento
- Esta skill apoia o comportamento persistente do repositório
- Não exige que o usuário invoque comandos especiais
- É ativada automaticamente quando trechos técnicos são detectados na mensagem
- Deve ser compatível com o contexto específico acumulado pelo repositório
- **Nunca substituir silenciosamente um trecho normativo por outra implementação "melhor"**
