Feature: Documentación técnica actualizada

    Scenario Outline: Generación de reporte anual
        Given que el sistema se encuentra en operación
        When transcurre el año "<anio>"
        Then el equipo genera un nuevo reporte técnico

        Examples:
            | anio |
            | 2027 |
            | 2028 |

    Scenario Outline: Actualización por cambios
        Given que el aplicativo recibe una actualización
        When se despliega la versión "<version>"
        Then la documentación técnica es actualizada

        Examples:
            | version |
            | 1.1     |
            | 1.2     |
            | 2.0     |

    Scenario Outline: Código comprensible
        Given que un desarrollador revisa el sistema
        When analiza el módulo "<modulo>"
        Then el código es claro, modular y fácil de comprender

        Examples:
            | modulo              |
            | Gestión de usuarios |
            | Búsqueda            |
            | Comparaciones       |