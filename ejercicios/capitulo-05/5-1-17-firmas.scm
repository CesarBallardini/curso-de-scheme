; fuentes: HtDP2e-ej-253, CS2500-F14-Ex2-1, CS2500-S23-HW9-3, CS2500-S23-Lab9-2, CS3-sp01-mt1-P2a
;;; propuesto
; Escribir una función que cumpla cada firma: cualquiera sirve, siempre
; que reciba lo que la firma dice y devuelva lo que dice.

; firma: numero -> booleano
(define (de-numero-a-booleano x)
  ...)

; firma: booleano cadena -> booleano
(define (de-booleano-y-cadena-a-booleano b s)
  ...)

; firma: numero -> (lista-de numero)
(define (de-numero-a-lista x)
  ...)

; firma: (numero -> numero) -> numero
(define (de-funcion-a-numero f)
  ...)

; firma: numero -> (numero -> numero)
(define (de-numero-a-funcion x)
  ...)
;;; solucion
; ¿Es negativo?
; firma: numero -> booleano
(define (de-numero-a-booleano x)
  (< x 0))

; ¿Es b verdadero y s no vacía?
; firma: booleano cadena -> booleano
(define (de-booleano-y-cadena-a-booleano b s)
  (and b (> (string-length s) 0)))

; El número y su doble.
; firma: numero -> (lista-de numero)
(define (de-numero-a-lista x)
  (list x (* 2 x)))

; El valor de f en 0.
; firma: (numero -> numero) -> numero
(define (de-funcion-a-numero f)
  (f 0))

; La función que suma x.
; firma: numero -> (numero -> numero)
(define (de-numero-a-funcion x)
  (lambda (y) (+ x y)))
;;; alternativa otras-funciones
; Otras funciones con las mismas firmas: la firma dice qué entra y qué
; sale, no qué cuenta se hace.
; firma: numero -> booleano
(define (de-numero-a-booleano x)
  (integer? x))

; firma: booleano cadena -> booleano
(define (de-booleano-y-cadena-a-booleano b s)
  (if b
      (string=? s "sí")
      (string=? s "no")))

; firma: numero -> (lista-de numero)
(define (de-numero-a-lista x)
  '())

; firma: (numero -> numero) -> numero
(define (de-funcion-a-numero f)
  (+ (f 1) (f 2)))

; firma: numero -> (numero -> numero)
(define (de-numero-a-funcion x)
  (lambda (y) (* x y y)))
;;; pruebas
; firma: a -> booleano
(define (lista-de-numeros? l)
  (or (null? l)
      (and (pair? l)
           (number? (car l))
           (lista-de-numeros? (cdr l)))))

(probar "numero -> booleano, con un entero" (boolean? (de-numero-a-booleano 7)) #t)
(probar "numero -> booleano, con un negativo" (boolean? (de-numero-a-booleano -2)) #t)
(probar "numero -> booleano, con un racional" (boolean? (de-numero-a-booleano 7/2)) #t)
(probar "booleano cadena -> booleano, con #t" (boolean? (de-booleano-y-cadena-a-booleano #t "sol")) #t)
(probar "booleano cadena -> booleano, con #f y la vacía" (boolean? (de-booleano-y-cadena-a-booleano #f "")) #t)
(probar "numero -> (lista-de numero), con 3" (lista-de-numeros? (de-numero-a-lista 3)) #t)
(probar "numero -> (lista-de numero), con -1/2" (lista-de-numeros? (de-numero-a-lista -1/2)) #t)
(probar "(numero -> numero) -> numero, con abs" (number? (de-funcion-a-numero abs)) #t)
(probar "(numero -> numero) -> numero, con una lambda" (number? (de-funcion-a-numero (lambda (x) (* 10 x)))) #t)
(probar "numero -> (numero -> numero): devuelve un procedimiento" (procedure? (de-numero-a-funcion 3)) #t)
(probar "numero -> (numero -> numero): que da un número" (number? ((de-numero-a-funcion 3) 4)) #t)
(probar "numero -> (numero -> numero): con otro número" (number? ((de-numero-a-funcion -5) 1/2)) #t)
;;; contexto
; firma: ...
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; firma: ...
(define (menor-segun medida a b)
  (if (<= (medida a) (medida b))
      a
      b))

; firma: ...
(define (par-transformado f g p)
  (cons (f (car p)) (g (cdr p))))

; firma: ...
(define (aplicadas-a x fs)
  (mapeo (lambda (f) (f x)) fs))

; firma: ...
(define (cuantos-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ 1 (cuantos-cumplen p (cdr l))))
        (else (cuantos-cumplen p (cdr l)))))

; firma: ...
(define (la-mayor-en-cero f g)
  (if (> (f 0) (g 0))
      f
      g))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))
;;; escribir
; Cada firma, como una lista citada. Una función de un argumento es
; (t -> u), y una de dos, (t u -> v). Las variables de tipo se llaman a,
; b, c… en el orden en que aparecen por primera vez, de izquierda a
; derecha, y cada una es tan general como se pueda.
; ? La firma de mapeo.
'((a -> b) (lista-de a) -> (lista-de b))
; f recibe los elementos de l, así que el tipo de entrada de f es el de los elementos: a. Lo que devuelve f puede ser de otro tipo, b, y es el tipo de los elementos del resultado. Con (numero -> numero) (lista-de numero) -> (lista-de numero) la firma también se cumple, pero dice menos: mapeo sirve para cualquier par de tipos.
; ? La firma de menor-segun.
'((a -> numero) a a -> a)
; La medida recibe a y b, que son del mismo tipo, a, y devuelve un número, porque <= compara números. El resultado es uno de los dos: también de tipo a.
; ? La firma de par-transformado.
'((a -> b) (c -> d) (par-de a c) -> (par-de b d))
; f se aplica al car y g al cdr. El car y el cdr pueden ser de tipos distintos, a y c, y cada función puede devolver otro tipo: cuatro variables.
; ? La firma de aplicadas-a.
'(a (lista-de (a -> b)) -> (lista-de b))
; fs es una lista de funciones, y cada una se aplica a x: todas reciben el tipo de x. El resultado es la lista de lo que devuelven.
; ? La firma de cuantos-cumplen.
'((a -> booleano) (lista-de a) -> natural)
; p es un predicado sobre los elementos, y la cuenta es un entero desde 0.
; ? La firma de la-mayor-en-cero.
'((numero -> numero) (numero -> numero) -> (numero -> numero))
; f y g se aplican a 0, y sus resultados se comparan con >: las dos van de números en números. El resultado es una de ellas.
;;; clasificar
; opciones: un número, dos números, una función de números en números, dos funciones de números en números, un booleano
"El dominio de la-mayor-en-cero: lo que recibe."  ; ⇒ dos funciones de números en números
; Recibe dos argumentos, y los dos son funciones de números en números.
"El recorrido de la-mayor-en-cero: lo que devuelve." ; ⇒ una función de números en números
; Devuelve f o g, no un número: el if elige entre las dos funciones, sin aplicar ninguna al resultado.
;;; predecir
(la-mayor-en-cero sucesor -)                   ; ⇒ procedimiento
; (sucesor 0) es 1 y (- 0) es 0: devuelve sucesor, que es un procedimiento.
((la-mayor-en-cero sucesor -) 5)               ; ⇒ 6
; La función elegida es sucesor, aplicada a 5.
((la-mayor-en-cero (lambda (x) (* x x)) abs) -3) ; ⇒ 3
; Las dos valen 0 en 0, y 0 no es mayor que 0: el if elige g, que es abs.
(aplicadas-a 4 (list sucesor - (lambda (x) (* x x)))) ; ⇒ (5 -4 16)
(par-transformado sucesor string-length (cons 9 "mate")) ; ⇒ (10 . 4)
(cuantos-cumplen odd? '(3 8 5 1))              ; ⇒ 3
