; fuentes: HtDP2e-ej-173, HtDP2e-ej-174
;;; propuesto
; Un texto es una lista de líneas, y cada línea es una lista de palabras
; (símbolos en minúsculas), como en el ejercicio 3-1-07.
; sin-articulos: el texto sin los artículos el, la, los, las, un, una,
; unos y unas; las líneas se conservan, aunque queden vacías.
; palabra-codificada: una palabra como cadena con el código de cada letra
; (char->integer) escrito con tres cifras.
; texto-codificado: el texto con cada palabra codificada.
; (sin-articulos '((el sol y la luna) (un gato))) ; ⇒ ((sol y luna) (gato))
; (palabra-codificada 'sol) ; ⇒ "115111108"

; firma: (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (sin-articulos texto)
  ...)

; firma: simbolo -> cadena
(define (palabra-codificada palabra)
  ...)

; firma: (lista-de (lista-de simbolo)) -> (lista-de (lista-de cadena))
(define (texto-codificado texto)
  ...)
;;; solucion
(define articulos '(el la los las un una unos unas))

; firma: simbolo -> booleano
(define (articulo? p)
  (and (memq p articulos) #t))

; línea sin artículos: filtrar.
; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (linea-sin-articulos linea)
  (cond ((null? linea) '())
        ((articulo? (car linea)) (linea-sin-articulos (cdr linea)))
        (else (cons (car linea) (linea-sin-articulos (cdr linea))))))

; El texto: transformar cada línea.
; firma: (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (sin-articulos texto)
  (if (null? texto)
      '()
      (cons (linea-sin-articulos (car texto)) (sin-articulos (cdr texto)))))

; firma: numero -> cadena
(define (tres-cifras n)
  (cond ((< n 10) (string-append "00" (number->string n)))
        ((< n 100) (string-append "0" (number->string n)))
        (else (number->string n))))

; firma: (lista-de caracter) -> cadena
(define (caracteres-codificados cs)
  (if (null? cs)
      ""
      (string-append (tres-cifras (char->integer (car cs)))
                     (caracteres-codificados (cdr cs)))))

; firma: simbolo -> cadena
(define (palabra-codificada palabra)
  (caracteres-codificados (string->list (symbol->string palabra))))

; firma: (lista-de simbolo) -> (lista-de cadena)
(define (linea-codificada linea)
  (if (null? linea)
      '()
      (cons (palabra-codificada (car linea)) (linea-codificada (cdr linea)))))

; firma: (lista-de (lista-de simbolo)) -> (lista-de (lista-de cadena))
(define (texto-codificado texto)
  (if (null? texto)
      '()
      (cons (linea-codificada (car texto)) (texto-codificado (cdr texto)))))
;;; pruebas
(probar "sin artículos" (sin-articulos '((el sol y la luna) (un gato))) '((sol y luna) (gato)))
(probar "una línea que queda vacía" (sin-articulos '((los) (unas olas))) '(() (olas)))
(probar "sin texto" (sin-articulos '()) '())
(probar "una palabra" (palabra-codificada 'sol) "115111108")
(probar "una letra" (palabra-codificada 'a) "097")
(probar "un texto" (texto-codificado '((a b) (c))) '(("097" "098") ("099")))
(probar "una línea vacía" (texto-codificado '(())) '(()))
