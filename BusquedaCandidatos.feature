Feature: Búsqueda de información de candidatos y partidos políticos
    Scenario Outline: Búsqueda por palabra clave exitosa
        Given que el usuario se encuentra en la sección de búsqueda
        And el sistema permite ingresar palabras clave
        When el usuario ingresa "<nombre_candidato_o_partido>" como palabra de busqueda
        Then el sistema muestra <cantidad_resultados> resultados relacionados con la búsqueda
        And el sistema muestra el primer resultado como "<primer_resultado>"

    Example:
            | nombre_candidato_o_partido | cantidad_resultados | primer_resultado            |
            | Juan Pérez                 | 3                   | Juan Pérez - Partido A      |
            | Partido Verde              | 5                   | Maria Lopez - Partido Verde |
            | María López                | 1                   | María López - Partido Verde |

    Scenario Outline: Búsqueda por palabra clave fallida
        Given que el usuario se encuentra en la sección de búsqueda
        And el sistema permite ingresar palabras clave
        When el usuario ingresa "<nombre_candidato_o_partido>" como palabra de busqueda
        Then el sistema muestra <no_candidatos_o_partidos> resultados relacionados con la búsqueda
        And el sistema muestra "<candidatos_o_partidos_comunes>" más comúnmente buscados

    Example:
            | nombre_candidato_o_partido | no_candidatos_o_partidos | candidatos_o_partidos_comunes |
            | Carlos Gómez               | 0                        | Juan Pérez, María López       |
            | Partido Azul               | 0                        | Partido Verde, Partido Rojo   |

    Scenario Outline: Filtrado avanzado
        Given que el usuario ha realizado una búsqueda
        When el usuario aplica filtros "<filtro>" a la búsqueda
        Then el sistema filtra los resultados según los criterios seleccionados
        And el sistema muestra <cantidad_resultados_filtrados> resultados filtrados

    Example:
            | filtro          | cantidad_resultados_filtrados |
            | Edad: 30-40     | 2                             |
            | Experiencia: 5+ | 1                             |
            | Partido: Verde  | 3                             |

    Scenario Outline: Tiempo de respuesta
        Given que el usuario realiza una búsqueda
        When el sistema procesa "<consulta>"
        Then los resultados se muestran en un tiempo máximo de 15 segundos
        And el sistema muestra "<respuesta>" como mensaje de confirmación

    Example:
            | consulta          | respuesta                        |
            | Juan Pérez        | Resultados cargados exitosamente |
            | Partido Verde     | Resultados cargados exitosamente |
            | María López       | Resultados cargados exitosamente |