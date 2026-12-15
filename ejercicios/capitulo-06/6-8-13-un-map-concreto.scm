; fuentes: ML-3.44, ML-3.45, ML-3.46, ML-3.47
; Demostrar, por inducción sobre la lista s, que para todas las listas de
; números s y t
;   (cuadrados (concatenada s t)) = (concatenada (cuadrados s) (cuadrados t)),
; y, sin inducción, las ecuaciones del primero y del resto de cuadrados.
;;; contexto
; cuadrados, de la sección 3.5; concatenada, de la sección 3.3.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l))
            (cuadrados (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; reemplazado-en, del ejercicio 3-2-12: la lista l con el elemento de la
; posición n, contando desde 0, cambiado por x.
; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))

; Los testigos de las filas «escribir»: en el paso, s es (cons x r).
(define x 3)
(define r '(-2 5))
(define t '(1/2 4 6))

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
; El primero y el resto de cuadrados, sin inducción: para una lista no
; vacía (cons x r), (car (cuadrados (cons x r))) = (* x x) y
; (cdr (cuadrados (cons x r))) = (cuadrados r). Elegir lo que justifica
; cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cuadrados, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(car (cuadrados (cons x r))) = (car (cons (* x x) (cuadrados r)))"      ; ⇒ definición de cuadrados
; La segunda rama del if de cuadrados, con car igual a x y cdr igual a r: no hace falta saber qué hay en r.
"(car (cons (* x x) (cuadrados r))) = (* x x)"                           ; ⇒ propiedad ya probada
; El car de un cons es lo que se puso adelante: una de las leyes de los pares de la sección 2.7.
"(cdr (cons (* x x) (cuadrados r))) = (cuadrados r)"                     ; ⇒ propiedad ya probada
; La otra ley de los pares: el cdr de un cons es lo que se puso atrás.
"(car (cuadrados (cons x r))) = x"                                       ; ⇒ no vale
; El primero de los cuadrados es el cuadrado del primero, no el primero: con x = 3, 9 y no 3. Solo coinciden cuando x es 0 o 1.
;;; clasificar
; La concatenación, caso base: s = '(), con t cualquiera. Elegir lo que
; justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cuadrados, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cuadrados (concatenada '() t)) = (cuadrados t)"                        ; ⇒ definición de concatenada
; La primera rama del if de concatenada: con la primera lista vacía, el resultado es la segunda.
"(cuadrados t) = t"                                                      ; ⇒ no vale
; cuadrados cambia los números: con t = (1/2 4 6) da (1/4 16 36). El caso base no pide que t quede igual, sino que aparezcan sus cuadrados de los dos lados.
"(cuadrados t) = (concatenada '() (cuadrados t))"                        ; ⇒ definición de concatenada
; La misma rama, leída de derecha a izquierda, con (cuadrados t) en el lugar de l2.
"(concatenada '() (cuadrados t)) = (concatenada (cuadrados '()) (cuadrados t))" ; ⇒ definición de cuadrados
; La primera rama del if de cuadrados, de derecha a izquierda: los cuadrados de la vacía son la vacía.
;;; clasificar
; La concatenación, paso: s = (cons x r), con la hipótesis inductiva para
; el resto r,
;   (cuadrados (concatenada r t)) = (concatenada (cuadrados r) (cuadrados t)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cuadrados, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cuadrados (concatenada (cons x r) t)) = (cuadrados (cons x (concatenada r t)))" ; ⇒ definición de concatenada
; La segunda rama del if de concatenada: el car de (cons x r) es x y el cdr es r.
"(cuadrados (cons x (concatenada r t))) = (cons (* x x) (cuadrados (concatenada r t)))" ; ⇒ definición de cuadrados
; La segunda rama del if de cuadrados, con car x y cdr (concatenada r t).
"(cons (* x x) (cuadrados (concatenada r t))) = (cons (* x x) (concatenada (cuadrados r) (cuadrados t)))" ; ⇒ hipótesis inductiva
; La llamada sobre el resto r, reemplazada por lo que la hipótesis dice que vale.
"(cons (* x x) (concatenada (cuadrados r) (cuadrados t))) = (concatenada (cuadrados t) (cons (* x x) (cuadrados r)))" ; ⇒ no vale
; La concatenación no conmuta: los cuadrados de t quedarían adelante. Con los testigos, (9 4 25 1/4 16 36) frente a (1/4 16 36 9 4 25).
"(cons (* x x) (concatenada (cuadrados r) (cuadrados t))) = (concatenada (cons (* x x) (cuadrados r)) (cuadrados t))" ; ⇒ definición de concatenada
; La segunda rama del if de concatenada, leída de derecha a izquierda, con l1 = (cons (* x x) (cuadrados r)).
"(concatenada (cons (* x x) (cuadrados r)) (cuadrados t)) = (concatenada (cuadrados (cons x r)) (cuadrados t))" ; ⇒ definición de cuadrados
; La segunda rama del if de cuadrados, de derecha a izquierda: (cuadrados (cons x r)) es (cons (* x x) (cuadrados r)).
;;; escribir
; Con los testigos del contexto: x es 3, r es (-2 5) y t es (1/2 4 6).
; ? Lo que queda de (cons (* x x) (cuadrados (concatenada r t))) después
;   de aplicar la hipótesis inductiva.
(cons (* x x) (concatenada (cuadrados r) (cuadrados t)))
; La hipótesis cambia la llamada sobre r: con los testigos, (9 4 25 1/4 16 36). Una respuesta con x en lugar de (* x x) da (3 4 25 1/4 16 36), y una que olvida t, (9 4 25).
; ? El lado derecho de la propiedad para s = (cons x r).
(concatenada (cuadrados (cons x r)) (cuadrados t))
; Es lo que el paso tiene que alcanzar: (9 4 25 1/4 16 36), los cuadrados de s y después los de t.
; ? El elemento de la posición 2 de (cuadrados t), escrito con list-ref
;   sobre t, sin cuadrados.
(* (list-ref t 2) (list-ref t 2))
; El cuadrado del elemento de la misma posición: 6 · 6 = 36. Es la identidad d de MacLennan, que se demuestra por inducción sobre la posición.
; ? La lista (reemplazado-en (cuadrados t) 1 (* x x)), escrita como los
;   cuadrados de otra lista.
(cuadrados (reemplazado-en t 1 x))
; Reemplazar en t la posición 1 por x y después elevar al cuadrado da lo mismo que reemplazar en los cuadrados por el cuadrado de x: (1/4 9 36). Una respuesta con (reemplazado-en t 1 (* x x)) eleva dos veces el 3, y da (1/4 81 36).
;;; predecir
; Los dos lados de la propiedad de la concatenación, en 200 pares de
; listas al azar.
(define primeras (listas-al-azar 200 13))
(define segundas (listas-al-azar 200 14))
(equal? (map (lambda (u v) (cuadrados (concatenada u v))) primeras segundas)
        (map (lambda (u v) (concatenada (cuadrados u) (cuadrados v))) primeras segundas)) ; ⇒ #t
; Coinciden en los 200 pares, y eso no demuestra nada sobre el par 201: lo demuestran las tablas de arriba, que valen para cualquier x, r y t.
