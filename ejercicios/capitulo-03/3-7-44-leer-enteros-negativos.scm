; fuentes: DP-4.1-3
;;; propuesto
; Leer un número es convertir los caracteres que se escribieron en su
; valor. Sin string->number:
; valor-de-cifra: el valor de un carácter de #\0 a #\9.
; valor-desde: el valor de una lista de caracteres de cifras, leída de
; izquierda a derecha con un acumulador: cada cifra nueva multiplica por
; 10 lo leído y le suma su valor, como en el ejercicio 3-7-13.
; Invariante: (valor-desde l leido) es el número que se lee si se escriben
; las cifras de leido seguidas de las de l
; entero-leido: el valor de una lista de caracteres que puede empezar con
; #\- o #\+, seguida de al menos una cifra.
; entero-de-cadena: lo mismo, desde una cadena.
; (entero-leido '(#\- #\4 #\2)) ; ⇒ -42
; (entero-de-cadena "+105") ; ⇒ 105

; firma: caracter -> natural
(define (valor-de-cifra c)
  ...)

; firma: (lista-de caracter) natural -> natural
(define (valor-desde l leido)
  ...)

; firma: (lista-de caracter) -> entero
(define (entero-leido l)
  ...)

; firma: cadena -> entero
(define (entero-de-cadena s)
  ...)
;;; solucion
; Los caracteres de #\0 a #\9 tienen códigos seguidos.
; firma: caracter -> natural
(define (valor-de-cifra c)
  (- (char->integer c) (char->integer #\0)))

; Invariante: (valor-desde l leido) es el número que se lee si se escriben
; las cifras de leido seguidas de las de l
; firma: (lista-de caracter) natural -> natural
(define (valor-desde l leido)
  (if (null? l)
      leido
      (valor-desde (cdr l) (+ (* 10 leido) (valor-de-cifra (car l))))))

; firma: (lista-de caracter) -> entero
(define (entero-leido l)
  (cond ((char=? (car l) #\-) (- (valor-desde (cdr l) 0)))
        ((char=? (car l) #\+) (valor-desde (cdr l) 0))
        (else (valor-desde l 0))))

; firma: cadena -> entero
(define (entero-de-cadena s)
  (entero-leido (string->list s)))
;;; alternativa signo-como-acumulador
; El signo viaja también como argumento: el acumulador suma o resta cada
; cifra, y no hace falta negar al final.
; firma: caracter -> natural
(define (valor-de-cifra c)
  (- (char->integer c) (char->integer #\0)))

; firma: (lista-de caracter) natural -> natural
(define (valor-desde l leido)
  (con-signo-desde l leido 1))

; Invariante: el resultado es leido seguido de las cifras de l, con el
; signo que dice signo (1 o -1)
; firma: (lista-de caracter) entero entero -> entero
(define (con-signo-desde l leido signo)
  (if (null? l)
      leido
      (con-signo-desde (cdr l)
                       (+ (* 10 leido) (* signo (valor-de-cifra (car l))))
                       signo)))

; firma: (lista-de caracter) -> entero
(define (entero-leido l)
  (cond ((char=? (car l) #\-) (con-signo-desde (cdr l) 0 -1))
        ((char=? (car l) #\+) (con-signo-desde (cdr l) 0 1))
        (else (con-signo-desde l 0 1))))

; firma: cadena -> entero
(define (entero-de-cadena s)
  (entero-leido (string->list s)))
;;; pruebas
(probar "una cifra" (valor-de-cifra #\7) 7)
(probar "sin signo" (entero-leido '(#\1 #\0 #\5)) 105)
(probar "negativo" (entero-leido '(#\- #\4 #\2)) -42)
(probar "con más" (entero-leido '(#\+ #\9)) 9)
(probar "el cero" (entero-leido '(#\0)) 0)
(probar "ceros adelante" (entero-leido '(#\- #\0 #\0 #\8)) -8)
(probar "desde lo leído" (valor-desde '(#\3 #\4) 12) 1234)
(probar "de una cadena" (entero-de-cadena "-2026") -2026)
(probar "como string->number" (entero-de-cadena "-987654321") (string->number "-987654321"))
