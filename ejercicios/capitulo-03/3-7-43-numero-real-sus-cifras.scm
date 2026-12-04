; fuentes: DP-3.2-10
;;; propuesto
; Sin number->string: un número racional exacto escrito con d decimales,
; cortando los que sobran (sin redondear), como "3.14".
; cifras-sobre: las cifras decimales del natural n, delante de hechas. Se
; sacan de la menos significativa a la más, con remainder y quotient, y
; por eso, con un acumulador, quedan en orden.
; Invariante: (cifras-sobre n hechas) = las cifras de n seguidas de hechas
; decimales: las primeras d cifras decimales de un racional f entre 0 y 1
; (sin llegar a 1): la primera es la parte entera de 10 · f.
; escritura-con-decimales: q escrito con d decimales; con d = 0, sin punto;
; con "-" adelante si es negativo.
; caracteres-de-cifras (ejercicio 3-6-43) ya está escrita.
; (cifras-sobre 2026 '()) ; ⇒ (2 0 2 6)
; (escritura-con-decimales 314159/100000 2) ; ⇒ "3.14"

; firma: (lista-de natural) -> (lista-de caracter)
(define (caracteres-de-cifras l)
  (if (null? l)
      '()
      (cons (integer->char (+ (char->integer #\0) (car l)))
            (caracteres-de-cifras (cdr l)))))

; firma: natural (lista-de natural) -> (lista-de natural)
(define (cifras-sobre n hechas)
  ...)

; firma: racional natural -> (lista-de natural)
(define (decimales f d)
  ...)

; firma: racional natural -> cadena
(define (escritura-con-decimales q d)
  ...)
;;; solucion
; firma: (lista-de natural) -> (lista-de caracter)
(define (caracteres-de-cifras l)
  (if (null? l)
      '()
      (cons (integer->char (+ (char->integer #\0) (car l)))
            (caracteres-de-cifras (cdr l)))))

; Invariante: (cifras-sobre n hechas) = las cifras de n seguidas de hechas
; firma: natural (lista-de natural) -> (lista-de natural)
(define (cifras-sobre n hechas)
  (if (< n 10)
      (cons n hechas)
      (cifras-sobre (quotient n 10) (cons (remainder n 10) hechas))))

; firma: racional natural -> (lista-de natural)
(define (decimales f d)
  (if (= d 0)
      '()
      (let ((corrida (* 10 f)))
        (cons (floor corrida) (decimales (- corrida (floor corrida)) (- d 1))))))

; firma: racional natural -> cadena
(define (escritura-con-decimales q d)
  (let* ((x (abs q))
         (entera (floor x))
         (signo (if (< q 0) "-" ""))
         (antes (list->string (caracteres-de-cifras (cifras-sobre entera '())))))
    (if (= d 0)
        (string-append signo antes)
        (string-append signo
                       antes
                       "."
                       (list->string (caracteres-de-cifras (decimales (- x entera) d)))))))
;;; pruebas
(probar "las cifras" (cifras-sobre 2026 '()) '(2 0 2 6))
(probar "el cero" (cifras-sobre 0 '()) '(0))
(probar "delante de hechas" (cifras-sobre 45 '(7)) '(4 5 7))
(probar "decimales de un tercio" (decimales 1/3 4) '(3 3 3 3))
(probar "decimales de un octavo" (decimales 1/8 5) '(1 2 5 0 0))
(probar "pi con dos" (escritura-con-decimales 314159/100000 2) "3.14")
(probar "sin redondear" (escritura-con-decimales 2/3 2) "0.66")
(probar "un negativo" (escritura-con-decimales -5/2 3) "-2.500")
(probar "un negativo chico" (escritura-con-decimales -1/3 2) "-0.33")
(probar "sin decimales" (escritura-con-decimales 7 0) "7")
(probar "un entero grande" (escritura-con-decimales 1234567 1) "1234567.0")
