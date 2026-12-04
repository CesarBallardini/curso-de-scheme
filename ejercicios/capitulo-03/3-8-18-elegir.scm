; fuentes: ML-4-ej7, ML-4.50, ML-4.51, ML-4.54, ML-4.61, DP-5.2-13
;;; propuesto
; Un conjunto manejado solo con cinco operaciones: conjunto-vacio,
; vacio?, agregado y las dos funciones de elección, alguno (un elemento
; cualquiera de un conjunto no vacío) y sin-ese (el conjunto sin ese
; elemento). Escribir, sin usar car, cdr, cons ni null? sobre un
; conjunto:
; pertenece?: si x pertenece a s.
; union: la unión de a y b.
; subconjunto?: si a está incluido en b.
; como-lista: los elementos de s en una lista, en cualquier orden.
; minimo-del-conjunto y maximo-del-conjunto: el menor y el mayor de un
; conjunto no vacío de números.
; (minimo-del-conjunto (agregado 7 (agregado 2 (agregado 9 conjunto-vacio)))) ; ⇒ 2

(define conjunto-vacio '())

; firma: (conjunto-de a) -> booleano
(define (vacio? s)
  (null? s))

; firma: (conjunto-no-vacio-de a) -> a
(define (alguno s)
  (car s))

; firma: (conjunto-no-vacio-de a) -> (conjunto-de a)
(define (sin-ese s)
  (cdr s))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: a (conjunto-de a) -> booleano
(define (pertenece? x s)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  ...)

; firma: (conjunto-de a) -> (lista-de a)
(define (como-lista s)
  ...)

; firma: (conjunto-no-vacio-de numero) -> numero
(define (minimo-del-conjunto s)
  ...)

; firma: (conjunto-no-vacio-de numero) -> numero
(define (maximo-del-conjunto s)
  ...)
;;; solucion
(define conjunto-vacio '())

; firma: (conjunto-de a) -> booleano
(define (vacio? s)
  (null? s))

; firma: (conjunto-no-vacio-de a) -> a
(define (alguno s)
  (car s))

; firma: (conjunto-no-vacio-de a) -> (conjunto-de a)
(define (sin-ese s)
  (cdr s))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; La plantilla de siempre, con vacio?, alguno y sin-ese en lugar de
; null?, car y cdr.
; firma: a (conjunto-de a) -> booleano
(define (pertenece? x s)
  (cond ((vacio? s) #f)
        ((equal? (alguno s) x) #t)
        (else (pertenece? x (sin-ese s)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (if (vacio? a)
      b
      (agregado (alguno a) (union (sin-ese a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (or (vacio? a)
      (and (pertenece? (alguno a) b)
           (subconjunto? (sin-ese a) b))))

; firma: (conjunto-de a) -> (lista-de a)
(define (como-lista s)
  (if (vacio? s)
      '()
      (cons (alguno s) (como-lista (sin-ese s)))))

; firma: (conjunto-no-vacio-de numero) -> numero
(define (minimo-del-conjunto s)
  (if (vacio? (sin-ese s))
      (alguno s)
      (min (alguno s) (minimo-del-conjunto (sin-ese s)))))

; firma: (conjunto-no-vacio-de numero) -> numero
(define (maximo-del-conjunto s)
  (if (vacio? (sin-ese s))
      (alguno s)
      (max (alguno s) (maximo-del-conjunto (sin-ese s)))))
;;; pruebas
(define tres (agregado 7 (agregado 2 (agregado 9 conjunto-vacio))))
(probar "pertenece" (pertenece? 2 tres) #t)
(probar "no pertenece" (pertenece? 5 tres) #f)
(probar "nada pertenece al vacío" (pertenece? 5 conjunto-vacio) #f)
(probar "unión" (sort (como-lista (union tres (agregado 5 (agregado 2 conjunto-vacio)))) <) '(2 5 7 9))
(probar "unión con el vacío" (sort (como-lista (union conjunto-vacio tres)) <) '(2 7 9))
(probar "subconjunto" (subconjunto? (agregado 9 (agregado 7 conjunto-vacio)) tres) #t)
(probar "no subconjunto" (subconjunto? (agregado 1 conjunto-vacio) tres) #f)
(probar "como lista" (sort (como-lista tres) <) '(2 7 9))
(probar "mínimo" (minimo-del-conjunto tres) 2)
(probar "máximo" (maximo-del-conjunto tres) 9)
(probar "mínimo de uno" (minimo-del-conjunto (agregado -4 conjunto-vacio)) -4)
