; fuentes: HtDP2e-ej-23, HtDP2e-ej-24, HtDP2e-ej-26
;;; propuesto
; La primera letra de una cadena no vacía.
; firma: cadena -> cadena
(define (primera-letra s)
  (substring s 0 1))

; no, o e implica, del ejemplo 2-5-por-enumeracion.
(define (no p)
  (cond ((eq? p #t) #f)
        ((eq? p #f) #t)))
(define (o p q)
  (let ((fila (list p q)))
    (cond ((equal? fila '(#t #t)) #t)
          ((equal? fila '(#t #f)) #t)
          ((equal? fila '(#f #t)) #t)
          ((equal? fila '(#f #f)) #f))))
(define (implica p q)
  (o (no p) q))

; La cadena s con un guion bajo insertado en la posición i.
; firma: cadena numero -> cadena
(define (insertada s i)
  (string-append (substring s 0 i) "_" (substring s i (string-length s))))

; Las trazas, como listas citadas, una línea por paso. En la de implica,
; las llamadas a no y a o se resuelven en un solo paso cada una.
(define traza-letra
  '((primera-letra "mate")
    ...))
(define traza-implica
  '((implica #t #f)
    ...))
(define traza-insertada
  '((insertada "helado" 3)
    ...))
;;; solucion
(define (primera-letra s)
  (substring s 0 1))
(define (no p)
  (cond ((eq? p #t) #f)
        ((eq? p #f) #t)))
(define (o p q)
  (let ((fila (list p q)))
    (cond ((equal? fila '(#t #t)) #t)
          ((equal? fila '(#t #f)) #t)
          ((equal? fila '(#f #t)) #t)
          ((equal? fila '(#f #f)) #f))))
(define (implica p q)
  (o (no p) q))
(define (insertada s i)
  (string-append (substring s 0 i) "_" (substring s i (string-length s))))

(define traza-letra
  '((primera-letra "mate")
    (substring "mate" 0 1)
    "m"))
(define traza-implica
  '((implica #t #f)
    (o (no #t) #f)
    (o #f #f)
    #f))
(define traza-insertada
  '((insertada "helado" 3)
    (string-append (substring "helado" 0 3) "_" (substring "helado" 3 (string-length "helado")))
    (string-append "hel" "_" (substring "helado" 3 (string-length "helado")))
    (string-append "hel" "_" (substring "helado" 3 6))
    (string-append "hel" "_" "ado")
    "hel_ado"))
;;; pruebas
(probar "la letra: el cuerpo, con \"mate\""
        (and (member '(substring "mate" 0 1) traza-letra) #t)
        #t)
(probar "la letra termina en \"m\"" (list-ref traza-letra (- (length traza-letra) 1)) "m")
(probar "implica pasa por (o (no #t) #f)" (and (member '(o (no #t) #f) traza-implica) #t) #t)
(probar "implica pasa por (o #f #f)" (and (member '(o #f #f) traza-implica) #t) #t)
(probar "implica termina en #f" (list-ref traza-implica (- (length traza-implica) 1)) #f)
(probar "insertada pasa por el cuerpo con \"helado\" y 3"
        (and (member '(string-append (substring "helado" 0 3) "_"
                                     (substring "helado" 3 (string-length "helado")))
                     traza-insertada)
             #t)
        #t)
(probar "insertada pasa por (string-append \"hel\" \"_\" \"ado\")"
        (and (member '(string-append "hel" "_" "ado") traza-insertada) #t)
        #t)
(probar "insertada termina en \"hel_ado\""
        (list-ref traza-insertada (- (length traza-insertada) 1))
        "hel_ado")
;;; contexto
(define (insertada s i)
  (string-append (substring s 0 i) "_" (substring s i (string-length s))))
;;; predecir
; Antes de escribir la traza de insertada, predecir su valor.
(insertada "helado" 3)                         ; ⇒ "hel_ado"
; Las tres primeras letras, el guion y el resto.
(insertada "helado" 0)                         ; ⇒ "_helado"
; Con 0, la primera parte es la cadena vacía.
(insertada "helado" 6)                         ; ⇒ "helado_"
; Con el largo, la segunda parte es la vacía: (substring "helado" 6 6) es "".
