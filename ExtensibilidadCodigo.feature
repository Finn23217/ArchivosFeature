Feature: Extensibilidad del código

    Scenario Outline: Uso de patrones de diseño
        Given que se desarrolla la funcionalidad "<funcionalidad>"
        When se implementa el código
        Then utiliza el patrón de diseño "<patron>"

        Examples:
            | funcionalidad     | patron   |
            | Favoritos         | Factory  |
            | IA Conversacional | Strategy |
            | Reportes          | Factory  |

    Scenario Outline: Compatibilidad con pruebas
        Given que se agrega la funcionalidad "<funcionalidad>"
        When se ejecutan las pruebas existentes
        Then todas las pruebas continúan aprobando correctamente

        Examples:
            | funcionalidad |
            | Tendencias    |
            | Historial     |
            | Comparaciones |

    Scenario Outline: Aislamiento del core
        Given que se integra el módulo "<modulo>"
        When se despliega en producción
        Then la lógica principal del sistema no es modificada

        Examples:
            | modulo                |
            | Comunidad de debate   |
            | Chat IA               |
            | Reportes estadísticos |