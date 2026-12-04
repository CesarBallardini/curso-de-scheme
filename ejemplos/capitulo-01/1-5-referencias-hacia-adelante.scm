; fuentes: TSPL-2.6-ej5, CA-ej-volumen-cilindro
; El cuerpo de un lambda no se evalúa al definir: puede nombrar un
; procedimiento que todavía no existe.
(define (doble-del-siguiente n) (* 2 (siguiente n)))
doble-del-siguiente                 ; ⇒ #<procedure>

; Basta con que exista cuando se aplica.
(define (siguiente n) (+ n 1))
(doble-del-siguiente 4)             ; ⇒ 10
(doble-del-siguiente 0)             ; ⇒ 2

; El orden de las definiciones no importa, si las dos están antes de aplicar.
(define (volumen-cilindro radio altura)
  (* 314/100 (cuadrado radio) altura))
(define (cuadrado x) (* x x))
(volumen-cilindro 10 5)             ; ⇒ 1570

; Definir no da error; aplicar antes de tiempo, sí.
(define (mitad-del-anterior n) (/ (anterior n) 2))
(procedure? mitad-del-anterior)     ; ⇒ #t
(mitad-del-anterior 9)              ; ⇒ error

; Esta definición llega tarde: la ejecución se detuvo en el error.
(define (anterior n) (- n 1))
