Feature: Soporte de picos de usuarios
    Scenario: Usuarios concurrentes
    Given que existen múltiples usuarios activos
    When el sistema alcanza 20000 usuarios concurrentes
    Then mantiene su funcionamiento estable

    Scenario: Disponibilidad continua
    Given que hay alta demanda
    When los usuarios acceden
    Then el sistema permanece disponible

    Scenario: Rendimiento en alta carga
    Given que el sistema está en hora pico
    When el usuario navega
    Then las pantallas cargan en menos de 5 segundos