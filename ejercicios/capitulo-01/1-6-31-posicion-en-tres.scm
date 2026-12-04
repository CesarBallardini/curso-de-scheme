; fuentes: C311-a0-6
;;; propuesto
; posicion recibe un símbolo y una lista de exactamente tres símbolos, y
; devuelve la posición de la primera aparición del símbolo en la lista,
; contando desde 0, o -1 si no está.
(define (posicion simbolo lista)
  ...)
;;; solucion
(define (posicion simbolo lista)
  (cond ((eq? simbolo (car lista)) 0)
        ((eq? simbolo (cadr lista)) 1)
        ((eq? simbolo (caddr lista)) 2)
        (else -1)))
;;; pruebas
(probar "el primero" (posicion 'a '(a b c)) 0)
(probar "el segundo" (posicion 'b '(a b c)) 1)
(probar "el tercero" (posicion 'c '(a b c)) 2)
(probar "no está" (posicion 'z '(a b c)) -1)
(probar "repetido: la primera aparición" (posicion 'b '(a b b)) 1)
