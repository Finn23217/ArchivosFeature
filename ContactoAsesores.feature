Feature: Contacto con asesores

    Scenario Outline: Asignación de técnico
        Given que el usuario "<usuario>" solicita soporte
        When existe disponibilidad
        Then se asigna el técnico "<tecnico>"

        Examples:
            | tecnico | usuario |
            | Carlos  | Juan    |
            | Ana     | Maria   |

    Scenario Outline: Notificación al técnico
        Given que existe la solicitud "<solicitudId>"
        When se registra el caso
        Then se envía correo al técnico "<tecnico>"

        Examples:
            | tecnico | solicitudId |
            | Carlos  | S-1001      |
            | Ana     | S-1002      |

    Scenario Outline: Conexión usuario-técnico
        Given que existe la solicitud de soporte "<solicitudId>"
        When se procesa
        Then se envía correo a "<correo>"

        Examples:
            | solicitudId | correo           |
            | S-2001      | usuario@test.com |

    Scenario Outline: Contacto telefónico
        Given que el usuario "<usuario>" desea llamar
        When accede al número asignado
        Then se comunica con "<tecnico>"

        Examples:
            | tecnico | usuario |
            | Carlos  | Luis    |