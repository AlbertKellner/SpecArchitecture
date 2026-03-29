#!/bin/bash

# =============================================================================
# question-logging.sh
# =============================================================================
#
# PROPÓSITO:
#   Verificar se open-questions.md e assumptions-log.md estão sendo mantidos
#   atualizados. Detectar se dúvidas e premissas estão sendo registradas
#   conforme surgem durante o desenvolvimento.
#
# INTENÇÃO DE GATILHO:
#   Periódico ou post-commit. Pode ser disparado periodicamente (ex.: CI
#   scheduled) ou após commits para verificar se os registros de dúvidas
#   e premissas estão sendo mantidos.
#
# COMPORTAMENTO REFORÇADO:
#   Registro de dúvidas e premissas. Toda dúvida deve ser registrada em
#   open-questions.md e toda premissa em assumptions-log.md. Este hook
#   sinaliza quando esses arquivos parecem desatualizados.
#
# POR QUE É PLACEHOLDER:
#   Este script é um placeholder porque a stack tecnológica do projeto ainda
#   não foi definida. Heurísticas para detectar "desatualização" dependem
#   de métricas como frequência de commits vs. frequência de atualização
#   desses arquivos, que só fazem sentido com histórico real.
#
# COMO ADAPTAR QUANDO A STACK FOR DEFINIDA:
#   1. Definir heurísticas de "desatualização" (ex.: X commits sem alteração
#      em open-questions.md).
#   2. Verificar se open-questions.md e assumptions-log.md existem e não
#      estão vazios.
#   3. Considerar verificação de formato (ex.: entradas com data, status,
#      responsável).
#   4. Integrar com CI para relatórios periódicos sobre saúde dos registros.
#   5. Considerar notificações quando os arquivos não forem atualizados
#      por um período definido.
# =============================================================================

echo "[PLACEHOLDER] question-logging: Este hook verificará se open-questions.md e assumptions-log.md estão sendo mantidos atualizados. Ainda não implementado — aguardando definição de stack."

exit 0
