Feature: Disponibilidad en dispositivos de gama baja

    Scenario Outline: Compatibilidad mínima
        Given que el usuario posee un dispositivo con "<ram>"
        When utiliza la aplicación
        Then el sistema funciona correctamente con estado "<resultado>"

        Examples:
            | ram    | resultado |
            | 1 GB   | exitoso   |
            | 2 GB   | exitoso   |
            | 512 MB | fallido   |

    Scenario Outline: Peso de la aplicación
        Given que el usuario descarga la aplicación de tamaño "<tamano>"
        When se completa la instalación
        Then el tamaño instalado es "<tamano_instalado>" y es menor o igual a "<tamano>"

        Examples:
            | tamano | tamano_instalado |
            | 50 MB  | 50 MB            |
            | 100 MB | 100 MB           |
            | 200 MB | 200 MB           |

    Scenario Outline: Optimización de recursos
        Given que existe la funcionalidad "<funcionalidad>"
        When permanece inactiva
        Then el sistema la mantiene en suspensión con estado "<estado_suspension>"

        Examples:
            | funcionalidad | estado_suspension |
            | GPS           | suspendida        |
            | Bluetooth     | suspendida        |
            | Cámara        | suspendida        |