; fuentes: 61A-F2.P2, 61A-F2.P3
; Tres versiones de la misma pregunta: si todos los números de una lista
; son positivos. Predecir sus valores, y después decidir qué proceso genera
; cada una.
;;; contexto
; Con if: si el primero es positivo, la respuesta es la del resto.
(define (positivos-con-if? l)
  (if (null? l)
      #t
      (if (> (car l) 0)
          (positivos-con-if? (cdr l))
          #f)))

; Con and: el primero positivo y el resto también.
(define (positivos-con-and? l)
  (if (null? l)
      #t
      (and (> (car l) 0)
           (positivos-con-and? (cdr l)))))

; Con and, con las dos preguntas en el otro orden.
(define (positivos-al-reves? l)
  (if (null? l)
      #t
      (and (positivos-al-reves? (cdr l))
           (> (car l) 0))))
;;; predecir
(positivos-con-if? '(4 9 2))                   ; ⇒ #t
; Los tres son positivos, y la recursión llega a la vacía.
(positivos-con-and? '(4 9 2))                  ; ⇒ #t
; El mismo recorrido: and da el valor de su última expresión, la llamada con el resto.
(positivos-con-if? '(4 -9 2))                  ; ⇒ #f
; El -9 hace elegir la alternativa, #f, y el 2 no se mira.
(positivos-con-and? '(4 -9 2))                 ; ⇒ #f
; (> -9 0) es #f, y and se detiene sin llamar con (2).
(positivos-al-reves? '(4 -9 2))                ; ⇒ #f
; El mismo valor, por otro camino: primero se recorre todo el resto, y la respuesta se arma a la vuelta.
(positivos-con-and? '())                       ; ⇒ #t
; La vacía no tiene ningún número que falle.
(positivos-con-and? '(4 cero 2))               ; ⇒ error
; (> 'cero 0) es un error: > solo acepta números.
(positivos-con-and? '(-4 cero 2))              ; ⇒ #f
; and se detiene en el -4 y nunca compara cero: no hay error.
(positivos-al-reves? '(-4 cero 2))             ; ⇒ error
; Esta versión recorre primero el resto, y llega a comparar cero.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera positivos-con-if??"       ; ⇒ iterativo
; La llamada es la consecuencia del if interior, en posición de cola.
"¿Qué proceso genera positivos-con-and??"      ; ⇒ iterativo
; La última expresión de un and está en posición de cola: si se llega a ella, su valor es el del and.
"¿Qué proceso genera positivos-al-reves??"     ; ⇒ recursivo
; La llamada es la primera expresión del and: después de que vuelve, todavía falta comparar el primero.
