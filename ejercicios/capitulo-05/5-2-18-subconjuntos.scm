; fuentes: 61A-H5.6, CS017-F17-HW7-2, C311-a1-18, SS-ej-subconjuntos
;;; propuesto
; A. subconjuntos: todos los subconjuntos de l, una lista sin repetidos.
;    Primero van los subconjuntos del resto, que no llevan al primero, y
;    después los mismos con el primero adelante. Cada subconjunto tiene
;    sus elementos en el orden de l. Completar el hueco con una lambda.
; B. subconjuntos-por-cardinal: los mismos subconjuntos, del vacío al
;    de todos: primero los de 0 elementos, después los de 1, los de 2…,
;    y los de cada cardinal en el orden de combinaciones. Con
;    combinaciones, mapeo-aplanado e intervalo, sin recursión propia.
; (subconjuntos '(a b)) ; ⇒ (() (b) (a) (a b))
; (subconjuntos-por-cardinal '(a b)) ; ⇒ (() (a) (b) (a b))

; intervalo, de la sección 3.6: los enteros de m a n.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; antepuesto-a-cada-una, combinaciones y mapeo-aplanado, del ejemplo
; 5-2-combinaciones.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: (conjunto-de a) -> (lista-de (conjunto-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map ... resto)))))

; firma: (conjunto-de a) -> (lista-de (conjunto-de a))
(define (subconjuntos-por-cardinal l)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; Los subconjuntos del resto no llevan al primero; con el primero
; adelante de cada uno salen los que sí lo llevan.
; firma: (conjunto-de a) -> (lista-de (conjunto-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; Las combinaciones de cada cardinal k, de 0 al largo de l, en una sola
; lista.
; firma: (conjunto-de a) -> (lista-de (conjunto-de a))
(define (subconjuntos-por-cardinal l)
  (mapeo-aplanado (lambda (k) (combinaciones k l))
                  (intervalo 0 (length l))))
;;; alternativa con-antepuesto
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; La lambda del hueco es la de antepuesto-a-cada-una, con x = (car l):
; la función ya escrita la reemplaza.
; firma: (conjunto-de a) -> (lista-de (conjunto-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (antepuesto-a-cada-una (car l) resto)))))

; firma: (conjunto-de a) -> (lista-de (conjunto-de a))
(define (subconjuntos-por-cardinal l)
  (mapeo-aplanado (lambda (k) (combinaciones k l))
                  (intervalo 0 (length l))))
;;; pruebas
; familias-iguales?: si dos listas de subconjuntos tienen los mismos,
; en cualquier orden. Ninguna repite un subconjunto, así que alcanza con
; el mismo largo y que cada uno de f esté en g.
(define (familias-iguales? f g)
  (and (= (length f) (length g))
       (let todos ((resto f))
         (or (null? resto)
             (and (member (car resto) g)
                  (todos (cdr resto)))))))

(probar "A: la vacía" (subconjuntos '()) '(()))
(probar "A: un elemento" (subconjuntos '(sal)) '(() (sal)))
(probar "A: dos elementos" (subconjuntos '(a b)) '(() (b) (a) (a b)))
(probar "A: tres elementos" (subconjuntos '(1 2 3))
        '(() (3) (2) (2 3) (1) (1 3) (1 2) (1 2 3)))
(probar "A: cadenas" (subconjuntos '("té" "mate"))
        '(() ("mate") ("té") ("té" "mate")))
(probar "A: con cinco elementos son 32" (length (subconjuntos '(a b c d e))) 32)
(probar "A: el último lleva todos" (list-ref (subconjuntos '(p q r s)) 15) '(p q r s))
(probar "B: la vacía" (subconjuntos-por-cardinal '()) '(()))
(probar "B: dos elementos" (subconjuntos-por-cardinal '(a b)) '(() (a) (b) (a b)))
(probar "B: tres elementos" (subconjuntos-por-cardinal '(1 2 3))
        '(() (1) (2) (3) (1 2) (1 3) (2 3) (1 2 3)))
(probar "B: con cinco elementos son 32"
        (length (subconjuntos-por-cardinal '(a b c d e))) 32)
(probar "A y B: la misma familia"
        (familias-iguales? (subconjuntos '(flan helado fruta queso))
                           (subconjuntos-por-cardinal '(flan helado fruta queso)))
        #t)
(probar "A y B: en otro orden"
        (equal? (subconjuntos '(1 2 3)) (subconjuntos-por-cardinal '(1 2 3)))
        #f)
