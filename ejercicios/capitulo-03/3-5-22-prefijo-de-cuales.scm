; fuentes: UA-P04-E1a
;;; propuesto
; prefijo-de-cada-una: para una cadena p y una lista de palabras, la lista
; de booleanos que dice, palabra por palabra, si p es su prefijo.
; (prefijo-de-cada-una "par" '("parque" "pera" "par")) ; ⇒ (#t #f #t)

; firma: cadena (lista-de cadena) -> (lista-de booleano)
(define (prefijo-de-cada-una p l)
  ...)
;;; solucion
; prefijo?: si p es un prefijo de s.
; firma: cadena cadena -> booleano
(define (prefijo? p s)
  (and (<= (string-length p) (string-length s))
       (string=? p (substring s 0 (string-length p)))))

; firma: cadena (lista-de cadena) -> (lista-de booleano)
(define (prefijo-de-cada-una p l)
  (if (null? l)
      '()
      (cons (prefijo? p (car l))
            (prefijo-de-cada-una p (cdr l)))))
;;; pruebas
(probar "par" (prefijo-de-cada-una "par" '("parque" "pera" "par")) '(#t #f #t))
(probar "más larga que la palabra" (prefijo-de-cada-una "parque" '("par")) '(#f))
(probar "el prefijo vacío" (prefijo-de-cada-una "" '("a" "")) '(#t #t))
(probar "ninguna palabra" (prefijo-de-cada-una "a" '()) '())
(probar "mayúsculas" (prefijo-de-cada-una "sol" '("Sol" "soles")) '(#f #t))
