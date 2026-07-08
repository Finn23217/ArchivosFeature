Feature: Comunidades de debate político

    Scenario Outline: Unirse a comunidad
        Given que existe la comunidad
        When el usuario selecciona unirse a "<comunidad>"
        Then el sistema lo agrega a la comunidad
        And muestra un mensaje de "<agregado>"

        Examples:
            | comunidad             | agregado |
            | Partido Verde         | exitoso  |
            | Jóvenes por el Cambio | exitoso  |

    Scenario Outline: Listar comunidades
        Given que el usuario se encuentra registrado
        When accede a "<seccion>" de comunidades
        Then visualiza "<cantidad>" comunidades activas

        Examples:
            | sección    | cantidad |
            | principal  | 1        |
            | principal  | 5        |
            | principal  | 10       |

    Scenario Outline: Salir de comunidad
        Given que el usuario pertenece a comunidad
        When selecciona salir de "<comunidad>"
        Then el sistema elimina su membresía "<eliminado>"

        Examples:
            | comunidad     | eliminado |
            | Partido Verde | exitoso   |