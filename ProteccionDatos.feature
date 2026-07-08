Feature: Protección de datos personales del usuario con cifrado
    Scenario Outline: Uso de HTTPS
        Given el usuario ingresa "<datos>" personales en el aplicativo
        When el sistema envia "<datos>" al servidor
        Then el sistema devuelve "<datos_cifrados>" al usuario mediante HTTPS

        Examples:
            | datos               | datos_cifrados              |
            | Nombre              | Nombre cifrado              |
            | Correo              | Correo cifrado              |
            | Contraseña          | Contraseña cifrada          |
            | Información de pago | Información de pago cifrada |

    Scenario Outline: Visualización de políticas
        Given el sistema cuenta con "<politicas>" de privacidad
        When el usuario accede a la sección "<privacidad>"
        Then el sistema muestra "<politicas>" implementadas

        Examples:
            | politicas               | privacidad                |
            | Políticas de privacidad | Sección de privacidad     |
            | Términos de uso         | Sección de términos       |
            | Consentimiento          | Sección de consentimiento |

    Scenario Outline: Protección contra terceros
        Given el sistema gestiona "<datos>" del usuario
        When el sistema procesa "<datos>" del usuario
        Then el sistema protege la información de terceros no autorizados y registra "<registro_proteccion>"

        Examples:
            | datos               | registro_proteccion    |
            | Nombre              | Registro de protección |
            | Correo              | Registro de protección |
            | Contraseña          | Registro de protección |
            | Información de pago | Registro de protección |