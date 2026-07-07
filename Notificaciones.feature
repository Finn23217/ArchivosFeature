Feature: Notificaciones de eventos y noticias

    Scenario Outline: Activar o desactivar notificaciones
        Given que el usuario accede a configuración
        When selecciona "<estado>"
        Then el sistema guarda la preferencia

        Examples:
            | estado     |
            | Activar    |
            | Desactivar |

    Scenario Outline: Límite diario
        Given que el usuario recibe notificaciones
        When recibe "<cantidad>" notificaciones
        Then el sistema "<accion>"

        Examples:
            | cantidad | accion                           |
            | 11       | desactiva temporalmente el envío |
            | 15       | desactiva temporalmente el envío |

    Scenario: Reactivación automática
        Given que las notificaciones fueron desactivadas
        When llega la medianoche
        Then el sistema reactiva las notificaciones

    Scenario Outline: Envío de notificaciones
        Given que existe una novedad relevante
        When corresponde al interés "<interes>"
        Then el sistema envía la notificación

        Examples:
            | interes   |
            | Educación |
            | Economía  |
            | Seguridad |

    Scenario Outline: Historial
        Given que el usuario accede al historial
        When revisa las notificaciones
        Then visualiza "<cantidad>" notificaciones recientes

        Examples:
            | cantidad |
            | 5        |
            | 10       |