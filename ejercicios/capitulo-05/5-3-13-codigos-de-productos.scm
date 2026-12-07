; fuentes: CA-5.12, CA-5.13, CA-5.14
;;; propuesto
; verificador, del ejercicio 5-3-12: recibe f y m y devuelve el
; predicado que dice si una lista de cifras es válida. Las posiciones se
; cuentan desde la derecha y empiezan en 1.
; Definir, cada uno en una línea con verificador:
; A. codigo-de-barras-valido?: m = 10; f(i, d) es d si i es impar y 3d
;    si i es par.
; B. tarjeta-valida?: m = 10; f(i, d) es d si i es impar; si i es par,
;    es 2d, y si 2d pasa de 9, se le resta 9.
; C. giro-valido?: m = 9; f(i, d) es d, salvo en la posición 1, donde
;    es -d.
; (codigo-de-barras-valido? '(3 0 8 5 1 6 2 9 4 7 0 9)) ; ⇒ #t
; (tarjeta-valida? '(5 9)) ; ⇒ #t
; (giro-valido? '(1 2 3)) ; ⇒ #t

; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma-desde i cifras-al-reves)
    (if (null? cifras-al-reves)
        0
        (+ (f i (car cifras-al-reves))
           (suma-desde (+ i 1) (cdr cifras-al-reves)))))
  (lambda (cifras)
    (= 0 (remainder (suma-desde 1 (reverse cifras)) m))))

; firma: (lista-de natural) -> booleano
(define codigo-de-barras-valido?
  ...)

; firma: (lista-de natural) -> booleano
(define tarjeta-valida?
  ...)

; firma: (lista-de natural) -> booleano
(define giro-valido?
  ...)
;;; solucion
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma-desde i cifras-al-reves)
    (if (null? cifras-al-reves)
        0
        (+ (f i (car cifras-al-reves))
           (suma-desde (+ i 1) (cdr cifras-al-reves)))))
  (lambda (cifras)
    (= 0 (remainder (suma-desde 1 (reverse cifras)) m))))

; firma: (lista-de natural) -> booleano
(define codigo-de-barras-valido?
  (verificador (lambda (i d) (if (odd? i) d (* 3 d))) 10))

; firma: (lista-de natural) -> booleano
(define tarjeta-valida?
  (verificador (lambda (i d)
                 (cond ((odd? i) d)
                       ((> (* 2 d) 9) (- (* 2 d) 9))
                       (else (* 2 d))))
               10))

; firma: (lista-de natural) -> booleano
(define giro-valido?
  (verificador (lambda (i d) (if (= i 1) (- d) d)) 9))
;;; alternativa con-nombres
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma-desde i cifras-al-reves)
    (if (null? cifras-al-reves)
        0
        (+ (f i (car cifras-al-reves))
           (suma-desde (+ i 1) (cdr cifras-al-reves)))))
  (lambda (cifras)
    (= 0 (remainder (suma-desde 1 (reverse cifras)) m))))

; Cada f con su nombre: lo que aporta la cifra d en la posición i.
; firma: natural-positivo natural -> natural
(define (termino-de-barras i d)
  (if (odd? i) d (* 3 d)))

; firma: natural-positivo natural -> natural
(define (termino-de-tarjeta i d)
  (cond ((odd? i) d)
        ((> (* 2 d) 9) (- (* 2 d) 9))
        (else (* 2 d))))

; firma: natural-positivo natural -> entero
(define (termino-de-giro i d)
  (if (= i 1) (- d) d))

; firma: (lista-de natural) -> booleano
(define codigo-de-barras-valido? (verificador termino-de-barras 10))

; firma: (lista-de natural) -> booleano
(define tarjeta-valida? (verificador termino-de-tarjeta 10))

; firma: (lista-de natural) -> booleano
(define giro-valido? (verificador termino-de-giro 9))
;;; alternativa como-el-libro
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma-desde i cifras-al-reves)
    (if (null? cifras-al-reves)
        0
        (+ (f i (car cifras-al-reves))
           (suma-desde (+ i 1) (cdr cifras-al-reves)))))
  (lambda (cifras)
    (= 0 (remainder (suma-desde 1 (reverse cifras)) m))))

; firma: (lista-de natural) -> booleano
(define codigo-de-barras-valido?
  (verificador (lambda (i d) (if (odd? i) d (* 3 d))) 10))

; La regla de la tarjeta como la da el libro: 2d si d < 5, y 2d + 1 si
; d >= 5. Da 10 más que restar 9, y eso no cambia el resto de dividir
; por 10.
; firma: (lista-de natural) -> booleano
(define tarjeta-valida?
  (verificador (lambda (i d)
                 (cond ((odd? i) d)
                       ((< d 5) (* 2 d))
                       (else (+ (* 2 d) 1))))
               10))

; firma: (lista-de natural) -> booleano
(define giro-valido?
  (verificador (lambda (i d) (if (= i 1) (- d) d)) 9))
;;; pruebas
(probar "A: un código válido" (codigo-de-barras-valido? '(3 0 8 5 1 6 2 9 4 7 0 9)) #t)
(probar "A: otro código válido" (codigo-de-barras-valido? '(2 4 1 1 0 3 6 8 5 9 2 7)) #t)
(probar "A: una cifra cambiada" (codigo-de-barras-valido? '(3 0 8 5 1 6 2 9 4 7 3 9)) #f)
(probar "A: 8 y 5 intercambiados" (codigo-de-barras-valido? '(3 0 5 8 1 6 2 9 4 7 0 9)) #f)
(probar "A: 1 y 6 intercambiados no se detecta" (codigo-de-barras-valido? '(3 0 8 5 6 1 2 9 4 7 0 9)) #t)
(probar "A: el peso 3 va en las posiciones pares" (codigo-de-barras-valido? '(3 1)) #t)
(probar "A: no en las impares" (codigo-de-barras-valido? '(1 3)) #f)
(probar "B: una tarjeta válida" (tarjeta-valida? '(9 0 1 3 5 8 4 2 7 6 6 0 3 1 9 7)) #t)
(probar "B: otra tarjeta válida" (tarjeta-valida? '(9 0 4 4 2 1 7 5 3 8 0 6 2 9 1 9)) #t)
(probar "B: una cifra cambiada" (tarjeta-valida? '(9 0 1 3 5 8 4 2 1 6 6 0 3 1 9 7)) #f)
(probar "B: dos vecinas intercambiadas" (tarjeta-valida? '(9 0 4 4 2 1 7 3 5 8 0 6 2 9 1 9)) #f)
(probar "B: 9 y 0 intercambiados no se detecta" (tarjeta-valida? '(0 9 1 3 5 8 4 2 7 6 6 0 3 1 9 7)) #t)
(probar "B: 2·5 = 10 pasa de 9: vale 1" (tarjeta-valida? '(5 9)) #t)
(probar "B: 2·1 = 2 no pasa de 9" (tarjeta-valida? '(1 8)) #t)
(probar "B: la cifra de la posición 1 no se duplica" (tarjeta-valida? '(9 1)) #t)
(probar "C: un giro válido" (giro-valido? '(5 3 0 6 1 8 2 7 4 4 4)) #t)
(probar "C: 6 y 1 intercambiados no se detecta" (giro-valido? '(5 3 0 1 6 8 2 7 4 4 4)) #t)
(probar "C: un 0 cambiado por un 7" (giro-valido? '(5 3 7 6 1 8 2 7 4 4 4)) #f)
(probar "C: resta la cifra de la derecha" (giro-valido? '(1 2 3)) #t)
(probar "C: no la de la izquierda" (giro-valido? '(3 2 1)) #f)
(probar "C: dos cifras de control posibles, la 0"
        (giro-valido? '(6 2 0 9 4 7 1 5 3 8 0)) #t)
(probar "C: dos cifras de control posibles, la 9"
        (giro-valido? '(6 2 0 9 4 7 1 5 3 8 9)) #t)
;;; contexto
; firma: (natural-positivo natural -> entero) natural-positivo -> ((lista-de natural) -> booleano)
(define (verificador f m)
  (define (suma-desde i cifras-al-reves)
    (if (null? cifras-al-reves)
        0
        (+ (f i (car cifras-al-reves))
           (suma-desde (+ i 1) (cdr cifras-al-reves)))))
  (lambda (cifras)
    (= 0 (remainder (suma-desde 1 (reverse cifras)) m))))

; La prueba del nueve: la suma de las cifras, sin pesos, divisible por 9.
; firma: (lista-de natural) -> booleano
(define suma-divisible-por-9? (verificador (lambda (i d) d) 9))

(define codigos-de-barras
  '((3 0 8 5 1 6 2 9 4 7 0 9)
    (3 0 8 5 1 6 2 9 4 7 3 9)
    (3 0 5 8 1 6 2 9 4 7 0 9)
    (3 0 8 5 6 1 2 9 4 7 0 9)))
(define sin-control '(2 4 1 1 0 3 6 8 5 9 2))
(define leido-1 '(9 0 1 3 5 8 4 2 1 6 6 0 3 1 9 7))
(define cargado-1 '(9 0 1 3 5 8 4 2 1 6 6 0 3 1 9 7))
(define leido-2 '(9 0 4 4 2 1 7 5 3 8 0 6 2 9 1 9))
(define cargado-2 '(9 0 4 4 2 1 7 3 5 8 0 6 2 9 1 9))
(define giro-a '(5 3 0 1 6 8 2 7 4 4 4))
(define giro-b '(5 3 7 6 1 8 2 7 4 4 4))
(define giro-sin-control '(6 2 0 9 4 7 1 5 3 8))
;;; predecir
; La prueba del nueve no tiene pesos: ¿qué errores ve?
(suma-divisible-por-9? '(4 5))                 ; ⇒ #t
; 4 + 5 = 9.
(suma-divisible-por-9? '(5 4))                 ; ⇒ #t
; Las mismas cifras en otro orden dan la misma suma: sin pesos, un intercambio no se ve nunca.
(suma-divisible-por-9? '(1 0 8))               ; ⇒ #t
; 1 + 0 + 8 = 9.
(suma-divisible-por-9? '(1 7 8))               ; ⇒ #f
; Cambiar el 0 por un 7 suma 7, que no es múltiplo de 9: se detecta.
(suma-divisible-por-9? '(1 9 8))               ; ⇒ #t
; Cambiar el 0 por un 9 suma 9, que es múltiplo de 9: no se detecta. Con m = 9, el 0 y el 9 son la misma cifra.
;;; escribir
; ? Con map y verificador, la lista que dice, para cada código de
;   codigos-de-barras, si es un código de barras válido.
(map (verificador (lambda (i d) (if (odd? i) d (* 3 d))) 10) codigos-de-barras)
; Da (#t #f #f #t). El segundo tiene una cifra cambiada, y se detecta. El tercero intercambia el 8 y el 5, que difieren en 3: los pesos 1 y 3 cambian la suma en 2·3 = 6, y se detecta. El cuarto intercambia el 1 y el 6, que difieren en 5: la suma cambia en 2·5 = 10, que es múltiplo de 10, y el error pasa. El código de barras no ve el intercambio de dos vecinas que difieren en 5.
; ? La cifra de control que, agregada al final de sin-control, lo
;   vuelve un código de barras válido.
7
; Sin la cifra de control, las posiciones corren un lugar: la de la derecha de sin-control, el 2, pasa a la posición 2 y lleva peso 3. La suma de sus términos es 73, y 73 + 7 = 80 es múltiplo de 10. Se puede encontrar probando las diez cifras con codigo-de-barras-valido? y append.
; ? Los dos giros: el que el verificador de giros rechaza.
giro-b
; giro-b cambia un 0 por un 7: la suma cambia en 7, que no es múltiplo de 9. giro-a intercambia el 6 y el 1, lejos de la posición 1: la suma de cifras no cambia, y pasa.
; ? La lista, en orden, de las cifras de 0 a 9 que, agregadas al final
;   de giro-sin-control, lo vuelven un giro válido.
'(0 9)
; Las dos dan el mismo resto al dividir por 9. Por eso el giro no distingue un 0 de un 9 en ningún lugar.
;;; clasificar
; El cliente lee su número de tarjeta en voz alta (leido-1, leido-2) y
; el vendedor carga lo que escucha (cargado-1, cargado-2). El sistema
; rechaza las dos cargas. En cada caso, ¿quién se equivocó?
; opciones: el cliente, el vendedor
"La primera vez: leido-1 y cargado-1." ; ⇒ el cliente
; cargado-1 es igual a leido-1: el vendedor cargó lo que escuchó. Pero leido-1 no es un número de tarjeta válido, así que el cliente lo leyó mal (cambió el 7 de la posición 8 por un 1).
"La segunda vez: leido-2 y cargado-2." ; ⇒ el vendedor
; leido-2 es válido, y cargado-2 no: el vendedor intercambió el 5 y el 3 al cargarlo.
;;; clasificar
; Los dos giros, giro-a y giro-b, salieron del mismo giro válido, con un
; error cada uno: un intercambio de dos cifras vecinas o una cifra
; cambiada. ¿Cuál tiene cada uno?
; opciones: un intercambio, una cifra cambiada
"El error de giro-a." ; ⇒ un intercambio
; El verificador acepta giro-a. Un intercambio fuera de la posición 1 deja la misma suma, y es el único de los dos errores que no puede ver.
"El error de giro-b." ; ⇒ una cifra cambiada
; El verificador rechaza giro-b: cambió la suma. Por eso los otros sistemas usan pesos distintos según la posición: así un intercambio también cambia la suma.
