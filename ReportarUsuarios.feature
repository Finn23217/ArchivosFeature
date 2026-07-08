Feature: Reporte de usuarios

    Scenario Outline: Botón reportar
        Given que el usuario visualiza contenido "<publicación>"
        When revisa publicaciones
        Then aparece el botón "<Reportar>"

        Examples:
            | publicación | Reportar |
            | Comentario  | Reportar |
            | Publicación | Reportar |

    Scenario Outline: Enviar reporte
        Given que el usuario inicia un reporte
        When selecciona el motivo "<motivo>"
        Then el sistema registra el reporte "<confirmación_registro>"

        Examples:
            | motivo                  | confirmación_registro |
            | Contenido ofensivo      | Reporte registrado    |
            | Spam o publicidad       | Reporte registrado    |
            | Información engañosa    | Reporte registrado    |
            | Violación de privacidad | Reporte registrado    |

    Scenario: Confirmación
        Given que el usuario envía el reporte "<reporte_id>"
        When finaliza el proceso
        Then el sistema confirma el envío "<código_confirmación>"

        Examples:
            | reporte_id | código_confirmación |
            | REP-001    | CONF-001            |
            | REP-002    | CONF-002            |