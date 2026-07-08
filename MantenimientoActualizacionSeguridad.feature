Feature: Mantenimiento y actualización de seguridad mensual

    Scenario Outline: Programación mensual
        Given que el sistema se encuentra en producción
        When inicia el periodo "<mes>"
        Then se programa una ventana de mantenimiento preventivo "<ventana_programada>"

        Examples:
            | mes     | ventana_programada |
            | Enero   | 2024-01-15 02:00   |
            | Febrero | 2024-02-15 02:00   |
            | Marzo   | 2024-03-15 02:00   |
            | Abril   | 2024-04-15 02:00   |

    Scenario Outline: Análisis de seguridad
        Given que se ejecuta una ventana de mantenimiento
        When se realiza una auditoría de seguridad con la herramienta "<herramienta>"
        Then se genera un informe de hallazgos "<informe>"

        Examples:
            | herramienta | informe                     |
            | Nessus      | Informe de vulnerabilidades |
            | OpenVAS     | Informe de vulnerabilidades |

    Scenario Outline: Registro de mantenimiento
        Given que el mantenimiento ha finalizado y el estado es "<estado_mantenimiento>"
        When concluye el análisis técnico
        Then se genera el reporte "<reporte>"

        Examples:
            | estado_mantenimiento | reporte                          |
            | exitoso              | Reporte de mantenimiento exitoso |
            | fallido              | Reporte de mantenimiento fallido |