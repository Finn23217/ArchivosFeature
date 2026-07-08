Feature: Descargar la comparación entre los candidatos
    Scenario Outline: Descargar PDF
        Given el usuario visualiza la comparación
        When el usuario presiona el boton de descargar en "<formato>"
        Then el sistema descarga el "<archivo>"

        Examples:
            | formato | archivo         |
            | PDF     | Comparacion.pdf |

    Scenario Outline: Descargar Word
        Given que el usuario visualiza la comparación
        When el usuario selecciona descargar en "<formato>"
        Then el sistema descarga el "<archivo>"

        Examples:
            | formato | archivo         |
            | Word    | Comparacion.doc |

    Scenario Outline: Validación de tamaño
        Given el usuario presiona el boton de descarga
        When el archivo supera los "<tamano>"
        Then el sistema muestra un mensaje de error "<mensaje>"

        Examples:
            | tamano | mensaje                        |
            | 3 MB   | El archivo es demasiado grande |