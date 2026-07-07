Feature: Prevención de sesgos e imparcialidad de la IA

    Scenario Outline: Eliminación de sesgo
        Given que la IA genera una respuesta
        When detecta el sesgo "<sesgo>"
        Then elimina el contenido sesgado

        Examples:
            | sesgo      |
            | Político   |
            | Ideológico |
            | Partidario |

    Scenario Outline: Uso de múltiples fuentes
        Given que la IA responde una consulta
        When genera contenido sobre "<tema>"
        Then utiliza entre 2 y 5 fuentes verificadas

        Examples:
            | tema      |
            | Educación |
            | Economía  |
            | Salud     |

    Scenario Outline: Etiquetado de fuentes
        Given que la IA muestra una respuesta
        When presenta la información
        Then incluye las etiquetas de las fuentes utilizadas

        Examples:
            | fuente |
            | ONPE   |
            | JNE    |
            | MEF    |

    Scenario Outline: Evaluación por el usuario
        Given que el usuario recibe una respuesta
        When decide calificarla
        Then puede asignar una valoración de "<puntaje>"

        Examples:
            | puntaje |
            | 0       |
            | 1       |
            | 2       |
            | 3       |
            | 4       |
            | 5       |