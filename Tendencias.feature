Feature: Estadísticas de popularidad y tendencias

    Scenario: Visualizar tendencias
        Given que el usuario accede a tendencias
        When carga la pantalla
        Then se muestran candidatos y temas populares

    Scenario Outline: Aplicar filtros
        Given que el usuario visualiza tendencias
        When filtra por "<region>"
        Then actualiza los resultados

        Examples:
            | region   |
            | Lima     |
            | Cusco    |
            | Arequipa |

    Scenario Outline: Indicadores
        Given que existen tendencias
        When son visualizadas
        Then muestran "<porcentaje>" de popularidad

        Examples:
            | porcentaje |
            | 45%        |
            | 60%        |
            | 80%        |