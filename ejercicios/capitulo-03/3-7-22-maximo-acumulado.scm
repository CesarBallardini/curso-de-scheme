; fuentes: COMP210-S03-HW4-6, CS3-fa92-f-P1d, CS3-fa92-f-P1e
;;; propuesto
; maximo: el mayor número de una lista no vacía, con la recursión natural
; (el primero comparado con el máximo del resto).
; maximo-desde: el mayor entre m y los números de l, recorriendo l con el
; mayor visto hasta ahora como acumulador. Invariante: m es el mayor de
; los números ya recorridos.
; maximo-de-cola: el máximo de una lista no vacía, con maximo-desde.
; Una elección: cada candidato tiene una lista con su nombre y los votos
; que sacó en cada distrito, como (ana 120 340 85).
; total-de-votos: la suma de los votos de un candidato.
; ganador-desde: el nombre del candidato con más votos entre el mejor
; hasta ahora, un par (nombre . total), y los de la lista.
; ganador: el nombre del candidato con más votos de una lista no vacía de
; resultados; si hay un empate, el que aparece primero.
; (maximo-de-cola '(3 9 2 9 4)) ; ⇒ 9
; (ganador eleccion) ; ⇒ carla

(define eleccion
  '((ana 120 340 85) (beto 200 150 90) (carla 95 310 160)))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  ...)

; firma: (lista-de numero) numero -> numero
(define (maximo-desde l m)
  ...)

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo-de-cola l)
  ...)

; firma: resultado -> numero
(define (total-de-votos resultado)
  ...)

; firma: (lista-de resultado) (par-de simbolo numero) -> simbolo
(define (ganador-desde resultados mejor)
  ...)

; firma: (lista-no-vacia-de resultado) -> simbolo
(define (ganador resultados)
  ...)
;;; solucion
(define eleccion
  '((ana 120 340 85) (beto 200 150 90) (carla 95 310 160)))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (maximo (cdr l))))
        (if (> (car l) del-resto) (car l) del-resto))))

; Invariante: m es el mayor de los números ya recorridos.
; firma: (lista-de numero) numero -> numero
(define (maximo-desde l m)
  (cond ((null? l) m)
        ((> (car l) m) (maximo-desde (cdr l) (car l)))
        (else (maximo-desde (cdr l) m))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo-de-cola l)
  (maximo-desde (cdr l) (car l)))

; suma-desde: s más la suma de l. Invariante: s es lo ya sumado.
; firma: (lista-de numero) numero -> numero
(define (suma-desde l s)
  (if (null? l)
      s
      (suma-desde (cdr l) (+ s (car l)))))

; firma: resultado -> numero
(define (total-de-votos resultado)
  (suma-desde (cdr resultado) 0))

; Invariante: mejor es el par (nombre . total) del candidato con más votos
; entre los ya recorridos; con un empate, el primero.
; firma: (lista-de resultado) (par-de simbolo numero) -> simbolo
(define (ganador-desde resultados mejor)
  (if (null? resultados)
      (car mejor)
      (let ((total (total-de-votos (car resultados))))
        (if (> total (cdr mejor))
            (ganador-desde (cdr resultados)
                           (cons (car (car resultados)) total))
            (ganador-desde (cdr resultados) mejor)))))

; firma: (lista-no-vacia-de resultado) -> simbolo
(define (ganador resultados)
  (ganador-desde (cdr resultados)
                 (cons (car (car resultados))
                       (total-de-votos (car resultados)))))
;;; pruebas
(probar "máximo en el medio" (maximo '(3 9 2 4)) 9)
(probar "máximo de uno" (maximo '(-5)) -5)
(probar "máximo de cola" (maximo-de-cola '(3 9 2 9 4)) 9)
(probar "máximo de cola, al final" (maximo-de-cola '(1 2 3 4 5)) 5)
(probar "máximo de cola, negativos" (maximo-de-cola '(-8 -3 -12)) -3)
(probar "maximo-desde con m mayor" (maximo-desde '(4 7) 10) 10)
(probar "las dos dan lo mismo" (maximo-de-cola '(6 1 8 3 8 0)) (maximo '(6 1 8 3 8 0)))
(probar "total de votos" (total-de-votos '(ana 120 340 85)) 545)
(probar "sin distritos" (total-de-votos '(dario)) 0)
(probar "ganador" (ganador eleccion) 'carla)
(probar "un solo candidato" (ganador '((eva 10 20))) 'eva)
(probar "empate: el primero" (ganador '((eva 10 20) (fede 25 5) (gina 1 2))) 'eva)
(probar "gana el último" (ganador '((eva 1) (fede 2) (gina 3))) 'gina)
