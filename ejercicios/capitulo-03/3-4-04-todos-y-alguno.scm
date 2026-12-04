; fuentes: ML-3.37, ML-3.38, HtDP2e-ej-139, HtDP2e-ej-140, HtDP2e-ej-147, COMP210-S03-HW3-1, CS2500-S23-HW6-2
;;; propuesto
; todos-verdaderos?: si todos los booleanos de l son #t.
; alguno-verdadero?: si alguno de los booleanos de l es #t.
; todos-positivos?: si todos los números de l son mayores que 0.
; algun-negativo?: si alguno de los números de l es menor que 0.
; cantidad-de-multiplos-de-3: cuántos números de l son múltiplos de 3.
; todas-de-largo-mayor?: si todas las cadenas de l tienen más de n
; caracteres.
; (todos-verdaderos? '(#t #f #t)) ; ⇒ #f
; (alguno-verdadero? '(#f #f #t)) ; ⇒ #t
; (todas-de-largo-mayor? 3 '("mate" "cafe")) ; ⇒ #t

; firma: (lista-de booleano) -> booleano
(define (todos-verdaderos? l)
  ...)

; firma: (lista-de booleano) -> booleano
(define (alguno-verdadero? l)
  ...)

; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  ...)

; firma: (lista-de numero) -> booleano
(define (algun-negativo? l)
  ...)

; firma: (lista-de numero) -> numero
(define (cantidad-de-multiplos-de-3 l)
  ...)

; firma: numero (lista-de cadena) -> booleano
(define (todas-de-largo-mayor? n l)
  ...)
;;; solucion
; firma: (lista-de booleano) -> booleano
(define (todos-verdaderos? l)
  (if (null? l)
      #t
      (and (car l) (todos-verdaderos? (cdr l)))))

; firma: (lista-de booleano) -> booleano
(define (alguno-verdadero? l)
  (if (null? l)
      #f
      (or (car l) (alguno-verdadero? (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  (if (null? l)
      #t
      (and (> (car l) 0) (todos-positivos? (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (algun-negativo? l)
  (if (null? l)
      #f
      (or (< (car l) 0) (algun-negativo? (cdr l)))))

; firma: (lista-de numero) -> numero
(define (cantidad-de-multiplos-de-3 l)
  (cond ((null? l) 0)
        ((= (remainder (car l) 3) 0)
         (+ 1 (cantidad-de-multiplos-de-3 (cdr l))))
        (else (cantidad-de-multiplos-de-3 (cdr l)))))

; firma: numero (lista-de cadena) -> booleano
(define (todas-de-largo-mayor? n l)
  (if (null? l)
      #t
      (and (> (string-length (car l)) n)
           (todas-de-largo-mayor? n (cdr l)))))
;;; pruebas
(probar "todos verdaderos: uno falso" (todos-verdaderos? '(#t #f #t)) #f)
(probar "todos verdaderos: sí" (todos-verdaderos? '(#t #t)) #t)
(probar "todos verdaderos: la vacía" (todos-verdaderos? '()) #t)
(probar "alguno verdadero: el último" (alguno-verdadero? '(#f #f #t)) #t)
(probar "alguno verdadero: ninguno" (alguno-verdadero? '(#f #f)) #f)
(probar "alguno verdadero: la vacía" (alguno-verdadero? '()) #f)
(probar "todos positivos: el cero no lo es" (todos-positivos? '(3 0 5)) #f)
(probar "todos positivos: sí" (todos-positivos? '(3 1/2 5)) #t)
(probar "todos positivos: la vacía" (todos-positivos? '()) #t)
(probar "algún negativo: sí" (algun-negativo? '(3 -1 5)) #t)
(probar "algún negativo: el cero no lo es" (algun-negativo? '(0 2)) #f)
(probar "algún negativo: la vacía" (algun-negativo? '()) #f)
(probar "múltiplos de 3" (cantidad-de-multiplos-de-3 '(3 4 9 10 0 -6)) 4)
(probar "múltiplos de 3: ninguno" (cantidad-de-multiplos-de-3 '(1 2 4)) 0)
(probar "múltiplos de 3: la vacía" (cantidad-de-multiplos-de-3 '()) 0)
(probar "largo mayor: sí" (todas-de-largo-mayor? 3 '("mate" "cafe")) #t)
(probar "largo mayor: igual no alcanza" (todas-de-largo-mayor? 3 '("mate" "te")) #f)
(probar "largo mayor: la vacía" (todas-de-largo-mayor? 10 '()) #t)
;;; clasificar
; ¿Qué devuelve cada función con la lista vacía?
; opciones: #t, #f, 0, 1
"(todos-verdaderos? '())"                      ; ⇒ #t
; El neutro de and: (and #t x) es x. No hay ningún elemento que sea falso.
"(alguno-verdadero? '())"                      ; ⇒ #f
; El neutro de or: (or #f x) es x. No hay ningún elemento que sea verdadero.
"(todos-positivos? '())"                       ; ⇒ #t
; Como todos-verdaderos?: una pregunta «todos» sobre la vacía no encuentra un contraejemplo.
"(algun-negativo? '())"                        ; ⇒ #f
; Como alguno-verdadero?: una pregunta «alguno» sobre la vacía no encuentra un testigo.
"(cantidad-de-multiplos-de-3 '())"             ; ⇒ 0
; Una cuenta empieza en 0, el neutro de la suma.
