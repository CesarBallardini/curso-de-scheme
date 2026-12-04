; fuentes: HtDP2e-ej-175
;;; propuesto
; Un texto es una lista de líneas, cada una una cadena. Como en un archivo,
; cada línea termina con un salto de línea, que cuenta como un carácter.
; Una palabra es una racha de caracteres que no son espacios.
; conteo-wc: la lista (caracteres palabras lineas) del texto, como la que
; escribe el programa wc.
; palabras-de: cuántas palabras hay en una lista de caracteres.
; (palabras-de (string->list "  la garza  mira")) ; ⇒ 3
; (conteo-wc '("baja lento el río" "cruza una canoa")) ; ⇒ (34 7 2)

; firma: (lista-de caracter) -> numero
(define (palabras-de cs)
  ...)

; firma: (lista-de cadena) -> (lista-de numero)
(define (conteo-wc lineas)
  ...)
;;; solucion
; sin-la-palabra: lo que queda de cs después de la palabra con que empieza.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-la-palabra cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\space) cs)
        (else (sin-la-palabra (cdr cs)))))

; Un espacio se saltea. Cualquier otro carácter empieza una palabra: cuenta
; uno, y la cuenta sigue después de esa palabra.
; firma: (lista-de caracter) -> numero
(define (palabras-de cs)
  (cond ((null? cs) 0)
        ((char=? (car cs) #\space) (palabras-de (cdr cs)))
        (else (+ 1 (palabras-de (sin-la-palabra (cdr cs)))))))

; firma: (lista-de cadena) -> numero
(define (caracteres lineas)
  (if (null? lineas)
      0
      (+ (string-length (car lineas)) 1 (caracteres (cdr lineas)))))

; firma: (lista-de cadena) -> numero
(define (palabras lineas)
  (if (null? lineas)
      0
      (+ (palabras-de (string->list (car lineas))) (palabras (cdr lineas)))))

; firma: (lista-de cadena) -> (lista-de numero)
(define (conteo-wc lineas)
  (list (caracteres lineas) (palabras lineas) (length lineas)))
;;; pruebas
(probar "palabras de una línea" (palabras-de (string->list "la garza mira el agua")) 5)
(probar "espacios de más" (palabras-de (string->list "  la garza  mira ")) 3)
(probar "solo espacios" (palabras-de (string->list "   ")) 0)
(probar "sin caracteres" (palabras-de '()) 0)
(probar "dos líneas" (conteo-wc '("baja lento el río" "cruza una canoa")) '(34 7 2))
(probar "una línea vacía cuenta su salto" (conteo-wc '("")) '(1 0 1))
(probar "un texto vacío" (conteo-wc '()) '(0 0 0))
(probar "el poema de 3-1-07"
        (conteo-wc '("baja lento el río" "la garza mira el agua"
                     "cruza una canoa" "y la tarde se queda"))
        '(76 17 4))
