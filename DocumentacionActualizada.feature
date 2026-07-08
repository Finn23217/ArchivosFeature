Feature: Documentación técnica actualizada

    Scenario Outline: Generación de reporte anual
        Given que el sistema se encuentra en operación
        When transcurre el año "<anio>"
        Then el equipo genera "<reporte_tecnico>"

        Examples:
            | anio | reporte_tecnico |
            | 2023 | Generado        |
            | 2024 | Generado        |

    Scenario Outline: Actualización por cambios
        Given que el aplicativo recibe una actualización
        When se despliega la versión "<version>"
        Then la documentación técnica queda "<documentacion_actualizada>"

        Examples:
            | version | documentacion_actualizada |
            | 1.0     | Actualizada               |
            | 1.1     | Actualizada               |

    Scenario Outline: Código comprensible
        Given que un desarrollador revisa el sistema
        When analiza el módulo "<modulo>"
        Then el código queda "<codigo_comprensible>"

        Examples:
            | modulo | codigo_comprensible |
            | Login  | Comprensible        |
            | Pago   | Comprensible        |