Feature: Inicio de sesión

    Scenario Outline: Inicio exitoso
        Given que existe una cuenta registrada
        When ingresa "<correo>" y "<password>"
        Then el sistema permite el acceso

        Examples:
            | correo           | password  |
            | usuario@test.com | Test1234@ |

    Scenario Outline: Credenciales inválidas
        Given que el usuario intenta iniciar sesión
        When ingresa credenciales incorrectas
        Then el sistema niega el acceso

        Examples:
            | correo           | password   |
            | usuario@test.com | incorrecta |

    Scenario Outline: Recuperación de contraseña
        Given que el usuario olvidó la contraseña
        When solicita recuperación
        Then se envía correo a "<correo>"

        Examples:
            | correo           |
            | usuario@test.com |