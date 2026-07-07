Feature: Cumplimiento de promesas electorales

    Scenario Outline: Visualizar promesas
        Given que el usuario accede al candidato "<candidato>"
        When consulta promesas
        Then visualiza el estado "<estado>"

        Examples:
            | candidato   | estado     |
            | Candidato A | Cumplida   |
            | Candidato B | Incumplida |

    Scenario Outline: Ver fuentes
        Given que el usuario visualiza una promesa
        When consulta detalles
        Then se muestra la fuente "<fuente>"

        Examples:
            | fuente |
            | JNE    |
            | ONPE   |

    Scenario Outline: Filtrar promesas
        Given que existen múltiples promesas
        When filtra por "<categoria>"
        Then el sistema actualiza la lista

        Examples:
            | categoria |
            | Educación |
            | Salud     |
            | Economía  |