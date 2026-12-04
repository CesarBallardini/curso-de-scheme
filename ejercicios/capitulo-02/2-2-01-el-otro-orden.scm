; fuentes: ML-1.1
; Reducir (- (* p (+ q 2)) (* q r)) de derecha a izquierda, con p = 5,
; q = 3 y r = 4: en cada paso, lo que esté más a la derecha, un nombre
; reemplazado por su valor o una primitiva aplicada a números. Cada paso
; se escribe como una expresión entera.
;;; contexto
(define p 5)
(define q 3)
(define r 4)
;;; escribir
; ? Paso 1: un nombre, reemplazado por su valor.
(- (* p (+ q 2)) (* q 4))
; Lo de más a la derecha es r, el segundo operando de (* q r).
; ? Paso 2: otro nombre, reemplazado por su valor.
(- (* p (+ q 2)) (* 3 4))
; Ahora q, el primer operando de (* q r), que también es un nombre.
; ? Paso 3: una aplicación de *.
(- (* p (+ q 2)) 12)
; Los dos operandos de (* 3 4) son números: la subexpresión derecha ya tiene valor.
; ? Paso 4: un nombre, reemplazado por su valor.
(- (* p (+ 3 2)) 12)
; En (+ q 2), el 2 ya es un número, así que lo de más a la derecha que falta reducir es q.
; ? Paso 5: una aplicación de +.
(- (* p 5) 12)
; ? Paso 6: un nombre, reemplazado por su valor.
(- (* 5 5) 12)
; ? Paso 7: una aplicación de *.
(- 25 12)
; ? Paso 8: la última aplicación, la de -.
13
; El mismo valor que de izquierda a derecha.
