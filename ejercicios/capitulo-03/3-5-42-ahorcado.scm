; fuentes: HtDP2e-ej-396
;;; propuesto
; En el ahorcado, la palabra secreta y la descubierta son listas de
; letras (símbolos) del mismo largo; en la descubierta, el símbolo _
; marca una letra todavía oculta.
; descubierta: la palabra descubierta después de arriesgar una letra:
; cada lugar donde la secreta tiene esa letra la muestra, y los demás
; quedan como estaban.
; (descubierta '(c a s a) '(_ _ _ _) 'a) ; ⇒ (_ a _ a)

; firma: (lista-de simbolo) (lista-de simbolo) simbolo -> (lista-de simbolo)
(define (descubierta secreta parcial letra)
  ...)
;;; solucion
; firma: (lista-de simbolo) (lista-de simbolo) simbolo -> (lista-de simbolo)
(define (descubierta secreta parcial letra)
  (cond ((null? secreta) '())
        ((eq? (car secreta) letra)
         (cons letra (descubierta (cdr secreta) (cdr parcial) letra)))
        (else (cons (car parcial)
                    (descubierta (cdr secreta) (cdr parcial) letra)))))
;;; pruebas
(probar "una letra dos veces" (descubierta '(c a s a) '(_ _ _ _) 'a) '(_ a _ a))
(probar "conserva lo descubierto" (descubierta '(c a s a) '(_ a _ a) 's) '(_ a s a))
(probar "una letra que no está" (descubierta '(c a s a) '(_ a _ a) 'z) '(_ a _ a))
(probar "ya descubierta" (descubierta '(s i) '(s _) 's) '(s _))
(probar "toda la palabra" (descubierta '(o j o) '(_ j _) 'o) '(o j o))
(probar "la vacía" (descubierta '() '() 'a) '())
