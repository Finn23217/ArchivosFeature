Feature: Visualizar los perfiles de los candidatos y partidos políticos
    Scenario Outline: Visualizar perfiles
        Given el usuario accede a la pantalla de candidatos
        When el usuario selecciona un "<candidato>"
        Then el sistema muestra "<perfil_candidato>"

        Examples:
            | candidato      | perfil_candidato         |
            | Juan Perez     | Perfil de Juan Perez     |
            | Maria Gonzalez | Perfil de Maria Gonzalez |
            | Pedro Ramirez  | Perfil de Pedro Ramirez  |

    Scenario Outline: Información completa
        Given el usuario ingresa al perfil de un candidato
        When el sistema recopile "<datos_candidato>"
        Then el sistema muestra "<edad>", "<nacimiento>", "<ocupacion>", "<experiencia>" y "<antecedentes>"

        Examples:
            | datos_candidato | edad | nacimiento | ocupacion | experiencia | antecedentes |
            | Juan Perez      | 45   | 1978-05-12 | Abogado   | 20 años     | Ninguno      |
            | Maria Gonzalez  | 38   | 1985-09-23 | Ingeniera | 15 años     | Ninguno      |
            | Pedro Ramirez   | 50   | 1973-02-17 | Médico    | 25 años     | Ninguno      |

    Scenario Outline: Orden por popularidad
        Given el usuario solicita múltiples perfiles de candidatos
        When el sistema muestra los perfiles de "<candidatos>"
        Then el sistema ordena los perfiles por "<popularidad>"

        Examples:
            | candidatos                    | popularidad |
            | Juan Perez, Maria Gonzalez    | Descendente |
            | Pedro Ramirez, Juan Perez     | Ascendente  |
            | Maria Gonzalez, Pedro Ramirez | Descendente |

