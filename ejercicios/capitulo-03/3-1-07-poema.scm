; fuentes: HtDP2e-ej-171
; Un poema corto, escrito de dos maneras: como lista de líneas, cada una
; una cadena, y como lista de líneas, cada una una lista de palabras.
;;; contexto
(define poema-en-lineas
  '("baja lento el río"
    "la garza mira el agua"
    "cruza una canoa"
    "y la tarde se queda"))

(define poema-en-palabras
  '(("baja" "lento" "el" "río")
    ("la" "garza" "mira" "el" "agua")
    ("cruza" "una" "canoa")
    ("y" "la" "tarde" "se" "queda")))
;;; predecir
(length poema-en-lineas)                       ; ⇒ 4
; Cuatro elementos: cuatro cadenas.
(length poema-en-palabras)                     ; ⇒ 4
; También cuatro: cada línea es un elemento, aunque sea una lista.
(car poema-en-lineas)                          ; ⇒ "baja lento el río"
; La primera línea es una cadena: el REPL la escribe entre comillas.
(car poema-en-palabras)                        ; ⇒ ("baja" "lento" "el" "río")
; La primera línea es una lista de cuatro cadenas.
(length (car (cdr poema-en-palabras)))         ; ⇒ 5
; La segunda línea tiene cinco palabras.
;;; escribir
; ? La tercera línea del poema, en la primera representación, solo con
;   car y cdr.
(car (cdr (cdr poema-en-lineas)))
; Dos cdr quitan las dos primeras líneas; car toma la que queda adelante.
; ? La segunda palabra de la tercera línea, en la segunda representación,
;   solo con car y cdr.
(car (cdr (car (cdr (cdr poema-en-palabras)))))
; (car (cdr (cdr poema-en-palabras))) es la tercera línea, ("cruza" "una" "canoa"); su segundo elemento es "una".
; ? La primera palabra del poema, en la segunda representación.
(car (car poema-en-palabras))
; La primera palabra de la primera línea.
; ? La última línea, como lista de palabras, solo con car y cdr.
(car (cdr (cdr (cdr poema-en-palabras))))
; Tres cdr y un car: la cuarta línea.
