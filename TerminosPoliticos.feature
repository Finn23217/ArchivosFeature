Feature: Consulta de términos políticos

    Scenario Outline: Lista de términos
        Given que el usuario accede a "<seccion_terminos>"
        When ingresa "<consulta_vacia>"
        Then el sistema muestra los "<terminos>" mas buscados

        Examples:
            | seccion_terminos | consulta_vacia | terminos                              |
            | Términos         | vacío          | Democracia, Bicameralidad, Referéndum |

    Scenario Outline: Buscar término
        Given que el usuario desea conocer "<termino>"
        When realiza la "<busqueda>" de un termino
        Then el sistema muestra "<significado>" de "<termino>"

        Examples:
            | termino      | busqueda | significado                                                                                  |
            | Democracia   | buscar   | Sistema de gobierno en el que el poder político es ejercido por los ciudadanos.              |
            | Constitución | buscar   | Conjunto de normas fundamentales que establecen la organización y funcionamiento del Estado. |

    Scenario Outline: Contenido explicativo
        Given que el sistema muestra "<termino>"
        When el sistema presenta "<informacion>" al usuario
        Then el sistema muestra "<ejemplos>" sobre "<termino>"

        Examples:
            | termino      | informacion | ejemplos                                                                |
            | Democracia   | explicación | Elecciones libres, Participación ciudadana, Derechos humanos            |
            | Constitución | explicación | Constitución de 1993, Reformas constitucionales, Derechos fundamentales |

    Scenario Outline: Término no encontrado
        Given que el usuario busca "<termino>"
        When no existe en la base de datos el término "<termino>"
        Then visualiza "<mensaje>" indicando que el término no existe

        Examples:
            | termino     | mensaje                |
            | Monarquía   | Término no encontrado. |
            | Federalismo | Término no encontrado. |