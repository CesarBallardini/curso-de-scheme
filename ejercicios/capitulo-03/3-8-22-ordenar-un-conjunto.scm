; fuentes: ML-4.58, ML-4.59, ML-4.62, DP-5.2-16
;;; propuesto
; Los elementos de un conjunto de números en una lista de menor a mayor,
; de dos maneras, usando el conjunto solo con vacio?, alguno, sin-ese y
; las funciones ya escritas:
; en-orden-por-minimos: el mínimo primero, y después los demás en orden.
; en-orden-por-insercion: un elemento cualquiera, insertado en su lugar
; entre los demás ya ordenados.
; minimo-del-conjunto (3-8-18), sin-elemento e insertado-en-orden (3.6)
; ya están escritas.
; (en-orden-por-minimos '(7 2 9 4)) ; ⇒ (2 4 7 9)

; firma: (conjunto-de a) -> booleano
(define (vacio? s)
  (null? s))

; firma: (conjunto-no-vacio-de a) -> a
(define (alguno s)
  (car s))

; firma: (conjunto-no-vacio-de a) -> (conjunto-de a)
(define (sin-ese s)
  (cdr s))

; firma: (conjunto-no-vacio-de numero) -> numero
(define (minimo-del-conjunto s)
  (if (vacio? (sin-ese s))
      (alguno s)
      (min (alguno s) (minimo-del-conjunto (sin-ese s)))))

; sin-elemento: el conjunto s sin x. Es parte de la representación, como
; alguno y sin-ese: por eso usa cons.
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (sin-elemento x s)
  (cond ((vacio? s) s)
        ((equal? (alguno s) x) (sin-ese s))
        (else (cons (alguno s) (sin-elemento x (sin-ese s))))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (conjunto-de numero) -> (lista-de numero)
(define (en-orden-por-minimos s)
  ...)

; firma: (conjunto-de numero) -> (lista-de numero)
(define (en-orden-por-insercion s)
  ...)
;;; solucion
; firma: (conjunto-de a) -> booleano
(define (vacio? s)
  (null? s))

; firma: (conjunto-no-vacio-de a) -> a
(define (alguno s)
  (car s))

; firma: (conjunto-no-vacio-de a) -> (conjunto-de a)
(define (sin-ese s)
  (cdr s))

; firma: (conjunto-no-vacio-de numero) -> numero
(define (minimo-del-conjunto s)
  (if (vacio? (sin-ese s))
      (alguno s)
      (min (alguno s) (minimo-del-conjunto (sin-ese s)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (sin-elemento x s)
  (cond ((vacio? s) s)
        ((equal? (alguno s) x) (sin-ese s))
        (else (cons (alguno s) (sin-elemento x (sin-ese s))))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; Ordenamiento por selección: la recursión va sobre el conjunto sin su
; mínimo, que tiene un elemento menos.
; firma: (conjunto-de numero) -> (lista-de numero)
(define (en-orden-por-minimos s)
  (if (vacio? s)
      '()
      (let ((m (minimo-del-conjunto s)))
        (cons m (en-orden-por-minimos (sin-elemento m s))))))

; Ordenamiento por inserción: la recursión va sobre el conjunto sin el
; elemento elegido.
; firma: (conjunto-de numero) -> (lista-de numero)
(define (en-orden-por-insercion s)
  (if (vacio? s)
      '()
      (insertado-en-orden (alguno s) (en-orden-por-insercion (sin-ese s)))))
;;; pruebas
(probar "mínimos: cuatro" (en-orden-por-minimos '(7 2 9 4)) '(2 4 7 9))
(probar "mínimos: el vacío" (en-orden-por-minimos '()) '())
(probar "mínimos: uno" (en-orden-por-minimos '(5)) '(5))
(probar "mínimos: negativos" (en-orden-por-minimos '(0 -3 8 -1)) '(-3 -1 0 8))
(probar "mínimos: como sort" (en-orden-por-minimos '(6 1 9 3 5)) (sort '(6 1 9 3 5) <))
(probar "inserción: cuatro" (en-orden-por-insercion '(7 2 9 4)) '(2 4 7 9))
(probar "inserción: el vacío" (en-orden-por-insercion '()) '())
(probar "inserción: ya ordenado" (en-orden-por-insercion '(1 2 3)) '(1 2 3))
(probar "las dos dan lo mismo"
        (en-orden-por-insercion '(10 30 20 50 40))
        (en-orden-por-minimos '(10 30 20 50 40)))
