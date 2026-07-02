Feature: Datos de fuentes oficiales y verídicas
    Scenario Outline: Uso de fuentes oficiales
        Given el sistema presenta información de la busqueda del usuario
        When el sistema recopila "<datos>" de la fuente "<fuente>"
        Then los datos provienen de fuentes oficiales validadas
        And el sistema muestra "<respuesta>" y la fuente "<fuente>"

        Examples:
            | datos         | fuente   | respuesta                                     |
            | Partido verde | Fuente 1 | Datos del Partido verde obtenidos de Fuente 1 |
            | Partido A     | Fuente 2 | Datos del Partido A obtenidos de Fuente 2     |

    Scenario Outline: Reporte de fuentes
        Given el sistema administra las fuentes de informacion
        When el administrador apreta el boton de generar reporte de fuentes
        Then genera "<reporte>" de fuentes actuales

        Examples:
            | reporte                 |
            | Reporte de fuentes 2024 |
            | Reporte de fuentes 2025 |

    Scenario Outline: Persistencia de fuentes
        Given el sistema almacena información
        When el sistema guarda "<datos>" en su base de datos
        Then el sistema almacena en la base de datos "<fuente>" de los datos

        Examples:
            | datos         | fuente   |
            | Partido verde | Fuente 1 |
            | Partido A     | Fuente 2 |