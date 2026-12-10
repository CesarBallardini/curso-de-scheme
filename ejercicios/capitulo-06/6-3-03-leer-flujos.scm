; fuentes: MITP-ps9-T1, FT98-PS5-T2, FT98-PS5-T1, 61A-L11.2
;;; contexto
; Los selectores y mapa-flujo, del ejemplo 6-3-flujos.
(define (cabeza s)
  (car s))
(define (cola s)
  (force (cdr s)))
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))
(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))
; Cinco flujos para leer.
(define triples
  (cons 2 (delay (mapa-flujo (lambda (x) (* 3 x)) triples))))
(define impares
  (cons 1 (delay (mapa-flujo (lambda (x) (+ x 2)) impares))))
(define luces
  (cons 'verde (delay (cons 'amarillo (delay (cons 'rojo (delay luces)))))))
(define cuenta-atras
  (mapa-flujo (lambda (n) (- 10 n)) (naturales-desde 0)))
(define repartos
  (mapa-flujo (lambda (n) (/ 60 (- n 4))) (naturales-desde 0)))
; Un par cuyo cdr promete una lista común, no un flujo.
(define corto
  (cons 1 (delay '(2 3))))
;;; predecir
(primeros 5 triples)                    ; ⇒ (2 6 18 54 162)
; El primero es 2, y cada uno de los siguientes es el triple del anterior: el resto de triples es el mapa de triplicar sobre el propio triples.
(primeros 5 impares)                    ; ⇒ (1 3 5 7 9)
; 1, y después cada uno más 2: los impares.
(primeros 5 luces)                      ; ⇒ (verde amarillo rojo verde amarillo)
; Tres pares, y la cola del tercero promete el primero: el flujo vuelve a empezar.
(elemento luces 30)                     ; ⇒ verde
; Las posiciones 0, 3, 6, … son verde, y 30 es múltiplo de 3.
(primeros 5 cuenta-atras)               ; ⇒ (10 9 8 7 6)
; El elemento k es 10 - k. El flujo no se detiene en 0: sigue con -1, -2, …
(elemento cuenta-atras 14)              ; ⇒ -4
; 10 - 14.
(cdr cuenta-atras)                      ; ⇒ promesa
; El cdr de un flujo es una promesa, aunque la fila anterior ya la haya cumplido: una promesa cumplida sigue siendo una promesa, que guarda su valor.
(cabeza repartos)                       ; ⇒ -15
; El elemento k es 60 / (k - 4): el primero es 60 / -4. Se calculó al definir repartos, porque mapa-flujo calcula la cabeza al armar cada par.
(elemento repartos 3)                   ; ⇒ -60
; Para llegar a la posición 3, elemento arma los pares 1, 2 y 3, y nada más: el par 4, que dividiría por cero, queda prometido.
(primeros 3 repartos)                   ; ⇒ (-15 -20 -30)
; primeros 3 arma un par de más, el 3, antes de llamarse con 0; su cabeza es -60, que no da error.
(primeros 4 repartos)                   ; ⇒ error
; Ahora el par de más es el 4, y armarlo calcula 60 / 0. Aunque la lista pedida no lo incluye, el error sale igual.
(elemento repartos 5)                   ; ⇒ error
; Para llegar al par 5 hay que pasar por el par 4, que no se puede armar. Ningún elemento después del 4 se puede alcanzar.
(cabeza (cola corto))                   ; ⇒ 2
; La cola de corto es la lista (2 3), que tiene car como cualquier par.
(cola corto)                            ; ⇒ (2 3)
; Forzar la promesa da la lista común.
(cola (cola corto))                     ; ⇒ error
; cola hace (force (cdr s)), y el cdr de (2 3) es la lista (3), que no es una promesa: force no la acepta.
(primeros 2 corto)                      ; ⇒ error
; Los dos primeros existen, 1 y 2, pero primeros pide la cola del segundo par antes de llamarse con 0, y es la misma fila de arriba.
