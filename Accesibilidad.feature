Feature: Opciones de accesibilidad

    Scenario Outline: Tamaño de texto
        Given el usuario accede a configuración
        When selecciona "<tamano>"
        Then el sistema ajusta el "<texto>" ejemplo

        Examples:
            | tamano  | texto          |
            | Pequeño | tamaño pequeño |
            | Mediano | tamaño mediano |
            | Grande  | tamaño grande  |

    Scenario Outline: Alto contraste
        Given el usuario ingresa a configuración
        When el usuario activa la opcion de contraste en "<modo>"
        Then el sistema aplica "<contraste>" en la interfaz

        Examples:
            | modo        | contraste        |
            | Activado    | alto contraste   |
            | Desactivado | contraste normal |

    Scenario Outline: Compatibilidad con lector de pantalla
        Given el usuario utiliza lector de pantalla
        When el usuario navega en "<funcion>"
        Then el sistema muestra "<informacion>" de la "<funcion>"

        Examples:
            | funcion           | informacion                    |
            | Menú principal    | opciones del menú principal    |
            | Configuración     | ajustes de configuración       |
            | Perfil de usuario | detalles del perfil de usuario |