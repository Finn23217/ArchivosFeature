Feature: Mantenimiento y actualización de seguridad mensual

    Scenario Outline: Programación mensual
        Given que el sistema se encuentra en producción
        When inicia el periodo "<mes>"
        Then se programa una ventana de mantenimiento preventivo

        Examples:
            | mes     |
            | Enero   |
            | Febrero |
            | Marzo   |

    Scenario Outline: Análisis de seguridad
        Given que se ejecuta una ventana de mantenimiento
        When se realiza una auditoría de seguridad
        Then se utilizan herramientas SAST para analizar vulnerabilidades

        Examples:
            | herramienta |
            | SonarQube   |
            | Checkmarx   |
            | Fortify     |

    Scenario Outline: Registro de mantenimiento
        Given que el mantenimiento ha finalizado
        When concluye el análisis técnico
        Then se genera el reporte "<reporte>"

        Examples:
            | reporte                |
            | Auditoría Enero 2027   |
            | Auditoría Febrero 2027 |
            | Auditoría Marzo 2027   |