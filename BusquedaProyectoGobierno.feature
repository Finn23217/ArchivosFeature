Feature: Búsqueda y visualización de proyectos de gobierno

    Scenario Outline: Búsqueda por partido
        Given que el usuario accede a proyectos de gobierno
        When selecciona el partido "<partido>"
        Then el sistema muestra los proyectos asociados

        Examples:
            | partido             |
            | Partido Verde       |
            | Partido Futuro      |
            | Partido Democrático |

    Scenario Outline: Orden por avance
        Given que el usuario visualiza los proyectos
        When el sistema presenta los resultados
        Then los proyectos se ordenan por "<criterio>"

        Examples:
            | criterio     |
            | mayor avance |
            | menor avance |

    Scenario Outline: Información detallada
        Given que el usuario consulta el proyecto "<proyecto>"
        When accede al detalle
        Then visualiza estado "<estado>" y avance "<avance>"

        Examples:
            | proyecto    | estado       | avance |
            | Hospital A  | En ejecución | 76%    |
            | Carretera B | Finalizado   | 100%   |

    Scenario Outline: Actualización periódica
        Given que existen proyectos registrados
        When transcurren "<horas>" horas
        Then el sistema actualiza la información automáticamente

        Examples:
            | horas |
            | 24    |