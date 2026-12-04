; fuentes: HtDP2e-ej-510
;;; propuesto
; lineas: las palabras (cadenas) de una lista repartidas en líneas de ancho
; máximo w, como el programa fmt: cada línea junta todas las palabras que
; entran, separadas por un espacio. Una palabra más larga que w va sola en
; su línea. Devuelve la lista de las líneas, como cadenas.
; lineas-sobre lleva dos acumuladores: actual, la línea que se está
; armando ("" si todavía no tiene palabras), y hechas, las líneas ya
; cerradas, al revés.
; Invariante: el resultado es hechas (dada vuelta), seguida de las líneas
; que salen de actual y las palabras que faltan
; invertida (★ 3-7-01) ya está escrita.
; (lineas '("el" "rio" "baja" "lento") 8) ; ⇒ ("el rio" "baja" "lento")

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: (lista-de cadena) cadena (lista-de cadena) natural -> (lista-de cadena)
(define (lineas-sobre palabras actual hechas w)
  ...)

; firma: (lista-de cadena) natural -> (lista-de cadena)
(define (lineas palabras w)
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

; Invariante: el resultado es hechas (dada vuelta), seguida de las líneas
; que salen de actual y las palabras que faltan
; firma: (lista-de cadena) cadena (lista-de cadena) natural -> (lista-de cadena)
(define (lineas-sobre palabras actual hechas w)
  (cond ((null? palabras)
         (if (string=? actual "")
             (invertida hechas)
             (invertida (cons actual hechas))))
        ((string=? actual "")
         (lineas-sobre (cdr palabras) (car palabras) hechas w))
        ((<= (+ (string-length actual) 1 (string-length (car palabras))) w)
         (lineas-sobre (cdr palabras)
                       (string-append actual " " (car palabras))
                       hechas
                       w))
        (else (lineas-sobre (cdr palabras) (car palabras) (cons actual hechas) w))))

; firma: (lista-de cadena) natural -> (lista-de cadena)
(define (lineas palabras w)
  (lineas-sobre palabras "" '() w))
;;; pruebas
(define poema '("la" "noche" "cae" "sobre" "el" "puerto" "dormido"))
(probar "tres líneas" (lineas '("el" "rio" "baja" "lento") 8) '("el rio" "baja" "lento"))
(probar "un ancho de 12" (lineas poema 12) '("la noche cae" "sobre el" "puerto" "dormido"))
(probar "un ancho grande" (lineas poema 80) '("la noche cae sobre el puerto dormido"))
(probar "justo el ancho" (lineas '("ab" "cd") 5) '("ab cd"))
(probar "una palabra larga va sola" (lineas '("a" "electroencefalograma" "b") 6)
        '("a" "electroencefalograma" "b"))
(probar "sin palabras" (lineas '() 10) '())
