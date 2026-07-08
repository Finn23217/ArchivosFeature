Feature: Mapa interactivo de obras públicas

    Scenario Outline: Cargar mapa
        Given que el usuario "<usuario>" accede al mapa
        When el sistema carga la vista
        Then el tiempo de carga es menor a "<segundos>" segundos

        Examples:
            | usuario | segundos |
            | anonimo | 15       |

    Scenario Outline: Visualización de obras
        Given que el mapa fue cargado con id "<mapaId>"
        When el usuario visualiza la pantalla
        Then se muestran "<cantidad>" marcadores

        Examples:
            | mapaId | cantidad |
            | m1     | 20       |
            | m2     | 50       |
            | m3     | 100      |

    Scenario Outline: Ver detalle de obra
        Given que el usuario selecciona la obra "<obra>"
        When accede al detalle
        Then visualiza avance "<avance>" y presupuesto "<presupuesto>"

        Examples:
            | obra       | avance | presupuesto |
            | Hospital X | 50%    | S/5,000,000 |
            | Puente Y   | 75%    | S/8,500,000 |

    Scenario Outline: Búsqueda de obras
        Given que el usuario usa el buscador
        When filtra por "<region>"
        Then el sistema muestra "<cantidadResultados>" obras coincidentes

        Examples:
            | region   | cantidadResultados |
            | Lima     | 12                 |
            | Piura    | 4                  |
            | Arequipa | 7                  |
``