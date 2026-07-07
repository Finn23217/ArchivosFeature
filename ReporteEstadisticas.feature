Feature: Elaboración de reportes de estadísticas

    Scenario Outline: Generar reporte
        Given que el administrador solicita un reporte
        When procesa la información del periodo "<periodo>"
        Then genera un PDF

        Examples:
            | periodo |
            | Enero   |
            | Febrero |

    Scenario Outline: Protección de datos
        Given que se genera el reporte
        When recopila información
        Then excluye "<dato>"

        Examples:
            | dato   |
            | Nombre |
            | Correo |
            | Edad   |

    Scenario Outline: Solicitud de permiso
        Given que un usuario crea una cuenta
        When solicita acceso a historial
        Then requiere consentimiento explícito

        Examples:
            | consentimiento |
            | Aceptado       |

    Scenario Outline: Frecuencia
        Given que el sistema genera reportes
        When transcurre el periodo "<periodo>"
        Then genera un nuevo reporte

        Examples:
            | periodo |
            | Mensual |