Feature: Preguntas frecuentes

    Scenario: Visualizar lista de preguntas
        Given que el usuario accede a FAQ
        When carga la pantalla
        Then se muestran las preguntas frecuentes

    Scenario Outline: Buscar preguntas
        Given que el usuario busca "<consulta>"
        When ejecuta la búsqueda
        Then visualiza preguntas relacionadas

        Examples:
            | consulta       |
            | contraseña     |
            | favoritos      |
            | notificaciones |

    Scenario Outline: Visualizar detalle
        Given que el usuario selecciona "<pregunta>"
        When hace clic
        Then visualiza su respuesta

        Examples:
            | pregunta                       |
            | ¿Cómo recuperar mi contraseña? |
            | ¿Cómo agregar favoritos?       |

    Scenario Outline: Búsqueda semántica
        Given que el usuario busca "<consulta>"
        When el sistema analiza la consulta
        Then muestra "<resultado>" relacionado

        Examples:
            | consulta         | resultado                  |
            | entrar cuenta    | inicio de sesión           |
            | recuperar acceso | recuperación de contraseña |

    Scenario Outline: Claridad de contenido
        Given que existe una respuesta FAQ
        When el usuario la revisa
        Then contiene "<caracteristica>"

        Examples:
            | caracteristica    |
            | Pasos claros      |
            | Descripción breve |