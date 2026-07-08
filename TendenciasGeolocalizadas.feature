Feature: Motor de tendencias geolocalizadas

    Scenario Outline: Solicitud de ubicación
        Given que el usuario accede a tendencias
        When el sistema requiere "<ubicacion>"
        Then solicita "<permiso>" al dispositivo

        Examples:
            | ubicacion | permiso |
            | GPS       | acceso  |

    Scenario Outline: Selección manual
        Given que el usuario "<rechazo>" el GPS
        When el usuario selecciona la opcion de "<seleccion>"
        Then el sistema permite elegir manualmente "<ubicacion_confirmada>"

        Examples:
            | rechazo | seleccion | ubicacion_confirmada |
            | rechaza | Región    | Región               |
            | rechaza | País      | País                 |
            | rechaza | Ciudad    | Ciudad               |

    Scenario Outline: Privacidad
        Given que se obtiene "<ubicacion>"
        When el sistema procesa los datos "<proceso>"
        Then la información se almacena como "<tipo_dato>"

        Examples:
            | ubicacion | proceso   | tipo_dato |
            | GPS       | anonimiza | anónima   |