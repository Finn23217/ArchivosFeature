Feature: Motor de tendencias geolocalizadas

    Scenario Outline: Solicitud de ubicación
        Given que el usuario accede a tendencias
        When el sistema requiere ubicación
        Then solicita permiso GPS "<permiso>"

        Examples:
            | permiso   |
            | Solicitar |

    Scenario Outline: Selección manual
        Given que el usuario rechaza el GPS
        When selecciona "<ubicacion>"
        Then el sistema permite elegir manualmente la ubicación

        Examples:
            | ubicacion |
            | Lima      |
            | Cusco     |
            | Arequipa  |

    Scenario Outline: Privacidad
        Given que se obtiene la ubicación
        When el sistema procesa los datos
        Then la información se almacena como "<tipo_dato>"

        Examples:
            | tipo_dato   |
            | Anonimizado |