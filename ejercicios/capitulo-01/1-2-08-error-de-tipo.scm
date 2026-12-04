; fuentes: CS3-fa05-mt1-P1.5
;;; propuesto
; Completar cada hueco con un dato simple, para que la expresión del
; comentario haga lo indicado.

; 1. (+ 3 hueco-1 5)          da un error
(define hueco-1 ...)
; 2. (+ 3 hueco-2 5)          vale 8.5
(define hueco-2 ...)
; 3. (not hueco-3)            vale #t
(define hueco-3 ...)
; 4. (char-upcase hueco-4)    da un error
(define hueco-4 ...)
; 5. (* 2 hueco-5)            vale 1
(define hueco-5 ...)
;;; solucion
(define hueco-1 'cuatro)
(define hueco-2 0.5)
(define hueco-3 #f)
(define hueco-4 'a)
(define hueco-5 1/2)
;;; alternativa otros-valores
(define hueco-1 #\4)
(define hueco-2 1/2)
(define hueco-3 (< 2 1))
(define hueco-4 65)
(define hueco-5 0.5)
;;; pruebas
(probar "1: hueco-1 está definido" (eq? hueco-1 hueco-1) #t)
(probar-error "1: (+ 3 hueco-1 5) da un error" (+ 3 hueco-1 5))
(probar "2: (+ 3 hueco-2 5) vale 8.5" (= (+ 3 hueco-2 5) 8.5) #t)
(probar "3: (not hueco-3) vale #t" (not hueco-3) #t)
(probar "4: hueco-4 está definido" (eq? hueco-4 hueco-4) #t)
(probar-error "4: (char-upcase hueco-4) da un error" (char-upcase hueco-4))
(probar "5: (* 2 hueco-5) vale 1" (= (* 2 hueco-5) 1) #t)
