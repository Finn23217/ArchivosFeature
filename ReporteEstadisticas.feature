Feature: Elaboración de reportes de estadísticas

    Scenario Outline: Generar reporte
        Given que el administrador solicita un reporte "<solicitud>"
        When procesa la información "<periodo>"
        Then genera un "<PDF>"

        Examples:
            | solicitud | periodo | PDF         |
            | Ventas    | Mensual | Reporte.pdf |
            | Usuarios  | Semanal | Reporte.pdf |
            | Actividad | Diario  | Reporte.pdf |

    Scenario Outline: Protección de datos
        Given que se genera el reporte "<reporte>"
        When recopila información "<coleccion>"
        Then el sistema excluye "<dato>"

        Examples:
            | reporte   | coleccion          | dato                 |
            | Ventas    | Datos de clientes  | Información personal |
            | Usuarios  | Datos de usuarios  | Contraseñas          |
            | Actividad | Datos de actividad | Información sensible |

    Scenario Outline: Solicitud de permiso
        Given que un usuario crea una cuenta "<usuario>"
        When solicita acceso a historial "<solicitud_acceso>"
        Then requiere "<acceso>" explícito

        Examples:
            | usuario | solicitud_acceso       | acceso            |
            | Juan    | Historial de ventas    | Permiso explícito |
            | María   | Historial de usuarios  | Permiso explícito |
            | Carlos  | Historial de actividad | Permiso explícito |

    Scenario Outline: Frecuencia
        Given que el sistema genera reportes "<sistema>"
        When transcurre el periodo "<periodo>"
        Then genera un nuevo "<reporte>"

        Examples:
            | sistema   | periodo | reporte     |
            | Ventas    | Mensual | Reporte.pdf |
            | Usuarios  | Semanal | Reporte.pdf |
            | Actividad | Diario  | Reporte.pdf |