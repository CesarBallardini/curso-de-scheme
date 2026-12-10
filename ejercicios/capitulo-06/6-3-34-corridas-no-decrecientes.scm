; fuentes: PY-fa19-hw09.nondecreastream
;;; propuesto
; corridas-no-decrecientes: el flujo de las corridas no decrecientes de
; un flujo de números, cada una en una lista. Una corrida termina donde
; el siguiente elemento es menor que el último de la corrida. Se supone
; que el flujo baja infinitas veces: así, cada corrida es finita.
; (primeros 3 (corridas-no-decrecientes (ciclo '(1 2 2 5 3 4 1))))
;                                  ; ⇒ ((1 2 2 5) (3 4) (1 1 2 2 5))
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; ciclo, del ejemplo 6-3-turnos.
; firma: (lista-no-vacia-de a) -> (flujo-de a)
(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; firma: (flujo-de numero) -> (flujo-de (lista-no-vacia-de numero))
(define (corridas-no-decrecientes s)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; La corrida se junta al revés, con su último elemento adelante, para
; compararlo con el que sigue. Cuando el que sigue es menor, la corrida
; está completa, y el resto de las corridas empieza en él.
(define (corridas-no-decrecientes s)
  (let juntando ((corrida (list (cabeza s)))
                 (resto (cola s)))
    (if (< (cabeza resto) (car corrida))
        (cons (reverse corrida) (delay (corridas-no-decrecientes resto)))
        (juntando (cons (cabeza resto) corrida) (cola resto)))))
;;; alternativa corrida-y-resto
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; corrida-inicial: la primera corrida, en una lista.
; firma: (flujo-de numero) -> (lista-no-vacia-de numero)
(define (corrida-inicial s)
  (if (< (cabeza (cola s)) (cabeza s))
      (list (cabeza s))
      (cons (cabeza s) (corrida-inicial (cola s)))))

; sin-corrida-inicial: el flujo desde el primer elemento que no está en
; la primera corrida.
; firma: (flujo-de numero) -> (flujo-de numero)
(define (sin-corrida-inicial s)
  (if (< (cabeza (cola s)) (cabeza s))
      (cola s)
      (sin-corrida-inicial (cola s))))

(define (corridas-no-decrecientes s)
  (cons (corrida-inicial s)
        (delay (corridas-no-decrecientes (sin-corrida-inicial s)))))
;;; pruebas
(probar "las corridas de un ciclo"
        (primeros 4 (corridas-no-decrecientes
                     (let vuelta ((resto '(1 2 2 5 3 4 1)))
                       (if (null? resto)
                           (vuelta '(1 2 2 5 3 4 1))
                           (cons (car resto) (delay (vuelta (cdr resto))))))))
        '((1 2 2 5) (3 4) (1 1 2 2 5) (3 4)))
(probar "los iguales no cortan la corrida"
        (primeros 3 (corridas-no-decrecientes
                     (let vuelta ((resto '(2 2 1)))
                       (if (null? resto)
                           (vuelta '(2 2 1))
                           (cons (car resto) (delay (vuelta (cdr resto))))))))
        '((2 2) (1 2 2) (1 2 2)))
(probar "un flujo definido a partir de sí mismo"
        (letrec ((s (cons 3 (delay (cons 1 (delay s))))))
          (primeros 3 (corridas-no-decrecientes s)))
        '((3) (1 3) (1 3)))
(probar "un flujo que siempre baja: corridas de un elemento"
        (primeros 4 (corridas-no-decrecientes
                     (let desde ((n 0)) (cons n (delay (desde (- n 1)))))))
        '((0) (-1) (-2) (-3)))
(probar "una lista delante de un ciclo"
        (letrec ((nueve-uno (cons 9 (delay (cons 1 (delay nueve-uno))))))
          (primeros 4 (corridas-no-decrecientes
                       (cons 5 (delay (cons 7 (delay (cons 7 (delay (cons 2 (delay nueve-uno)))))))))))
        '((5 7 7) (2 9) (1 9) (1 9)))
(probar "la primera corrida no mira más allá del elemento que la corta"
        (cabeza (corridas-no-decrecientes
                 (cons 4 (delay (cons 6 (delay (cons 2 (delay (/ 1 0)))))))))
        '(4 6))
(probar "la corrida de la posición 200"
        (elemento (corridas-no-decrecientes
                   (let vuelta ((resto '(1 2 3 2)))
                     (if (null? resto)
                         (vuelta '(1 2 3 2))
                         (cons (car resto) (delay (vuelta (cdr resto)))))))
                  200)
        '(1 2 3))
