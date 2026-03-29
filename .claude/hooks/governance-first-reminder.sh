#!/bin/bash

# =============================================================================
# governance-first-reminder.sh
# =============================================================================
#
# PROPÓSITO:
#   Lembrar que a governança deve ser consultada e/ou atualizada antes de
#   qualquer implementação. Se um commit altera código sem alterar artefatos
#   em Instructions/, este hook deve emitir um aviso.
#
# INTENÇÃO DE GATILHO:
#   Pre-commit hook. Deve ser disparado antes de commits que alterem código
#   sem alterar simultaneamente arquivos em Instructions/, sinalizando que
#   a política de "governança primeiro" pode não estar sendo seguida.
#
# COMPORTAMENTO REFORÇADO:
#   Política de "governança primeiro". A documentação de governança deve
#   refletir decisões antes que elas sejam traduzidas em código. Isso evita
#   implementações desalinhadas com princípios e restrições registrados.
#
# POR QUE É PLACEHOLDER:
#   Este script é um placeholder porque a stack tecnológica do projeto ainda
#   não foi definida. Sem saber quais tipos de arquivo constituem "código"
#   no projeto, não é possível distinguir alterações de governança de
#   alterações de implementação. O script documenta a intenção para
#   implementação futura.
#
# COMO ADAPTAR QUANDO A STACK FOR DEFINIDA:
#   1. Definir quais extensões e diretórios constituem "código" no projeto
#      (ex.: .py, .ts, .java, src/, lib/).
#   2. Implementar verificação via git diff --cached para identificar se
#      o commit inclui alterações de código sem alterações em Instructions/.
#   3. Decidir se o hook deve bloquear o commit ou apenas emitir aviso.
#   4. Considerar exceções legítimas (ex.: correções de typo, refatorações
#      puramente técnicas sem impacto arquitetural).
# =============================================================================

echo "[PLACEHOLDER] governance-first-reminder: Este hook lembrará que a governança deve ser consultada/atualizada antes da implementação. Ainda não implementado — aguardando definição de stack."

exit 0
