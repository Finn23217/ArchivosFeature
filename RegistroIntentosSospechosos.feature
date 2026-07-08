Feature: Registro de intentos sospechosos de inicio de sesión

    Scenario Outline: Notificación de intento sospechoso
        Given que se detecta un intento fallido
        When ocurre desde la IP "<ip>"
        Then el sistema notifica al correo del usuario con "<notificacion>"

        Examples:
            | ip           | notificacion                     |
            | 192.168.1.10 | "Intento desde IP no registrada" |
            | 10.0.0.25    | "Alerta de seguridad"            |
            | 172.16.5.8   | "Acceso sospechoso"              |

    Scenario Outline: Registro de intentos
        Given que existen intentos fallidos
        When se producen "<cantidad>" intentos
        Then el sistema registra todos los eventos y genera "<reporte>"

        Examples:
            | cantidad | reporte                 |
            | 1        | "1 evento registrado"   |
            | 3        | "3 eventos registrados" |
            | 5        | "5 eventos registrados" |

    Scenario Outline: Bloqueo de cuenta
        Given que existen múltiples intentos fallidos
        When se alcanza el límite de "<limite>" intentos
        Then el sistema bloquea temporalmente el acceso y retorna "<estado_bloqueo>"

        Examples:
            | limite | estado_bloqueo                    |
            | 5      | "Cuenta bloqueada por 30 minutos" |