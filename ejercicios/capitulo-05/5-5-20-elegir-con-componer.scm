; fuentes: 61A-F3.P4
;;; contexto
; componer, del ejemplo 5-5-componer; seccion-izquierda, del
; 5-3-secciones (fija el primer argumento: «especializar»); voltear, del
; ejercicio 5-3-04; y filtrar, del ejemplo 5-4-filtrar.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))
;;; clasificar
; Primera función: el primero de una lista de números, con el signo
; cambiado. De (5 7), -5.
; opciones: correcta, error, otra función
(componer (seccion-izquierda - 0) car)         ; ⇒ correcta
; Primero car, que da 5; después la sección que calcula (- 0 5): -5.
(componer car (seccion-izquierda - 0))         ; ⇒ error
; El orden al revés: primero (- 0 '(5 7)), que es un error, porque la resta no recibe listas.
(componer (seccion-izquierda (voltear -) 0) car)
                                               ; ⇒ otra función
; (voltear -) con 0 primero calcula (- 5 0): el 0 se resta, y queda 5. Es el primero sin cambiar el signo.
(componer - car)                               ; ⇒ correcta
; - con un solo argumento cambia el signo: (- 5) es -5. No hace falta ninguna sección.
;;; clasificar
; Segunda función: el cuadrado de un número, con expt. De 5, 25.
; opciones: correcta, error, otra función
(seccion-izquierda expt 2)                     ; ⇒ otra función
; Fija la base: es 2 elevado a x, y de 5 da 32.
(seccion-izquierda (voltear expt) 2)           ; ⇒ correcta
; (voltear expt) recibe primero el exponente: con el 2 fijo, da x elevado a 2.
(seccion-izquierda expt)                       ; ⇒ error
; seccion-izquierda recibe dos argumentos, la función y el valor que fija.
(seccion-izquierda (voltear (voltear expt)) 2) ; ⇒ otra función
; Voltear dos veces deja los argumentos como estaban: es (seccion-izquierda expt 2), 2 elevado a x.
;;; clasificar
; Tercera función: de una lista de números, los menores que 10, en su
; orden. De (3 12 7 40), (3 7).
; opciones: correcta, error, otra función
(seccion-izquierda filtrar (seccion-izquierda < 10))
                                               ; ⇒ otra función
; (seccion-izquierda < 10) pregunta (< 10 x): son los mayores que 10, (12 40).
(seccion-izquierda filtrar (seccion-izquierda (voltear <) 10))
                                               ; ⇒ correcta
; Con < volteado, la pregunta es (< x 10).
(seccion-izquierda (voltear filtrar) (seccion-izquierda (voltear <) 10))
                                               ; ⇒ error
; (voltear filtrar) recibe primero la lista: el predicado queda donde filtrar espera la lista, y la lista donde espera el predicado.
(componer (seccion-izquierda filtrar (seccion-izquierda (voltear <) 10))
          (seccion-izquierda filtrar number?)) ; ⇒ correcta
; Primero deja los números, que en una lista de números son todos, y después los menores que 10.
;;; predecir
((componer (seccion-izquierda - 0) car) '(5 7)) ; ⇒ -5
; (- 0 5).
((componer (seccion-izquierda (voltear -) 0) car) '(5 7))
                                               ; ⇒ 5
; (- 5 0): el primero, sin cambiar el signo.
((componer - car) '(5 7))                      ; ⇒ -5
; (- 5).
((componer car (seccion-izquierda - 0)) '(5 7)) ; ⇒ error
; (- 0 '(5 7)) no es una resta de números.
((seccion-izquierda expt 2) 5)                 ; ⇒ 32
; 2 elevado a 5.
((seccion-izquierda (voltear expt) 2) 5)       ; ⇒ 25
; 5 elevado a 2.
((seccion-izquierda (voltear (voltear expt)) 2) 5)
                                               ; ⇒ 32
; Voltear dos veces es no voltear.
(seccion-izquierda expt)                       ; ⇒ error
; Falta el valor que se fija.
((seccion-izquierda filtrar (seccion-izquierda < 10)) '(3 12 7 40))
                                               ; ⇒ (12 40)
; Los que cumplen (< 10 x).
((seccion-izquierda filtrar (seccion-izquierda (voltear <) 10)) '(3 12 7 40))
                                               ; ⇒ (3 7)
; Los que cumplen (< x 10).
((seccion-izquierda (voltear filtrar) (seccion-izquierda (voltear <) 10)) '(3 12 7 40))
                                               ; ⇒ error
; filtrar recibe la lista donde espera el predicado, y el predicado donde espera la lista: (car l) de un procedimiento es un error.
((componer (seccion-izquierda filtrar (seccion-izquierda (voltear <) 10))
           (seccion-izquierda filtrar number?))
 '(3 12 7 40))                                 ; ⇒ (3 7)
; Todos son números: el primer filtro no quita nada, y el segundo deja los menores que 10.
