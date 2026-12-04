; fuentes: FRSF-guia2-ej29, MIC-6.2.iv-vii
;;; propuesto
; patron-sustituido: la lista l con cada aparición del patrón, una sublista
; contigua, reemplazada por la lista nueva. Se recorre de izquierda a
; derecha, y lo que se acaba de poner no se vuelve a revisar.
; Precondición: el patrón no es vacío.
; prefijo? (si p es el principio de l; vuelve en la sección 3.6) y
; concatenada ya están escritas.
; (patron-sustituido '(a b) '(x) '(a b c a b)) ; ⇒ (x c x)

; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  (cond ((null? p) #t)
        ((null? l) #f)
        ((equal? (car p) (car l)) (prefijo? (cdr p) (cdr l)))
        (else #f)))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (patron-sustituido patron nueva l)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  (cond ((null? p) #t)
        ((null? l) #f)
        ((equal? (car p) (car l)) (prefijo? (cdr p) (cdr l)))
        (else #f)))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (patron-sustituido patron nueva l)
  (cond ((null? l) '())
        ((prefijo? patron l)
         (concatenada nueva
                      (patron-sustituido patron nueva (list-tail l (length patron)))))
        (else (cons (car l) (patron-sustituido patron nueva (cdr l))))))
;;; pruebas
(probar "dos apariciones" (patron-sustituido '(a b) '(x) '(a b c a b)) '(x c x))
(probar "ninguna" (patron-sustituido '(a b) '(x) '(a c b)) '(a c b))
(probar "por algo más largo" (patron-sustituido '(b) '(1 2 3) '(a b c)) '(a 1 2 3 c))
(probar "por la vacía: se borra" (patron-sustituido '(no) '() '(si no si no)) '(si si))
(probar "sin solapar, de izquierda a derecha"
        (patron-sustituido '(a a) '(b) '(a a a))
        '(b a))
(probar "lo nuevo no se revisa" (patron-sustituido '(a) '(a a) '(a b a)) '(a a b a a))
(probar "un patrón más largo que la lista" (patron-sustituido '(a b c) '(x) '(a b)) '(a b))
(probar "la vacía" (patron-sustituido '(a) '(x) '()) '())
