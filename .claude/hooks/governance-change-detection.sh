#!/bin/bash

# =============================================================================
# governance-change-detection.sh
# =============================================================================
#
# PROPÓSITO:
#   Detectar quando arquivos de governança são modificados. Abrange alterações em:
#   - Instructions/
#   - .claude/rules/
#   - open-questions.md
#   - assumptions-log.md
#
# INTENÇÃO DE GATILHO:
#   Pre-commit ou post-commit hook. Deve ser disparado sempre que um commit
#   incluir alterações em arquivos de governança, para garantir visibilidade
#   sobre essas mudanças.
#
# COMPORTAMENTO REFORÇADO:
#   Rastreabilidade de mudanças na governança. Toda alteração em artefatos de
#   governança deve ser detectada e sinalizada para que a equipe tenha
#   consciência do impacto.
#
# POR QUE É PLACEHOLDER:
#   Este script é um placeholder porque a stack tecnológica do projeto ainda
#   não foi definida. Sem conhecer o ferramental concreto (linguagem, framework,
#   CI/CD, ferramentas de linting), não é possível implementar verificações
#   reais. O script existe para documentar a intenção e servir de ponto de
#   partida quando a stack se tornar concreta.
#
# COMO ADAPTAR QUANDO A STACK FOR DEFINIDA:
#   1. Substituir o echo informativo por lógica real de detecção de arquivos
#      alterados (ex.: git diff --cached --name-only | grep ...).
#   2. Integrar com o sistema de CI/CD escolhido para emitir alertas ou
#      bloquear commits conforme a política da equipe.
#   3. Considerar integração com ferramentas de notificação (Slack, e-mail,
#      etc.) para avisar sobre mudanças em governança.
#   4. Ajustar os caminhos monitorados conforme a estrutura real do projeto.
# =============================================================================

echo "[PLACEHOLDER] governance-change-detection: Este hook detectará mudanças em arquivos de governança (Instructions/, .claude/rules/, open-questions.md, assumptions-log.md). Ainda não implementado — aguardando definição de stack."

exit 0
