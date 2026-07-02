Feature: Descargar la comparación entre los candidatos
    Scenario Outline: Descargar PDF
        Given el usuario visualiza la comparación
        When el usuarios presiona el boton de descargar en PDF
        Then el sistema descarga el "<archivo>"

        Examples:
            | archivo         |
            | Comparacion.pdf |

    Scenario Outline: Descargar Word
        Given que el usuario visualiza la comparación
        When selecciona descargar en Word
        Then el sistema descarga el "<archivo>"

        Examples:
            | archivo         |
            | Comparacion.doc |

    Scenario Outline: Validación de tamaño
        Given el usuario presiona el boton de descarga
        When el archivo supera los 3 MB
        Then el sistema muestra un mensaje de error "<mensaje>"

        Examples:
            | mensaje                        |
            | El archivo es demasiado grande |