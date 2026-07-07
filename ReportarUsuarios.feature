Feature: Reporte de usuarios

    Scenario: Botón reportar
        Given que el usuario visualiza contenido
        When revisa publicaciones
        Then aparece el botón Reportar

    Scenario Outline: Enviar reporte
        Given que el usuario inicia un reporte
        When selecciona el motivo "<motivo>"
        Then el sistema registra el reporte

        Examples:
            | motivo            |
            | Desinformación    |
            | Lenguaje ofensivo |
            | Spam              |

    Scenario: Confirmación
        Given que el usuario envía el reporte
        When finaliza el proceso
        Then el sistema confirma el envío