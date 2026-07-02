Feature: Selección de candidatos para comparación
    Scenario Outline: Selección válida
        Given el usuario selecciona candidatos
        When selecciona entre 2 y 5
        Then el sistema permite muestra "<comparacion>"

        Examples:
            | comparacion             |
            | Diferencias candidatoos |

    Scenario Outline: Selección inválida
        Given el usuario selecciona candidatos
        When selecciona menos de 2 o mas de 5
        Then el sistema muestra "<advertencia>"

        Examples:
            | advertencia        |
            | Selección inválida |

    Scenario Outline: Visualizar la comparación
        Given el usuario ingresa a la función de comparar
        When el usuario selecciona candidatos
        Then el sistema muestra "<resultado>" de la comparacion de los candidatos

        Examples:
            | resultado                 |
            | Diferencias de candidatos |
