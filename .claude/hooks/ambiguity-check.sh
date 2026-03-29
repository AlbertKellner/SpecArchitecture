#!/bin/bash

# =============================================================================
# ambiguity-check.sh
# =============================================================================
#
# PROPÓSITO:
#   Verificar se existem dúvidas abertas bloqueantes antes de permitir
#   implementação. Consultar open-questions.md para identificar questões
#   marcadas como bloqueantes que ainda não foram resolvidas.
#
# INTENÇÃO DE GATILHO:
#   Pre-commit. Deve ser disparado antes de commits de implementação para
#   garantir que não se está codificando sobre ambiguidades não resolvidas.
#
# COMPORTAMENTO REFORÇADO:
#   Tratamento de ambiguidade antes de implementação. Implementar sobre
#   dúvidas não resolvidas gera retrabalho. Este hook visa impedir que
#   código seja commitado enquanto houver questões bloqueantes em aberto.
#
# POR QUE É PLACEHOLDER:
#   Este script é um placeholder porque a stack tecnológica do projeto ainda
#   não foi definida. A lógica de parsing de open-questions.md para
#   identificar questões bloqueantes depende do formato adotado para esse
#   arquivo e das convenções de marcação de status.
#
# COMO ADAPTAR QUANDO A STACK FOR DEFINIDA:
#   1. Definir o formato de marcação de questões bloqueantes em
#      open-questions.md (ex.: tag [BLOQUEANTE], campo de status, etc.).
#   2. Implementar parsing do arquivo para detectar questões bloqueantes
#      não resolvidas.
#   3. Decidir se o hook deve bloquear o commit ou apenas emitir aviso.
#   4. Considerar permitir bypass explícito com justificativa registrada
#      (ex.: --no-verify com log de motivo).
#   5. Relacionar questões bloqueantes com áreas de código afetadas,
#      se possível.
# =============================================================================

echo "[PLACEHOLDER] ambiguity-check: Este hook verificará se existem dúvidas abertas bloqueantes (open-questions.md) antes de permitir implementação. Ainda não implementado — aguardando definição de stack."

exit 0
