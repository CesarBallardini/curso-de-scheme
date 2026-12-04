; fuentes: PY-sp23-final.Q5b
;;; propuesto
; de-a-pares: una lista de largo par, en una lista de listas de dos
; elementos: el primero con el segundo, el tercero con el cuarto, y así.
; (de-a-pares '(a b c d)) ; ⇒ ((a b) (c d))

; firma: (lista-de a) -> (lista-de (lista a a))
(define (de-a-pares l)
  ...)
;;; solucion
; firma: (lista-de a) -> (lista-de (lista a a))
(define (de-a-pares l)
  (if (null? l)
      '()
      (cons (list (car l) (car (cdr l)))
            (de-a-pares (cdr (cdr l))))))
;;; pruebas
(probar "cuatro" (de-a-pares '(a b c d)) '((a b) (c d)))
(probar "la vacía" (de-a-pares '()) '())
(probar "dos" (de-a-pares '(1 2)) '((1 2)))
(probar "seis" (de-a-pares '(1 2 3 4 5 6)) '((1 2) (3 4) (5 6)))
(probar-error "un largo impar no cumple el contrato" (de-a-pares '(1 2 3)))
;;; contexto
(define (de-a-pares l)
  (if (null? l)
      '()
      (cons (list (car l) (car (cdr l)))
            (de-a-pares (cdr (cdr l))))))

(define equipos (de-a-pares '(ana beto carla dario eva fede)))
;;; predecir
equipos                                        ; ⇒ ((ana beto) (carla dario) (eva fede))
; Tres listas de dos.
(map car equipos)                              ; ⇒ (ana carla eva)
; map aplica car a cada lista de dos: el primero de cada equipo.
(map cadr equipos)                             ; ⇒ (beto dario fede)
; cadr es (car (cdr …)): el segundo de cada equipo.
(map cdr equipos)                              ; ⇒ ((beto) (dario) (fede))
; El cdr de una lista de dos es una lista de uno, no el segundo elemento.
(length (map car equipos))                     ; ⇒ 3
; map no cambia el largo: uno por equipo.
