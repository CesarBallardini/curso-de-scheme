; fuentes: ML-8.32, ML-8.33, BB-ej-2.4
; Demostrar, por inducción, que la suma de los naturales de MacLennan
; (ejercicio 6-6-04), escrita sobre los naturales de Scheme, es
; conmutativa y asociativa, con dos lemas antes; y que la suma del
; ejercicio 2-7-11 que recurre sobre el primero da lo mismo.
;;; contexto
; sucesor y predecesor: los de la sección 6.6, sobre los naturales de Scheme.
; firma: natural -> natural
(define (sucesor n) (+ n 1))
; firma: natural -> natural          precondición: n no es 0
(define (predecesor n) (- n 1))

; suma-de-peano: la suma del ejercicio 6-6-04, recursiva sobre el segundo.
; firma: natural natural -> natural
(define (suma-de-peano m n)
  (if (zero? n)
      m
      (sucesor (suma-de-peano m (predecesor n)))))

; suma-sobre-el-primero, del ejercicio 2-7-11: recursiva sobre el primero.
; firma: numero numero -> numero
(define (suma-sobre-el-primero a b)
  (if (zero? a)
      b
      (sucesor (suma-sobre-el-primero (predecesor a) b))))

; Los testigos de las filas «escribir».
(define m 3)
(define n 5)
(define a 2)
(define b 6)
(define c 4)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; A. Primer lema: el 0 es neutro también por la izquierda,
; (suma-de-peano 0 n) = n, por inducción sobre n. Hipótesis inductiva,
; para n mayor que 0: (suma-de-peano 0 (predecesor n)) = (predecesor n).
; opciones: definición de suma-de-peano, definición de suma-sobre-el-primero, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-peano 0 0) = 0"                                                  ; ⇒ definición de suma-de-peano
; El caso base: con el segundo en 0, la suma es el primero, que también es 0.
"(suma-de-peano 0 n) = (sucesor (suma-de-peano 0 (predecesor n)))"         ; ⇒ definición de suma-de-peano
; El paso: n no es 0, la segunda rama.
"(suma-de-peano 0 n) = (suma-de-peano 0 (predecesor n))"                   ; ⇒ no vale
; Se perdió el sucesor: con n = 5, el lado izquierdo da 5 y el derecho 4.
"(sucesor (suma-de-peano 0 (predecesor n))) = (sucesor (predecesor n))"    ; ⇒ hipótesis inductiva
; La suma con el predecesor, reemplazada por lo que la hipótesis dice.
"(sucesor (predecesor n)) = n"                                             ; ⇒ aritmética
; (+ (- n 1) 1) es n.
;;; clasificar
; B. Segundo lema: un sucesor en el primero sale afuera,
; (suma-de-peano (sucesor m) n) = (sucesor (suma-de-peano m n)), por
; inducción sobre n, con m fijo. Hipótesis inductiva:
; (suma-de-peano (sucesor m) (predecesor n)) = (sucesor (suma-de-peano m (predecesor n))).
; opciones: definición de suma-de-peano, definición de suma-sobre-el-primero, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-peano (sucesor m) 0) = (sucesor m)"                              ; ⇒ definición de suma-de-peano
; El caso base: el segundo es 0.
"(sucesor m) = (sucesor (suma-de-peano m 0))"                              ; ⇒ definición de suma-de-peano
; De derecha a izquierda, adentro del sucesor: (suma-de-peano m 0) es m.
"(suma-de-peano (sucesor m) n) = (sucesor (suma-de-peano (sucesor m) (predecesor n)))" ; ⇒ definición de suma-de-peano
; El paso: n no es 0.
"(sucesor (suma-de-peano (sucesor m) (predecesor n))) = (sucesor (sucesor (suma-de-peano m n)))" ; ⇒ no vale
; La hipótesis habla del predecesor de n, no de n: con m = 3 y n = 5, el lado izquierdo da 9 y el derecho 10.
"(sucesor (suma-de-peano (sucesor m) (predecesor n))) = (sucesor (sucesor (suma-de-peano m (predecesor n))))" ; ⇒ hipótesis inductiva
; Adentro del primer sucesor.
"(sucesor (sucesor (suma-de-peano m (predecesor n)))) = (sucesor (suma-de-peano m n))" ; ⇒ definición de suma-de-peano
; De derecha a izquierda, adentro del primer sucesor: (sucesor (suma-de-peano m (predecesor n))) es (suma-de-peano m n), porque n no es 0.
;;; clasificar
; C. La suma es conmutativa: (suma-de-peano m n) = (suma-de-peano n m),
; por inducción sobre n, para todo m. Usa A y B como propiedades ya
; probadas. Hipótesis inductiva, para todo m:
; (suma-de-peano m (predecesor n)) = (suma-de-peano (predecesor n) m).
; opciones: definición de suma-de-peano, definición de suma-sobre-el-primero, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-peano m 0) = m"                                                  ; ⇒ definición de suma-de-peano
; El caso base, del lado izquierdo.
"m = (suma-de-peano 0 m)"                                                  ; ⇒ propiedad ya probada
; El lema A, con m en el lugar de n: el caso base necesita el 0 a la izquierda, y la definición no lo da.
"(suma-de-peano m n) = (suma-de-peano n m)"                                ; ⇒ no vale
; Como primer paso del paso inductivo es circular: es lo que se quiere demostrar.
"(suma-de-peano m n) = (sucesor (suma-de-peano m (predecesor n)))"         ; ⇒ definición de suma-de-peano
; n no es 0.
"(sucesor (suma-de-peano m (predecesor n))) = (sucesor (suma-de-peano (predecesor n) m))" ; ⇒ hipótesis inductiva
; Los sumandos cambian de lugar en la suma con el predecesor.
"(sucesor (suma-de-peano (predecesor n) m)) = (suma-de-peano (sucesor (predecesor n)) m)" ; ⇒ propiedad ya probada
; El lema B, de derecha a izquierda, con (predecesor n) en el lugar de m y m en el lugar de n.
"(suma-de-peano (sucesor (predecesor n)) m) = (suma-de-peano n m)"         ; ⇒ aritmética
; El sucesor del predecesor de n es n.
;;; clasificar
; D. La suma es asociativa:
; (suma-de-peano (suma-de-peano a b) c) = (suma-de-peano a (suma-de-peano b c)),
; por inducción sobre c, con a y b fijos. Hipótesis inductiva:
; (suma-de-peano (suma-de-peano a b) (predecesor c)) = (suma-de-peano a (suma-de-peano b (predecesor c))).
; opciones: definición de suma-de-peano, definición de suma-sobre-el-primero, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-peano (suma-de-peano a b) 0) = (suma-de-peano a b)"              ; ⇒ definición de suma-de-peano
; El caso base, del lado izquierdo.
"(suma-de-peano a b) = (suma-de-peano a (suma-de-peano b 0))"              ; ⇒ definición de suma-de-peano
; De derecha a izquierda, en el segundo sumando: (suma-de-peano b 0) es b.
"(suma-de-peano (suma-de-peano a b) c) = (sucesor (suma-de-peano (suma-de-peano a b) (predecesor c)))" ; ⇒ definición de suma-de-peano
; El paso: c no es 0.
"(sucesor (suma-de-peano (suma-de-peano a b) (predecesor c))) = (sucesor (suma-de-peano a (suma-de-peano b c)))" ; ⇒ no vale
; La hipótesis habla del predecesor de c: con los testigos, el lado izquierdo da 12 y el derecho 13.
"(sucesor (suma-de-peano (suma-de-peano a b) (predecesor c))) = (sucesor (suma-de-peano a (suma-de-peano b (predecesor c))))" ; ⇒ hipótesis inductiva
; Adentro del sucesor.
"(sucesor (suma-de-peano a (suma-de-peano b (predecesor c)))) = (suma-de-peano a (sucesor (suma-de-peano b (predecesor c))))" ; ⇒ definición de suma-de-peano
; De derecha a izquierda: el segundo sumando de la derecha es un sucesor, no es 0, y su predecesor es (suma-de-peano b (predecesor c)).
"(suma-de-peano a (sucesor (suma-de-peano b (predecesor c)))) = (suma-de-peano a (suma-de-peano b c))" ; ⇒ definición de suma-de-peano
; De derecha a izquierda, en el segundo sumando, porque c no es 0.
;;; clasificar
; E. La suma del ejercicio 2-7-11 que recurre sobre el primero da lo
; mismo: (suma-sobre-el-primero a b) = (suma-de-peano a b), por inducción
; sobre a, para todo b. La suma-por-sucesor de 2-7-11 tiene la misma
; definición que suma-de-peano. Hipótesis inductiva:
; (suma-sobre-el-primero (predecesor a) b) = (suma-de-peano (predecesor a) b).
; opciones: definición de suma-de-peano, definición de suma-sobre-el-primero, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-sobre-el-primero 0 b) = b"                                          ; ⇒ definición de suma-sobre-el-primero
; El caso base: con el primero en 0, la suma es el segundo.
"b = (suma-de-peano 0 b)"                                                  ; ⇒ propiedad ya probada
; El lema A.
"(suma-sobre-el-primero a b) = (sucesor (suma-sobre-el-primero (predecesor a) b))" ; ⇒ definición de suma-sobre-el-primero
; El paso: a no es 0.
"(sucesor (suma-sobre-el-primero (predecesor a) b)) = (suma-sobre-el-primero (predecesor a) b)" ; ⇒ no vale
; Un sucesor no se puede quitar: con a = 2 y b = 6, 8 y 7.
"(sucesor (suma-sobre-el-primero (predecesor a) b)) = (sucesor (suma-de-peano (predecesor a) b))" ; ⇒ hipótesis inductiva
; Adentro del sucesor.
"(sucesor (suma-de-peano (predecesor a) b)) = (suma-de-peano (sucesor (predecesor a)) b)" ; ⇒ propiedad ya probada
; El lema B, de derecha a izquierda, con (predecesor a) en el lugar de m.
"(suma-de-peano (sucesor (predecesor a)) b) = (suma-de-peano a b)"         ; ⇒ aritmética
; El sucesor del predecesor de a es a.
;;; escribir
; Con los testigos del contexto: m es 3, n es 5, a es 2, b es 6 y c es 4.
; ? En el paso del lema B, lo que queda de
;   (sucesor (suma-de-peano (sucesor m) (predecesor n))) después de
;   aplicar la hipótesis inductiva.
(sucesor (sucesor (suma-de-peano m (predecesor n))))
; Dos sucesores: el de la definición y el que sale por la hipótesis. Vale 9; con un solo sucesor, 8.
; ? El caso base de la conmutatividad: (suma-de-peano 0 m), escrito sin
;   ninguna suma.
m
; Es el lema A: 3. Una respuesta 0 confunde el caso base de la definición, (suma-de-peano m 0), con este.
; ? En el paso de la asociatividad, el segundo sumando de
;   (suma-de-peano a (sucesor (suma-de-peano b (predecesor c)))), escrito con
;   una sola llamada a suma-de-peano.
(suma-de-peano b c)
; El sucesor de la suma con el predecesor de c es la suma con c: 10. Sin el sucesor, (suma-de-peano b (predecesor c)) da 9.
;;; predecir
; Las propiedades, comprobadas en todos los naturales hasta 20 (pares) y
; hasta 10 (ternas).
(vale-hasta? (lambda (i)
               (vale-hasta? (lambda (j)
                              (= (suma-de-peano i j) (suma-de-peano j i)))
                            20))
             20)                                                           ; ⇒ #t
; 441 pares, y ninguno falla; la tabla C vale para todos.
(vale-hasta? (lambda (i)
               (vale-hasta? (lambda (j)
                              (vale-hasta? (lambda (h)
                                             (= (suma-de-peano (suma-de-peano i j) h)
                                                (suma-de-peano i (suma-de-peano j h))))
                                           10))
                            10))
             10)                                                           ; ⇒ #t
; 1331 ternas. Comprobarlas no demuestra la asociatividad para 11, ni para un millón: la demuestra la tabla D.
(vale-hasta? (lambda (i)
               (vale-hasta? (lambda (j)
                              (= (suma-sobre-el-primero i j) (suma-de-peano i j)))
                            20))
             20)                                                           ; ⇒ #t
; La tabla E en 441 pares.
