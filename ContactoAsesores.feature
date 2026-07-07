Feature: Contacto con asesores

    Scenario Outline: Asignación de técnico
        Given que el usuario solicita soporte
        When existe disponibilidad
        Then se asigna el técnico "<tecnico>"

        Examples:
            | tecnico |
            | Carlos  |
            | Ana     |

    Scenario Outline: Notificación al técnico
        Given que existe una solicitud
        When se registra el caso
        Then se envía correo al técnico "<tecnico>"

        Examples:
            | tecnico |
            | Carlos  |
            | Ana     |

    Scenario Outline: Conexión usuario-técnico
        Given que existe una solicitud de soporte
        When se procesa
        Then se envía correo a "<correo>"

        Examples:
            | correo           |
            | usuario@test.com |

    Scenario Outline: Contacto telefónico
        Given que el usuario desea llamar
        When accede al número asignado
        Then se comunica con "<tecnico>"

        Examples:
            | tecnico |
            | Carlos  |