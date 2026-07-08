Feature: Estadísticas de popularidad y tendencias

    Scenario Outline: Visualizar tendencias
        Given que el usuario accede a tendencias con "<tipo_usuario>"
        When carga la pantalla de tendencias
        Then se muestran "<candidatos_populares>" candidatos y "<temas_populares>" temas populares

        Examples:
            | tipo_usuario | candidatos_populares | temas_populares |
            | votante      | 10                   | 5               |

    Scenario Outline: Aplicar filtros
        Given que el usuario visualiza tendencias en "<region>"
        When filtra por "<region>"
        Then actualiza los resultados mostrando candidatos de "<region>"

        Examples:
            | region        | region        |
            | Nacional      | Nacional      |
            | Regional      | Regional      |
            | Internacional | Internacional |

    Scenario Outline: Indicadores
        Given que existen tendencias en "<periodo>"
        When son visualizadas en el gráfico
        Then muestran "<porcentaje>" de popularidad como "<indicador>"

        Examples:
            | periodo   | porcentaje | indicador |
            | mes       | 45%        | bajo      |
            | trimestre | 60%        | medio     |
            | año       | 80%        | alto      |