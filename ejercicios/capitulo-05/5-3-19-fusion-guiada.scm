; fuentes: PY-sp23-proj04.P16, FT98-PS2-C9, FT98-PS2-C10, FT98-PS2-C11, FT98-PS2-C12
;;; propuesto
; A. union-ordenada-segun: la unión de dos listas ordenadas según el
;    orden estricto menor?, cada una sin empatados. El resultado está
;    ordenado y tampoco tiene empatados: si un elemento de a y uno de b
;    empatan, queda solo el de a.
; B. fusion-segun: recorre dos listas del mismo largo a la par, y por
;    cada par x, y de la misma posición que cumple (p x y) pone (f x y)
;    en el resultado, en orden.
; C. Un mercado ideal alterna una oferta de venta y una de compra. Cada
;    oferta tiene un precio y una cantidad de acciones, y las dos listas
;    tienen el mismo largo. Hay operación si quien compra paga al menos
;    lo que pide quien vende; se opera al precio de venta, por la menor
;    de las dos cantidades. Con fusion-segun, sin otra recursión:
;    hay-operacion?, precios-operados (el precio de cada operación),
;    acciones-operadas (las acciones de cada una), total-de-acciones y
;    monto-operado (la suma de precio por acciones de cada operación).
; (union-ordenada-segun > '(9 5 2) '(7 5 1))   ; ⇒ (9 7 5 2 1)
; (fusion-segun < cons '(1 5 2) '(3 4 9))      ; ⇒ ((1 . 3) (2 . 9))

; Una oferta: (oferta precio acciones).
; firma: numero natural -> oferta
(define (crea-oferta precio acciones)
  (list 'oferta precio acciones))

; firma: oferta -> numero
(define (oferta-precio o)
  (cadr o))

; firma: oferta -> natural
(define (oferta-acciones o)
  (caddr o))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (union-ordenada-segun menor? a b)
  ...)

; firma: (a b -> booleano) (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (fusion-segun p f a b)
  ...)

; firma: oferta oferta -> booleano
(define (hay-operacion? venta compra)
  ...)

; firma: (lista-de oferta) (lista-de oferta) -> (lista-de numero)
(define (precios-operados ventas compras)
  ...)

; firma: (lista-de oferta) (lista-de oferta) -> (lista-de natural)
(define (acciones-operadas ventas compras)
  ...)

; firma: (lista-de oferta) (lista-de oferta) -> natural
(define (total-de-acciones ventas compras)
  ...)

; firma: (lista-de oferta) (lista-de oferta) -> numero
(define (monto-operado ventas compras)
  ...)
;;; solucion
; firma: numero natural -> oferta
(define (crea-oferta precio acciones)
  (list 'oferta precio acciones))

; firma: oferta -> numero
(define (oferta-precio o)
  (cadr o))

; firma: oferta -> natural
(define (oferta-acciones o)
  (caddr o))

; A. union-ordenada de la sección 3.8, con menor? en lugar de < y de =:
; dos elementos son iguales para el orden si ninguno va antes que el
; otro.
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (union-ordenada-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car a) (car b))
         (cons (car a) (union-ordenada-segun menor? (cdr a) b)))
        ((menor? (car b) (car a))
         (cons (car b) (union-ordenada-segun menor? a (cdr b))))
        (else (cons (car a) (union-ordenada-segun menor? (cdr a) (cdr b))))))

; B. Las dos listas avanzan juntas; p decide si el par entra y f arma lo
; que entra.
; firma: (a b -> booleano) (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (fusion-segun p f a b)
  (cond ((null? a) '())
        ((p (car a) (car b))
         (cons (f (car a) (car b)) (fusion-segun p f (cdr a) (cdr b))))
        (else (fusion-segun p f (cdr a) (cdr b)))))

; C. Las cuatro usan el mismo p, hay-operacion?, y cambian f.
; firma: oferta oferta -> booleano
(define (hay-operacion? venta compra)
  (>= (oferta-precio compra) (oferta-precio venta)))

; firma: (lista-de oferta) (lista-de oferta) -> (lista-de numero)
(define (precios-operados ventas compras)
  (fusion-segun hay-operacion?
                (lambda (venta compra) (oferta-precio venta))
                ventas
                compras))

; firma: (lista-de oferta) (lista-de oferta) -> (lista-de natural)
(define (acciones-operadas ventas compras)
  (fusion-segun hay-operacion?
                (lambda (venta compra)
                  (min (oferta-acciones venta) (oferta-acciones compra)))
                ventas
                compras))

; firma: (lista-de oferta) (lista-de oferta) -> natural
(define (total-de-acciones ventas compras)
  (apply + (acciones-operadas ventas compras)))

; firma: (lista-de oferta) (lista-de oferta) -> numero
(define (monto-operado ventas compras)
  (apply + (fusion-segun hay-operacion?
                         (lambda (venta compra)
                           (* (oferta-precio venta)
                              (min (oferta-acciones venta) (oferta-acciones compra))))
                         ventas
                         compras)))
;;; alternativa con-map
; A, con mezcla-segun del ejemplo: los empatados quedan juntos, con el
; de a primero, y después se deja el primero de cada tramo de
; empatados. B, con map de dos listas: cada par da una lista de cero o
; un elemento, y apply append las junta.
; firma: numero natural -> oferta
(define (crea-oferta precio acciones)
  (list 'oferta precio acciones))

; firma: oferta -> numero
(define (oferta-precio o)
  (cadr o))

; firma: oferta -> natural
(define (oferta-acciones o)
  (caddr o))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

; En una lista ordenada, el siguiente empata con el primero si el
; primero no va antes que él: se lo saca y se sigue con el primero.
; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (sin-empatados-seguidos menor? l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        ((menor? (car l) (cadr l))
         (cons (car l) (sin-empatados-seguidos menor? (cdr l))))
        (else (sin-empatados-seguidos menor? (cons (car l) (cddr l))))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (union-ordenada-segun menor? a b)
  (sin-empatados-seguidos menor? (mezcla-segun menor? a b)))

; firma: (a b -> booleano) (a b -> c) (lista-de a) (lista-de b) -> (lista-de c)
(define (fusion-segun p f a b)
  (apply append
         (map (lambda (x y) (if (p x y) (list (f x y)) '())) a b)))

; firma: oferta oferta -> booleano
(define (hay-operacion? venta compra)
  (>= (oferta-precio compra) (oferta-precio venta)))

; firma: (lista-de oferta) (lista-de oferta) -> (lista-de numero)
(define (precios-operados ventas compras)
  (fusion-segun hay-operacion?
                (lambda (venta compra) (oferta-precio venta))
                ventas
                compras))

; firma: (lista-de oferta) (lista-de oferta) -> (lista-de natural)
(define (acciones-operadas ventas compras)
  (fusion-segun hay-operacion?
                (lambda (venta compra)
                  (min (oferta-acciones venta) (oferta-acciones compra)))
                ventas
                compras))

; firma: (lista-de oferta) (lista-de oferta) -> natural
(define (total-de-acciones ventas compras)
  (apply + (acciones-operadas ventas compras)))

; El monto también sale de las dos listas anteriores, multiplicadas
; posición a posición.
; firma: (lista-de oferta) (lista-de oferta) -> numero
(define (monto-operado ventas compras)
  (apply + (map * (precios-operados ventas compras)
                (acciones-operadas ventas compras))))
;;; pruebas
(define ventas
  (list (crea-oferta 1010 200) (crea-oferta 1005 200)
        (crea-oferta 1010 100) (crea-oferta 1020 50)))
(define compras
  (list (crea-oferta 1005 100) (crea-oferta 1005 100)
        (crea-oferta 1010 300) (crea-oferta 1015 80)))
(define ventas-2
  (list (crea-oferta 99/2 10) (crea-oferta 50 40) (crea-oferta 48 25)))
(define compras-2
  (list (crea-oferta 50 30) (crea-oferta 51 15) (crea-oferta 47 5)))

(probar "A: con repetidos entre las dos" (union-ordenada-segun < '(1 2 3) '(2 3 4)) '(1 2 3 4))
(probar "A: de mayor a menor" (union-ordenada-segun > '(9 5 2) '(7 5 1)) '(9 7 5 2 1))
(probar "A: cadenas"
        (union-ordenada-segun string<? '("ajo" "pan" "sal") '("pan" "té"))
        '("ajo" "pan" "sal" "té"))
(probar "A: pares por su car: queda el de a"
        (union-ordenada-segun (lambda (p q) (< (car p) (car q)))
                              '((1 . a) (3 . a)) '((2 . b) (3 . b)))
        '((1 . a) (2 . b) (3 . a)))
(probar "A: una vacía" (union-ordenada-segun < '() '(1 2)) '(1 2))
(probar "A: la otra vacía" (union-ordenada-segun < '(5) '()) '(5))
(probar "B: impares los dos, la suma"
        (fusion-segun (lambda (x y) (and (odd? x) (odd? y))) + '(1 2 3 4) '(5 3 5 3))
        '(6 8))
(probar "B: el primero menor, el par" (fusion-segun < cons '(1 5 2) '(3 4 9)) '((1 . 3) (2 . 9)))
(probar "B: los que coinciden"
        (fusion-segun equal? (lambda (x y) x) '(a b c) '(a z c))
        '(a c))
(probar "B: listas vacías" (fusion-segun < + '() '()) '())
(probar "C: hay operación" (hay-operacion? (crea-oferta 1005 200) (crea-oferta 1005 100)) #t)
(probar "C: no hay operación" (hay-operacion? (crea-oferta 1020 50) (crea-oferta 1015 80)) #f)
(probar "C: precios" (precios-operados ventas compras) '(1005 1010))
(probar "C: acciones" (acciones-operadas ventas compras) '(100 100))
(probar "C: total de acciones" (total-de-acciones ventas compras) 200)
(probar "C: monto" (monto-operado ventas compras) 201500)
(probar "C: precios, otro día" (precios-operados ventas-2 compras-2) '(99/2 50))
(probar "C: acciones, otro día" (acciones-operadas ventas-2 compras-2) '(10 15))
(probar "C: monto, otro día" (monto-operado ventas-2 compras-2) 1245)
(probar "C: un día sin operaciones" (monto-operado (list (crea-oferta 30 5)) (list (crea-oferta 20 5))) 0)
(probar-error "A: un número con una cadena" (union-ordenada-segun < '(1 3) '("dos")))
