Feature: Historial de consultas

    Scenario Outline: Guardar historial
        Given que el usuario realiza la búsqueda "<consulta>"
        When el sistema procesa la solicitud
        Then guarda la búsqueda como "<resultado>"

        Examples:
            | consulta       | resultado         |
            | Pedro Castillo | búsqueda guardada |
            | Educación      | búsqueda guardada |

    Scenario Outline: Persistencia
        Given que existen "<cantidad>" búsquedas en el historial
        When el usuario vuelve a iniciar sesión
        Then el sistema carga los "<registros>"

        Examples:
            | cantidad | registros |
            | 5        | 5         |
            | 20       | 20        |

    Scenario Outline: Visualizar historial
        Given que el usuario accede a historial con "<cantidad>" registros
        When consulta sus registros
        Then visualiza "<búsquedas>" realizadas

        Examples:
            | cantidad | búsquedas |
            | 5        | 5         |
            | 20       | 20        |