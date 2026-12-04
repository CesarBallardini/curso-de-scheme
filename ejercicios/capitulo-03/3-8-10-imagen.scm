; fuentes: ML-4.63
;;; propuesto
; restos-por-tres: la imagen de un conjunto de naturales por la función
; «el resto de dividir por 3»: el conjunto de los restos, cada uno una
; vez, en el orden de su primera aparición.
; ultimas-cifras: la imagen por «la última cifra».
; sin-repetidos (3-8-01) ya está escrita.
; (restos-por-tres '(4 7 9 12 5)) ; ⇒ (1 0 2)

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de natural) -> (conjunto-de natural)
(define (restos-por-tres s)
  ...)

; firma: (conjunto-de natural) -> (conjunto-de natural)
(define (ultimas-cifras s)
  ...)
;;; solucion
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; Primero se transforma cada elemento, con repeticiones (3.5); después
; se quitan los repetidos.
; firma: (lista-de natural) -> (lista-de natural)
(define (restos-de-cada-uno l)
  (if (null? l)
      '()
      (cons (remainder (car l) 3) (restos-de-cada-uno (cdr l)))))

; firma: (conjunto-de natural) -> (conjunto-de natural)
(define (restos-por-tres s)
  (sin-repetidos (restos-de-cada-uno s)))

; firma: (lista-de natural) -> (lista-de natural)
(define (ultima-cifra-de-cada-uno l)
  (if (null? l)
      '()
      (cons (remainder (car l) 10) (ultima-cifra-de-cada-uno (cdr l)))))

; firma: (conjunto-de natural) -> (conjunto-de natural)
(define (ultimas-cifras s)
  (sin-repetidos (ultima-cifra-de-cada-uno s)))
;;; alternativa en-una-pasada
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; En una sola pasada: el resto del primero se agrega a la imagen del
; resto solo si no está. Los repetidos se descartan desde el final, y
; cada resto queda en el lugar de su última aparición.
; firma: (conjunto-de natural) -> (conjunto-de natural)
(define (restos-por-tres s)
  (if (null? s)
      '()
      (let ((r (remainder (car s) 3))
            (del-resto (restos-por-tres (cdr s))))
        (if (pertenece? r del-resto)
            del-resto
            (cons r del-resto)))))

; firma: (conjunto-de natural) -> (conjunto-de natural)
(define (ultimas-cifras s)
  (if (null? s)
      '()
      (let ((c (remainder (car s) 10))
            (del-resto (ultimas-cifras (cdr s))))
        (if (pertenece? c del-resto)
            del-resto
            (cons c del-resto)))))
;;; pruebas
(probar "tres restos" (sort (restos-por-tres '(4 7 9 12 5)) <) '(0 1 2))
(probar "un solo resto" (restos-por-tres '(3 6 9 12)) '(0))
(probar "el vacío" (restos-por-tres '()) '())
(probar "dos restos" (sort (restos-por-tres '(1 2 4 5 7)) <) '(1 2))
(probar "cifras" (sort (ultimas-cifras '(13 23 7 40 17)) <) '(0 3 7))
(probar "una cifra" (ultimas-cifras '(5 15 25)) '(5))
(probar "el cardinal no crece" (length (ultimas-cifras '(11 21 31 12 22))) 2)
