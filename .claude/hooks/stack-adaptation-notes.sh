#!/bin/bash

# =============================================================================
# stack-adaptation-notes.sh
# =============================================================================
#
# PROPÓSITO:
#   Registrar notas quando hooks precisarem ser adaptados para uma stack
#   tecnológica específica. Este é um META-HOOK: ele existe para lembrar
#   que todos os outros hooks neste diretório são placeholders e precisam
#   ser adaptados quando a stack for definida.
#
# INTENÇÃO DE GATILHO:
#   Quando a stack tecnológica for definida. Deve ser disparado manualmente
#   ou automaticamente quando decisões de stack forem registradas em
#   Instructions/architecture/ (ex.: novo ADR definindo linguagem, framework,
#   ou ferramental).
#
# COMPORTAMENTO REFORÇADO:
#   Evolução dos hooks conforme o projeto amadurece. Hooks placeholder não
#   devem permanecer indefinidamente — devem ser convertidos em verificações
#   reais assim que a stack permitir.
#
# NOTA ESPECIAL:
#   Este hook é um meta-hook. Ele não reforça uma regra de governança
#   diretamente, mas sim lembra que os demais hooks precisam evoluir.
#   Quando a stack for definida, este hook deve:
#   - Listar todos os hooks placeholder restantes
#   - Sugerir adaptações baseadas na stack escolhida
#   - Eventualmente ser removido quando todos os hooks forem implementados
#
# POR QUE É PLACEHOLDER:
#   Este script é um placeholder porque a stack tecnológica do projeto ainda
#   não foi definida. Como meta-hook, ele só pode gerar recomendações
#   concretas quando souber qual stack foi escolhida.
#
# COMO ADAPTAR QUANDO A STACK FOR DEFINIDA:
#   1. Ler a stack definida em Instructions/architecture/technical-overview.md.
#   2. Para cada hook placeholder, gerar recomendações específicas de
#      implementação baseadas na stack (ex.: usar ESLint para JS, pytest
#      para Python, etc.).
#   3. Listar ferramentas e bibliotecas recomendadas para cada verificação.
#   4. Após todos os hooks serem implementados, este meta-hook pode ser
#      removido ou convertido em um verificador de saúde dos hooks.
#   5. Considerar manter um registro de adaptações realizadas para
#      rastreabilidade.
# =============================================================================

echo "[PLACEHOLDER] stack-adaptation-notes: Este é um META-HOOK. Ele lembra que todos os hooks placeholder neste diretório precisam ser adaptados quando a stack tecnológica for definida."
echo ""
echo "Hooks placeholder que precisam ser adaptados:"
echo "  - governance-change-detection.sh"
echo "  - governance-first-reminder.sh"
echo "  - inconsistency-check.sh"
echo "  - coherence-validation.sh"
echo "  - ambiguity-check.sh"
echo "  - question-logging.sh"
echo "  - snippet-tracking.sh"
echo "  - stack-adaptation-notes.sh (este meta-hook)"
echo ""
echo "Quando a stack for definida, adapte cada hook com verificações reais."

exit 0
