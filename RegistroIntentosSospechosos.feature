Feature: Registro de intentos sospechosos de inicio de sesión

    Scenario Outline: Notificación de intento sospechoso
        Given que se detecta un intento fallido
        When ocurre desde la IP "<ip>"
        Then el sistema notifica al correo del usuario

        Examples:
            | ip           |
            | 192.168.1.10 |
            | 10.0.0.25    |
            | 172.16.5.8   |

    Scenario Outline: Registro de intentos
        Given que existen intentos fallidos
        When se producen "<cantidad>" intentos
        Then el sistema registra todos los eventos

        Examples:
            | cantidad |
            | 1        |
            | 3        |
            | 5        |

    Scenario Outline: Bloqueo de cuenta
        Given que existen múltiples intentos fallidos
        When se alcanza el límite de "<limite>" intentos
        Then el sistema bloquea temporalmente el acceso

        Examples:
            | limite |
            | 5      |