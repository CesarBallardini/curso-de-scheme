; fuentes: ML-3.16
; Demostrar, por inducción sobre la lista a, que para todas las listas a y b
;   (largo (concatenada a b)) = (+ (largo a) (largo b)).
;;; contexto
; largo, de la sección 3.1, y concatenada, de la sección 3.3.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; Los testigos de las filas «escribir»: en el paso, a es (cons x r).
(define x 'mate)
(define r '(te cafe))
(define b '(leche miel jugo agua))

; listas-al-azar, del ejemplo 6-8-listas, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))
;;; clasificar
; Las partes de la demostración. Elegir qué es cada afirmación.
; opciones: caso base, hipótesis inductiva, lo que prueba el paso, conclusión
"(largo (concatenada '() b)) = (+ (largo '()) (largo b))"                ; ⇒ caso base
; La propiedad para la lista más chica de todas, la vacía, con b cualquiera.
"(largo (concatenada r b)) = (+ (largo r) (largo b))"                    ; ⇒ hipótesis inductiva
; La propiedad para el resto r: se supone, para usarla en el paso.
"(largo (concatenada (cons x r) b)) = (+ (largo (cons x r)) (largo b))"  ; ⇒ lo que prueba el paso
; La propiedad para la lista armada con un cons, a partir de la del resto.
"Para todas las listas a y b, (largo (concatenada a b)) = (+ (largo a) (largo b))" ; ⇒ conclusión
; Con el caso base y el paso, la propiedad vale para '(), para toda lista de un elemento, de dos, y así para todas.
;;; clasificar
; El caso base, a = '(). Elegir lo que justifica cada igualdad, o «no
; vale» si es falsa.
; opciones: definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (concatenada '() b)) = (largo b)"                                ; ⇒ definición de concatenada
; La primera rama del if de concatenada: con l1 vacía, el resultado es l2.
"(largo b) = (+ 0 (largo b))"                                            ; ⇒ aritmética
; Sumar 0 no cambia un número.
"(+ 0 (largo b)) = (+ (largo '()) (largo b))"                            ; ⇒ definición de largo
; La primera rama del if de largo, leída de derecha a izquierda: el largo de la vacía es 0.
"(largo (concatenada '() b)) = 0"                                        ; ⇒ no vale
; Lo que se vacía es la primera lista, no la concatenación: su largo es el de b.
;;; clasificar
; El paso, a = (cons x r). Elegir lo que justifica cada igualdad, o «no
; vale» si es falsa.
; opciones: definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (concatenada (cons x r) b)) = (largo (cons x (concatenada r b)))" ; ⇒ definición de concatenada
; La segunda rama del if: el car de (cons x r) es x, y el cdr es r.
"(largo (cons x (concatenada r b))) = (+ 1 (largo (concatenada r b)))"   ; ⇒ definición de largo
; La segunda rama del if de largo: uno más que el largo del cdr.
"(+ 1 (largo (concatenada r b))) = (+ 1 (+ (largo r) (largo b)))"       ; ⇒ hipótesis inductiva
; La llamada sobre el resto r, reemplazada por lo que la hipótesis dice que vale.
"(+ 1 (largo (concatenada r b))) = (+ 1 (largo r))"                      ; ⇒ no vale
; Se perdió el largo de b: la concatenación del resto con b tiene los elementos de los dos.
"(+ 1 (+ (largo r) (largo b))) = (+ (+ 1 (largo r)) (largo b))"         ; ⇒ aritmética
; La asociatividad de la suma.
"(+ (+ 1 (largo r)) (largo b)) = (+ (largo (cons x r)) (largo b))"      ; ⇒ definición de largo
; La segunda rama del if de largo, leída de derecha a izquierda: (largo (cons x r)) es 1 más el largo de r.
;;; escribir
; Con los testigos del contexto: x es mate, r es (te cafe) y b es
; (leche miel jugo agua).
; ? Lo que queda de (+ 1 (largo (concatenada r b))) después de aplicar la
;   hipótesis inductiva.
(+ 1 (+ (largo r) (largo b)))
; La hipótesis cambia (largo (concatenada r b)) por (+ (largo r) (largo b)): con los testigos, 1 + 2 + 4 = 7. Una respuesta que olvida el 1 da 6, y una que olvida b da 3.
; ? El lado derecho de la propiedad para a = (cons x r).
(+ (largo (cons x r)) (largo b))
; Es lo que el paso tiene que alcanzar: 3 + 4 = 7.
; ? Dónde quedan los elementos: el elemento de la posición 4 de
;   (concatenada (cons x r) b), escrito con list-ref sobre b.
(list-ref b 1)
; Los tres primeros, posiciones 0 a 2, son los de (cons x r). Desde la posición 3, (largo (cons x r)), vienen los de b: la posición 4 de la concatenación es la 1 de b, miel.
;;; predecir
; Los dos lados de la propiedad, en 200 pares de listas al azar.
(define primeras (listas-al-azar 200 7))
(define segundas (listas-al-azar 200 8))
(equal? (map (lambda (u v) (largo (concatenada u v))) primeras segundas)
        (map (lambda (u v) (+ (largo u) (largo v))) primeras segundas)) ; ⇒ #t
; Coinciden en los 200 pares, pero eso no demuestra nada sobre el par 201: lo demuestran las tablas de arriba, que valen para cualquier x, r y b.
