; fuentes: L99-P73
;;; propuesto
; En Prolog, un árbol n-ario se escribe t(X,F): X es la raíz y F, la
; lista de sus hijos entre corchetes, separados por comas. El árbol
; (a (b) (c)) es t(a,[t(b,[]),t(c,[])]). Ese texto se guarda como una
; lista de fichas: el símbolo t, cada valor (un símbolo o un número), y
; las cadenas "(", ",", "[", "]" y ")".
; A. Escribir fichas-prolog, la lista de fichas de un árbol, con
; fichas-prolog-bosque, las de los árboles de un bosque separadas por
; ",", sin ninguna coma si el bosque tiene uno solo.
; (fichas-prolog (crea-nodo 'a (list (crea-nodo 'b '()) (crea-nodo 'c '()))))
;   ; ⇒ (t "(" a "," "[" t "(" b "," "[" "]" ")" ","
;   ;     t "(" c "," "[" "]" ")" "]" ")")
; B. La vuelta, para una lista de fichas bien formada. Escribir
; arbol-y-resto, que recibe fichas que empiezan con las de un árbol y
; devuelve el par del árbol y las fichas que siguen; bosque-y-resto,
; que recibe las fichas que siguen a un "[" y devuelve el par del
; bosque y las fichas que siguen al "]" que lo cierra; y
; arbol-de-fichas, el árbol de una lista de fichas.
; (arbol-y-resto '(t "(" z "," "[" "]" ")" "]" ")"))  ; ⇒ ((z) "]" ")")
; (bosque-y-resto '("]" ")"))                          ; ⇒ (() ")")

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; Una ficha es un símbolo, un número o una de las cadenas "(", ",",
; "[", "]" y ")".
; firma: (arbol-nario-de simbolo) -> (lista-de ficha)
(define (fichas-prolog a)
  ...)

; firma: (bosque-de simbolo) -> (lista-de ficha)
(define (fichas-prolog-bosque b)
  ...)

; firma: (lista-de ficha) -> (par-de (arbol-nario-de simbolo) (lista-de ficha))
(define (arbol-y-resto f)
  ...)

; firma: (lista-de ficha) -> (par-de (bosque-de simbolo) (lista-de ficha))
(define (bosque-y-resto f)
  ...)

; firma: (lista-de ficha) -> (arbol-nario-de simbolo)
(define (arbol-de-fichas f)
  ...)
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; t ( valor , [ fichas del bosque ] )
; firma: (arbol-nario-de simbolo) -> (lista-de ficha)
(define (fichas-prolog a)
  (append (list 't "(" (nodo-valor a) "," "[")
          (fichas-prolog-bosque (nodo-hijos a))
          (list "]" ")")))

; La coma va entre dos árboles: no antes del primero ni después del
; último. Por eso un bosque de un solo árbol es un caso aparte.
; firma: (bosque-de simbolo) -> (lista-de ficha)
(define (fichas-prolog-bosque b)
  (cond ((null? b) '())
        ((null? (cdr b)) (fichas-prolog (car b)))
        (else (append (fichas-prolog (car b))
                      (cons "," (fichas-prolog-bosque (cdr b)))))))

; f empieza con t ( valor , [ : el valor es la ficha 2, y el bosque
; empieza en la ficha 5. Después del bosque viene el ")" del árbol.
; firma: (lista-de ficha) -> (par-de (arbol-nario-de simbolo) (lista-de ficha))
(define (arbol-y-resto f)
  (let ((bosque (bosque-y-resto (list-tail f 5))))
    (cons (crea-nodo (list-ref f 2) (car bosque))
          (cdr (cdr bosque)))))

; Un "]" cierra el bosque. Si no, viene un árbol, y después una coma y
; más árboles, o el "]".
; firma: (lista-de ficha) -> (par-de (bosque-de simbolo) (lista-de ficha))
(define (bosque-y-resto f)
  (if (equal? (car f) "]")
      (cons '() (cdr f))
      (let ((primero (arbol-y-resto f)))
        (if (equal? (car (cdr primero)) ",")
            (let ((otros (bosque-y-resto (cdr (cdr primero)))))
              (cons (cons (car primero) (car otros))
                    (cdr otros)))
            (cons (list (car primero))
                  (cdr (cdr primero)))))))

; firma: (lista-de ficha) -> (arbol-nario-de simbolo)
(define (arbol-de-fichas f)
  (car (arbol-y-resto f)))
;;; alternativa sobre
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; Las fichas de a, puestas delante de resto: se arman de atrás hacia
; adelante, sin append.
; firma: (arbol-nario-de simbolo) (lista-de ficha) -> (lista-de ficha)
(define (fichas-prolog-sobre a resto)
  (cons 't
        (cons "("
              (cons (nodo-valor a)
                    (cons ","
                          (cons "["
                                (fichas-prolog-bosque-sobre
                                 (nodo-hijos a)
                                 (cons "]" (cons ")" resto)))))))))

; firma: (bosque-de simbolo) (lista-de ficha) -> (lista-de ficha)
(define (fichas-prolog-bosque-sobre b resto)
  (cond ((null? b) resto)
        ((null? (cdr b)) (fichas-prolog-sobre (car b) resto))
        (else (fichas-prolog-sobre
               (car b)
               (cons "," (fichas-prolog-bosque-sobre (cdr b) resto))))))

; firma: (arbol-nario-de simbolo) -> (lista-de ficha)
(define (fichas-prolog a)
  (fichas-prolog-sobre a '()))

; firma: (bosque-de simbolo) -> (lista-de ficha)
(define (fichas-prolog-bosque b)
  (fichas-prolog-bosque-sobre b '()))

; firma: (lista-de ficha) -> (par-de (arbol-nario-de simbolo) (lista-de ficha))
(define (arbol-y-resto f)
  (let ((bosque (bosque-y-resto (list-tail f 5))))
    (cons (crea-nodo (list-ref f 2) (car bosque))
          (cdr (cdr bosque)))))

; firma: (lista-de ficha) -> (par-de (bosque-de simbolo) (lista-de ficha))
(define (bosque-y-resto f)
  (if (equal? (car f) "]")
      (cons '() (cdr f))
      (let ((primero (arbol-y-resto f)))
        (if (equal? (car (cdr primero)) ",")
            (let ((otros (bosque-y-resto (cdr (cdr primero)))))
              (cons (cons (car primero) (car otros))
                    (cdr otros)))
            (cons (list (car primero))
                  (cdr (cdr primero)))))))

; firma: (lista-de ficha) -> (arbol-nario-de simbolo)
(define (arbol-de-fichas f)
  (car (arbol-y-resto f)))
;;; pruebas
(define (arbol-de-l99)
  (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                      (crea-nodo 'c '())
                      (crea-nodo 'b (list (crea-nodo 'd '())
                                          (crea-nodo 'e '()))))))
(define fichas-de-l99
  '(t "(" a "," "[" t "(" f "," "[" t "(" g "," "[" "]" ")" "]" ")" ","
    t "(" c "," "[" "]" ")" ","
    t "(" b "," "[" t "(" d "," "[" "]" ")" "," t "(" e "," "[" "]" ")" "]" ")"
    "]" ")"))
(define fichas-de-abc
  '(t "(" a "," "[" t "(" b "," "[" "]" ")" "," t "(" c "," "[" "]" ")" "]" ")"))
(probar "A: una hoja"
        (fichas-prolog (crea-nodo 'c '()))
        '(t "(" c "," "[" "]" ")"))
(probar "A: la a con dos hojas, el ejemplo de L-99"
        (fichas-prolog (crea-nodo 'a (list (crea-nodo 'b '()) (crea-nodo 'c '()))))
        fichas-de-abc)
(probar "A: el árbol de la sección"
        (fichas-prolog (arbol-de-l99))
        fichas-de-l99)
(probar "A: siete nodos de siete fichas, y tres comas"
        (length (fichas-prolog (arbol-de-l99)))
        52)
(probar "A: un árbol de números"
        (fichas-prolog (crea-nodo 1 (list (crea-nodo 2 '()))))
        '(t "(" 1 "," "[" t "(" 2 "," "[" "]" ")" "]" ")"))
(probar "A: el bosque vacío no tiene fichas"
        (fichas-prolog-bosque '())
        '())
(probar "A: un bosque de un árbol, sin comas"
        (fichas-prolog-bosque (list (crea-nodo 'x '())))
        '(t "(" x "," "[" "]" ")"))
(probar "A: un bosque de dos árboles, con una coma entre ellos"
        (fichas-prolog-bosque (list (crea-nodo 'x '()) (crea-nodo 'y '())))
        '(t "(" x "," "[" "]" ")" "," t "(" y "," "[" "]" ")"))
(probar "B: el árbol de una hoja"
        (arbol-de-fichas '(t "(" c "," "[" "]" ")"))
        '(c))
(probar "B: el ejemplo de L-99"
        (arbol-de-fichas fichas-de-abc)
        '(a (b) (c)))
(probar "B: el árbol de la sección"
        (arbol-de-fichas fichas-de-l99)
        '(a (f (g)) (c) (b (d) (e))))
(probar "B: arbol-y-resto deja las fichas que siguen"
        (arbol-y-resto '(t "(" z "," "[" "]" ")" "]" ")"))
        '((z) "]" ")"))
(probar "B: bosque-y-resto de un bosque vacío"
        (bosque-y-resto '("]" ")"))
        '(() ")"))
(probar "B: bosque-y-resto de un bosque de dos hojas"
        (bosque-y-resto '(t "(" x "," "[" "]" ")" "," t "(" y "," "[" "]" ")" "]" ")"))
        '(((x) (y)) ")"))
(probar "ida y vuelta: un árbol de números"
        (arbol-de-fichas
         (fichas-prolog
          (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '())
                                               (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                             (crea-nodo 8 '())
                             (crea-nodo 6 (list (crea-nodo 7 '())))))))
        '(5 (3 (1) (4) (2)) (8) (6 (7))))
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: las fichas del árbol de la sección"
        (fichas-prolog (arbol-de-l99))
        fichas-de-l99)
(probar "con otra representación: el árbol de las fichas"
        (arbol-de-fichas fichas-de-l99)
        (arbol-de-l99))
(probar "con otra representación: una hoja se escribe distinto"
        (arbol-de-fichas '(t "(" c "," "[" "]" ")"))
        '(c ()))
