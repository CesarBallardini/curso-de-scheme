; fuentes: NAV-9.14, PF-1..7
;;; propuesto
; Las palabras solo tienen letras, en minúsculas y sin tildes: las que no
; son vocales son consonantes.
; cantidad-de-vocales: cuántas vocales tiene la palabra p.
; vocales-de-la-lista: cuántas vocales hay en todas las palabras de l.
; predominan-las-consonantes?: si la palabra p tiene más consonantes que
; vocales.
; sigla: la cadena de las iniciales de las palabras de l, en mayúsculas.
; pertenece?, de la sección 3.2, ya está escrita.
; (cantidad-de-vocales "paradigma") ; ⇒ 4
; (vocales-de-la-lista '("sol" "y" "luna")) ; ⇒ 3
; (predominan-las-consonantes? "tren") ; ⇒ #t
; (sigla '("tren" "de" "las" "sierras")) ; ⇒ "TDLS"

(define vocales '(#\a #\e #\i #\o #\u))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? x (car l)) #t)
        (else (pertenece? x (cdr l)))))

; firma: cadena -> numero
(define (cantidad-de-vocales p)
  ...)

; firma: (lista-de cadena) -> numero
(define (vocales-de-la-lista l)
  ...)

; firma: cadena -> booleano
(define (predominan-las-consonantes? p)
  ...)

; firma: (lista-de cadena) -> cadena
(define (sigla l)
  ...)
;;; solucion
(define vocales '(#\a #\e #\i #\o #\u))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? x (car l)) #t)
        (else (pertenece? x (cdr l)))))

; vocales-en: cuántas vocales hay en una lista de caracteres.
; firma: (lista-de caracter) -> numero
(define (vocales-en cs)
  (cond ((null? cs) 0)
        ((pertenece? (car cs) vocales) (+ 1 (vocales-en (cdr cs))))
        (else (vocales-en (cdr cs)))))

; firma: cadena -> numero
(define (cantidad-de-vocales p)
  (vocales-en (string->list p)))

; firma: (lista-de cadena) -> numero
(define (vocales-de-la-lista l)
  (if (null? l)
      0
      (+ (cantidad-de-vocales (car l)) (vocales-de-la-lista (cdr l)))))

; firma: cadena -> booleano
(define (predominan-las-consonantes? p)
  (let ((de-vocales (cantidad-de-vocales p)))
    (> (- (string-length p) de-vocales) de-vocales)))

; firma: (lista-de cadena) -> cadena
(define (sigla l)
  (if (null? l)
      ""
      (string-append (string (char-upcase (string-ref (car l) 0)))
                     (sigla (cdr l)))))
;;; pruebas
(probar "vocales de una palabra" (cantidad-de-vocales "paradigma") 4)
(probar "sin vocales" (cantidad-de-vocales "brr") 0)
(probar "la cadena vacía" (cantidad-de-vocales "") 0)
(probar "vocales de una lista" (vocales-de-la-lista '("sol" "y" "luna")) 3)
(probar "vocales de la vacía" (vocales-de-la-lista '()) 0)
(probar "predominan: sí" (predominan-las-consonantes? "tren") #t)
(probar "predominan: no" (predominan-las-consonantes? "aire") #f)
(probar "predominan: empate" (predominan-las-consonantes? "mate") #f)
(probar "sigla" (sigla '("tren" "de" "las" "sierras")) "TDLS")
(probar "sigla de una palabra" (sigla '("yerba")) "Y")
(probar "sigla de la vacía" (sigla '()) "")
