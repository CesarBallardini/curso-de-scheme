; fuentes: CA-12.24
;;; propuesto
; cuantas-entran: cuántas palabras del principio de la lista entran en una
; línea de ancho caracteres, si entre dos palabras va un espacio. Las palabras
; son cadenas; string-length da su largo.
; (cuantas-entran '("el" "sol" "sale" "tarde") 10) ; ⇒ 2
; "el sol sale" ocupa 2 + 1 + 3 + 1 + 4 = 11 caracteres: no entra en 10.
; "el sol" ocupa 6. Con ancho 11, entran 3.

; firma: (lista-de cadena) numero -> numero
(define (cuantas-entran palabras ancho)
  ...)
;;; solucion
; cuantas-siguen: cuántas palabras entran en lugar caracteres libres, si
; cada una necesita un espacio delante.
; firma: (lista-de cadena) numero -> numero
(define (cuantas-siguen palabras lugar)
  (cond ((null? palabras) 0)
        ((> (+ 1 (string-length (car palabras))) lugar) 0)
        (else (+ 1 (cuantas-siguen (cdr palabras)
                                   (- lugar 1 (string-length (car palabras))))))))

; firma: (lista-de cadena) numero -> numero
(define (cuantas-entran palabras ancho)
  (cond ((null? palabras) 0)
        ((> (string-length (car palabras)) ancho) 0)
        (else (+ 1 (cuantas-siguen (cdr palabras)
                                   (- ancho (string-length (car palabras))))))))
;;; alternativa un-espacio-de-mas
; firma: (lista-de cadena) numero -> numero
(define (cuantas-siguen palabras lugar)
  (cond ((null? palabras) 0)
        ((> (+ 1 (string-length (car palabras))) lugar) 0)
        (else (+ 1 (cuantas-siguen (cdr palabras)
                                   (- lugar 1 (string-length (car palabras))))))))

; firma: (lista-de cadena) numero -> numero
(define (cuantas-entran palabras ancho)
  (cuantas-siguen palabras (+ ancho 1)))
;;; pruebas
(define frase '("el" "sol" "sale" "tarde"))
(probar "tres no entran en 10" (cuantas-entran frase 10) 2)
(probar "tres entran justo en 11" (cuantas-entran frase 11) 3)
(probar "todas" (cuantas-entran frase 40) 4)
(probar "ni la primera" (cuantas-entran frase 1) 0)
(probar "la primera, justo" (cuantas-entran frase 2) 1)
(probar "sin palabras" (cuantas-entran '() 10) 0)
(probar "una palabra larga corta la línea"
        (cuantas-entran '("a" "otorrinolaringologo" "b") 10)
        1)
