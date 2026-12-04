; fuentes: FRBA08-G2-4.1..4.5
;;; propuesto
; Cinco listas por comprensión de Haskell, escritas con recursión. Cada
; una conserva el orden de la lista que recorre, y sus repeticiones.
; multiplos-de: los múltiplos de n en l.
; dobles-de-los-pares: el doble de cada par de l.
; menores-que: los elementos de l menores que n.
; diferencia-de-listas: los elementos de a que no están en b.
; interseccion-de-listas: los elementos de a que están en b.
; pertenece? (3.2) ya está escrita.
; (multiplos-de 3 '(4 9 6 7 3)) ; ⇒ (9 6 3)
; (dobles-de-los-pares '(1 2 3 4)) ; ⇒ (4 8)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: entero (lista-de entero) -> (lista-de entero)
(define (multiplos-de n l)
  ...)

; firma: (lista-de entero) -> (lista-de entero)
(define (dobles-de-los-pares l)
  ...)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (menores-que n l)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (diferencia-de-listas a b)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (interseccion-de-listas a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; [x | x <- l, x `mod` n == 0]: filtrar.
; firma: entero (lista-de entero) -> (lista-de entero)
(define (multiplos-de n l)
  (cond ((null? l) '())
        ((= (remainder (car l) n) 0) (cons (car l) (multiplos-de n (cdr l))))
        (else (multiplos-de n (cdr l)))))

; [2 * x | x <- l, even x]: filtrar y transformar en la misma pasada.
; firma: (lista-de entero) -> (lista-de entero)
(define (dobles-de-los-pares l)
  (cond ((null? l) '())
        ((even? (car l)) (cons (* 2 (car l)) (dobles-de-los-pares (cdr l))))
        (else (dobles-de-los-pares (cdr l)))))

; [x | x <- l, x < n]: filtrar.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (menores-que n l)
  (cond ((null? l) '())
        ((< (car l) n) (cons (car l) (menores-que n (cdr l))))
        (else (menores-que n (cdr l)))))

; [x | x <- a, x `notElem` b]: filtrar con la pertenencia negada.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (diferencia-de-listas a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia-de-listas (cdr a) b))
        (else (cons (car a) (diferencia-de-listas (cdr a) b)))))

; [x | x <- a, x `elem` b]: filtrar con la pertenencia.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (interseccion-de-listas a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion-de-listas (cdr a) b)))
        (else (interseccion-de-listas (cdr a) b))))
;;; pruebas
(probar "múltiplos de 3" (multiplos-de 3 '(4 9 6 7 3)) '(9 6 3))
(probar "ningún múltiplo" (multiplos-de 5 '(1 2 3)) '())
(probar "con el cero" (multiplos-de 4 '(0 4 5)) '(0 4))
(probar "dobles" (dobles-de-los-pares '(1 2 3 4)) '(4 8))
(probar "dobles de ninguno" (dobles-de-los-pares '(1 3 5)) '())
(probar "negativos pares" (dobles-de-los-pares '(-2 7 0)) '(-4 0))
(probar "menores" (menores-que 5 '(7 2 5 4 9 1)) '(2 4 1))
(probar "menores de nada" (menores-que 5 '()) '())
(probar "diferencia con repetidos" (diferencia-de-listas '(1 2 1 3) '(3)) '(1 2 1))
(probar "diferencia" (diferencia-de-listas '(a b c) '(b d)) '(a c))
(probar "intersección con repetidos" (interseccion-de-listas '(1 2 1 3) '(1 3)) '(1 1 3))
(probar "intersección vacía" (interseccion-de-listas '(a b) '(c)) '())
