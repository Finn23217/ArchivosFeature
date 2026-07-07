Feature: Horario de actividad del canal de atención al usuario

    Scenario Outline: Visualizar números de contacto
        Given que el usuario accede a soporte
        When la hora actual es "<hora>"
        Then el sistema muestra los números de contacto

        Examples:
            | hora  |
            | 10:00 |
            | 11:30 |
            | 13:45 |

    Scenario Outline: Visualizar horarios de atención
        Given que el usuario accede a soporte
        When consulta la información de contacto
        Then el sistema muestra el horario "<horario>"

        Examples:
            | horario     |
            | 10:00-14:00 |

    Scenario Outline: Acceso a WhatsApp
        Given que el usuario desea contactar soporte
        When selecciona la opción de contacto
        Then el sistema permite acceder a WhatsApp

        Examples:
            | canal    |
            | WhatsApp |