# Skill: Evolução de Governança

## Nome
evolve-governance

## Descrição
Orienta a evolução da base de instruções e governança do repositório sem perda semântica. Usada quando é necessário consolidar, reorganizar ou melhorar a clareza dos artefatos de governança.

## Quando Usar
- Quando artefatos de governança contiverem conteúdo duplicado entre documentos
- Quando seções puderem ser consolidadas para melhorar clareza
- Quando a estrutura de documentos precisar ser reorganizada
- Quando referências cruzadas estiverem desatualizadas
- Quando o repositório crescer e a governança precisar de manutenção
- O assistente pode ativar esta skill proativamente ao detectar oportunidades de melhoria

## Entradas Esperadas
- Solicitação do usuário para reorganizar, consolidar ou melhorar governança
- Detecção proativa de duplicação ou inconsistência
- Crescimento orgânico que demande reorganização

## Workflow Interno

### Passo 1: Identificar conteúdo duplicado
- Varrer os artefatos de governança em busca de:
  - Definições repetidas em documentos diferentes
  - Regras com sobreposição de escopo
  - Instruções que dizem a mesma coisa com palavras diferentes

### Passo 2: Identificar oportunidades de consolidação
- Seções que podem ser unificadas
- Documentos que podem ser reorganizados
- Referências cruzadas que substituiriam duplicação

### Passo 3: Reorganizar para melhorar clareza
- Melhorar a estrutura de seções
- Tornar instruções mais diretas e acionáveis
- Remover ambiguidade de linguagem

### Passo 4: Preservar TODO conhecimento durável
**Regra crítica:** Nunca perder informação ao reorganizar.
- Antes de remover qualquer conteúdo, verificar se ele está coberto em outro local
- Se não estiver coberto, mover para o local apropriado antes de remover do original
- Manter o significado semântico intacto mesmo quando a redação mudar

### Passo 5: Manter consistência entre documentos
- Verificar que documentos relacionados continuam coerentes após mudanças
- Atualizar todas as referências cruzadas afetadas
- Verificar que `CLAUDE.md` continua com imports válidos

### Passo 6: Atualizar referências cruzadas
- Verificar links internos em todos os documentos modificados
- Atualizar caminhos se arquivos foram movidos
- Verificar que links em `.claude/rules/` apontam para locais corretos

## Saídas Esperadas
- Artefatos consolidados sem perda de conhecimento
- Referências cruzadas atualizadas
- Relatório com: o que foi consolidado, o que foi reorganizado, o que foi removido como duplicata, o que foi preservado e onde

## Arquivos de Governança Relacionados
- Todos os arquivos em `Instructions/`
- Todos os arquivos em `.claude/rules/`
- `CLAUDE.md`
- `open-questions.md`
- `assumptions-log.md`

## Comportamento
- Esta skill apoia o comportamento persistente do repositório
- Não exige que o usuário invoque comandos especiais
- Existe para reforçar a manutenção orgânica da governança
- Deve ser compatível com o contexto específico acumulado pelo repositório
