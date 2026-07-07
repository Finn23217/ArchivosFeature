Feature: Chat de consultas con IA

    Scenario: Abrir chat
        Given que el usuario accede al chat
        When abre la pestaña
        Then el sistema muestra la ventana de conversación

    Scenario Outline: Respuesta IA
        Given que el usuario realiza la consulta "<consulta>"
        When el sistema la procesa
        Then responde en menos de 15 segundos

        Examples:
            | consulta                     |
            | ¿Qué propone el candidato A? |
            | Resumen del partido B        |

    Scenario Outline: Validación de sesgo
        Given que la IA genera una respuesta
        When el sistema la evalúa
        Then elimina "<sesgo>"

        Examples:
            | sesgo      |
            | político   |
            | ideológico |

    Scenario Outline: Mostrar fuentes
        Given que existe una respuesta
        When contiene fuentes
        Then muestra "<cantidad>" fuentes

        Examples:
            | cantidad |
            | 2        |
            | 3        |
            | 5        |

    Scenario Outline: Pocas fuentes
        Given que una respuesta contiene "<cantidad>" fuentes
        When se muestra al usuario
        Then indica posible ambigüedad

        Examples:
            | cantidad |
            | 0        |
            | 1        |
