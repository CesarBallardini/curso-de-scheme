; fuentes: UNAM-P2-E6, UCO13-P4-E12, TLS-shift
;;; propuesto
; envuelto, del ejercicio 3-6-16, ya está escrita: x dentro de n pares de
; paréntesis.
; A. desenvuelto: el átomo que tiene adentro un dato armado por envuelto.
; cantidad-de-envolturas: cuántos pares de paréntesis lo envuelven.
; (desenvuelto '(((k)))) ; ⇒ k
; (cantidad-de-envolturas '(((k)))) ; ⇒ 3
; B. sin-sublistas: los elementos de l que son átomos, en el mismo orden,
; sin las sublistas.
; (sin-sublistas '((a b) c (d) e)) ; ⇒ (c e)
; C. corrido-a-la-derecha: recibe una lista de dos elementos cuyo primer
; elemento es otra lista de dos, y pasa el segundo de la de adentro al
; lado del segundo de afuera. corrido-a-la-izquierda hace lo inverso.
; (corrido-a-la-derecha '((a b) c)) ; ⇒ (a (b c))
; (corrido-a-la-izquierda '(a (b c))) ; ⇒ ((a b) c)

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: a natural -> (a o lista)
(define (envuelto x n)
  (if (= n 0)
      x
      (list (envuelto x (- n 1)))))

; firma: s-expresion -> atomo
(define (desenvuelto s)
  ...)

; firma: s-expresion -> natural
(define (cantidad-de-envolturas s)
  ...)

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-sublistas l)
  ...)

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-derecha p)
  ...)

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-izquierda p)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: a natural -> (a o lista)
(define (envuelto x n)
  (if (= n 0)
      x
      (list (envuelto x (- n 1)))))

; Un dato envuelto es un átomo o una lista de un elemento, que es otro
; dato envuelto: dos preguntas, y la recursión sobre el car.
; firma: s-expresion -> atomo
(define (desenvuelto s)
  (if (atomo? s)
      s
      (desenvuelto (car s))))

; firma: s-expresion -> natural
(define (cantidad-de-envolturas s)
  (if (atomo? s)
      0
      (+ 1 (cantidad-de-envolturas (car s)))))

; Una recursión plana: un átomo queda, una sublista se saltea.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-sublistas l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cons (car l) (sin-sublistas (cdr l))))
        (else (sin-sublistas (cdr l)))))

; Sin recursión: se toman las tres partes y se arma la lista nueva.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-derecha p)
  (list (car (car p))
        (list (car (cdr (car p)))
              (car (cdr p)))))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-izquierda p)
  (list (list (car p)
              (car (car (cdr p))))
        (car (cdr (car (cdr p))))))
;;; alternativa con-profundidad
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: a natural -> (a o lista)
(define (envuelto x n)
  (if (= n 0)
      x
      (list (envuelto x (- n 1)))))

; Desenvolver es aplanar y quedarse con el único átomo.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (aplanada l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cons (car l) (aplanada (cdr l))))
        (else (append (aplanada (car l))
                      (aplanada (cdr l))))))

; firma: s-expresion -> atomo
(define (desenvuelto s)
  (if (atomo? s)
      s
      (car (aplanada s))))

; Las envolturas de una lista son su profundidad, la del ejemplo de la
; sección; un átomo no tiene ninguna.
; firma: (lista-de s-expresion) -> natural
(define (profundidad l)
  (cond ((null? l) 1)
        ((atomo? (car l)) (profundidad (cdr l)))
        (else (max (+ 1 (profundidad (car l)))
                   (profundidad (cdr l))))))

; firma: s-expresion -> natural
(define (cantidad-de-envolturas s)
  (if (atomo? s)
      0
      (profundidad s)))

; Con un if que elige qué queda delante del resto.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-sublistas l)
  (if (null? l)
      '()
      (if (atomo? (car l))
          (cons (car l) (sin-sublistas (cdr l)))
          (sin-sublistas (cdr l)))))

; Con nombres para las tres partes.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-derecha p)
  (let ((a (car (car p)))
        (b (cadr (car p)))
        (c (cadr p)))
    (list a (list b c))))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-izquierda p)
  (let ((a (car p))
        (b (car (cadr p)))
        (c (cadr (cadr p))))
    (list (list a b) c)))
;;; pruebas
(probar "A: tres envolturas" (desenvuelto '(((k)))) 'k)
(probar "A: tres envolturas, contadas" (cantidad-de-envolturas '(((k)))) 3)
(probar "A: ninguna envoltura" (desenvuelto 'k) 'k)
(probar "A: ninguna envoltura, contada" (cantidad-de-envolturas 7) 0)
(probar "A: deshace envuelto" (desenvuelto (envuelto 'sol 5)) 'sol)
(probar "A: cuenta las de envuelto" (cantidad-de-envolturas (envuelto 'sol 5)) 5)
(probar "A: la lista vacía envuelta" (desenvuelto '(())) '())
(probar "A: la lista vacía envuelta, contada" (cantidad-de-envolturas '(())) 1)
(probar "B: dos sublistas" (sin-sublistas '((a b) c (d) e)) '(c e))
(probar "B: sin sublistas queda igual" (sin-sublistas '(a b c)) '(a b c))
(probar "B: solo sublistas" (sin-sublistas '((a) ((b)))) '())
(probar "B: la lista vacía" (sin-sublistas '()) '())
(probar "B: la lista vacía interior es un átomo"
        (sin-sublistas '(1 () (2) 3))
        '(1 () 3))
(probar "C: a la derecha" (corrido-a-la-derecha '((a b) c)) '(a (b c)))
(probar "C: a la derecha, con listas"
        (corrido-a-la-derecha '((a b) (c d)))
        '(a (b (c d))))
(probar "C: a la izquierda" (corrido-a-la-izquierda '(a (b c))) '((a b) c))
(probar "C: a la izquierda, con listas"
        (corrido-a-la-izquierda '((1 2) (3 (4 5))))
        '(((1 2) 3) (4 5)))
(probar "C: ida y vuelta"
        (corrido-a-la-izquierda (corrido-a-la-derecha '(((x) y) (z))))
        '(((x) y) (z)))
(probar "C: dos veces a la izquierda"
        (corrido-a-la-izquierda (corrido-a-la-izquierda '(a (b (c d)))))
        '(((a b) c) d))
