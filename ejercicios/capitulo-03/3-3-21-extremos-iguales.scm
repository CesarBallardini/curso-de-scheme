; fuentes: CS017-F17-HW7-1
;;; propuesto
; tramo-de-extremos-iguales: el tramo contiguo más largo de l, de dos o más
; elementos, cuyo primer elemento es igual al último. Si hay dos igual de
; largos, el que empieza antes. Si no hay ninguno, la vacía.
; reversa y cola-desde (de la sección 3.2: la cola de l que empieza en la
; primera aparición de x, o #f) ya están escritas.
; (tramo-de-extremos-iguales '(4 1 2 3 1 5 2)) ; ⇒ (2 3 1 5 2)
; (tramo-de-extremos-iguales '(a b c)) ; ⇒ ()
; Sugerencia: escribir primero el más largo que empieza en el primer
; elemento de l, y comparar con la respuesta para el resto.

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; firma: a (lista-de a) -> (lista-de a) o #f
(define (cola-desde x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) l)
        (else (cola-desde x (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (tramo-de-extremos-iguales l)
  ...)
;;; solucion
; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; firma: a (lista-de a) -> (lista-de a) o #f
(define (cola-desde x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) l)
        (else (cola-desde x (cdr l)))))

; el-mas-largo: la más larga de dos listas; si miden lo mismo, la primera.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (el-mas-largo a b)
  (if (>= (length a) (length b)) a b))

; tramo-desde-el-primero: el tramo más largo de la lista no vacía l que
; empieza en su primer elemento y termina en otra aparición de él, o la
; vacía. Al revés, el resto empieza por su final: la primera aparición en
; el resto al revés es la última aparición en el resto.
; firma: (lista-de a) -> (lista-de a)
(define (tramo-desde-el-primero l)
  (let ((hasta-la-ultima (cola-desde (car l) (reversa (cdr l)))))
    (if hasta-la-ultima
        (cons (car l) (reversa hasta-la-ultima))
        '())))

; firma: (lista-de a) -> (lista-de a)
(define (tramo-de-extremos-iguales l)
  (if (null? l)
      '()
      (el-mas-largo (tramo-desde-el-primero l)
                    (tramo-de-extremos-iguales (cdr l)))))
;;; pruebas
(probar "en el medio" (tramo-de-extremos-iguales '(4 1 2 3 1 5 2)) '(2 3 1 5 2))
(probar "ninguno" (tramo-de-extremos-iguales '(a b c)) '())
(probar "la vacía" (tramo-de-extremos-iguales '()) '())
(probar "un elemento no alcanza" (tramo-de-extremos-iguales '(a)) '())
(probar "dos iguales seguidos" (tramo-de-extremos-iguales '(x a a y)) '(a a))
(probar "la lista entera" (tramo-de-extremos-iguales '(1 2 3 1)) '(1 2 3 1))
(probar "hasta la última aparición" (tramo-de-extremos-iguales '(1 2 1 3 1 4)) '(1 2 1 3 1))
(probar "empate: el que empieza antes"
        (tramo-de-extremos-iguales '(a b a c d c))
        '(a b a))
