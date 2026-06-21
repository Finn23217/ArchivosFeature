Feature: Disponibilidad de las funciones y datos de forma indefinida
    Scenario: Acceso continuo
    Given que el usuario accede a la aplicación
    When lo hace en cualquier momento
    Then puede utilizar sus funciones

    Scenario: Disponibilidad de base de datos
    Given que el sistema consulta información
    When accede a la base de datos
    Then esta está disponible

    Scenario: Monitoreo IA
    Given que los servicios de IA están activos
    When ocurre un fallo
    Then el sistema reporta incidencias a técnicos