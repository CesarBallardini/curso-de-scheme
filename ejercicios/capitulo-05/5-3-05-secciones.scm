; fuentes: FRBA-G2-E1..5, ML-6.33, ML-6.34, ML-6.35
;;; contexto
; Las dos secciones del ejemplo 5-3-secciones.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; pertenece?, de la sección 3.2: si x está en l.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define numeros '(4 -1 6 1/3 -5/2))
;;; escribir
; Cada función, como una sección de un operador, aplicada con map a
; cada número de numeros.
; ? El sucesor de cada número.
(map (seccion-izquierda + 1) numeros)
; Sumar 1 por la izquierda o por la derecha da lo mismo, porque + es conmutativa: (seccion-derecha + 1) también sirve.
; ? La mitad de cada número.
(map (seccion-derecha / 2) numeros)
; El número va a la izquierda de la división, y el 2 queda fijo a la derecha. (seccion-izquierda / 2) daría 2/x, otra función.
; ? La inversa de cada número: su recíproco, 1/x.
(map (seccion-izquierda / 1) numeros)
; Ahora el número va a la derecha: se fija el dividendo, 1.
; ? El triple de cada número.
(map (seccion-izquierda * 3) numeros)
; Como en la suma, el lado no importa.
; ? Para cada número, si es positivo.
(map (seccion-derecha > 0) numeros)
; x > 0: el 0 queda fijo a la derecha. Con el 0 a la izquierda hace falta el otro operador: (seccion-izquierda < 0) también dice si es positivo.
;;; predecir
(map (seccion-izquierda + 1) '(7 0 -3))        ; ⇒ (8 1 -2)
; La sección es (lambda (y) (+ 1 y)): el sucesor de cada uno.
(map (seccion-izquierda / 1) '(2 5 -1))        ; ⇒ (1/2 1/5 -1)
; 1 dividido cada número: los recíprocos, exactos.
(map (seccion-izquierda cons 0) '((4 5) () (9)))
                                               ; ⇒ ((0 4 5) (0) (0 9))
; Cada lista con un 0 adelante.
(map (seccion-izquierda pertenece? 0) '((1 0) (2 3) ()))
                                               ; ⇒ (#t #f #f)
; El elemento fijo es el 0, y cada lista es el conjunto donde se lo busca.
(map (seccion-derecha - 1) '(10 0 1/2))        ; ⇒ (9 -1 -1/2)
; x - 1: el predecesor de cada uno.
(map (seccion-izquierda - 1) '(10 0 1/2))      ; ⇒ (-9 1 1/2)
; El mismo operador con el 1 del otro lado: 1 - x, que no es el predecesor.
(map (seccion-derecha < 0) '(4 -3 0 -1/2))     ; ⇒ (#f #t #f #t)
; x < 0: si es negativo. El 0 no lo es.
(map (seccion-derecha cons '()) '(7 (8) x))    ; ⇒ ((7) ((8)) (x))
; (cons x '()) es la lista unitaria de x, aunque x sea una lista.
(map (seccion-izquierda apply +) '((5 2) (-4 4) (0 7)))
                                               ; ⇒ (7 0 7)
; La sección es (lambda (p) (apply + p)): suma los dos números de cada par, escrito como una lista de dos.
;;; clasificar
; ¿Qué calcula cada sección?
; opciones: negado, identidad, sucesor, predecesor, doble, mitad, recíproco, ¿es cero?, ¿es negativo?, ¿es positivo?, lista unitaria, par con x en el car, par con x en el cdr, ¿es una vocal?, ¿tiene una a?
(seccion-derecha - 1)                          ; ⇒ predecesor
; ((seccion-derecha - 1) x) es (- x 1).
(seccion-izquierda cons 'x)                    ; ⇒ par con x en el car
; ((seccion-izquierda cons 'x) y) es (cons 'x y). Si y es una lista, el par es la lista con x adelante.
(seccion-izquierda - 0)                        ; ⇒ negado
; ((seccion-izquierda - 0) x) es (- 0 x), el opuesto de x.
(seccion-derecha < 0)                          ; ⇒ ¿es negativo?
; ((seccion-derecha < 0) x) es (< x 0).
(seccion-derecha pertenece? '(a e i o u))      ; ⇒ ¿es una vocal?
; ((seccion-derecha pertenece? '(a e i o u)) x) es (pertenece? x '(a e i o u)): el conjunto queda fijo y se pregunta por x.
(seccion-izquierda = 0)                        ; ⇒ ¿es cero?
; ((seccion-izquierda = 0) x) es (= 0 x).
(seccion-derecha / 2)                          ; ⇒ mitad
; ((seccion-derecha / 2) x) es (/ x 2).
(seccion-derecha cons '())                     ; ⇒ lista unitaria
; ((seccion-derecha cons '()) x) es (cons x '()), que es (x).
(seccion-derecha cons 'x)                      ; ⇒ par con x en el cdr
; ((seccion-derecha cons 'x) y) es (cons y 'x).
(seccion-derecha - 0)                          ; ⇒ identidad
; ((seccion-derecha - 0) x) es (- x 0), que es x: el 0 del lado derecho no cambia nada.
(seccion-izquierda < 0)                        ; ⇒ ¿es positivo?
; ((seccion-izquierda < 0) x) es (< 0 x): x es mayor que 0.
(seccion-izquierda pertenece? 'a)              ; ⇒ ¿tiene una a?
; ((seccion-izquierda pertenece? 'a) l) es (pertenece? 'a l): ahora lo fijo es el elemento, y se pregunta por el conjunto.
(seccion-izquierda / 1)                        ; ⇒ recíproco
; ((seccion-izquierda / 1) x) es (/ 1 x).
(seccion-izquierda * 2)                        ; ⇒ doble
; ((seccion-izquierda * 2) x) es (* 2 x).
