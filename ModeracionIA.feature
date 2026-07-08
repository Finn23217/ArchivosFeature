Feature: Moderación automática por IA

    Scenario Outline: Análisis de mensajes
        Given que el usuario escribe "<mensaje>"
        When intenta publicarlo
        Then la IA lo analiza antes de enviarlo
        And retorna "<analisis>"

        Examples:
            | mensaje             | analisis            |
            | Buen candidato      | Mensaje aprobado    |
            | No estoy de acuerdo | Análisis completado |

    Scenario Outline: Bloqueo de contenido inapropiado
        Given que existe un mensaje ofensivo
        When la IA detecta "<tipo>"
        Then bloquea la publicación
        And retorna "<bloqueo>"

        Examples:
            | tipo              | bloqueo             |
            | Insulto           | Contenido bloqueado |
            | Discurso ofensivo | Contenido bloqueado |

    Scenario Outline: Advertencia
        Given que el sistema bloquea el "<mensaje>"
        When detecta contenido indebido
        Then muestra la advertencia "<advertencia>"

        Examples:
            | mensaje            | advertencia                         |
            | Contenido ofensivo | Este mensaje no puede ser publicado |
            | Insulto directo    | Este mensaje no puede ser publicado |