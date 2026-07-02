Feature: Soporte de picos de usuarios
    Scenario Outline: Usuarios concurrentes
        Given existen múltiples usuarios activos
        When el sistema alcanza "<cantidad_usuarios>" usuarios concurrentes
        Then el sistema mantiene su funcionamiento estable

        Examples:
            | cantidad_usuarios |
            | 100               |
            | 500               |
            | 1000              |

    Scenario Outline: Disponibilidad continua
        Given el sistema presenta alta demanda de usuarios
        When los "<cantidad_usuarios>" usuarios intentan acceder
        Then el sistema permanece disponible

        Examples:
            | cantidad_usuarios |
            | 100               |
            | 500               |
            | 1000              |

    Scenario Outline: Rendimiento en alta carga
        Given el sistema presenta una alta carga de usuarios
        When el usuario navega en "<funciones>" del sistema
        Then las pantallas de "<funciones>" cargan en menos de 5 segundos

        Examples:
            | funciones                 |
            | inicio de sesión          |
            | búsqueda de candidatos    |
            | comparacion de candidatos |