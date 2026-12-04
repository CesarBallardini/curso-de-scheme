; fuentes: CS3-fa02-mt2-P2a, CS3-fa02-mt2-P2b, CS3-fa02-mt2-P2c, CS3-fa02-mt2-P2d, CS3-fa02-mt2-P2e
;;; propuesto
; armada, ya escrita, es una función con acumulador: hecha junta los n
; que van pasando.
; argumentos-de-largo-6: una lista de dos argumentos, n y hecha, tales que
; (armada n hecha) devuelva una lista de largo 6.
; argumentos-sin-fin: una lista de dos argumentos con los que armada no
; termina.
; Primero, la tabla de predicciones.

(define (armada n hecha)
  (if (= n 0)
      hecha
      (armada (- n 2) (cons n hecha))))

(define argumentos-de-largo-6
  (list ... ...))

(define argumentos-sin-fin
  (list ... ...))
;;; solucion
(define (armada n hecha)
  (if (= n 0)
      hecha
      (armada (- n 2) (cons n hecha))))

; Seis llamadas que bajan de a 2 desde 12, cada una con un cons.
(define argumentos-de-largo-6
  (list 12 '()))

; Un n impar salta del 1 al -1 sin pasar por el 0.
(define argumentos-sin-fin
  (list 5 '()))
;;; alternativa con-hecha-larga
; Otra respuesta: con n = 0 no hay ningún paso, y el resultado es hecha.
; Con n = 4, dos pasos agregan dos elementos a una lista de cuatro.
(define (armada n hecha)
  (if (= n 0)
      hecha
      (armada (- n 2) (cons n hecha))))

(define argumentos-de-largo-6
  (list 4 '(a b c d)))

(define argumentos-sin-fin
  (list -2 '(x)))
;;; pruebas
(probar "dos argumentos para el largo 6" (length argumentos-de-largo-6) 2)
(probar "el resultado tiene largo 6"
        (length (armada (car argumentos-de-largo-6)
                        (car (cdr argumentos-de-largo-6))))
        6)
(probar "dos argumentos sin fin" (length argumentos-sin-fin) 2)
(probar "un n que nunca llega a 0"
        (let ((n (car argumentos-sin-fin)))
          (and (number? n)
               (or (< n 0) (not (integer? n)) (odd? n))))
        #t)
;;; contexto
(define (armada n hecha)
  (if (= n 0)
      hecha
      (armada (- n 2) (cons n hecha))))
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera armada?"                  ; ⇒ iterativo
; La llamada recursiva es la alternativa del if: su valor es el de armada, sin nada pendiente. El cons se hace antes, al calcular el argumento.
;;; predecir
(armada 2 '())                                 ; ⇒ (2)
; Un paso: 2 va delante de (), y n baja a 0.
(armada 1 '())                                 ; ⇒ no-termina
; n pasa de 1 a -1, -3, -5…: nunca vale 0, y la lista crece sin fin.
(armada 4 '())                                 ; ⇒ (2 4)
; El 4 entra primero y queda al fondo; el 2 entra último y queda adelante.
(armada 6 '(fin))                              ; ⇒ (2 4 6 fin)
; El acumulador no tiene por qué empezar vacío: lo que traiga queda al final.
(armada 0 '(a b))                              ; ⇒ (a b)
; Sin pasos, el resultado es el acumulador tal como llegó.
(armada 4 'x)                                  ; ⇒ (2 4 . x)
; cons acepta cualquier cdr: el resultado es una lista impropia, pero no hay error.
(armada 'cuatro '())                           ; ⇒ error
; (= 'cuatro 0) es un error: = solo compara números. Un error detiene la evaluación enseguida; un proceso que no termina no se detiene nunca.
