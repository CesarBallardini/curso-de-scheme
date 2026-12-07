; fuentes: CA-5.1, CA-5.2, CA-5.3
;;; propuesto
; copias-juntadas, del ejemplo 5-2-juntar-copias, ya escrita.
; A. copias-juntadas-iterativa: el mismo valor que copias-juntadas, para
;    cualquier op, con un proceso iterativo.
; B. copias-juntadas-rapida: el mismo valor que copias-juntadas cuando
;    op es asociativa, con una cantidad de aplicaciones de op que crece
;    como log n, como la potencia rápida de la sección 3.10.
; C. aplicaciones-lineal y aplicaciones-rapida: cuántas veces aplica op
;    la llamada (copias-juntadas op x n) y la llamada
;    (copias-juntadas-rapida op x n). No dependen de op ni de x: salen
;    de la forma de la recursión.
; (copias-juntadas-iterativa - 10 4) ; ⇒ -20
; (copias-juntadas-rapida * 2 10) ; ⇒ 1024
; (aplicaciones-rapida 8) ; ⇒ 3

; n copias de x, juntadas con op: (op (op (op x x) x) ... x).
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas op x n)
  (if (= n 1)
      x
      (op (copias-juntadas op x (- n 1)) x)))

; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas-iterativa op x n)
  ...)

; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas-rapida op x n)
  ...)

; firma: natural-positivo -> natural
(define (aplicaciones-lineal n)
  ...)

; firma: natural-positivo -> natural
(define (aplicaciones-rapida n)
  ...)
;;; solucion
; n copias de x, juntadas con op: (op (op (op x x) x) ... x).
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas op x n)
  (if (= n 1)
      x
      (op (copias-juntadas op x (- n 1)) x)))

; A. Invariante: hechas es la junta de las primeras k copias; faltan
; n - k. Cada vuelta junta una copia más a la derecha, en el mismo orden
; que copias-juntadas.
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas-iterativa op x n)
  (let juntar ((hechas x) (k 1))
    (if (= k n)
        hechas
        (juntar (op hechas x) (+ k 1)))))

; B. Con n par, la junta de n copias es la de n/2 copias juntada consigo
; misma; la mitad se calcula una sola vez. Con n impar, una copia más a
; la derecha de las n - 1, que es par.
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas-rapida op x n)
  (cond ((= n 1) x)
        ((even? n)
         (let ((mitad (copias-juntadas-rapida op x (quotient n 2))))
           (op mitad mitad)))
        (else (op (copias-juntadas-rapida op x (- n 1)) x))))

; C. Una aplicación por cada llamada que no es el caso base.
; firma: natural-positivo -> natural
(define (aplicaciones-lineal n)
  (if (= n 1)
      0
      (+ 1 (aplicaciones-lineal (- n 1)))))

; firma: natural-positivo -> natural
(define (aplicaciones-rapida n)
  (cond ((= n 1) 0)
        ((even? n) (+ 1 (aplicaciones-rapida (quotient n 2))))
        (else (+ 1 (aplicaciones-rapida (- n 1))))))
;;; alternativa con-auxiliares
; La iterativa con una función auxiliar que cuenta las copias que
; faltan; la rápida, con una función cuadrado-segun que junta un valor
; consigo mismo; la cuenta lineal, por fórmula.
; n copias de x, juntadas con op: (op (op (op x x) x) ... x).
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas op x n)
  (if (= n 1)
      x
      (op (copias-juntadas op x (- n 1)) x)))

; Invariante: el resultado es hechas con faltan copias más de x
; juntadas a la derecha.
; firma: (a a -> a) a a natural -> a
(define (juntadas-desde op x hechas faltan)
  (if (= faltan 0)
      hechas
      (juntadas-desde op x (op hechas x) (- faltan 1))))

; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas-iterativa op x n)
  (juntadas-desde op x x (- n 1)))

; firma: (a a -> a) a -> a
(define (cuadrado-segun op y)
  (op y y))

; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas-rapida op x n)
  (cond ((= n 1) x)
        ((even? n) (cuadrado-segun op (copias-juntadas-rapida op x (quotient n 2))))
        (else (op (copias-juntadas-rapida op x (- n 1)) x))))

; firma: natural-positivo -> natural
(define (aplicaciones-lineal n)
  (- n 1))

; firma: natural-positivo -> natural
(define (aplicaciones-rapida n)
  (cond ((= n 1) 0)
        ((even? n) (+ 1 (aplicaciones-rapida (quotient n 2))))
        (else (+ 1 (aplicaciones-rapida (- n 1))))))
;;; pruebas
(probar "A: la potencia" (copias-juntadas-iterativa * 2 10) 1024)
(probar "A: una copia" (copias-juntadas-iterativa * 9 1) 9)
(probar "A: la suma da el producto" (copias-juntadas-iterativa + 7 4) 28)
(probar "A: una cadena repetida" (copias-juntadas-iterativa string-append "ja" 3) "jajaja")
(probar "A: el mismo orden que copias-juntadas, con -" (copias-juntadas-iterativa - 10 4) -20)
(probar "A: el mismo anidamiento, con list" (copias-juntadas-iterativa list 'a 3) '((a a) a))
(probar "A: una columna de renglones"
        (copias-juntadas-iterativa append '("/\\" "\\/") 2) '("/\\" "\\/" "/\\" "\\/"))
(probar "B: la potencia" (copias-juntadas-rapida * 2 10) 1024)
(probar "B: una copia" (copias-juntadas-rapida * 9 1) 9)
(probar "B: 3 a la 13" (copias-juntadas-rapida * 3 13) 1594323)
(probar "B: 2 a la 200" (copias-juntadas-rapida * 2 200) (expt 2 200))
(probar "B: un millón de copias de 1, sumadas" (copias-juntadas-rapida + 1 1000000) 1000000)
(probar "B: una cadena repetida" (copias-juntadas-rapida string-append "ab" 5) "ababababab")
(probar "B: una lista repetida" (copias-juntadas-rapida append '(1 2) 3) '(1 2 1 2 1 2))
(probar "B: el máximo" (copias-juntadas-rapida max 4 6) 4)
(probar "B: la potencia modular"
        (copias-juntadas-rapida (lambda (a b) (remainder (* a b) 13)) 2 100) 3)
(probar "B: siete copias de una lista de un elemento"
        (copias-juntadas-rapida append '(x) 7) '(x x x x x x x))
(probar "C: lineal, una copia" (aplicaciones-lineal 1) 0)
(probar "C: lineal, dos copias" (aplicaciones-lineal 2) 1)
(probar "C: lineal, mil copias" (aplicaciones-lineal 1000) 999)
(probar "C: rápida, una copia" (aplicaciones-rapida 1) 0)
(probar "C: rápida, de 2 a 8" (map aplicaciones-rapida '(2 3 4 5 6 7 8)) '(1 2 2 3 3 4 3))
(probar "C: rápida, 1023 copias" (aplicaciones-rapida 1023) 18)
(probar "C: rápida, mil copias" (aplicaciones-rapida 1000) 14)
(probar "C: rápida, un millón de copias" (aplicaciones-rapida 1000000) 25)
;;; contexto
; n copias de x, juntadas con op: (op (op (op x x) x) ... x).
; firma: (a a -> a) a natural-positivo -> a
(define (copias-juntadas op x n)
  (if (= n 1)
      x
      (op (copias-juntadas op x (- n 1)) x)))

; El procedimiento de CA-5.3.
; firma: numero natural-positivo -> numero
(define (misterio a b)
  (copias-juntadas + a b))
;;; clasificar
; ¿Qué calcula (misterio a b)?
; opciones: a + b, a · b, a elevado a b, b elevado a a
"(misterio a b)" ; ⇒ a · b
; Suma b copias de a: a + a + ... + a, b veces, que es a · b.
;;; escribir
; ? El valor de (misterio 12 5), con una sola operación y sin misterio
;   ni copias-juntadas.
(* 12 5)
; ? Una lista con cinco copias del símbolo hola, con copias-juntadas.
(copias-juntadas append '(hola) 5)
; Cada copia es la lista (hola); append las junta en una sola lista.
;;; clasificar
; ¿Cómo crece la cantidad de aplicaciones de op con la cantidad n de
; copias?
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"copias-juntadas" ; ⇒ lineal
; Una aplicación por cada copia salvo la primera: n - 1.
"copias-juntadas-iterativa" ; ⇒ lineal
; También n - 1: el proceso es iterativo, pero junta las copias de a una.
"copias-juntadas-rapida" ; ⇒ logarítmico
; Cada aplicación en un n par parte n por la mitad, y un n impar pasa a
; par con una sola aplicación: a lo sumo 2 log2 n.
"misterio, con b copias" ; ⇒ lineal
; Usa copias-juntadas: b - 1 sumas. Con copias-juntadas-rapida en su
; lugar serían unas pocas veces log2 b.
;;; clasificar
; Con cada operación, ¿da copias-juntadas-rapida siempre lo mismo que
; copias-juntadas, para todo n?
; opciones: siempre lo mismo, puede dar otro valor
"+" ; ⇒ siempre lo mismo
; Es asociativa: (a + b) + c = a + (b + c).
"append" ; ⇒ siempre lo mismo
; Es asociativa: pegar las dos primeras y después la tercera da la misma
; lista que pegar la primera con las otras dos.
"max" ; ⇒ siempre lo mismo
; Es asociativa, y además, con todas las copias iguales, da x.
"-" ; ⇒ puede dar otro valor
; No es asociativa. Con x = 10 y n = 4, copias-juntadas da
; ((10 - 10) - 10) - 10 = -20, y la rápida, (10 - 10) - (10 - 10) = 0.
"(lambda (a b) (/ (+ a b) 2)), el promedio" ; ⇒ siempre lo mismo
; El promedio no es asociativo, pero aquí solo se promedia x con x, o un
; resultado que ya vale x con otro que también vale x: todo da x. Basta
; con que la operación sea asociativa sobre los valores que aparecen.
"expt" ; ⇒ puede dar otro valor
; No es asociativa. Hasta n = 5 coinciden por casualidad, pero con x = 2
; y n = 6, copias-juntadas da 2 elevado a 32, y la rápida, 16 elevado a
; 16, que es 2 elevado a 64.
