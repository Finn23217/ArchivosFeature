Feature: Disponibilidad en dispositivos de gama baja

    Scenario Outline: Compatibilidad mínima
        Given que el usuario posee un dispositivo con "<ram>"
        When utiliza la aplicación
        Then el sistema funciona correctamente

        Examples:
            | ram  |
            | 2 GB |
            | 3 GB |

    Scenario Outline: Peso de la aplicación
        Given que el usuario descarga la aplicación
        When se completa la instalación
        Then el tamaño total es menor a "<tamano>"

        Examples:
            | tamano |
            | 150 MB |

    Scenario Outline: Optimización de recursos
        Given que existe la funcionalidad "<funcionalidad>"
        When permanece inactiva
        Then el sistema la mantiene en suspensión

        Examples:
            | funcionalidad |
            | Chat IA       |
            | Tendencias    |
            | Comunidades   |