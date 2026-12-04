# language: es
Característica: Ejecutar un bloque de Scheme
  Cada bloque de código del curso se edita y se ejecuta en el navegador:
  debajo del bloque aparece el valor de cada forma, como en el REPL.

  Antecedentes:
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/"

  Escenario: Se muestran los valores de las formas
    Cuando se reemplaza el código del bloque 1 por:
      """
      (+ 1 2)
      (define x 10)
      (list 'a "b" (* x x))
      """
    Y se presiona "Ejecutar" en el bloque 1
    Entonces el bloque 1 muestra las líneas:
      | ⇒ 3              |
      | ⇒ (a "b" 100)    |

  Escenario: Un error se explica en castellano, después de los valores anteriores
    Cuando se reemplaza el código del bloque 1 por:
      """
      (+ 1 2)
      (car '())
      """
    Y se presiona "Ejecutar" en el bloque 1
    Entonces el bloque 1 muestra las líneas:
      | ⇒ 3                                                         |
      | ✗ car: argumento de tipo incorrecto (se esperaba pair): ()  |

  Escenario: Un ejemplo sin bloque de pruebas no tiene botón Verificar
    Entonces el bloque 1 no tiene el botón "Verificar"
