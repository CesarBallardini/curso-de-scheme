; fuentes: UA06-C4-E5
;;; propuesto
; let->lambda recibe, como dato, un let con ligaduras y un cuerpo, y
; devuelve, como dato, la aplicación de lambda equivalente. Usar map.
; (let->lambda '(let ((x 1) (y 2)) (+ x y)))
;   ; ⇒ ((lambda (x y) (+ x y)) 1 2)
(define (let->lambda expresion)
  ...)
;;; solucion
(define (let->lambda expresion)
  (let ((ligaduras (cadr expresion))
        (cuerpo (caddr expresion)))
    (cons (list 'lambda (map car ligaduras) cuerpo)
          (map cadr ligaduras))))
;;; pruebas
(probar "dos variables" (let->lambda '(let ((x 1) (y 2)) (+ x y))) '((lambda (x y) (+ x y)) 1 2))
(probar "una variable" (let->lambda '(let ((n (* 2 3))) (* n n))) '((lambda (n) (* n n)) (* 2 3)))
(probar "sin variables" (let->lambda '(let () 7)) '((lambda () 7)))
(probar "el resultado es una lista de dos elementos para una variable" (length (let->lambda '(let ((a 1)) a))) 2)
