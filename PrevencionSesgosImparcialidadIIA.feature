Feature: Prevención de sesgos e imparcialidad de la IA

    Scenario Outline: Eliminación de sesgo
        Given que la IA genera una "<respuesta_generada>"
        When detecta el sesgo "<sesgo>"
        Then elimina el contenido sesgado mostrando "<respuesta_sin_sesgo>"

        Examples:
            | sesgo           | respuesta_generada                | respuesta_sin_sesgo                 |
            | Sesgo político  | "El candidato X es el mejor"      | "El candidato X tiene propuestas A" |
            | Sesgo de género | "Las mujeres no son aptas para Y" | "La aptitud para Y depende de Z"    |

    Scenario Outline: Uso de múltiples fuentes
        Given que la IA responde una consulta "<consulta>"
        When genera contenido sobre "<tema>"
        Then utiliza entre "<fuentes_utilizadas>" fuentes verificadas

        Examples:
            | consulta               | tema          | fuentes_utilizadas |
            | ¿Cuál es la situación? | Economía      | 2-5                |
            | ¿Qué medidas se toman? | Salud pública | 2-5                |
            | ¿Cómo afecta al país?  | Política      | 2-5                |

    Scenario Outline: Etiquetado de fuentes
        Given que la IA muestra "<respuesta>"
        When presenta "<informacion>"
        Then incluye las "<etiquetas>" de las fuentes utilizadas

        Examples:
            | respuesta                       | informacion                 | etiquetas                |
            | "La economía creció un 3%"      | "Informe del Banco Central" | "Banco Central, 2024"    |
            | "Se implementaron nuevas leyes" | "Ministerio de Justicia"    | "Ministerio de Justicia" |
            | "El país enfrenta desafíos"     | "Informe de la ONU"         | "ONU, Informe 2024"      |

    Scenario Outline: Evaluación por el usuario
        Given que el usuario recibe "<respuesta>"
        When decide "<calificar>"
        Then el usuario puede asignar una valoración de "<puntaje>"

        Examples:
            | respuesta                       | calificar | puntaje |
            | "La economía creció un 3%"      | positiva  | 5       |
            | "Se implementaron nuevas leyes" | negativa  | 2       |
            | "El país enfrenta desafíos"     | positiva  | 4       |