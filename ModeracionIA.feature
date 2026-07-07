Feature: Moderación automática por IA

    Scenario Outline: Análisis de mensajes
        Given que el usuario escribe "<mensaje>"
        When intenta publicarlo
        Then la IA lo analiza antes de enviarlo

        Examples:
            | mensaje             |
            | Buen candidato      |
            | No estoy de acuerdo |

    Scenario Outline: Bloqueo de contenido inapropiado
        Given que existe un mensaje ofensivo
        When la IA detecta "<tipo>"
        Then bloquea la publicación

        Examples:
            | tipo              |
            | Insulto           |
            | Discurso ofensivo |

    Scenario Outline: Advertencia
        Given que el sistema bloquea el mensaje
        When detecta contenido indebido
        Then muestra la advertencia "<advertencia>"

        Examples:
            | advertencia                 |
            | Lenguaje ofensivo detectado |