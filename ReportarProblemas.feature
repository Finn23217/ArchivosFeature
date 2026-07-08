Feature: Reportar problemas

    Scenario Outline: Registrar reporte
        Given que el usuario accede a reportar problemas
        When registra "<descripcion>"
        Then el sistema genera el reporte "<reporte>"

        Examples:
            | descripcion                | reporte |
            | Error al iniciar sesión    | REP-101 |
            | Error al cargar candidatos | REP-102 |

    Scenario Outline: Almacenamiento
        Given que se envía el reporte con ID "<id>"
        When el sistema procesa la solicitud
        Then almacena el reporte con ID "<id>" como "<estado>"

        Examples:
            | id      | estado     |
            | REP-001 | almacenado |
            | REP-002 | almacenado |

    Scenario Outline: Comunicación por correo
        Given que se registró el reporte con ID "<id>"
        When finaliza el proceso
        Then envía "<correo>" confirmando el reporte "<id>"

        Examples:
            | id      | correo                     |
            | REP-001 | "Reporte REP-001 recibido" |
            | REP-002 | "Reporte REP-002 recibido" |