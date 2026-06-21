Feature: Visualizar la comparación entre candidatos
    Scenario: Generar comparación
    Given que el usuario seleccionó candidatos
    When inicia la comparación
    Then el sistema compara propuestas y cumplimiento

    Scenario: Visualización tabla
    Given que se genera la comparación
    When el sistema muestra resultados
    Then presenta una tabla comparativa

    Scenario: Ver detalle
    Given que el usuario visualiza la tabla
    When selecciona un detalle
    Then el sistema muestra diferencias específicas