Feature: Búsqueda de información de candidatos y partidos políticos
    Scenario: Búsqueda por palabra clave exitosa
    Given que el usuario se encuentra en la sección de búsqueda
    And el sistema permite ingresar palabras clave
    When el usuario ingresa el nombre de un candidato o partido político
    Then el sistema muestra los candidatos y partidos relacionados con la búsqueda

    Scenario: Búsqueda por palabra clave fallida
    Given que el usuario se encuentra en la sección de búsqueda
    And el sistema permite ingresar palabras clave
    When el usuario ingresa el nombre de un candidato o partido político
    Then el sistema muestra un mensaje de no hallar resultados relacionados a la búsqueda
    And el sistema muestra los candidatos y partidos más comúnmente buscados

    Scenario: Filtrado avanzado
    Given que el usuario ha realizado una búsqueda
    When el usuario aplica filtros por partido, región o profesión
    Then el sistema filtra los resultados según los criterios seleccionados

    Scenario: Tiempo de respuesta
    Given que el usuario realiza una búsqueda
    When el sistema procesa la consulta
    Then los resultados se muestran en un tiempo máximo de 15 segundos