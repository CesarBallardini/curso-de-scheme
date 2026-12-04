# language: es
Característica: Verificar un ejercicio
  El botón Verificar de un ejercicio ejecuta el código del estudiante y después
  las pruebas ocultas del ejercicio, e informa cada una con ✔ o ✘.

  Antecedentes:
    Dado que se abre la página "parte-1/capitulo-01-arranque-rapido/practica-1-5"

  Escenario: Un ejercicio tiene el botón Verificar
    Entonces el bloque 1 tiene el botón "Verificar"

  Escenario: La plantilla sin completar
    Cuando se presiona "Verificar" en el bloque 1
    Entonces el bloque 1 muestra las líneas:
      | ✗ error: falta completar: reemplazar `...` por el código que corresponde |
      | ✘ 4 pruebas no llegaron a ejecutarse                                     |
      | Pruebas correctas: 0 de 4.                                               |

  Escenario: Una respuesta incorrecta
    Cuando se reemplaza el código del bloque 1 por:
      """
      (define (area-circulo radio)
        (* 3 radio radio))
      """
    Y se presiona "Verificar" en el bloque 1
    Entonces el bloque 1 muestra las líneas:
      | ✔ radio cero                                                       |
      | ✘ radio uno: se obtuvo 3, se esperaba 3.141592653589793 ± 1.0e-9     |
      | ✘ radio dos: se obtuvo 12, se esperaba 12.566370614359172 ± 1.0e-9   |
      | ✘ radio fraccionario: se obtuvo 3/4, se esperaba 0.7853981633974483 ± 1.0e-9 |
      | Pruebas correctas: 1 de 4.                                         |

  Escenario: Una respuesta correcta
    Cuando se reemplaza el código del bloque 1 por:
      """
      (define (area-circulo radio)
        (* 3.141592653589793 (* radio radio)))
      """
    Y se presiona "Verificar" en el bloque 1
    Entonces el bloque 1 muestra la línea "Todas las pruebas pasaron (4 de 4)."
