Feature: Automatización y sincronización de la base de datos electoral

    Scenario Outline: Actualización automática
        Given que existen datos en el sistema
        When transcurren "<horas>" horas
        Then la base de datos se actualiza automáticamente

        Examples:
            | horas |
            | 24    |

    Scenario Outline: Verificación de fuentes
        Given que el sistema actualiza información
        When procesa datos provenientes de "<fuente>"
        Then valida que la fuente sea oficial

        Examples:
            | fuente |
            | ONPE   |
            | JNE    |
            | PCM    |

    Scenario Outline: Proceso transaccional
        Given que se ejecuta una actualización
        When se procesan "<registros>" registros
        Then la aplicación permanece operativa

        Examples:
            | registros |
            | 1000      |
            | 5000      |
            | 10000     |