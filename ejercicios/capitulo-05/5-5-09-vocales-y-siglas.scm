; fuentes: PF-1..7
;;; propuesto
; Las palabras solo tienen letras minúsculas sin tilde: las que no son
; vocales son consonantes. Ninguna función se llama a sí misma, y A, B,
; C y E se escriben sin nombrar sus datos: con componer, filtrar, map y
; secciones, sin lambda.
; A. vocales-de: la lista de las vocales de la palabra, en su orden.
; B. cantidad-de-vocales: cuántas vocales tiene la palabra.
; C. vocales-de-la-lista: cuántas vocales hay en todas las palabras de
;    una lista.
; D. predominan-las-consonantes?: si la palabra tiene más consonantes que
;    vocales. Esta puede nombrar la palabra.
; E. sigla: la cadena de las iniciales de las palabras de una lista, en
;    mayúsculas, con iniciales.
; (vocales-de "paradigma")                   ; ⇒ (#\a #\a #\i #\a)
; (cantidad-de-vocales "paradigma")          ; ⇒ 4
; (vocales-de-la-lista '("sol" "y" "luna"))  ; ⇒ 3
; (predominan-las-consonantes? "tren")       ; ⇒ #t
; (sigla '("tren" "de" "las" "sierras"))     ; ⇒ "TDLS"

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; Del ejemplo 5-5-a-nivel-de-funciones.
; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; Del ejercicio 5-1-31: el primer carácter de cada palabra.
; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

(define vocales '(#\a #\e #\i #\o #\u))

; firma: cadena -> (lista-de caracter)
(define vocales-de
  ...)

; firma: cadena -> natural
(define cantidad-de-vocales
  ...)

; firma: (lista-de cadena) -> natural
(define vocales-de-la-lista
  ...)

; firma: cadena -> booleano
(define (predominan-las-consonantes? p)
  ...)

; firma: (lista-de cadena) -> cadena
(define sigla
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

(define vocales '(#\a #\e #\i #\o #\u))

; De la palabra a sus caracteres, y el filtro de los que están en
; vocales. La pregunta es memv con vocales fijo a la derecha: devuelve
; una cola o #f, y para filtrar una cola cuenta como verdadero.
; firma: cadena -> (lista-de caracter)
(define vocales-de
  (componer (seccion-izquierda filtrar (seccion-derecha memv vocales))
            string->list))

; firma: cadena -> natural
(define cantidad-de-vocales
  (componer length vocales-de))

; La cuenta de cada palabra, y la suma de las cuentas.
; firma: (lista-de cadena) -> natural
(define vocales-de-la-lista
  (componer suma (seccion-izquierda map cantidad-de-vocales)))

; Las consonantes son las letras que no son vocales: hay más
; consonantes que vocales cuando el largo pasa el doble de las vocales.
; firma: cadena -> booleano
(define (predominan-las-consonantes? p)
  (> (string-length p) (* 2 (cantidad-de-vocales p))))

; Las iniciales, cada una en mayúscula, y la lista de caracteres hecha
; cadena: tres etapas, de derecha a izquierda.
; firma: (lista-de cadena) -> cadena
(define sigla
  (componer list->string
            (componer (seccion-izquierda map char-upcase) iniciales)))
;;; alternativa con-parametro
; Las mismas funciones nombrando la palabra o la lista, con una lambda
; en cada pregunta.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

(define vocales '(#\a #\e #\i #\o #\u))

; firma: cadena -> (lista-de caracter)
(define (vocales-de p)
  (filtrar (lambda (c) (memv c vocales)) (string->list p)))

; firma: cadena -> natural
(define (cantidad-de-vocales p)
  (length (vocales-de p)))

; firma: (lista-de cadena) -> natural
(define (vocales-de-la-lista l)
  (apply + (map cantidad-de-vocales l)))

; firma: cadena -> booleano
(define (predominan-las-consonantes? p)
  (let ((de-vocales (cantidad-de-vocales p)))
    (> (- (string-length p) de-vocales) de-vocales)))

; firma: (lista-de cadena) -> cadena
(define (sigla l)
  (list->string (map char-upcase (iniciales l))))
;;; alternativa sin-datos
; También D sin nombrar la palabra: una construcción da la lista
; (largo doble-de-las-vocales), y apply > compara sus dos elementos.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

(define vocales '(#\a #\e #\i #\o #\u))

; firma: cadena -> (lista-de caracter)
(define vocales-de
  (componer (seccion-izquierda filtrar (seccion-derecha memv vocales))
            string->list))

; firma: cadena -> natural
(define cantidad-de-vocales
  (componer length vocales-de))

; firma: (lista-de cadena) -> natural
(define vocales-de-la-lista
  (componer suma (seccion-izquierda map cantidad-de-vocales)))

; firma: cadena -> booleano
(define predominan-las-consonantes?
  (componer (seccion-izquierda apply >)
            (construccion string-length
                          (componer (seccion-izquierda * 2) cantidad-de-vocales))))

; firma: (lista-de cadena) -> cadena
(define sigla
  (componer list->string
            (componer (seccion-izquierda map char-upcase) iniciales)))
;;; pruebas
(probar "A: el ejemplo" (vocales-de "paradigma") '(#\a #\a #\i #\a))
(probar "A: sin vocales" (vocales-de "brr") '())
(probar "A: la cadena vacía" (vocales-de "") '())
(probar "A: solo vocales, repetidas" (vocales-de "oia") '(#\o #\i #\a))
(probar "B: el ejemplo" (cantidad-de-vocales "paradigma") 4)
(probar "B: sin vocales" (cantidad-de-vocales "brr") 0)
(probar "B: la cadena vacía" (cantidad-de-vocales "") 0)
(probar "B: todas las vocales" (cantidad-de-vocales "murcielago") 5)
(probar "C: el ejemplo" (vocales-de-la-lista '("sol" "y" "luna")) 3)
(probar "C: la vacía" (vocales-de-la-lista '()) 0)
(probar "C: una palabra" (vocales-de-la-lista '("aeiou")) 5)
(probar "D: más consonantes" (predominan-las-consonantes? "tren") #t)
(probar "D: más vocales" (predominan-las-consonantes? "aire") #f)
(probar "D: empate" (predominan-las-consonantes? "mate") #f)
(probar "D: una consonante sola" (predominan-las-consonantes? "y") #t)
(probar "D: la cadena vacía" (predominan-las-consonantes? "") #f)
(probar "E: el ejemplo" (sigla '("tren" "de" "las" "sierras")) "TDLS")
(probar "E: una palabra" (sigla '("yerba")) "Y")
(probar "E: la vacía" (sigla '()) "")
(probar "E: palabras de una letra" (sigla '("a" "b" "c")) "ABC")
