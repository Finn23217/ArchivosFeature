Feature: Filtrado avanzado de candidatos

    Scenario Outline: Aplicar filtros
        Given que el usuario busca candidatos
        When selecciona el filtro "<filtro>"
        Then el sistema actualiza los "<resultados>" en tiempo real

        Examples:
            | filtro                 | resultados |
            | Región: Lima           | 10         |
            | Ideología: Progresista | 5          |
            | Edad: 30-40            | 8          |

    Scenario Outline: Sin resultados
        Given que no existen coincidencias
        When aplica el filtro "<filtro>"
        Then el sistema muestra "<mensaje>" sin resultados

        Examples:
            | filtro                 | mensaje                      |
            | Región: Amazonas       | No se encontraron candidatos |
            | Ideología: Conservador | No se encontraron candidatos |
            | Edad: 18-25            | No se encontraron candidatos |