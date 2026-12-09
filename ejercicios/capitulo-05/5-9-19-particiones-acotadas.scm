; fuentes: PY-mb-proj.list-partitions, PY-sp15-proj4.list-partitions
;;; propuesto
; particiones, del ejercicio 5-9-06, y filtrar, de la sección 5.4, ya
; están escritas. Cada resultado va en el orden de particiones: de la
; partición con la parte más grande a la de la más chica.
; A. particiones-acotadas: las particiones de n con a lo sumo k partes,
;    y cada parte no mayor que m.
; B. particiones-sin-consecutivos: las particiones de n en las que no
;    aparecen dos números consecutivos (una parte puede repetirse).
; (particiones-acotadas 6 2 4) ; ⇒ ((4 2) (3 3))
; (particiones-sin-consecutivos 5) ; ⇒ ((5) (4 1) (3 1 1) (1 1 1 1 1))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejemplo 5-2-combinaciones.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; Del ejercicio 5-9-06: las particiones de n con partes hasta tope.
; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones n tope)
  (cond ((= n 0) (list '()))
        ((or (< n 0) (= tope 0)) '())
        (else (append (antepuesto-a-cada-una tope (particiones (- n tope) tope))
                      (particiones n (- tope 1))))))

; firma: natural natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones-acotadas n k m)
  ...)

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-sin-consecutivos n)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones n tope)
  (cond ((= n 0) (list '()))
        ((or (< n 0) (= tope 0)) '())
        (else (append (antepuesto-a-cada-una tope (particiones (- n tope) tope))
                      (particiones n (- tope 1))))))

; Generar y filtrar: las de partes hasta m ya cumplen la segunda
; condición; falta la cantidad de partes.
; firma: natural natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones-acotadas n k m)
  (filtrar (lambda (p) (<= (length p) k))
           (particiones n m)))

; Como la partición es decreciente, dos números consecutivos tendrían
; que estar uno al lado del otro: basta mirar cada parte con la que
; sigue.
; firma: (lista-de natural-positivo) -> booleano
(define (sin-consecutivos? p)
  (or (null? p)
      (null? (cdr p))
      (and (not (= (- (car p) (cadr p)) 1))
           (sin-consecutivos? (cdr p)))))

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-sin-consecutivos n)
  (filtrar sin-consecutivos? (particiones n n)))
;;; alternativa podando
; Las dos condiciones se controlan mientras se generan las particiones.
; A: cada parte que se usa gasta una de las k; sin partes disponibles y
; con algo que sumar, ninguna.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural natural natural -> (lista-de (lista-de natural-positivo))
(define (particiones-acotadas n k m)
  (cond ((= n 0) (list '()))
        ((or (< n 0) (= m 0) (= k 0)) '())
        (else (append (antepuesto-a-cada-una
                       m
                       (particiones-acotadas (- n m) (- k 1) m))
                      (particiones-acotadas n k (- m 1))))))

; B: sin-consecutivos-hasta da las de partes hasta tope;
; con-primera-parte, las que empiezan con la parte p. Después de una
; parte p, la siguiente es otra p o una de hasta p - 2: nunca p - 1.
; firma: natural natural -> (lista-de (lista-de natural-positivo))
(define (sin-consecutivos-hasta n tope)
  (cond ((= n 0) (list '()))
        ((<= tope 0) '())
        (else (append (con-primera-parte n tope)
                      (sin-consecutivos-hasta n (- tope 1))))))

; firma: natural natural-positivo -> (lista-de (lista-de natural-positivo))
(define (con-primera-parte n p)
  (if (> p n)
      '()
      (antepuesto-a-cada-una
       p
       (append (con-primera-parte (- n p) p)
               (sin-consecutivos-hasta (- n p) (- p 2))))))

; firma: natural -> (lista-de (lista-de natural-positivo))
(define (particiones-sin-consecutivos n)
  (sin-consecutivos-hasta n n))
;;; pruebas
(probar "A: seis en a lo sumo dos partes de hasta 4"
        (particiones-acotadas 6 2 4)
        '((4 2) (3 3)))
(probar "A: seis en a lo sumo tres partes de hasta 3"
        (particiones-acotadas 6 3 3)
        '((3 3) (3 2 1) (2 2 2)))
(probar "A: sin límite efectivo, todas"
        (particiones-acotadas 5 5 5)
        '((5) (4 1) (3 2) (3 1 1) (2 2 1) (2 1 1 1) (1 1 1 1 1)))
(probar "A: imposible: diez en dos partes de hasta 4"
        (particiones-acotadas 10 2 4)
        '())
(probar "A: cero, la vacía" (particiones-acotadas 0 2 3) '(()))
(probar "A: cada una cumple las dos cotas"
        (map (lambda (p) (list (apply + p) (<= (length p) 4) (<= (apply max p) 5)))
             (particiones-acotadas 12 4 5))
        '((12 #t #t) (12 #t #t) (12 #t #t) (12 #t #t) (12 #t #t) (12 #t #t)
          (12 #t #t) (12 #t #t) (12 #t #t) (12 #t #t) (12 #t #t)))
(probar "B: las de cinco"
        (particiones-sin-consecutivos 5)
        '((5) (4 1) (3 1 1) (1 1 1 1 1)))
(probar "B: las de seis"
        (particiones-sin-consecutivos 6)
        '((6) (5 1) (4 2) (4 1 1) (3 3) (3 1 1 1) (2 2 2) (1 1 1 1 1 1)))
(probar "B: las de uno y de cero"
        (list (particiones-sin-consecutivos 1) (particiones-sin-consecutivos 0))
        '(((1)) (())))
(probar "B: ninguna de las de doce tiene consecutivos"
        (apply + (map (lambda (p)
                        (let revisar ((resto p))
                          (cond ((null? (cdr resto)) 0)
                                ((= (- (car resto) (cadr resto)) 1) 1)
                                (else (revisar (cdr resto))))))
                      (particiones-sin-consecutivos 12)))
        0)
(probar "B: cuántas hasta doce"
        (map (lambda (n) (length (particiones-sin-consecutivos n))) '(2 3 4 7 10 12))
        '(2 2 4 8 22 37))
