Feature: Cumplimiento de promesas electorales

    Scenario Outline: Visualizar promesas
        Given que el usuario accede al "<candidato>"
        When consulta "<promesas>"
        Then visualiza el estado "<estado>"

        Examples:
            | candidato   | promesas | estado      |
            | Candidato A | 5        | cumplidas   |
            | Candidato B | 3        | incumplidas |

    Scenario Outline: Ver fuentes
        Given que el usuario visualiza una promesa de "<candidato>"
        When consulta "<detalles>" de la promesa
        Then se muestra la fuente "<fuente>"

        Examples:
            | candidato   | detalles | fuente                  |
            | Candidato A | 1        | Registro Civil          |
            | Candidato B | 2        | Tribunal Electoral      |
            | Candidato A | 3        | Ministerio de Educación |

    Scenario Outline: Filtrar promesas
        Given que existen múltiples promesas del candidato "<candidato>"
        When filtra por "<categoria>"
        Then el sistema actualiza la lista mostrando "<resultado>"

        Examples:
            | candidato   | categoria | resultado |
            | Candidato A | Educación | 2         |
            | Candidato B | Salud     | 1         |