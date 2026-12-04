; fuentes: MIC-6.1
;;; propuesto
; tipo: el tipo de un valor, como símbolo: numero, simbolo, cadena,
; booleano, caracter, lista (la vacía o un par) u otro.
; antepuesto-si-mismo-tipo: la lista l con x adelante, si x es del mismo
; tipo que el primer elemento de l (o si l es vacía); si no, el símbolo
; tipo-distinto. Los elementos de l son todos de un mismo tipo.
; (tipo 3) ; ⇒ numero
; (antepuesto-si-mismo-tipo 3 '(4 5)) ; ⇒ (3 4 5)
; (antepuesto-si-mismo-tipo 'tres '(4 5)) ; ⇒ tipo-distinto

; firma: valor -> simbolo
(define (tipo x)
  ...)

; firma: a (lista-de a) -> (lista-de a), o el símbolo tipo-distinto
(define (antepuesto-si-mismo-tipo x l)
  ...)
;;; solucion
; firma: valor -> simbolo
(define (tipo x)
  (cond ((number? x) 'numero)
        ((symbol? x) 'simbolo)
        ((string? x) 'cadena)
        ((boolean? x) 'booleano)
        ((char? x) 'caracter)
        ((or (null? x) (pair? x)) 'lista)
        (else 'otro)))

; firma: a (lista-de a) -> (lista-de a), o el símbolo tipo-distinto
(define (antepuesto-si-mismo-tipo x l)
  (cond ((null? l) (cons x l))
        ((eq? (tipo x) (tipo (car l))) (cons x l))
        (else 'tipo-distinto)))
;;; alternativa con-or
; firma: valor -> simbolo
(define (tipo x)
  (cond ((number? x) 'numero)
        ((symbol? x) 'simbolo)
        ((string? x) 'cadena)
        ((boolean? x) 'booleano)
        ((char? x) 'caracter)
        ((or (null? x) (pair? x)) 'lista)
        (else 'otro)))

; firma: a (lista-de a) -> (lista-de a), o el símbolo tipo-distinto
(define (antepuesto-si-mismo-tipo x l)
  (if (or (null? l) (eq? (tipo x) (tipo (car l))))
      (cons x l)
      'tipo-distinto))
;;; pruebas
(probar "(tipo 3)" (tipo 3) 'numero)
(probar "tipos de varios valores"
        (map tipo (list 'a "a" #t #\a '() '(1 2) 2/3))
        '(simbolo cadena booleano caracter lista lista numero))
(probar "un procedimiento es otro" (tipo car) 'otro)
(probar "un número a números" (antepuesto-si-mismo-tipo 3 '(4 5)) '(3 4 5))
(probar "un símbolo a números" (antepuesto-si-mismo-tipo 'tres '(4 5)) 'tipo-distinto)
(probar "a la vacía, cualquier cosa" (antepuesto-si-mismo-tipo "uno" '()) '("uno"))
(probar "una cadena a cadenas" (antepuesto-si-mismo-tipo "a" '("b" "c")) '("a" "b" "c"))
(probar "un número a cadenas" (antepuesto-si-mismo-tipo 1 '("b")) 'tipo-distinto)
(probar "una lista a listas" (antepuesto-si-mismo-tipo '(1) '((2) ())) '((1) (2) ()))
(probar "un booleano a símbolos" (antepuesto-si-mismo-tipo #f '(no)) 'tipo-distinto)
