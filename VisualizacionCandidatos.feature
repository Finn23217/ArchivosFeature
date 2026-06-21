Feature: Visualizar los perfiles de los candidatos y partidos políticos
    Scenario: Visualizar perfiles
    Given que el usuario accede a candidatos
    When selecciona uno
    Then el sistema muestra su perfil

    Scenario: Información completa
    Given que el usuario visualiza un perfil
    When el sistema presenta los datos
    Then incluye edad, nacimiento, ocupación, experiencia y antecedentes

    Scenario: Orden por popularidad
    Given que se muestran múltiples perfiles
    When el sistema los lista
    Then los ordena por popularidad
