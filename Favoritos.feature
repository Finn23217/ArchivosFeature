Feature: Gestión de favoritos

    Scenario Outline: Agregar favoritos
        Given que el usuario visualiza "<elemento>"
        When selecciona agregar a favoritos
        Then el sistema lo almacena como "<resultado>"

        Examples:
            | elemento          | resultado  |
            | Candidato A       | Almacenado |
            | Reforma Educativa | Almacenado |

    Scenario Outline: Visualizar favoritos
        Given que el usuario accede a favoritos
        When consulta su "<lista>" de "<cantidad>" elementos
        Then muestra "<cantidad>" elementos en pantalla

        Examples:
            | lista     | cantidad |
            | Favoritos | 5        |
            | Favoritos | 10       |

    Scenario Outline: Eliminar favoritos
        Given que existe el favorito "<elemento>"
        When el usuario lo elimina
        Then el sistema retorna "<confirmacion>"

        Examples:
            | elemento    | confirmacion |
            | Candidato A | Eliminado    |