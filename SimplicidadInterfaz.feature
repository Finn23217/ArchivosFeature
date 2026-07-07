Feature: Simplicidad de la interfaz del aplicativo

    Scenario Outline: Curva de aprendizaje
        Given que un usuario nuevo utiliza la aplicación
        When explora sus funciones principales
        Then logra comprender su uso en menos de 3 horas

        Examples:
            | perfil_usuario   |
            | Joven votante    |
            | Ciudadano adulto |

    Scenario Outline: Claridad de interfaz
        Given que el usuario visualiza botones y títulos
        When navega por la sección "<seccion>"
        Then los nombres son claros y comprensibles

        Examples:
            | seccion     |
            | Inicio      |
            | Favoritos   |
            | Tendencias  |
            | Comparación |

    Scenario Outline: Acceso a ayuda
        Given que el usuario necesita asistencia
        When busca soporte
        Then el sistema ofrece tutoriales accesibles

        Examples:
            | tipo_ayuda |
            | Tutorial   |
            | Guía       |
            | FAQ        |