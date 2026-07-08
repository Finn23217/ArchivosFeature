Feature: Visualización de fuentes verificadas

    Scenario Outline: Mostrar fuente
        Given que el usuario ingresa la "<fuente>"
        When el sistema presenta datos
        Then el usuario visualiza la "<cantidad_fuente>"

        Examples:
            | fuente   | cantidad_fuente |
            | JNE      | 10              |
            | ONPE     | 15              |
            | Congreso | 20              |

    Scenario Outline: Diferenciación visual
        Given que existen fuentes verificadas
        When el sistema muestra la lista de "<fuentes>"
        Then las fuentes verificadas aparecen con la etiqueta "<etiqueta>"

        Examples:
            | fuentes  | etiqueta   |
            | JNE      | Verificada |
            | ONPE     | Verificada |
            | Congreso | Verificada |

    Scenario Outline: Acceso a la fuente
        Given que el usuario visualiza la fuente "<fuente>"
        When selecciona la "<etiqueta>"
        Then accede al "<enlace_original>"

        Examples:
            | fuente   | etiqueta   | enlace_original              |
            | JNE      | Verificada | https://www.jne.gob.pe/      |
            | ONPE     | Verificada | https://www.onpe.gob.pe/     |
            | Congreso | Verificada | https://www.congreso.gob.pe/ |