Feature: Tutoriales y guías

    Scenario Outline: Acceso a tutoriales
        Given que el usuario accede a "<tutoriales>"
        When carga la sección
        Then visualiza la "<lista de videos>"

        Examples:
            | tutoriales | lista de videos                  |
            | Tutoriales | Registro, Comparaciones, Chat IA |

    Scenario Outline: Reproducción de videos
        Given que el usuario selecciona "<video>"
        When inicia la reproducción
        Then el sistema reproduce el "<contenido>"

        Examples:
            | video       | contenido                  |
            | Registro    | Cómo registrarse en la app |
            | Comparación | Cómo comparar candidatos   |
            | Chat IA     | Cómo usar el chat de IA    |

    Scenario Outline: Cobertura de funcionalidades
        Given que el usuario revisa "<tutoriales>"
        When analiza el catálogo
        Then encuentra tutorial sobre "<funcion>"

        Examples:
            | tutoriales | funcion       |
            | Tutoriales | Registro      |
            | Tutoriales | Comparaciones |
            | Tutoriales | Chat IA       |
`