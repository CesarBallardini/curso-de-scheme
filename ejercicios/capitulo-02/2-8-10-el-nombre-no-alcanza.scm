; fuentes: CA-7.2
; enteros-de-a tiene un nombre claro: la lista de los enteros de desde a
; hasta. Predecir unas llamadas y decidir qué dice el nombre y qué no.
;;; contexto
(define (enteros-de-a desde hasta)
  (if (> desde hasta)
      '()
      (cons desde (enteros-de-a (+ desde 1) hasta))))
;;; predecir
(enteros-de-a 3 6)                             ; ⇒ (3 4 5 6)
; Los dos extremos entran.
(enteros-de-a 4 4)                             ; ⇒ (4)
(enteros-de-a 7 1)                             ; ⇒ ()
; desde es mayor que hasta desde la primera pregunta: la lista vacía, no la cuenta regresiva (7 6 5 4 3 2 1).
(enteros-de-a -2 1)                            ; ⇒ (-2 -1 0 1)
(enteros-de-a 2.5 5)                           ; ⇒ (2.5 3.5 4.5)
; Ninguno es entero: la función suma 1 a desde, y desde no era entero.
(enteros-de-a 1 3.5)                           ; ⇒ (1 2 3)
;;; clasificar
; ¿Es cierta cada afirmación sobre enteros-de-a?
; opciones: sí, no
"Si desde es mayor que hasta, el resultado es la lista vacía."   ; ⇒ sí
; La primera pregunta del if lo decide.
"Si desde y hasta son enteros y desde <= hasta, los dos extremos están en la lista."   ; ⇒ sí
"Si desde no es entero, la lista tiene solo enteros."   ; ⇒ no
; Tiene desde, desde + 1, …: ninguno es entero.
"Si hasta no es entero, la lista termina en el mayor entero que no lo supera, cuando desde es entero."   ; ⇒ sí
"El nombre alcanza para saber qué devuelve (enteros-de-a 7 1)."   ; ⇒ no
; Se puede leer como la vacía o como la cuenta regresiva: hace falta el propósito y una precondición.
