Feature: Selección de candidatos para comparación
    Scenario Outline: Selección válida
        Given el usuario ingresa a la función de comparar
        When el usuario selecciona "<candidatos>" candidatos entre 2 y 5
        Then el sistema permite muestra "<comparacion>"

        Examples:
            | candidatos | comparacion            |
            | 3          | Diferencias candidatos |

    Scenario Outline: Selección inválida
        Given el usuario ingresa a la función de comparar
        When el usuario selecciona "<candidatos_invalidos>" candidatos fuera del rango
        Then el sistema muestra "<advertencia>"

        Examples:
            | candidatos_invalidos | advertencia        |
            | 1                    | Selección inválida |

    Scenario Outline: Visualizar la comparación
        Given el usuario ingresa a la función de comparar
        When el usuario selecciona "<candidatos>" candidatos válidos
        Then el sistema muestra "<resultado>" de la comparacion de los candidatos

        Examples:
            | candidatos | resultado                 |
            | 4          | Diferencias de candidatos |
