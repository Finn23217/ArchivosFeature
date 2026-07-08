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
        Then el resultado es "<aprobacion_pruebas>"

        Examples:
            | funcionalidad     | aprobacion_pruebas |
            | Favoritos         | Aprobadas          |
            | IA Conversacional | Aprobadas          |
            | Reportes          | Aprobadas          |

    Scenario Outline: Aislamiento del core
        Given que se integra el módulo "<modulo>"
        When se despliega en producción
        Then la lógica principal del sistema esta "<estado>"

        Examples:
            | modulo   | estado  |
            | Módulo A | Aislada |
            | Módulo B | Aislada |
            | Módulo C | Aislada |