; fuentes: TLS-multirember-co, TLS-mandamiento-10
;;; propuesto
; A. separada-con recorre l una sola vez y separa sus elementos en dos
;    listas: los distintos de a y los iguales a a (comparados con
;    equal?), cada una en el orden de l. No las devuelve: se las entrega
;    al colector, una función de dos argumentos, y devuelve lo que el
;    colector devuelva. Sin filtrar ni recorrer l dos veces.
; B. Con separada-con y un colector cada una, sin recursión:
;    separadas, la lista de las dos listas;
;    sin-todos, l sin ninguna aparición de a;
;    apariciones, cuántas veces aparece a en l;
;    todos-iguales-a?, si todo elemento de l es igual a a.
; (separada-con 'mate '(pan mate queso mate) list)
;                                               ; ⇒ ((pan queso) (mate mate))
; (separada-con 'mate '(pan mate queso mate)
;               (lambda (distintos iguales) (length distintos)))
;                                               ; ⇒ 2

; firma: a (lista-de a) ((lista-de a) (lista-de a) -> b) -> b
(define (separada-con a l colector)
  ...)

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (separadas a l)
  ...)

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos a l)
  ...)

; firma: a (lista-de a) -> natural
(define (apariciones a l)
  ...)

; firma: a (lista-de a) -> booleano
(define (todos-iguales-a? a l)
  ...)
;;; solucion
; La vacía entrega dos listas vacías. Si no, se separa el resto con un
; colector nuevo, que recibe las dos listas del resto, les agrega el
; primero en la que le toca, y se las pasa al colector de antes.
; firma: a (lista-de a) ((lista-de a) (lista-de a) -> b) -> b
(define (separada-con a l colector)
  (cond ((null? l) (colector '() '()))
        ((equal? (car l) a)
         (separada-con a
                       (cdr l)
                       (lambda (distintos iguales)
                         (colector distintos (cons (car l) iguales)))))
        (else
         (separada-con a
                       (cdr l)
                       (lambda (distintos iguales)
                         (colector (cons (car l) distintos) iguales))))))

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (separadas a l)
  (separada-con a l list))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos a l)
  (separada-con a l (lambda (distintos iguales) distintos)))

; firma: a (lista-de a) -> natural
(define (apariciones a l)
  (separada-con a l (lambda (distintos iguales) (length iguales))))

; firma: a (lista-de a) -> booleano
(define (todos-iguales-a? a l)
  (separada-con a l (lambda (distintos iguales) (null? distintos))))
;;; alternativa dos-pasadas
; De primer orden en el recorrido: dos filtrados, uno por lista. Da lo
; mismo, pero recorre l dos veces.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de a) ((lista-de a) (lista-de a) -> b) -> b
(define (separada-con a l colector)
  (colector (filtrar (lambda (x) (not (equal? x a))) l)
            (filtrar (lambda (x) (equal? x a)) l)))

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (separadas a l)
  (separada-con a l list))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos a l)
  (separada-con a l (lambda (distintos iguales) distintos)))

; firma: a (lista-de a) -> natural
(define (apariciones a l)
  (separada-con a l (lambda (distintos iguales) (length iguales))))

; firma: a (lista-de a) -> booleano
(define (todos-iguales-a? a l)
  (separada-con a l (lambda (distintos iguales) (null? distintos))))
;;; alternativa con-par
; Una sola pasada que devuelve un par (distintos . iguales), como la
; particion del ejemplo 3-10-rapido; el colector se aplica una vez, al
; final, al car y al cdr del par.
; firma: a (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partes a l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (partes a (cdr l))))
        (if (equal? (car l) a)
            (cons (car del-resto) (cons (car l) (cdr del-resto)))
            (cons (cons (car l) (car del-resto)) (cdr del-resto))))))

; firma: a (lista-de a) ((lista-de a) (lista-de a) -> b) -> b
(define (separada-con a l colector)
  (let ((par (partes a l)))
    (colector (car par) (cdr par))))

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (separadas a l)
  (separada-con a l list))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos a l)
  (separada-con a l (lambda (distintos iguales) distintos)))

; firma: a (lista-de a) -> natural
(define (apariciones a l)
  (separada-con a l (lambda (distintos iguales) (length iguales))))

; firma: a (lista-de a) -> booleano
(define (todos-iguales-a? a l)
  (separada-con a l (lambda (distintos iguales) (null? distintos))))
;;; pruebas
(probar "con list"
        (separada-con 'mate '(pan mate queso mate) list)
        '((pan queso) (mate mate)))
(probar "con cons"
        (separada-con 3 '(3 1 3 2) cons)
        '((1 2) 3 3))
(probar "el colector decide: un número"
        (separada-con 'b '(a b c b b)
                      (lambda (distintos iguales)
                        (+ (* 10 (length distintos)) (length iguales))))
        23)
(probar "el colector decide: las dos juntas"
        (separada-con 'x '(x 1 x 2) append)
        '(1 2 x x))
(probar "la vacía entrega dos vacías"
        (separada-con 'a '() list)
        '(() ()))
(probar "con cadenas, comparadas con equal?"
        (separada-con "si" '("no" "si" "tal vez") list)
        '(("no" "tal vez") ("si")))
(probar "separadas" (separadas 0 '(0 4 0 5)) '((4 5) (0 0)))
(probar "separadas sin ninguno igual" (separadas 'z '(a b)) '((a b) ()))
(probar "separadas de la vacía" (separadas 'z '()) '(() ()))
(probar "sin-todos" (sin-todos 'mate '(pan mate queso mate)) '(pan queso))
(probar "sin-todos de una lista de iguales" (sin-todos 7 '(7 7)) '())
(probar "sin-todos sin ninguno" (sin-todos 7 '(1 2)) '(1 2))
(probar "apariciones" (apariciones 'b '(a b c b b)) 3)
(probar "apariciones de uno que no está" (apariciones 'z '(a b)) 0)
(probar "apariciones en la vacía" (apariciones 'z '()) 0)
(probar "todos-iguales-a? sí" (todos-iguales-a? 'si '(si si si)) #t)
(probar "todos-iguales-a? no" (todos-iguales-a? 'si '(si no si)) #f)
(probar "todos-iguales-a? de la vacía" (todos-iguales-a? 'si '()) #t)
(probar-error "un colector de un argumento"
              (separada-con 'a '(a b) car))
;;; contexto
; Al separar (pan mate queso mate) con a = mate y el colector list,
; separada-con arma un colector nuevo por elemento, cada uno sobre el
; anterior. Estos son los cuatro, en el orden en que se arman.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (lista-de simbolo))
(define (colector-1 distintos iguales)
  (list (cons 'pan distintos) iguales))

(define (colector-2 distintos iguales)
  (colector-1 distintos (cons 'mate iguales)))

(define (colector-3 distintos iguales)
  (colector-2 (cons 'queso distintos) iguales))

(define (colector-4 distintos iguales)
  (colector-3 distintos (cons 'mate iguales)))
;;; predecir
(colector-1 '(queso) '(mate mate))             ; ⇒ ((pan queso) (mate mate))
; El primero agrega pan a los distintos y le pasa las dos listas a list.
(colector-2 '() '())                           ; ⇒ ((pan) (mate))
; colector-2 agrega mate a los iguales y llama a colector-1, que agrega pan.
(colector-3 '() '())                           ; ⇒ ((pan queso) (mate))
; Tres colectores: queso, mate y pan, cada uno en su lista.
(colector-4 '() '())                           ; ⇒ ((pan queso) (mate mate))
; Es el valor de toda la separación: al llegar a la lista vacía, separada-con llama al último colector con dos listas vacías.
(colector-4 '(fin) '(fin))                     ; ⇒ ((pan queso fin) (mate mate fin))
; Cada colector agrega su elemento adelante de lo que recibe: lo que llega del final queda al final.
colector-3                                     ; ⇒ procedimiento
; Un colector es una función: hasta que no se le dan las dos listas, no hace nada.
(colector-2 '())                               ; ⇒ error
; Un colector recibe dos listas, y aquí recibe una.
