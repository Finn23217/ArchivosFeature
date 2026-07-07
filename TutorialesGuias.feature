Feature: Tutoriales y guías

    Scenario: Acceso a tutoriales
        Given que el usuario accede a tutoriales
        When carga la sección
        Then visualiza la lista de videos

    Scenario Outline: Reproducción de videos
        Given que el usuario selecciona "<video>"
        When inicia la reproducción
        Then el sistema reproduce el contenido

        Examples:
            | video         |
            | Registro      |
            | Comparaciones |
            | Chat IA       |

    Scenario Outline: Cobertura de funcionalidades
        Given que el usuario revisa tutoriales
        When analiza el catálogo
        Then encuentra tutorial sobre "<funcion>"

        Examples:
            | funcion     |
            | Registro    |
            | Comparación |
            | Tendencias  |
`