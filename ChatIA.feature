Feature: Chat de consultas con IA

    Scenario Outline: Abrir chat
        Given el usuario accede al chat
        When el usuario abre la "<pestaña>"
        Then el sistema muestra "<ventana>" de conversación

        Examples:
            | pestaña | ventana          |
            | Chat    | ventana de chat  |
            | Ayuda   | ventana de ayuda |

    Scenario Outline: Respuesta IA
        Given el usuario realiza la consulta "<consulta>"
        When el sistema la procesa
        Then responde en menos de 15 segundos
        And muestra la "<respuesta>" al usuario

        Examples:
            | consulta                     | respuesta                 |
            | ¿Qué propone el candidato A? | Propuesta del candidato A |
            | Resumen del partido B        | Resumen del partido B     |

    Scenario Outline: Validación de sesgo
        Given el usuario solicita una respuesta
        And la IA genera una respuesta
        When el sistema la evalúa
        Then elimina "<sesgo>"
        And muestra la "<respuesta>" sin sesgo

        Examples:
            | sesgo      | respuesta                      |
            | político   | Respuesta sin sesgo político   |
            | ideológico | Respuesta sin sesgo ideológico |

    Scenario Outline: Mostrar fuentes
        Given el usuario solicita información
        When el sistema genera la respuesta
        And el sistema identifica las "<fuentes>" utilizadas
        Then muestra "<cantidad>" fuentes

        Examples:
            | fuentes                  | cantidad |
            | Registro Civil, Tribunal | 2        |
            | Ministerio, ONPE         | 2        |

    Scenario Outline: Pocas fuentes
        Given una respuesta contiene "<cantidad>" fuentes
        When el sistema detecta pocas fuentes
        Then el sistema muestra un mensaje "<ambigüedad>"

        Examples:
            | cantidad | ambigüedad                             |
            | 1        | Puede haber ambigüedad en la respuesta |
            | 0        | No se encontraron fuentes confiables   |
