Feature: Soporte de picos de usuarios
    Scenario Outline: Usuarios concurrentes
        Given existen múltiples usuarios activos
        When el sistema alcanza "<cantidad_usuarios>" usuarios concurrentes
        Then el sistema mantiene su "<funcionamiento_estable>"

        Examples:
            | cantidad_usuarios | funcionamiento_estable |
            | 100               | estable                |
            | 500               | estable                |
            | 1000              | estable                |

    Scenario Outline: Disponibilidad continua
        Given el sistema presenta alta demanda de usuarios
        When los "<cantidad_usuarios>" usuarios intentan acceder
        Then el sistema permanece "<estado>"

        Examples:
            | cantidad_usuarios | estado     |
            | 200               | disponible |
            | 600               | disponible |
            | 1200              | disponible |

    Scenario Outline: Rendimiento en alta carga
        Given el sistema presenta una alta carga de usuarios
        When el usuario navega en "<funciones>" del sistema
        Then las pantallas de "<funciones>" cargan en "<tiempo_carga>" menor de 2 segundos

        Examples:
            | funciones     | tiempo_carga |
            | Comparación   | 1.5 segundos |
            | Resultados    | 1.8 segundos |
            | Configuración | 1.2 segundos |