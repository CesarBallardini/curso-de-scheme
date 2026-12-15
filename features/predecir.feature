# language: es
Característica: Predecir el valor, fila por fila
  Las tablas de «predecir el valor» se corrigen en el momento: cada fila tiene
  una casilla y un botón para comprobarla (o Enter), el navegador evalúa la
  fila en Scheme y responde ✓ o ✗. Los menús de clasificación se corrigen al
  elegir, y las filas «escribir» comparan el valor de la expresión escrita con
  el pedido.

  Escenario: El botón de una fila está deshabilitado con la casilla vacía
    Dado que se abre la práctica "parte-1/capitulo-01-arranque-rapido/practica-1-1"
    Entonces el botón para comprobar la respuesta 2 del ejercicio "1-1-01" está "deshabilitado"
    Cuando se escribe "9" en la respuesta 2 del ejercicio "1-1-01"
    Entonces el botón para comprobar la respuesta 2 del ejercicio "1-1-01" está "habilitado"
    Cuando se escribe "" en la respuesta 2 del ejercicio "1-1-01"
    Entonces el botón para comprobar la respuesta 2 del ejercicio "1-1-01" está "deshabilitado"

  Escenario: Una respuesta correcta da ✓ y suma al contador
    Dado que se abre la práctica "parte-1/capitulo-01-arranque-rapido/practica-1-1"
    Entonces el ejercicio "1-1-01" cuenta "Correctas: 0 de 20"
    Cuando se escribe "9" en la respuesta 2 del ejercicio "1-1-01"
    Y se comprueba la respuesta 2 del ejercicio "1-1-01"
    Entonces la fila 2 del ejercicio "1-1-01" dice "✓ Correcto."
    Y el ejercicio "1-1-01" cuenta "Correctas: 1 de 20"
    Cuando se escribe "procedimiento" en la respuesta 9 del ejercicio "1-1-01"
    Y se presiona Enter en la respuesta 9 del ejercicio "1-1-01"
    Entonces la fila 9 del ejercicio "1-1-01" dice "✓ Correcto."
    Y el ejercicio "1-1-01" cuenta "Correctas: 2 de 20"
    Dado que se abre la práctica "parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-2"
    Cuando se escribe "promesa" en la respuesta 1 del ejercicio "6-2-02"
    Y se presiona Enter en la respuesta 1 del ejercicio "6-2-02"
    Entonces la fila 1 del ejercicio "6-2-02" dice "✓ Correcto."
    Y el ejercicio "6-2-02" cuenta "Correctas: 1 de 11"

  Escenario: Una respuesta incorrecta da ✗ y ofrece ver el valor
    Dado que se abre la práctica "parte-1/capitulo-01-arranque-rapido/practica-1-1"
    Cuando se escribe "7" en la respuesta 8 del ejercicio "1-1-01"
    Y se comprueba la respuesta 8 del ejercicio "1-1-01"
    Entonces la fila 8 del ejercicio "1-1-01" dice "✗ No es eso."
    Cuando se presiona "Ver el valor" en la fila 8 del ejercicio "1-1-01"
    Entonces la fila 8 del ejercicio "1-1-01" dice "Valor: 7.0"
    Y el ejercicio "1-1-01" cuenta "Correctas: 0 de 20"

  Escenario: Un menú de clasificación se corrige al elegir
    Dado que se abre la práctica "parte-1/capitulo-01-arranque-rapido/practica-1-4"
    Cuando se elige "error" en la respuesta 1 del ejercicio "1-4-04"
    Entonces la fila 1 del ejercicio "1-4-04" dice "✗ No es esa."
    Cuando se elige "expresión" en la respuesta 1 del ejercicio "1-4-04"
    Entonces la fila 1 del ejercicio "1-4-04" dice "✓ Correcto."
    Y el ejercicio "1-4-04" cuenta "Correctas: 1 de 21"

  Escenario: Una fila «escribir» compara el valor de la expresión escrita
    Dado que se abre la práctica "parte-1/capitulo-01-arranque-rapido/practica-1-3"
    Cuando se escribe "(caddr l1)" en la respuesta 1 del ejercicio "1-3-05"
    Y se comprueba la respuesta 1 del ejercicio "1-3-05"
    Entonces la fila 1 del ejercicio "1-3-05" dice "✗ Da miercoles: no es el valor pedido."
    Cuando se escribe "(car (cdr (cdr (cdr l1))))" en la respuesta 1 del ejercicio "1-3-05"
    Y se presiona Enter en la respuesta 1 del ejercicio "1-3-05"
    Entonces la fila 1 del ejercicio "1-3-05" dice "✓ Correcto."
    Y el ejercicio "1-3-05" cuenta "Correctas: 1 de 6"

  Escenario: Capturas de una tabla en un teléfono, con el tema claro y con el oscuro
    Dado que la pantalla mide 390 por 844
    Y que el navegador prefiere el tema "claro"
    Y que se abre la práctica "parte-1/capitulo-01-arranque-rapido/practica-1-1"
    Cuando se escribe "9" en la respuesta 2 del ejercicio "1-1-01"
    Y se comprueba la respuesta 2 del ejercicio "1-1-01"
    Y se escribe "21" en la respuesta 3 del ejercicio "1-1-01"
    Y se comprueba la respuesta 3 del ejercicio "1-1-01"
    Entonces la fila 3 del ejercicio "1-1-01" dice "✗ No es eso."
    Cuando se guarda una captura del ejercicio "1-1-01" en "predecir-telefono-claro"
    Y el navegador pasa al tema "oscuro"
    Y se guarda una captura del ejercicio "1-1-01" en "predecir-telefono-oscuro"

  # Las tablas de términos (; comparar: alfa o beta). La ★ 6-4-03 está en el texto de la sección
  # 6.4: su primera fila pide [y/x] λz.(z x), que da (λ z (z y)), y la tabla compara salvo α. El
  # escenario de la 6-6-09 (sumar numerales, bajo beta) usa el ejercicio que prevé
  # plan/catalogo-parte-1/borrador-capitulo-06.md: quien escriba la 6.6 ajusta la fila, las
  # respuestas y los mensajes a la tabla real, y quita @todo.
  Escenario: Un término renombrado da ✓ en una tabla alfa, escrito con \
    Dado que se abre la práctica "parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-4"
    Cuando se teclea "'(\ u (u y))" en la respuesta 1 del ejercicio "6-4-03"
    Entonces la respuesta 1 del ejercicio "6-4-03" contiene "'(λ u (u y))"
    Cuando se comprueba la respuesta 1 del ejercicio "6-4-03"
    Entonces la fila 1 del ejercicio "6-4-03" dice "✓ Correcto."

  Escenario: El botón λ escribe λ en la casilla de una tabla de términos
    Dado que se abre la práctica "parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-4"
    Cuando se teclea "'(" en la respuesta 1 del ejercicio "6-4-03"
    Y se presiona el botón λ de la respuesta 1 del ejercicio "6-4-03"
    Y se teclea " w (w y))" en la respuesta 1 del ejercicio "6-4-03"
    Entonces la respuesta 1 del ejercicio "6-4-03" contiene "'(λ w (w y))"
    Cuando se presiona Enter en la respuesta 1 del ejercicio "6-4-03"
    Entonces la fila 1 del ejercicio "6-4-03" dice "✓ Correcto."

  @todo
  Escenario: Un término β-equivalente da ✓ en una tabla beta
    Dado que se abre la práctica "parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-6"
    Cuando se escribe "'((λ n (λ f (λ x (f ((n f) x))))) (λ g (λ y (g y))))" en la respuesta 1 del ejercicio "6-6-09"
    Y se presiona Enter en la respuesta 1 del ejercicio "6-6-09"
    Entonces la fila 1 del ejercicio "6-6-09" dice "✓ Correcto."
