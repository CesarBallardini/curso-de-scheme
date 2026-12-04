; fuentes: DP-4.1-10
;;; propuesto
; Al escribir una línea, la tecla de borrar quita el último carácter
; escrito. Aquí la línea llega como la lista de las teclas apretadas, y el
; carácter #\< representa la tecla de borrar; borrar en una línea vacía no
; hace nada.
; escritos-sobre: recorre las teclas con un acumulador de los caracteres
; que quedan escritos, el último primero, como una pila: escribir pone
; adelante, borrar saca el de adelante.
; Invariante: pila tiene, al revés, lo que queda escrito después de las
; teclas ya recorridas
; linea-corregida: la línea que queda, como cadena.
; invertida (★ 3-7-01) ya está escrita.
; (linea-corregida (string->list "holx<a")) ; ⇒ "hola"

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de caracter) (lista-de caracter) -> (lista-de caracter)
(define (escritos-sobre teclas pila)
  ...)

; firma: (lista-de caracter) -> cadena
(define (linea-corregida teclas)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; Invariante: pila tiene, al revés, lo que queda escrito después de las
; teclas ya recorridas
; firma: (lista-de caracter) (lista-de caracter) -> (lista-de caracter)
(define (escritos-sobre teclas pila)
  (cond ((null? teclas) pila)
        ((not (char=? (car teclas) #\<))
         (escritos-sobre (cdr teclas) (cons (car teclas) pila)))
        ((null? pila) (escritos-sobre (cdr teclas) pila))
        (else (escritos-sobre (cdr teclas) (cdr pila)))))

; firma: (lista-de caracter) -> cadena
(define (linea-corregida teclas)
  (list->string (invertida (escritos-sobre teclas '()))))
;;; pruebas
(define (corregida s)
  (linea-corregida (string->list s)))
(probar "una corrección" (corregida "holx<a") "hola")
(probar "sin borrar" (corregida "mate") "mate")
(probar "borrar todo" (corregida "te<<") "")
(probar "borrar de más" (corregida "<<a") "a")
(probar "dos seguidas" (corregida "caxx<<sa") "casa")
(probar "la vacía" (corregida "") "")
(probar "la pila queda al revés" (escritos-sobre (string->list "abc<") '()) '(#\b #\a))
