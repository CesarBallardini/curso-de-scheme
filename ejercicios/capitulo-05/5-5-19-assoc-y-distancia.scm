; fuentes: ML-6.52, ML-6.54, WFM-ej-composicion-ecuacional
;;; propuesto
; Ninguna función se llama a sí misma, y ninguna tiene lambda.
; A. pares-con-clave: los pares de la tabla cuya clave es igual a la
;    dada, en su orden, con filtrar y una composición.
; B. valor-de: el valor de la clave en la tabla, como el de la sección
;    3.9: el del primer par con esa clave, o por-omision si no hay
;    ninguno. Con pares-con-clave.
; C. pares: de dos puntos con la misma cantidad de coordenadas, la lista
;    de las listas de dos con la coordenada de cada uno.
; D. diferencia-al-cuadrado: de una lista de dos números (a b), el
;    cuadrado de a - b, sin nombrar la lista.
; E. distancia: la distancia euclídea entre dos puntos, aplicando a
;    (pares p q) la composición de sqrt, suma y map de D.
; (pares-con-clave 'b '((a . 1) (b . 2) (b . 3))) ; ⇒ ((b . 2) (b . 3))
; (valor-de 'b '((a . 1) (b . 2) (b . 3)) 0)     ; ⇒ 2
; (pares '(1 2 3) '(4 5 6))                      ; ⇒ ((1 4) (2 5) (3 6))
; (diferencia-al-cuadrado '(2 7))                ; ⇒ 25
; (distancia '(0 0) '(1 1))                      ; ⇒ 1.4142135623730951

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; Del ejemplo 5-5-a-nivel-de-funciones.
; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (pares-con-clave clave tabla)
  ...)

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  ...)

; firma: (lista-de numero) (lista-de numero) -> (lista-de (lista numero numero))
(define (pares p q)
  ...)

; firma: (lista numero numero) -> numero
(define diferencia-al-cuadrado
  ...)

; firma: (lista-de numero) (lista-de numero) -> numero
(define (distancia p q)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; La pregunta de cada par: ¿su clave, el car, es igual a la buscada?
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (pares-con-clave clave tabla)
  (filtrar (componer (igual-a clave) car) tabla))

; El primero de los pares con la clave, y su valor. Si no hay ninguno,
; car de la vacía sería un error: por eso el if.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (let ((encontrados (pares-con-clave clave tabla)))
    (if (null? encontrados)
        por-omision
        (cdr (car encontrados)))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de (lista numero numero))
(define (pares p q)
  (map list p q))

; apply - recibe la lista (a b) y da a - b; después, el cuadrado.
; firma: (lista numero numero) -> numero
(define diferencia-al-cuadrado
  (componer cuadrado (seccion-izquierda apply -)))

; La composición de MacLennan, de derecha a izquierda: la diferencia al
; cuadrado de cada par, la suma y la raíz.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (distancia p q)
  ((componer sqrt
             (componer suma (seccion-izquierda map diferencia-al-cuadrado)))
   (pares p q)))
;;; alternativa con-map
; El valor del primer par con la clave también es el primero de los
; valores de todos los pares con la clave: car después de map cdr.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (pares-con-clave clave tabla)
  (filtrar (componer (igual-a clave) car) tabla))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (let ((valores (map cdr (pares-con-clave clave tabla))))
    (if (null? valores)
        por-omision
        (car valores))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de (lista numero numero))
(define (pares p q)
  (map list p q))

; firma: (lista numero numero) -> numero
(define diferencia-al-cuadrado
  (componer cuadrado (seccion-izquierda apply -)))

; La misma cadena, con las llamadas anidadas en lugar de compuestas.
; firma: (lista-de numero) (lista-de numero) -> numero
(define (distancia p q)
  (sqrt (suma (map diferencia-al-cuadrado (pares p q)))))
;;; pruebas
; Las versiones de la sección 3.9 y del ejercicio 1-5-03, para comparar.
(define (valor-de-recursivo clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de-recursivo clave (cdr tabla) por-omision))))
(define (distancia-del-plano p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define alturas '((ana . 162) (bruno . 175) (carla . 158)))
(probar "A: dos pares con la clave" (pares-con-clave 'b '((a . 1) (b . 2) (c . 0) (b . 3)))
        '((b . 2) (b . 3)))
(probar "A: ninguno" (pares-con-clave 'dario alturas) '())
(probar "A: la tabla vacía" (pares-con-clave 'a '()) '())
(probar "A: claves que son cadenas" (pares-con-clave "Parana" '(("Rosario" 8 14) ("Parana" 9 15)))
        '(("Parana" 9 15)))
(probar "B: como la de 3.9" (valor-de 'bruno alturas 0) (valor-de-recursivo 'bruno alturas 0))
(probar "B: la clave no está" (valor-de 'dario alturas 'sin-dato) 'sin-dato)
(probar "B: la tabla vacía" (valor-de 'carla '() 0) 0)
(probar "B: vale el primer par" (valor-de 2 '((1 . 31) (2 . 28) (2 . 29)) 0)
        (valor-de-recursivo 2 '((1 . 31) (2 . 28) (2 . 29)) 0))
(probar "B: un valor que es una lista" (valor-de "Parana" '(("Rosario" 8 14) ("Parana" 9 15)) '())
        '(9 15))
(probar "C: tres coordenadas" (pares '(1 2 3) '(4 5 6)) '((1 4) (2 5) (3 6)))
(probar "C: sin coordenadas" (pares '() '()) '())
(probar "C: una coordenada" (pares '(-1/2) '(7)) '((-1/2 7)))
(probar "D: el ejemplo" (diferencia-al-cuadrado '(2 7)) 25)
(probar "D: el otro orden da lo mismo" (diferencia-al-cuadrado '(7 2)) 25)
(probar "D: iguales" (diferencia-al-cuadrado '(4 4)) 0)
(probar "D: racionales" (diferencia-al-cuadrado '(1/2 -1)) 9/4)
(probar-aprox "E: la diagonal del cuadrado" (distancia '(0 0) '(1 1)) 1.4142135623730951 1e-9)
(probar-aprox "E: como la de 1-5-03" (distancia '(3 1) '(0 -2))
              (distancia-del-plano '(3 . 1) '(0 . -2)) 1e-9)
(probar-aprox "E: tres coordenadas" (distancia '(1 2 3) '(2 4 6)) 3.7416573867739413 1e-9)
(probar-aprox "E: una coordenada" (distancia '(1.5) '(0)) 1.5 1e-9)
(probar-aprox "E: el mismo punto" (distancia '(2.5 1.5) '(2.5 1.5)) 0 1e-9)
