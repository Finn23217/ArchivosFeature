Feature: Reportar problemas

    Scenario Outline: Registrar reporte
        Given que el usuario accede a reportar problemas
        When registra "<descripcion>"
        Then el sistema genera el reporte

        Examples:
            | descripcion                |
            | Error al iniciar sesión    |
            | Error al cargar candidatos |

    Scenario Outline: Almacenamiento
        Given que se envía un reporte
        When el sistema procesa la solicitud
        Then almacena el reporte con ID "<id>"

        Examples:
            | id      |
            | REP-001 |
            | REP-002 |

    Scenario Outline: Comunicación por correo
        Given que se registró un reporte
        When finaliza el proceso
        Then envía correo a "<correo>"

        Examples:
            | correo           |
            | usuario@test.com |