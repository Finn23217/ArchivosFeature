Feature: Visualización de fuentes verificadas

    Scenario Outline: Mostrar fuente
        Given que el usuario visualiza información política
        When el sistema presenta datos
        Then visualiza la fuente "<fuente>"

        Examples:
            | fuente   |
            | JNE      |
            | ONPE     |
            | Congreso |

    Scenario Outline: Diferenciación visual
        Given que existen fuentes verificadas
        When son mostradas
        Then aparecen con la etiqueta "<etiqueta>"

        Examples:
            | etiqueta   |
            | Verificada |
            | Oficial    |

    Scenario Outline: Acceso a la fuente
        Given que el usuario visualiza la fuente "<fuente>"
        When selecciona la etiqueta
        Then accede al enlace original

        Examples:
            | fuente |
            | JNE    |
            | ONPE   |