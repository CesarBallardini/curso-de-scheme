; fuentes: TYS-3.2-ej1, TYS-3.2-ej2, CA-ej-apply-builtin, CA-ej-symbol-append
; apply aplica un procedimiento a los elementos de una lista.
(apply + '(1 2 3))                  ; ⇒ 6
(define notas '(7 9 4 10))
(apply + notas)                     ; ⇒ 30
(apply max notas)                   ; ⇒ 10
(apply min notas)                   ; ⇒ 4
(/ (apply + notas) (length notas))  ; ⇒ 15/2
(apply + '())                       ; ⇒ 0
(apply * '(2 3 4))                  ; ⇒ 24
(apply (lambda (a b) (- a b)) '(10 3))   ; ⇒ 7

; Antes de la lista pueden ir argumentos sueltos.
(apply + 1 2 '(3 4 5))              ; ⇒ 15
(apply list 'a 'b '(c d))           ; ⇒ (a b c d)
(apply max 3 notas)                 ; ⇒ 10

; Cualquier procedimiento, con la cantidad de elementos que pide.
(apply cons '(1 2))                 ; ⇒ (1 . 2)
(apply string-append '("mate" " " "cocido"))   ; ⇒ "mate cocido"

; Con un procedimiento propio de aridad variable.
(define (promedio primero . resto)
  (/ (apply + primero resto) (+ 1 (length resto))))
(promedio 8)                        ; ⇒ 8
(promedio 7 9 4 10)                 ; ⇒ 15/2
(apply promedio notas)              ; ⇒ 15/2

; Pegar símbolos: de cadenas a un símbolo, con apply y string->symbol.
(define (simbolo-pegado . partes)
  (string->symbol (apply string-append partes)))
(simbolo-pegado "mate" "-" "cocido")        ; ⇒ mate-cocido
(simbolo-pegado "es-" (symbol->string 'mate) "?")   ; ⇒ es-mate?
(symbol? (simbolo-pegado "a" "b"))          ; ⇒ #t

; El último argumento de apply tiene que ser una lista.
(apply + 1 2)                       ; ⇒ error
