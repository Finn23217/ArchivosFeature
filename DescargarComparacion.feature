Feature: Descargar la comparación entre los candidatos
    Scenario: Descargar PDF
    Given que el usuario visualiza la comparación
    When selecciona descargar en PDF
    Then el sistema descarga el archivo

    Scenario: Descargar Word
    Given que el usuario visualiza la comparación
    When selecciona descargar en Word
    Then el sistema descarga el archivo

    Scenario: Validación de tamaño
    Given que el usuario solicita descarga
    When el archivo supera 3 MB
    Then el sistema ajusta el archivo o muestra error