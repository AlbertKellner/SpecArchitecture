#!/bin/bash

# =============================================================================
# snippet-tracking.sh
# =============================================================================
#
# PROPÓSITO:
#   Verificar se snippets canônicos referenciados em documentos de governança
#   ainda estão alinhados com as implementações reais. Detectar quando código
#   diverge dos snippets normativos registrados.
#
# INTENÇÃO DE GATILHO:
#   Post-commit para alterações em código que referenciem snippets. Deve ser
#   disparado quando arquivos de implementação que possuem snippets canônicos
#   correspondentes forem modificados.
#
# COMPORTAMENTO REFORÇADO:
#   Preservação e rastreabilidade de snippets normativos. Snippets canônicos
#   servem como referência de implementação correta. Quando o código real
#   diverge do snippet, um dos dois precisa ser atualizado.
#
# POR QUE É PLACEHOLDER:
#   Este script é um placeholder porque a stack tecnológica do projeto ainda
#   não foi definida. A lógica de comparação entre snippets e código real
#   depende da linguagem de programação, da estrutura de diretórios e do
#   formato de referência dos snippets.
#
# COMO ADAPTAR QUANDO A STACK FOR DEFINIDA:
#   1. Definir onde snippets canônicos são armazenados e como são
#      referenciados (ex.: comentários no código, links em documentos).
#   2. Implementar comparação entre snippet registrado e código atual.
#   3. Definir tolerância para divergências (ex.: formatação vs. lógica).
#   4. Considerar ferramentas de diff semântico se disponíveis para a
#      linguagem escolhida.
#   5. Integrar com CI para relatórios de alinhamento de snippets.
# =============================================================================

echo "[PLACEHOLDER] snippet-tracking: Este hook verificará se snippets canônicos referenciados ainda estão alinhados com implementações reais. Ainda não implementado — aguardando definição de stack."

exit 0
