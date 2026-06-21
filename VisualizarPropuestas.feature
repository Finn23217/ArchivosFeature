Feature: Visualización de propuestas de los candidatos
    Scenario: Orden cronológico
    Given que el usuario visualiza propuestas de un candidato
    When selecciona ordenar por fecha
    Then el sistema muestra las propuestas en orden cronológico

    Scenario: Orden por relevancia
    Given que el usuario está viendo propuestas
    When selecciona ordenar por relevancia
    Then el sistema muestra las propuestas según su prioridad en el plan de gobierno

    Scenario: Visualización resumida
    Given que el usuario consulta propuestas
    When el sistema presenta la información
    Then muestra las propuestas en formato resumido e infográfico