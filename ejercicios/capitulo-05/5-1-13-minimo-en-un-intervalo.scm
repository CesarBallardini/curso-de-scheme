; fuentes: CA-5.17, CA-5.24
;;; propuesto
; A. entero-del-minimo: el entero de [a, b] donde f toma su menor valor,
;    con a y b enteros y a <= b. Si el menor valor aparece en más de un
;    entero, el primero: el más cercano a a. Completar los dos huecos.
; B. llamadas-a-f: cuántas veces aplica f la llamada
;    (entero-del-minimo f a b), con a <= b. No depende de f: sale de la
;    forma de la recursión.
; (entero-del-minimo (lambda (x) (- (* x x) (* 2 x))) 0 4) ; ⇒ 1
; (llamadas-a-f 0 4) ; ⇒ 8

; firma: (entero -> numero) entero entero -> entero
(define (entero-del-minimo f a b)
  (if (= a b)
      a
      (let ((del-minimo-en-el-resto ...))
        (if ...
            a
            del-minimo-en-el-resto))))

; firma: entero entero -> natural
(define (llamadas-a-f a b)
  ...)
;;; solucion
; firma: (entero -> numero) entero entero -> entero
(define (entero-del-minimo f a b)
  (if (= a b)
      a
      (let ((del-minimo-en-el-resto (entero-del-minimo f (+ a 1) b)))
        (if (<= (f a) (f del-minimo-en-el-resto))
            a
            del-minimo-en-el-resto))))

; Con un solo entero no se aplica f. Con más, se aplica dos veces en
; este nivel, (f a) y (f del-minimo-en-el-resto), más las veces de la
; llamada sobre [a + 1, b], que se hace una sola vez.
; firma: entero entero -> natural
(define (llamadas-a-f a b)
  (if (= a b)
      0
      (+ 2 (llamadas-a-f (+ a 1) b))))
;;; alternativa por-formula
; firma: (entero -> numero) entero entero -> entero
(define (entero-del-minimo f a b)
  (if (= a b)
      a
      (let ((del-minimo-en-el-resto (entero-del-minimo f (+ a 1) b)))
        (if (<= (f a) (f del-minimo-en-el-resto))
            a
            del-minimo-en-el-resto))))

; Hay b - a niveles con dos aplicaciones cada uno.
; firma: entero entero -> natural
(define (llamadas-a-f a b)
  (* 2 (- b a)))
;;; alternativa iterativa
; La búsqueda de CA-5.24: recorre el intervalo de izquierda a derecha y
; lleva el mejor entero visto. Solo lo cambia si encuentra uno
; estrictamente menor, así que en un empate se queda con el primero.
; firma: (entero -> numero) entero entero -> entero
(define (entero-del-minimo f a b)
  (let buscar ((elegido a) (siguiente (+ a 1)))
    (if (> siguiente b)
        elegido
        (buscar (if (< (f siguiente) (f elegido))
                    siguiente
                    elegido)
                (+ siguiente 1)))))

; Una vuelta por cada siguiente de a + 1 a b, con dos aplicaciones de f.
; firma: entero entero -> natural
(define (llamadas-a-f a b)
  (let contar ((siguiente (+ a 1)) (llamadas 0))
    (if (> siguiente b)
        llamadas
        (contar (+ siguiente 1) (+ llamadas 2)))))
;;; pruebas
(probar "A: el ejemplo, x² - 2x en [0, 4]"
        (entero-del-minimo (lambda (x) (- (* x x) (* 2 x))) 0 4) 1)
(probar "A: un solo entero" (entero-del-minimo abs 5 5) 5)
(probar "A: abs en [-5, 5]" (entero-del-minimo abs -5 5) 0)
(probar "A: el opuesto, -, en [1, 10]: el último" (entero-del-minimo - 1 10) 10)
(probar "A: el mínimo en el primero" (entero-del-minimo (lambda (x) x) 3 9) 3)
(probar "A: un empate en 3 y 4: el primero"
        (entero-del-minimo (lambda (x) (* (- x 2) (- x 5))) 0 7) 3)
(probar "A: una función constante: a" (entero-del-minimo (lambda (x) 7) -3 3) -3)
(probar "A: el cuadrado en [-6, -2]" (entero-del-minimo (lambda (x) (* x x)) -6 -2) -2)
(probar "A: valores racionales" (entero-del-minimo (lambda (x) (/ 1 x)) 1 9) 9)
(probar "A: un mínimo en el medio"
        (entero-del-minimo (lambda (x) (abs (- (* 3 x) 20))) 0 12) 7)
(probar "B: el ejemplo" (llamadas-a-f 0 4) 8)
(probar "B: un solo entero" (llamadas-a-f 5 5) 0)
(probar "B: [-3, 3]" (llamadas-a-f -3 3) 12)
(probar "B: mil enteros" (llamadas-a-f 1 1000) 1998)
;;; contexto
; La búsqueda de CA-5.24, de izquierda a derecha, con el mejor entero
; visto hasta ahora.
; firma: (entero -> numero) entero entero -> entero
(define (entero-del-minimo-iterativo f a b)
  (let buscar ((elegido a) (siguiente (+ a 1)))
    (if (> siguiente b)
        elegido
        (buscar (if (< (f siguiente) (f elegido))
                    siguiente
                    elegido)
                (+ siguiente 1)))))

; La de A sin el let: escribe dos veces la llamada sobre el resto.
; firma: (entero -> numero) entero entero -> entero
(define (entero-del-minimo-sin-let f a b)
  (cond ((= a b) a)
        ((<= (f a) (f (entero-del-minimo-sin-let f (+ a 1) b))) a)
        (else (entero-del-minimo-sin-let f (+ a 1) b))))
;;; clasificar
; ¿Cómo crece la cantidad de aplicaciones de f con la cantidad n de
; enteros del intervalo?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"entero-del-minimo, con cualquier f" ; ⇒ lineal
; Dos aplicaciones por nivel y n - 1 niveles: 2n - 2. El let calcula una
; sola vez el entero del mínimo en el resto.
"entero-del-minimo-iterativo, con cualquier f" ; ⇒ lineal
; Dos aplicaciones por vuelta y n - 1 vueltas: también 2n - 2.
"entero-del-minimo-sin-let, con una f creciente, como (lambda (x) x)" ; ⇒ lineal
; f(a) es siempre menor que el valor en cualquier entero del resto: la
; segunda cláusula devuelve a, y la llamada sobre el resto se hizo una sola
; vez, en la condición.
"entero-del-minimo-sin-let, con una f decreciente, como -" ; ⇒ exponencial
; La condición es siempre falsa: la tercera cláusula vuelve a hacer la
; llamada sobre el resto, y cada entero más duplica el trabajo.
"entero-del-minimo-sin-let, con una f constante" ; ⇒ lineal
; (<= 7 7) es verdadero: los empates caen en la segunda cláusula, como con
; una f creciente. Con < en lugar de <= caerían en la tercera, y el costo
; sería exponencial.
;;; clasificar
; Con n enteros en el intervalo, y n mayor que 1:
; opciones: n - 1, n, 2n - 2, 2n, n²
"Las aplicaciones de f que hace entero-del-minimo-iterativo" ; ⇒ 2n - 2
; Cada vuelta aplica f al siguiente y al elegido, y hay una vuelta por cada
; entero salvo el primero.
"La menor cantidad de aplicaciones de f con la que una búsqueda correcta encuentra siempre el mínimo" ; ⇒ n
; Hace falta el valor de f en cada entero: si uno queda sin mirar, f
; podría tener allí su mínimo. Y alcanza con uno por entero, si la búsqueda
; recuerda el valor del elegido en lugar de volver a calcularlo.
