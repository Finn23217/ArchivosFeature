Feature: Selección de candidatos para comparación
    Scenario: Selección válida
    Given que el usuario selecciona candidatos
    When selecciona entre 2 y 5
    Then el sistema permite continuar

    Scenario: Menos de 2 candidatos
    Given que el usuario selecciona candidatos
    When selecciona menos de 2
    Then el sistema muestra advertencia

    Scenario: Más de 5 candidatos
    Given que el usuario selecciona candidatos
    When selecciona más de 5
    Then el sistema muestra advertencia

    Scenario: Visualizar la comparación
    Given que el usuario ingresa a la función de comparar
    When selecciona candidatos
    Then el sistema muestra los candidatos seleccionados
