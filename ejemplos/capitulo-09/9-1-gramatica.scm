; fuentes: BB-ej-2.13
; La gramática de la cátedra, con la notación de las gramáticas del
; ejercicio 4-6-08: { } es «cero o más veces» y [ ] es «optativo».
;   termino     = variable | abstraccion | aplicacion
;   abstraccion = λ variable . termino
;   aplicacion  = ( termino termino )
;   variable    = letra { letra | cifra }
; Cada categoría se vuelve una función: lee el principio de una lista y
; devuelve un par, lo que leyó y lo que sobra, o #f si no puede leer.

; Una letra, de la a a la z, y una cifra, del 0 al 9.
; firma: caracter -> booleano
(define (letra? c)
  (and (char<=? #\a c) (char<=? c #\z)))
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
(letra? #\x)                                   ; ⇒ #t
(cifra? #\x)                                   ; ⇒ #f
(letra? #\λ)                                   ; ⇒ #f
(char-alphabetic? #\λ)                         ; ⇒ #t

; { letra | cifra }: cero o más veces. Nunca falla; a lo sumo, no lee
; nada, y entonces lo leído es la lista vacía.
; firma: (lista-de caracter) -> (par-de (lista-de caracter) (lista-de caracter))
(define (letras-y-cifras cs)
  (if (and (pair? cs)
           (or (letra? (car cs)) (cifra? (car cs))))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (cons (car cs) (car siguiente))
              (cdr siguiente)))
      (cons '() cs)))
(letras-y-cifras (string->list "1y.x"))        ; ⇒ ((#\1 #\y) #\. #\x)
(letras-y-cifras (string->list ".x"))          ; ⇒ (() #\. #\x)

; variable = letra { letra | cifra }: una secuencia. Primero una letra,
; que tiene que estar; después, lo que lea letras-y-cifras.
; firma: (lista-de caracter) -> (o-falso (par-de simbolo (lista-de caracter)))
(define (nombre-y-resto cs)
  (if (and (pair? cs) (letra? (car cs)))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (string->symbol
               (list->string (cons (car cs) (car siguiente))))
              (cdr siguiente)))
      #f))
(nombre-y-resto (string->list "x1 y"))         ; ⇒ (x1 #\space #\y)
(nombre-y-resto (string->list "suma)"))        ; ⇒ (suma #\))
(nombre-y-resto (string->list "1x"))           ; ⇒ #f
(nombre-y-resto '())                           ; ⇒ #f

; Las tres primeras partes de una abstracción: λ, una variable y un
; punto. Cada parte lee lo que dejó la anterior, y si una falla, falla
; todo.
; firma: (lista-de caracter) -> (o-falso (par-de simbolo (lista-de caracter)))
(define (ligadura-y-resto cs)
  (if (and (pair? cs) (char=? (car cs) #\λ))
      (let ((leido (nombre-y-resto (cdr cs))))
        (if (and leido
                 (pair? (cdr leido))
                 (char=? (cadr leido) #\.))
            (cons (car leido) (cddr leido))
            #f))
      #f))

; La lectura de λx.(x y), parte por parte.
(define texto (string->list "λx.(x y)"))
(length texto)                                 ; ⇒ 8
(nombre-y-resto texto)                         ; ⇒ #f
(nombre-y-resto (cdr texto))                   ; ⇒ (x #\. #\( #\x #\space #\y #\))
(ligadura-y-resto texto)                       ; ⇒ (x #\( #\x #\space #\y #\))
(nombre-y-resto (cddddr texto))                ; ⇒ (x #\space #\y #\))
(ligadura-y-resto (string->list "λx(x y)"))    ; ⇒ #f
(ligadura-y-resto (string->list "λ.x"))        ; ⇒ #f
