Feature: Disponibilidad de las funciones y datos de forma indefinida
    Scenario Outline: Acceso continuo
        Given el usuario desea utilizar las funciones del sistema
        When el usuario acceda al sistema con "<cuenta>"
        Then el sistema se encuentra "<estado>"

        Examples:
            | cuenta  | estado     |
            | Usuario | Disponible |
            | Admin   | Disponible |

    Scenario Outline: Disponibilidad de base de datos
        Given el usuario realiza una "<consulta>"
        When el sistema accede a la base de datoos
        Then la base de datos se encuentra "<estado>"

        Examples:
            | consulta | estado     |
            | SELECT   | Disponible |
            | UPDATE   | Disponible |

    Scenario Outline: Monitoreo IA
        Given los "<serviciosIA>" están activos
        When ocurre un fallo
        Then el sistema reporta "<incidencias>" a técnicos

        Examples:
            | serviciosIA | incidencias |
            | Servicio1   | Reportadas  |
            | Servicio2   | Reportadas  |