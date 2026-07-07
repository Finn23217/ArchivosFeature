Feature: Consulta de términos políticos

    Scenario: Lista de términos
        Given que el usuario accede a la sección
        When ingresa
        Then visualiza los términos más buscados

    Scenario Outline: Buscar término
        Given que el usuario desea conocer "<termino>"
        When realiza la búsqueda
        Then muestra su significado

        Examples:
            | termino       |
            | Democracia    |
            | Bicameralidad |
            | Referéndum    |

    Scenario Outline: Contenido explicativo
        Given que el sistema muestra "<termino>"
        When presenta información
        Then incluye un ejemplo o ilustración

        Examples:
            | termino      |
            | Democracia   |
            | Constitución |

    Scenario Outline: Término no encontrado
        Given que el usuario busca "<termino>"
        When no existe en la base
        Then visualiza mensaje de advertencia

        Examples:
            | termino |
            | XYZ123  |
``