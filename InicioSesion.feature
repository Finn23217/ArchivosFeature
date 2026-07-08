Feature: Inicio de sesión

    Scenario Outline: Inicio exitoso
        Given que existe una cuenta registrada
        When ingresa "<correo>" y "<password>"
        Then el sistema permite el acceso "<acceso permitido>"

        Examples:
            | correo           | password  | acceso permitido |
            | usuario@test.com | Test1234@ | sí               |

    Scenario Outline: Credenciales inválidas
        Given que el usuario intenta iniciar sesión
        When ingresa "<correo>" y "<password>"
        Then el sistema niega el acceso "<acceso denegado>"

        Examples:
            | correo           | password   | acceso denegado |
            | usuario@test.com | incorrecta | no              |

    Scenario Outline: Recuperación de contraseña
        Given que el usuario olvidó la contraseña
        When solicita recuperación para "<correo>"
        Then se envía correo a "<correo_msg>"

        Examples:
            | correo           | correo_msg                     |
            | usuario@test.com | Correo de recuperación enviado |