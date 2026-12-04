; fuentes: HtDP2e-ej-172
;;; propuesto
; Un poema es una lista de líneas, y cada línea es una lista de palabras,
; como poema-en-palabras del ejercicio 3-1-07.
; linea: las palabras de una línea en una sola cadena, separadas por un
; espacio, sin espacio al principio ni al final.
; texto: las líneas del poema en una sola cadena, separadas por un salto
; de línea; después de la última no va ninguno.
; R5RS no tiene una manera de escribir el salto de línea dentro de una
; cadena: salto, la cadena que lo tiene, se arma con el carácter #\newline.
; (linea '("cruza" "una" "canoa")) ; ⇒ "cruza una canoa"

(define salto (string #\newline))

(define poema
  '(("baja" "lento" "el" "río")
    ("la" "garza" "mira" "el" "agua")
    ("cruza" "una" "canoa")))

; firma: (lista-de cadena) -> cadena
(define (linea palabras)
  ...)

; firma: (lista-de (lista-de cadena)) -> cadena
(define (texto lineas)
  ...)
;;; solucion
(define salto (string #\newline))

(define poema
  '(("baja" "lento" "el" "río")
    ("la" "garza" "mira" "el" "agua")
    ("cruza" "una" "canoa")))

; firma: (lista-de cadena) -> cadena
(define (linea palabras)
  (cond ((null? palabras) "")
        ((null? (cdr palabras)) (car palabras))
        (else (string-append (car palabras) " " (linea (cdr palabras))))))

; firma: (lista-de (lista-de cadena)) -> cadena
(define (texto lineas)
  (cond ((null? lineas) "")
        ((null? (cdr lineas)) (linea (car lineas)))
        (else (string-append (linea (car lineas)) salto (texto (cdr lineas))))))
;;; pruebas
(probar "una línea" (linea '("cruza" "una" "canoa")) "cruza una canoa")
(probar "una palabra, sin espacios" (linea '("agua")) "agua")
(probar "una línea vacía" (linea '()) "")
(probar "el poema"
        (texto poema)
        (string-append "baja lento el río" salto
                       "la garza mira el agua" salto
                       "cruza una canoa"))
(probar "una sola línea, sin salto" (texto '(("y" "la" "tarde"))) "y la tarde")
(probar "con una línea vacía en el medio"
        (texto '(("a") () ("b")))
        (string-append "a" salto "" salto "b"))
(probar "sin líneas" (texto '()) "")
(probar "el largo del poema" (string-length (texto poema)) 55)
