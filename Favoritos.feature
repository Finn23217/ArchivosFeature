Feature: Gestión de favoritos

    Scenario Outline: Agregar favoritos
        Given que el usuario visualiza "<elemento>"
        When selecciona agregar a favoritos
        Then el sistema lo almacena

        Examples:
            | elemento          |
            | Candidato A       |
            | Reforma Educativa |

    Scenario Outline: Visualizar favoritos
        Given que el usuario accede a favoritos
        When consulta su lista
        Then muestra "<cantidad>" elementos

        Examples:
            | cantidad |
            | 1        |
            | 5        |
            | 10       |

    Scenario Outline: Eliminar favoritos
        Given que existe el favorito "<elemento>"
        When el usuario lo elimina
        Then desaparece de la lista

        Examples:
            | elemento    |
            | Candidato A |