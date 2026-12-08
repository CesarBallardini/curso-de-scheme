; fuentes: L99-P95
;;; propuesto
; A. palabra-de-cifra: el nombre de una cifra, de 0 a 9, como cadena.
;    (palabra-de-cifra 7)                      ; ⇒ "siete"
; B. numero-en-palabras: un natural escrito cifra por cifra, con las
;    palabras unidas por guiones. Sin recursión propia: con cifras, map y
;    un plegado.
;    (numero-en-palabras 175)                  ; ⇒ "uno-siete-cinco"

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; cifras, del ejercicio 3-6-43: de la más significativa a la menos; el 0
; tiene una cifra.
; firma: natural -> (lista-de natural)
(define (cifras n)
  (if (< n 10)
      (list n)
      (append (cifras (quotient n 10)) (list (remainder n 10)))))

; firma: natural -> cadena
(define (palabra-de-cifra c)
  ...)

; firma: natural -> cadena
(define (numero-en-palabras n)
  ...)
;;; solucion
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: natural -> (lista-de natural)
(define (cifras n)
  (if (< n 10)
      (list n)
      (append (cifras (quotient n 10)) (list (remainder n 10)))))

; La cifra es la posición de su nombre en la lista.
; firma: natural -> cadena
(define (palabra-de-cifra c)
  (list-ref '("cero" "uno" "dos" "tres" "cuatro"
              "cinco" "seis" "siete" "ocho" "nueve")
            c))

; La primera palabra es el valor de partida, y cada una de las demás se
; agrega con un guion adelante: hay un guion entre cada dos palabras, y
; ninguno en las puntas.
; firma: natural -> cadena
(define (numero-en-palabras n)
  (let ((palabras (map palabra-de-cifra (cifras n))))
    (plegar-izquierda (lambda (hecho palabra) (string-append hecho "-" palabra))
                      (car palabras)
                      (cdr palabras))))
;;; alternativa con-reduccion-izquierda
; El plegado sin valor inicial del ejercicio 5-6-02: la lista de
; palabras nunca es vacía, porque todo número tiene al menos una cifra.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        ((reduccion-izquierda f) (cons (f (car l) (cadr l)) (cddr l))))))

; firma: natural -> (lista-de natural)
(define (cifras n)
  (if (< n 10)
      (list n)
      (append (cifras (quotient n 10)) (list (remainder n 10)))))

; firma: natural -> cadena
(define (palabra-de-cifra c)
  (list-ref '("cero" "uno" "dos" "tres" "cuatro"
              "cinco" "seis" "siete" "ocho" "nueve")
            c))

; firma: natural -> cadena
(define (numero-en-palabras n)
  ((reduccion-izquierda (lambda (a b) (string-append a "-" b)))
   (map palabra-de-cifra (cifras n))))
;;; alternativa con-plegar-derecha
; Por la derecha, desde la cadena vacía: la última palabra no lleva
; guion, porque lo que sigue es vacío.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: natural -> (lista-de natural)
(define (cifras n)
  (if (< n 10)
      (list n)
      (append (cifras (quotient n 10)) (list (remainder n 10)))))

; firma: natural -> cadena
(define (palabra-de-cifra c)
  (list-ref '("cero" "uno" "dos" "tres" "cuatro"
              "cinco" "seis" "siete" "ocho" "nueve")
            c))

; firma: natural -> cadena
(define (numero-en-palabras n)
  (plegar-derecha (lambda (palabra resto)
                    (if (string=? resto "")
                        palabra
                        (string-append palabra "-" resto)))
                  ""
                  (map palabra-de-cifra (cifras n))))
;;; pruebas
(probar "A: el cero" (palabra-de-cifra 0) "cero")
(probar "A: el siete" (palabra-de-cifra 7) "siete")
(probar "A: el nueve" (palabra-de-cifra 9) "nueve")
(probar "B: el del enunciado" (numero-en-palabras 175) "uno-siete-cinco")
(probar "B: una sola cifra, sin guiones" (numero-en-palabras 4) "cuatro")
(probar "B: el cero" (numero-en-palabras 0) "cero")
(probar "B: ceros en el medio y al final" (numero-en-palabras 2030) "dos-cero-tres-cero")
(probar "B: cifras repetidas" (numero-en-palabras 886) "ocho-ocho-seis")
(probar "B: dos cifras" (numero-en-palabras 91) "nueve-uno")
