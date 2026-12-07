; fuentes: UA-P07-E4
;;; propuesto
; hoja-de-mayor-nivel: la hoja más profunda de l y su nivel, como el par
; (hoja . nivel). Los átomos del primer nivel están en el nivel 1, y cada
; par de paréntesis suma uno, como en profundidad. Si hay varias en el
; nivel mayor, la de más a la izquierda. Si l no tiene ninguna hoja (es
; la lista vacía), #f.
; (hoja-de-mayor-nivel '(sol (luna))) ; ⇒ (luna . 2)
; (hoja-de-mayor-nivel '(a (b) (c))) ; ⇒ (b . 2)
; (hoja-de-mayor-nivel '()) ; ⇒ #f

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> (par-de s-expresion natural) o #f
(define (hoja-de-mayor-nivel l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Un candidato es un par (hoja . nivel), o #f si no hay hoja.
; la-de-mayor-nivel: de dos candidatos, el de nivel mayor; con empate, el
; primero.
; firma: candidato candidato -> candidato
(define (la-de-mayor-nivel a b)
  (cond ((not a) b)
        ((not b) a)
        ((>= (cdr a) (cdr b)) a)
        (else b)))

; hoja-de-mayor-nivel-desde: lo mismo, con los átomos del primer nivel
; de l en el nivel dado. Las tres preguntas: el nivel crece al bajar al
; car, y no al pasar al cdr.
; firma: (lista-de s-expresion) natural -> candidato
(define (hoja-de-mayor-nivel-desde l nivel)
  (cond ((null? l) #f)
        ((atomo? (car l))
         (la-de-mayor-nivel (cons (car l) nivel)
                            (hoja-de-mayor-nivel-desde (cdr l) nivel)))
        (else
         (la-de-mayor-nivel (hoja-de-mayor-nivel-desde (car l) (+ nivel 1))
                            (hoja-de-mayor-nivel-desde (cdr l) nivel)))))

; firma: (lista-de s-expresion) -> (par-de s-expresion natural) o #f
(define (hoja-de-mayor-nivel l)
  (hoja-de-mayor-nivel-desde l 1))
;;; alternativa con-acumulador
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Un candidato es un par (hoja . nivel), o #f si no hay hoja.
; firma: candidato candidato -> candidato
(define (la-de-mayor-nivel a b)
  (cond ((not a) b)
        ((not b) a)
        ((>= (cdr a) (cdr b)) a)
        (else b)))

; mejor-hoja: la mejor entre mejor, la que ya se encontró a la izquierda,
; y las hojas de l. El resultado de recorrer el car es el mejor con el
; que se sigue por el cdr.
; firma: (lista-de s-expresion) natural candidato -> candidato
(define (mejor-hoja l nivel mejor)
  (cond ((null? l) mejor)
        ((atomo? (car l))
         (mejor-hoja (cdr l) nivel (la-de-mayor-nivel mejor (cons (car l) nivel))))
        (else
         (mejor-hoja (cdr l) nivel (mejor-hoja (car l) (+ nivel 1) mejor)))))

; firma: (lista-de s-expresion) -> (par-de s-expresion natural) o #f
(define (hoja-de-mayor-nivel l)
  (mejor-hoja l 1 #f))
;;; pruebas
(probar "dos niveles" (hoja-de-mayor-nivel '(sol (luna))) '(luna . 2))
(probar "una lista plana: la primera, en el nivel 1"
        (hoja-de-mayor-nivel '(a b c))
        '(a . 1))
(probar "empate: la de más a la izquierda" (hoja-de-mayor-nivel '(a (b) (c))) '(b . 2))
(probar "la lista vacía no tiene hojas" (hoja-de-mayor-nivel '()) #f)
(probar "muy adentro"
        (hoja-de-mayor-nivel '((1) (2 (3) ((((((4))) 5)) 6)) 7))
        '(4 . 8))
(probar "empate en el nivel más hondo"
        (hoja-de-mayor-nivel '(a (b (c)) (d (e))))
        '(c . 3))
(probar "la más honda está a la derecha"
        (hoja-de-mayor-nivel '(a (b) ((c))))
        '(c . 3))
(probar "una lista vacía interior es una hoja"
        (hoja-de-mayor-nivel '(mate (()) te))
        '(() . 2))
(probar "un solo átomo, muy adentro" (hoja-de-mayor-nivel '((((x))))) '(x . 4))
