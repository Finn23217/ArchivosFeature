Feature: Visualización de propuestas de los candidatos
    Scenario Outline: Orden cronológico
        Given el usuario visualiza las propuestas de un candidato
        When el usuarion selecciona la opcion ordenar por "<fecha>"
        Then el sistema muestra "<propuestas>" en orden cronológico

        Examples:
            | fecha         | propuestas               |
            | más recientes | Propuesta A, Propuesta B |
            | más antiguas  | Propuesta C, Propuesta D |

    Scenario Outline: Orden por relevancia
        Given el usuario visualiza las propuestas de un candidato
        When el usuarion selecciona la opcion ordenar por "<relevancia>"
        Then el sistema muestra "<propuestas>" según "<relevancia>" en el plan de gobierno del candidato

        Examples:
            | relevancia | propuestas               |
            | alta       | Propuesta A, Propuesta B |
            | baja       | Propuesta C, Propuesta D |

    Scenario Outline: Visualización resumida
        Given el usuario consulta las propuestas de un candidato
        When el sistema recopila "<propuestas>" del candidatos
        Then el sistema muestra "<resumen>" de las propuestas del candidato
        And el sistema genera una infografia del "<resumen>" de las propuestas del candidato

        Examples:
            | propuestas               | resumen                    |
            | Propuesta A, Propuesta B | Resumen de Propuesta A y B |
            | Propuesta C, Propuesta D | Resumen de Propuesta C y D |