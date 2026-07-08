Feature: Registro de cuentas

    Scenario Outline: Registro exitoso
        Given que el usuario completa el formulario
        When registra el "<correo>"
        Then el sistema crea la cuenta y muestra "<resultado>"

        Examples:
            | correo              | resultado     |
            | usuario@test.com    | cuenta creada |
            | ciudadano@correo.pe | cuenta creada |

    Scenario Outline: Validación de contraseña
        Given que el usuario ingresa la "<password>"
        When esta no cumple requisitos
        Then el sistema muestra "<error>"

        Examples:
            | password | error                  |
            | 123456   | contraseña muy débil   |
            | abc      | contraseña muy débil   |
            | password | contraseña sin números |

    Scenario Outline: Correo duplicado
        Given que el "<correo>" ya fue registrado
        When el usuario intenta registrarse
        Then el sistema muestra "<error_duplicado>"

        Examples:
            | correo           | error_duplicado  |
            | usuario@test.com | correo ya existe |

    Scenario Outline: Validación por email
        Given que el usuario completa el registro con "<correo>"
        When finaliza el proceso
        Then el sistema envía un correo de confirmación con "<mensaje>"

        Examples:
            | correo              | mensaje                          |
            | usuario@test.com    | "Confirma tu correo electrónico" |
            | ciudadano@correo.pe | "Confirma tu correo electrónico" |