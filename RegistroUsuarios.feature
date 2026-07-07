Feature: Registro de cuentas

    Scenario Outline: Registro exitoso
        Given que el usuario completa el formulario
        When registra el correo "<correo>"
        Then el sistema crea la cuenta

        Examples:
            | correo              |
            | usuario@test.com    |
            | ciudadano@correo.pe |

    Scenario Outline: Validación de contraseña
        Given que el usuario ingresa la contraseña "<password>"
        When esta no cumple requisitos
        Then el sistema muestra error

        Examples:
            | password |
            | 123456   |
            | abc      |
            | password |

    Scenario Outline: Correo duplicado
        Given que el correo "<correo>" ya fue registrado
        When el usuario intenta registrarse
        Then el sistema indica error

        Examples:
            | correo           |
            | usuario@test.com |

    Scenario Outline: Validación por email
        Given que el usuario completa el registro
        When finaliza el proceso
        Then el sistema envía un correo a "<correo>"

        Examples:
            | correo              |
            | ciudadano@correo.pe |