Feature: Datos de fuentes oficiales y verídicas
    Scenario: Uso de fuentes oficiales
    Given que el sistema presenta información
    When se obtiene la data
    Then proviene de fuentes oficiales validadas

    Scenario: Reporte de fuentes
    Given que el sistema administra fuentes
    When el administrador lo requiere
    Then genera un reporte de fuentes actuales

    Scenario: Persistencia de fuentes
    Given que el sistema almacena información
    When guarda datos
    Then incluye enlaces de las fuentes