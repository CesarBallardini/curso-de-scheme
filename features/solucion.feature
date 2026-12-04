# language: es
Característica: La solución de un ejercicio
  La página de soluciones muestra la solución de cada ejercicio, y sus otras
  soluciones, en bloques que también se verifican con las pruebas del ejercicio.

  Escenario: La solución pasa todas las pruebas
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/soluciones-1-5"
    Entonces el código del bloque 2 contiene "(* pi radio radio)"
    Cuando se presiona "Verificar" en el bloque 2
    Entonces el bloque 2 muestra las líneas:
      | ✔ radio cero                        |
      | ✔ radio uno                         |
      | ✔ radio dos                         |
      | ✔ radio fraccionario                |
      | Todas las pruebas pasaron (4 de 4). |

  Escenario: Otra solución pasa las mismas pruebas
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/soluciones-1-5"
    Entonces el código del bloque 3 contiene "(* pi (cuadrado radio))"
    Cuando se presiona "Verificar" en el bloque 3
    Entonces el bloque 3 muestra las líneas:
      | ✔ radio cero                        |
      | ✔ radio uno                         |
      | ✔ radio dos                         |
      | ✔ radio fraccionario                |
      | Todas las pruebas pasaron (4 de 4). |
