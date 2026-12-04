; fuentes: 61A-L5.4
; Tres funciones misteriosas de dos listas, a y b. Cada una se escribe con
; exactamente dos usos de cons, list o concatenada, y nada más que a, b y
; esos constructores. No se ve su código: solo lo que devuelven con un par
; de listas. Para cada una, escribir (resultados (lambda (a b) …)) con un
; cuerpo que haga lo mismo. resultados aplica la función a tres pares de
; listas elegidos para distinguir las respuestas que se parecen, y la fila
; compara las tres respuestas.
;;; contexto
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))
(define (resultados f)
  (list (f '(1 2) '(3 4))
        (f '() '(5))
        (f '(6) '())))
;;; escribir
; ? misterio-1: con a = (1 2) y b = (3 4) devuelve (1 2 (3 4)).
(resultados (lambda (a b) (concatenada a (list b))))
; Los elementos de a, y después b entera como un solo elemento: b se envuelve con list, y la lista de uno se concatena detrás de a. (concatenada a (cons b '())) hace lo mismo.
; ? misterio-2: con a = (1 2) y b = (3 4) devuelve ((1 2 3 4)).
(resultados (lambda (a b) (list (concatenada a b))))
; Una lista de un solo elemento, la concatenación. Con a = () y b = (5) devuelve ((5)), y con a = (6) y b = (), ((6)).
; ? misterio-3: con a = (1 2) y b = (3 4) devuelve (((1 2)) 3 4).
(resultados (lambda (a b) (cons (list a) b)))
; El primer elemento es la lista (a), y los demás son los de b. (concatenada (list (list a)) b) da lo mismo, pero usa list dos veces y concatenada una: tres usos.
