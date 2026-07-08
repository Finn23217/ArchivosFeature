Feature: Latencia de consultas

    Scenario Outline: Tiempo de respuesta IA
        Given que el usuario realiza una consulta a la IA
        When solicita "<consulta>"
        Then el sistema genera "<respuesta>" en menos de 15 segundos

        Examples:
            | consulta                                | respuesta    |
            | Propuestas de educación del candidato A | la respuesta |
            | Historial político del candidato B      | la respuesta |
            | Comparación de planes de gobierno       | la respuesta |

    Scenario Outline: Respuestas concisas
        Given que la IA genera contenido
        When muestra una respuesta para "<tema>"
        Then la respuesta es "<respuesta_corta>" y clara

        Examples:
            | tema                                    | respuesta_corta |
            | Propuestas de educación del candidato A | Sí              |
            | Historial político del candidato B      | Sí              |
            | Comparación de planes de gobierno       | Sí              |

    Scenario Outline: Fluidez de navegación
        Given que el usuario interactúa con la aplicación
        When accede a la funcionalidad "<funcionalidad>"
        Then el sistema mantiene una navegación "<estado_navegacion>" sin demoras perceptibles

        Examples:
            | funcionalidad                               | estado_navegacion |
            | Consulta de propuestas de educación         | fluida            |
            | Acceso a historial político del candidato B | fluida            |
            | Comparación de planes de gobierno           | fluida            |