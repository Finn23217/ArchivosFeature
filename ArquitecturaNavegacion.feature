Feature: Arquitectura de navegación principal

    Scenario Outline: Menú visible
        Given el usuario utiliza la aplicación
        When el usuario navega desde "<seccion>"
        Then el sistema muestra el menú lateral con "<opciones>"

        Examples:
            | seccion  | opciones |
            | Inicio   | inicio   |
            | Perfil   | perfil   |
            | Búsqueda | búsqueda |

    Scenario Outline: Navegación rápida
        Given el usuario accede a "<funcion>"
        When el usuario navega utilizando el menú
        Then el sistema lleva al usuario en "<clics>" clics o menos

        Examples:
            | funcion     | clics |
            | Comparación | 3     |
            | Tendencias  | 2     |
            | Favoritos   | 1     |

    Scenario Outline: Sección activa
        Given el usuario está en "<seccion>"
        When el usuario cambia de "<pantalla>"
        Then el sistema resalta la "<sección>" activa

        Examples:
            | seccion  | pantalla    | sección  |s
            | Inicio   | Perfil      | Inicio   |
            | Perfil   | Búsqueda    | Perfil   |
            | Búsqueda | Comparación | Búsqueda |