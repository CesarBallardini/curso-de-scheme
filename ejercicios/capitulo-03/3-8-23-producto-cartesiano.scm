; fuentes: ML-4.64, ST98-PS8-T1
;;; propuesto
; producto-de-conjuntos: el conjunto de los pares (x y) con x de a e y de
; b, en el orden de a y, para cada x, en el de b. Sin concatenar: con la
; auxiliar pares-delante, que pone los pares (x y), para cada y de b,
; delante de la lista resto.
; menus-hasta: los menús (entrada, principal y postre) cuyo precio total
; no pasa del presupuesto, cada uno como la lista de sus tres nombres.
; Cada plato es una lista (nombre precio).
; producto-de-listas (3-6-20) y lo que usa ya están escritas.
; (producto-de-conjuntos '(a b) '(1 2)) ; ⇒ ((a 1) (a 2) (b 1) (b 2))
; (menus-hasta 3800 entradas principales postres) ; ⇒ ((empanada guiso flan))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuestos-uno-por-uno xs ll)
  (if (null? xs)
      '()
      (append (antepuesto-a-cada-una (car xs) ll)
              (antepuestos-uno-por-uno (cdr xs) ll))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (antepuestos-uno-por-uno (car ll) (producto-de-listas (cdr ll)))))

(define entradas '((empanada 900) (provoleta 1500)))
(define principales '((milanesa 3000) (ravioles 2500) (guiso 2000)))
(define postres '((flan 800) (helado 1000)))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  ...)

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  ...)

; firma: numero (lista-de plato) (lista-de plato) (lista-de plato)
;        -> (lista-de (lista simbolo simbolo simbolo))
(define (menus-hasta presupuesto entradas principales postres)
  ...)
;;; solucion
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuestos-uno-por-uno xs ll)
  (if (null? xs)
      '()
      (append (antepuesto-a-cada-una (car xs) ll)
              (antepuestos-uno-por-uno (cdr xs) ll))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (producto-de-listas ll)
  (if (null? ll)
      (list '())
      (antepuestos-uno-por-uno (car ll) (producto-de-listas (cdr ll)))))

(define entradas '((empanada 900) (provoleta 1500)))
(define principales '((milanesa 3000) (ravioles 2500) (guiso 2000)))
(define postres '((flan 800) (helado 1000)))

; Con b vacío no hay pares, y queda resto; si no, el par de x con el
; primero de b va delante de los demás pares y de resto.
; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; Los pares del primero de a van delante del producto del resto: el
; producto del resto hace de lista resto.
; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; firma: (lista-de plato) -> numero
(define (precio-del-menu menu)
  (if (null? menu)
      0
      (+ (car (cdr (car menu))) (precio-del-menu (cdr menu)))))

; firma: (lista-de plato) -> (lista-de simbolo)
(define (nombres-del-menu menu)
  (if (null? menu)
      '()
      (cons (car (car menu)) (nombres-del-menu (cdr menu)))))

; los-que-alcanzan: los nombres de los menús que no pasan del presupuesto.
; firma: numero (lista-de (lista-de plato)) -> (lista-de (lista-de simbolo))
(define (los-que-alcanzan presupuesto menus)
  (cond ((null? menus) '())
        ((<= (precio-del-menu (car menus)) presupuesto)
         (cons (nombres-del-menu (car menus))
               (los-que-alcanzan presupuesto (cdr menus))))
        (else (los-que-alcanzan presupuesto (cdr menus)))))

; Generar todos los menús y filtrar los que alcanzan.
; firma: numero (lista-de plato) (lista-de plato) (lista-de plato)
;        -> (lista-de (lista simbolo simbolo simbolo))
(define (menus-hasta presupuesto entradas principales postres)
  (los-que-alcanzan presupuesto
                    (producto-de-listas (list entradas principales postres))))
;;; pruebas
(probar "dos por dos" (producto-de-conjuntos '(a b) '(1 2)) '((a 1) (a 2) (b 1) (b 2)))
(probar "con el vacío" (producto-de-conjuntos '(a b) '()) '())
(probar "del vacío" (producto-de-conjuntos '() '(1 2)) '())
(probar "el cardinal es el producto" (length (producto-de-conjuntos '(a b c) '(1 2 3 4))) 12)
(probar "pares delante" (pares-delante 'x '(1 2) '((y 3))) '((x 1) (x 2) (y 3)))
(probar "un menú" (menus-hasta 3800 entradas principales postres) '((empanada guiso flan)))
(probar "dos menús"
        (menus-hasta 3900 entradas principales postres)
        '((empanada guiso flan) (empanada guiso helado)))
(probar "ninguno" (menus-hasta 3000 entradas principales postres) '())
(probar "todos" (length (menus-hasta 10000 entradas principales postres)) 12)
