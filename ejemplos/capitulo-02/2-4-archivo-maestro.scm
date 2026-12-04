; fuentes: ML-1-ej9
; Un programa entero sin estado: actualizar el archivo maestro de un
; depósito. El maestro es una lista de asociación (código . unidades), y
; los movimientos del día, otra (código . cambio). El resultado es el
; maestro nuevo; el viejo no cambia.
(define maestro
  '((101 . 40) (102 . 15) (103 . 8) (104 . 0)))

(define movimientos-del-lunes
  '((102 . -5) (104 . 12) (101 . -3)))

; Un registro, con su movimiento aplicado si lo tiene.
(define (registro-actualizado registro movimientos)
  (let ((movimiento (assv (car registro) movimientos)))
    (if movimiento
        (cons (car registro) (+ (cdr registro) (cdr movimiento)))
        registro)))

(registro-actualizado '(102 . 15) movimientos-del-lunes) ; ⇒ (102 . 10)
(registro-actualizado '(103 . 8) movimientos-del-lunes)  ; ⇒ (103 . 8)

; El maestro entero: cada registro, actualizado.
(define (maestro-actualizado maestro movimientos)
  (map (lambda (registro) (registro-actualizado registro movimientos))
       maestro))

(maestro-actualizado maestro movimientos-del-lunes)
; ⇒ ((101 . 37) (102 . 10) (103 . 8) (104 . 12))

; El maestro viejo sigue igual: nada se modificó.
maestro                         ; ⇒ ((101 . 40) (102 . 15) (103 . 8) (104 . 0))

; Sin movimientos, el maestro nuevo es igual al viejo.
(maestro-actualizado maestro '())
; ⇒ ((101 . 40) (102 . 15) (103 . 8) (104 . 0))

; Dos días seguidos: el maestro que sale del lunes entra el martes.
(define movimientos-del-martes
  '((103 . -8) (101 . 20)))

(maestro-actualizado (maestro-actualizado maestro movimientos-del-lunes)
                     movimientos-del-martes)
; ⇒ ((101 . 57) (102 . 10) (103 . 0) (104 . 12))
