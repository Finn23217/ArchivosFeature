Feature: Preguntas frecuentes

    Scenario Outline: Visualizar lista de preguntas
        Given que el usuario accede a "<FAQ>"
        When carga la pantalla
        Then se muestran las "<preguntas_frecuentes>"

        Examples:
            | FAQ                  | preguntas_frecuentes |
            | Preguntas frecuentes | 10                   |

    Scenario Outline: Buscar preguntas
        Given que el usuario busca "<consulta>"
        When ejecuta la búsqueda
        Then visualiza "<preguntas_relacionadas>"

        Examples:
            | consulta          | preguntas_relacionadas |
            | recuperar acceso  | 2                      |
            | agregar favoritos | 1                      |

    Scenario Outline: Visualizar detalle
        Given que el usuario selecciona "<pregunta>"
        When hace clic
        Then visualiza su "<respuesta>"

        Examples:
            | pregunta                 | respuesta                                     |
            | ¿Cómo recuperar acceso?  | Sigue los pasos de recuperación de contraseña |
            | ¿Cómo agregar favoritos? | Haz clic en el ícono de estrella              |

    Scenario Outline: Búsqueda semántica
        Given que el usuario busca "<consulta>"
        When el sistema analiza la consulta
        Then muestra "<resultado>" relacionado

        Examples:
            | consulta         | resultado                  |
            | entrar cuenta    | inicio de sesión           |
            | recuperar acceso | recuperación de contraseña |

    Scenario Outline: Claridad de contenido
        Given que existe una respuesta "<respuesta_FAQ>"
        When el usuario la revisa
        Then contiene "<caracteristica>"

        Examples:
            | respuesta_FAQ                                 | caracteristica  |
            | Sigue los pasos de recuperación de contraseña | clara y concisa |
            | Haz clic en el ícono de estrella              | clara y concisa |