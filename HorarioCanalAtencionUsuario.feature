Feature: Horario de actividad del canal de atención al usuario

    Scenario Outline: Visualizar números de contacto
        Given que el usuario accede a soporte
        When la hora actual es "<hora>"
        Then el sistema muestra los "<números de contacto>"

        Examples:
            | hora  | números de contacto |
            | 09:00 | 123-456-7890        |
            | 15:00 | 098-765-4321        |

    Scenario Outline: Visualizar horarios de atención
        Given que el usuario accede a soporte
        When el usuario consulta la información de contacto "<consulta>"
        Then el sistema muestra el horario "<horario>"

        Examples:
            | consulta            | horario     |
            | horario de atención | 10:00-14:00 |

    Scenario Outline: Acceso a WhatsApp
        Given que el usuario desea contactar soporte
        When selecciona la opción de contacto "<canal>"
        Then el sistema permite acceder a "<canal>" con "<enlace>"

        Examples:
            | canal    | enlace                   |
            | WhatsApp | https://wa.me/1234567890 |