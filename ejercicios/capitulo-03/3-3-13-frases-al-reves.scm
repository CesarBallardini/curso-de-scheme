; fuentes: FRBA08-G3-1.11
; reverse da vuelta una lista. ¿Qué da vuelta, exactamente, cuando la lista
; tiene palabras, o una sola frase, o caracteres?
;;; predecir
(reverse '(hoy es lunes))                      ; ⇒ (lunes es hoy)
; Tres elementos, tres símbolos: se invierte su orden.
(reverse '("hoy" "es" "lunes"))                ; ⇒ ("lunes" "es" "hoy")
; Lo mismo con tres cadenas: cada palabra es un elemento.
(reverse '("hoy es lunes"))                    ; ⇒ ("hoy es lunes")
; Una lista de un solo elemento, la cadena entera: al revés es la misma lista. reverse no entra en la cadena.
(length '("hoy es lunes"))                     ; ⇒ 1
; La cadena es un único elemento, aunque tenga espacios.
(reverse '((hoy es) lunes))                    ; ⇒ (lunes (hoy es))
; Dos elementos: la lista (hoy es) y el símbolo lunes. Solo se invierte el primer nivel.
(reverse (string->list "hoy"))                 ; ⇒ (#\y #\o #\h)
; string->list convierte la cadena en la lista de sus caracteres, y esa lista sí se da vuelta.
(list->string (reverse (string->list "hoy")))  ; ⇒ "yoh"
; list->string vuelve a armar una cadena con los caracteres invertidos.
(reverse "hoy")                                ; ⇒ error
; reverse pide una lista, y una cadena no lo es.
