; fuentes: CS3-fa92-f-P1c
;;; propuesto
; Cada mesa de una elección manda un acta por candidato: un par
; (candidato . votos). Las actas llegan mezcladas, y un candidato aparece
; en muchas.
; con-votos-sumados: la tabla candidato-votos con votos más para el
; candidato, en su lugar; si el candidato no estaba, agregado al final.
; escrutinio: la tabla candidato-votos de todas las actas, con un par por
; candidato. El orden de los candidatos no importa.
; (con-votos-sumados 'beto 10 '((ana . 5) (beto . 7))) ; ⇒ ((ana . 5) (beto . 17))
; (escrutinio '((ana . 3) (beto . 2) (ana . 4)))      ; ⇒ una tabla con (ana . 7) y (beto . 2)

(define actas
  '((ana . 120) (beto . 200) (carla . 95)
    (ana . 340) (beto . 150) (carla . 310)
    (ana . 85) (beto . 90) (carla . 160)))

; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-votos-sumados candidato votos tabla)
  ...)

; firma: (lista-de (par-de simbolo natural)) -> (tabla-de simbolo natural)
(define (escrutinio actas)
  ...)
;;; solucion
(define actas
  '((ana . 120) (beto . 200) (carla . 95)
    (ana . 340) (beto . 150) (carla . 310)
    (ana . 85) (beto . 90) (carla . 160)))

; Como sobrescrita, en un solo recorrido: el par del candidato se
; reemplaza por otro con la suma.
; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-votos-sumados candidato votos tabla)
  (cond ((null? tabla) (list (cons candidato votos)))
        ((equal? (car (car tabla)) candidato)
         (cons (cons candidato (+ votos (cdr (car tabla))))
               (cdr tabla)))
        (else (cons (car tabla)
                    (con-votos-sumados candidato votos (cdr tabla))))))

; Como frecuencias: si ya se tiene el escrutinio del resto, falta sumar
; la primera acta.
; firma: (lista-de (par-de simbolo natural)) -> (tabla-de simbolo natural)
(define (escrutinio actas)
  (if (null? actas)
      '()
      (con-votos-sumados (car (car actas))
                         (cdr (car actas))
                         (escrutinio (cdr actas)))))
;;; alternativa con-sobrescrita
(define actas
  '((ana . 120) (beto . 200) (carla . 95)
    (ana . 340) (beto . 150) (carla . 310)
    (ana . 85) (beto . 90) (carla . 160)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Como anotada, con votos en lugar de 1: dos recorridos de la tabla.
; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-votos-sumados candidato votos tabla)
  (sobrescrita candidato (+ votos (valor-de candidato tabla 0)) tabla))

; firma: (lista-de (par-de simbolo natural)) -> (tabla-de simbolo natural)
(define (escrutinio actas)
  (if (null? actas)
      '()
      (con-votos-sumados (car (car actas))
                         (cdr (car actas))
                         (escrutinio (cdr actas)))))
;;; alternativa de-cola
(define actas
  '((ana . 120) (beto . 200) (carla . 95)
    (ana . 340) (beto . 150) (carla . 310)
    (ana . 85) (beto . 90) (carla . 160)))

; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-votos-sumados candidato votos tabla)
  (cond ((null? tabla) (list (cons candidato votos)))
        ((equal? (car (car tabla)) candidato)
         (cons (cons candidato (+ votos (cdr (car tabla))))
               (cdr tabla)))
        (else (cons (car tabla)
                    (con-votos-sumados candidato votos (cdr tabla))))))

; escrutinio-desde: la tabla con las actas sumadas. Invariante: tabla
; tiene sumadas las actas ya recorridas.
; firma: (lista-de (par-de simbolo natural)) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (escrutinio-desde actas tabla)
  (if (null? actas)
      tabla
      (escrutinio-desde (cdr actas)
                        (con-votos-sumados (car (car actas))
                                           (cdr (car actas))
                                           tabla))))

; firma: (lista-de (par-de simbolo natural)) -> (tabla-de simbolo natural)
(define (escrutinio actas)
  (escrutinio-desde actas '()))
;;; pruebas
; por-nombre?: para comparar dos tablas sin que importe el orden.
(define (por-nombre? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

(probar "sumar a uno que está"
        (con-votos-sumados 'beto 10 '((ana . 5) (beto . 7)))
        '((ana . 5) (beto . 17)))
(probar "en su lugar"
        (con-votos-sumados 'ana 1 '((ana . 5) (beto . 7) (carla . 2)))
        '((ana . 6) (beto . 7) (carla . 2)))
(probar "uno nuevo va al final"
        (con-votos-sumados 'carla 4 '((ana . 5) (beto . 7)))
        '((ana . 5) (beto . 7) (carla . 4)))
(probar "en la tabla vacía" (con-votos-sumados 'ana 3 '()) '((ana . 3)))
(probar "cero votos" (con-votos-sumados 'beto 0 '((beto . 7))) '((beto . 7)))
(probar "el escrutinio de las actas"
        (sort (escrutinio actas) por-nombre?)
        '((ana . 545) (beto . 440) (carla . 565)))
(probar "un par por candidato" (length (escrutinio actas)) 3)
(probar "un candidato de una sola mesa"
        (sort (escrutinio '((eva . 3) (fede . 2) (eva . 4) (gina . 9))) por-nombre?)
        '((eva . 7) (fede . 2) (gina . 9)))
(probar "sin actas" (escrutinio '()) '())
