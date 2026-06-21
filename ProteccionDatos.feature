Feature: Protección de datos personales del usuario con cifrado
    Scenario: Uso de HTTPS
    Given que el usuario ingresa datos personales en el aplicativo
    When estos son enviados al servidor
    Then el sistema cifra la información mediante HTTPS

    Scenario: Visualización de políticas
    Given que el usuario accede a la sección de privacidad
    When revisa la información
    Then el sistema muestra las medidas de seguridad implementadas

    Scenario: Protección contra terceros
    Given que el sistema gestiona datos personales
    When se procesa la información
    Then no comparte los datos sin autorización del usuario