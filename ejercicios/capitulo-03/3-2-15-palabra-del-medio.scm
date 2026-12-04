; fuentes: CS3-sp94-f-P3
;;; propuesto
; palabra-del-medio: la palabra del medio de una oración, que es una lista no
; vacía de símbolos. Si la oración tiene una cantidad par de palabras, hay
; dos del medio: la primera de ellas. largo y n-esimo ya están escritas.
; (palabra-del-medio '(el mate esta caliente ya)) ; ⇒ esta
; (palabra-del-medio '(hoy llueve mucho aca)) ; ⇒ llueve

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  (if (= n 0)
      (car l)
      (n-esimo (cdr l) (- n 1))))

; firma: (lista-de simbolo) -> simbolo
(define (palabra-del-medio oracion)
  ...)
;;; solucion
; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) numero -> a
(define (n-esimo l n)
  (if (= n 0)
      (car l)
      (n-esimo (cdr l) (- n 1))))

; firma: (lista-de simbolo) -> simbolo
(define (palabra-del-medio oracion)
  (n-esimo oracion (quotient (- (largo oracion) 1) 2)))
;;; pruebas
(probar "cinco palabras" (palabra-del-medio '(el mate esta caliente ya)) 'esta)
(probar "cuatro palabras: la primera de las dos" (palabra-del-medio '(hoy llueve mucho aca)) 'llueve)
(probar "una palabra" (palabra-del-medio '(hola)) 'hola)
(probar "dos palabras" (palabra-del-medio '(buen dia)) 'buen)
(probar "tres palabras" (palabra-del-medio '(a b c)) 'b)
(probar "seis palabras" (palabra-del-medio '(uno dos tres cuatro cinco seis)) 'tres)
