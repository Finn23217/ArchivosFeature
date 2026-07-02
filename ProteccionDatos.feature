Feature: Protección de datos personales del usuario con cifrado
    Scenario Outline: Uso de HTTPS
        Given el usuario ingresa datos personales en el aplicativo
        When el sistema envia "<datos>" al servidor
        Then el sistema cifra la información mediante HTTPS

        Examples:
            | datos               |
            | Nombre              |
            | Correo              |
            | Contraseña          |
            | Información de pago |

    Scenario Outline: Visualización de políticas
        Given el sistema cuenta con politicas de privacidad
        When el usuario accede a la sección de privacidad
        Then el sistema muestra "<politicas>" implementadas

        Examples:
            | politicas                  |
            | Cifrado de datos           |
            | Control de acceso          |
            | Retención de información   |
            | Consentimiento del usuario |

    Scenario Outline: Protección contra terceros
        Given el sistema gestiona datos personales
        When el sistema procesa "<datos>" del usuario
        Then el sistema protege la información de terceros no autorizados

        Examples:
            | datos               |
            | Nombre              |
            | Correo              |
            | Contraseña          |
            | Información de pago |