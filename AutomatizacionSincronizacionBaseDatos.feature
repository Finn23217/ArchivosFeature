Feature: Automatización y sincronización de la base de datos electoral

    Scenario Outline: Actualización automática
        Given existen datos en el sistema
        When transcurren "<horas>" horas
        Then la base de datos se actualiza automáticamente
        And se agregan "<datos>" nuevos

        Examples:
            | horas | datos |
            | 1     | 100   |
            | 2     | 200   |
            | 3     | 300   |

    Scenario Outline: Verificación de fuentes
        Given el sistema actualiza información
        When el sistema procesa datos provenientes de "<fuente>"
        Then valida que la fuente sea oficial
        And agrega "<etiqueta>" a las fuentes verificadas

        Examples:
            | fuente         | etiqueta          |
            | Registro Civil | fuente oficial    |
            | Tribunal       | fuente confiable  |
            | Ministerio     | fuente verificada |

    Scenario Outline: Proceso transaccional
        Given se ejecuta una actualización de datos
        When se procesan "<registros>" registros
        Then la aplicación permanece operativa con "<estado>"

        Examples:
            | registros | estado |
            | 1000      | normal |
            | 5000      | normal |
            | 10000     | normal |