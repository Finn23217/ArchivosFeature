Feature: Simplicidad de la interfaz del aplicativo

    Scenario Outline: Curva de aprendizaje
        Given que un usuario nuevo utiliza la aplicación con "<perfil_usuario>"
        When explora sus funciones principales
        Then logra comprender su uso basico en "<tiempo>" menor de 3 minutos

        Examples:
            | perfil_usuario | tiempo |
            | Estudiante     | 2 min  |
            | Profesional    | 1 min  |
            | Jubilado       | 3 min  |

    Scenario Outline: Claridad de interfaz
        Given que el usuario visualiza botones y títulos
        When navega por la sección "<seccion>"
        Then los nombres son claros y comprensibles como "<nombres>"

        Examples:
            | seccion        | nombres                 |
            | Menú principal | Inicio, Comparar, Ayuda |
            | Configuración  | Perfil, Preferencias    |
            | Resultados     | Diferencias, Resumen    |

    Scenario Outline: Acceso a ayuda
        Given que el usuario necesita asistencia
        When busca soporte de tipo "<tipo_ayuda>"
        Then el sistema ofrece tutoriales accesibles como "<soporte>"

        Examples:
            | tipo_ayuda | soporte                   |
            | Video      | Tutorial en video         |
            | Texto      | Guía paso a paso          |
            | Chat       | Asistencia en tiempo real |