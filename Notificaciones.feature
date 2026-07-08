Feature: Notificaciones de eventos y noticias

    Scenario Outline: Activar o desactivar notificaciones
        Given que el usuario accede a configuración
        When selecciona "<estado>" como preferencia
        Then el sistema guarda "<estado>" y muestra "<confirmacion>"

        Examples:
            | estado     | confirmacion                  |
            | Activar    | "Notificaciones activadas"    |
            | Desactivar | "Notificaciones desactivadas" |

    Scenario Outline: Límite diario
        Given que el usuario recibe notificaciones
        When recibe "<cantidad>" notificaciones
        Then el sistema ejecuta "<accion>" y muestra "<mensaje>"

        Examples:
            | cantidad | accion                           | mensaje                                   |
            | 11       | desactiva temporalmente el envío | "Límite alcanzado, reintentaremos mañana" |
            | 15       | desactiva temporalmente el envío | "Límite alcanzado, reintentaremos mañana" |

    Scenario: Reactivación automática
        Given que las notificaciones fueron desactivadas por "<razon>"
        When llega la medianoche
        Then el sistema reactiva las notificaciones y muestra "<confirmacion>"

        Examples:
            | razon         | confirmacion                 |
            | límite diario | "Notificaciones reactivadas" |

    Scenario Outline: Envío de notificaciones
        Given que existe una novedad relevante en "<interes>"
        When el usuario tiene interés en "<interes>"
        Then el sistema envía la notificación y registra "<resultado>"

        Examples:
            | interes   | resultado              |
            | Educación | "Notificación enviada" |
            | Economía  | "Notificación enviada" |
            | Seguridad | "Notificación enviada" |

    Scenario Outline: Historial
        Given que el usuario accede al historial de notificaciones
        When revisa las "<notificaciones>"
        Then visualiza "<cantidad>" notificaciones recientes y muestra "<estado>"

        Examples:
            | notificaciones | cantidad | estado                 |
            | todas          | 10       | "Mostrando últimas 10" |
            | leídas         | 5        | "Mostrando últimas 5"  |
            | no leídas      | 3        | "Mostrando últimas 3"  |