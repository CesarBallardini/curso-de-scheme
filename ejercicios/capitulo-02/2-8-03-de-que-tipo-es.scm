; fuentes: ML-2.11, ML-2.12
; Decidir si cada valor es del tipo indicado; después, si cada expresión
; está bien tipada, y predecir su valor.
;;; clasificar
; ¿El valor es del tipo indicado?
; opciones: sí, no
"-12 es un numero"                             ; ⇒ sí
; Un entero negativo es un número.
"3/4 es un numero"                             ; ⇒ sí
; Una fracción exacta también.
"\"12\" es un numero"                          ; ⇒ no
; Entre comillas es una cadena: tiene dos caracteres, el 1 y el 2, y no se puede sumar.
"(1 2 3) es una (lista-de numero)"             ; ⇒ sí
; Cada elemento es un número, y la lista termina en la vacía.
"(1 \"dos\" 3) es una (lista-de numero)"       ; ⇒ no
; El segundo elemento es una cadena: alcanza con uno que no sea número para que no lo sea.
"() es una (lista-de cadena)"                  ; ⇒ sí
; La lista vacía no tiene elementos que puedan ser de otro tipo: es una lista de cadenas, de números o de lo que sea.
"(\"sol\" luna) es una (lista-de cadena)"      ; ⇒ no
; luna, sin comillas, es un símbolo, no una cadena.
;;; clasificar
; ¿Cada argumento es del tipo que pide la firma de su procedimiento?
; opciones: bien tipada, mal tipada
(+ (string-length "mate") 1)                   ; ⇒ bien tipada
; string-length va de cadena a número, y + recibe ese número.
(string-length 'mate)                          ; ⇒ mal tipada
; 'mate es un símbolo, y string-length pide una cadena.
(char-upcase (string-ref "ceibo" 0))           ; ⇒ bien tipada
; string-ref devuelve un carácter, el que char-upcase recibe.
(string-append "puesto " 7)                    ; ⇒ mal tipada
; string-append pide cadenas; el 7 es un número. Haría falta (number->string 7).
(< (string-length "a") (string-length "ab"))   ; ⇒ bien tipada
; Dos números comparados: un booleano.
(symbol->string "mate")                        ; ⇒ mal tipada
; "mate" ya es una cadena, y symbol->string pide un símbolo.
(car (string-length "abc"))                    ; ⇒ mal tipada
; string-length devuelve un número, y car pide un par.
;;; predecir
; El valor de cada una: error si está mal tipada.
(+ (string-length "mate") 1)                   ; ⇒ 5
(string-length 'mate)                          ; ⇒ error
(char-upcase (string-ref "ceibo" 0))           ; ⇒ #\C
(string-append "puesto " 7)                    ; ⇒ error
(< (string-length "a") (string-length "ab"))   ; ⇒ #t
(symbol->string "mate")                        ; ⇒ error
(car (string-length "abc"))                    ; ⇒ error
