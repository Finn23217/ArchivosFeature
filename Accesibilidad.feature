Feature: Opciones de accesibilidad

    Scenario Outline: Tamaño de texto
        Given que el usuario accede a configuración
        When selecciona "<tamano>"
        Then el sistema ajusta el texto

        Examples:
            | tamano  |
            | Pequeño |
            | Mediano |
            | Grande  |

    Scenario Outline: Alto contraste
        Given que el usuario activa el modo contraste
        When navega en la aplicación
        Then el sistema aplica "<modo>"

        Examples:
            | modo           |
            | Alto contraste |

    Scenario Outline: Compatibilidad con lector de pantalla
        Given que el usuario utiliza lector de pantalla
        When navega en "<funcion>"
        Then el sistema es compatible

        Examples:
            | funcion  |
            | Inicio   |
            | Búsqueda |
            | Perfil   |