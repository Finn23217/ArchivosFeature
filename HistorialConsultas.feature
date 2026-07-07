Feature: Historial de consultas

    Scenario Outline: Guardar historial
        Given que el usuario realiza la búsqueda "<consulta>"
        When el sistema procesa la solicitud
        Then guarda la búsqueda

        Examples:
            | consulta       |
            | Pedro Castillo |
            | Educación      |

    Scenario Outline: Persistencia
        Given que existen múltiples búsquedas
        When el usuario vuelve a iniciar sesión
        Then conserva "<cantidad>" registros

        Examples:
            | cantidad |
            | 5        |
            | 20       |

    Scenario Outline: Visualizar historial
        Given que el usuario accede a historial
        When consulta sus registros
        Then visualiza "<cantidad>" búsquedas

        Examples:
            | cantidad |
            | 5        |
            | 20       |