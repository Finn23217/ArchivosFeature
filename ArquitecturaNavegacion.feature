Feature: Arquitectura de navegación principal

    Scenario Outline: Menú visible
        Given que el usuario utiliza la aplicación
        When navega desde "<seccion>"
        Then el sistema muestra el menú lateral

        Examples:
            | seccion  |
            | Inicio   |
            | Perfil   |
            | Búsqueda |

    Scenario Outline: Navegación rápida
        Given que el usuario accede a "<funcion>"
        When navega utilizando el menú
        Then llega en "<clics>" clics o menos

        Examples:
            | funcion     | clics |
            | Comparación | 3     |
            | Tendencias  | 2     |
            | Favoritos   | 1     |

    Scenario Outline: Sección activa
        Given que el usuario está en "<seccion>"
        When cambia de pantalla
        Then el sistema resalta la sección activa

        Examples:
            | seccion  |
            | Inicio   |
            | Noticias |
            | Perfil   |