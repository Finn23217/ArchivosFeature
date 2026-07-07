Feature: Latencia de consultas

    Scenario Outline: Tiempo de respuesta IA
        Given que el usuario realiza una consulta a la IA
        When solicita "<consulta>"
        Then el sistema genera una respuesta en menos de 15 segundos

        Examples:
            | consulta                                |
            | Propuestas de educación del candidato A |
            | Historial político del candidato B      |
            | Comparación de planes de gobierno       |

    Scenario Outline: Respuestas concisas
        Given que la IA genera contenido
        When muestra una respuesta para "<tema>"
        Then la respuesta es corta y clara

        Examples:
            | tema                |
            | Economía            |
            | Seguridad Ciudadana |
            | Salud               |

    Scenario Outline: Fluidez de navegación
        Given que el usuario interactúa con la aplicación
        When accede a la funcionalidad "<funcionalidad>"
        Then el sistema mantiene una navegación fluida sin demoras perceptibles

        Examples:
            | funcionalidad |
            | Inicio        |
            | Búsqueda      |
            | Tendencias    |
            | Comparación   |