Feature: Visualizar la comparación entre candidatos
    Scenario Outline: Generar comparación
        Given el usuario ingresa a la pantalla de comparacion de candidatos
        When el usuario selecciona "<candidatos>"
        Then el sistema genera la comparación de "<candidatos>" con "<propuestas>"

        Examples:
            | candidatos                    | propuestas               |
            | Juan Perez, Maria Gonzalez    | Propuesta A, Propuesta B |
            | Pedro Ramirez, Juan Perez     | Propuesta C, Propuesta D |
            | Maria Gonzalez, Pedro Ramirez | Propuesta E, Propuesta F |

    Scenario Outline: Visualización tabla
        Given el usuario solicita la comparacion de los candidatos
        When el sistema genere la comparación de "<candidatos>"
        Then el sistema muestra una tabla con "<atributos>" de los candidatos

        Examples:
            | candidatos                    | atributos                       |
            | Juan Perez, Maria Gonzalez    | Edad, Experiencia, Propuestas   |
            | Pedro Ramirez, Juan Perez     | Edad, Ocupación, Antecedentes   |
            | Maria Gonzalez, Pedro Ramirez | Experiencia, Propuestas, Logros |

    Scenario Outline: Ver detalle
        Given el sistema genera la comparación entre los candidatos
        When el usuario selecciona la opcion de detalle para "<candidato>"
        Then el sistema muestra "<diferencias_especificas>" con los demas candidatos

        Examples:
            | candidato      | diferencias_especificas                |
            | Juan Perez     | Experiencia: 20 años, Propuestas: A, B |
            | Maria Gonzalez | Experiencia: 15 años, Propuestas: C, D |
            | Pedro Ramirez  | Experiencia: 25 años, Propuestas: E, F |