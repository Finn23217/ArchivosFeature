Feature: Comunidades de debate político

    Scenario Outline: Unirse a comunidad
        Given que existe la comunidad "<comunidad>"
        When el usuario selecciona unirse
        Then el sistema lo agrega a la comunidad

        Examples:
            | comunidad             |
            | Partido Verde         |
            | Jóvenes por el Cambio |

    Scenario Outline: Listar comunidades
        Given que el usuario se encuentra registrado
        When accede a comunidades
        Then visualiza "<cantidad>" comunidades activas

        Examples:
            | cantidad |
            | 1        |
            | 5        |
            | 10       |

    Scenario Outline: Salir de comunidad
        Given que el usuario pertenece a "<comunidad>"
        When selecciona salir
        Then el sistema elimina su membresía

        Examples:
            | comunidad     |
            | Partido Verde |