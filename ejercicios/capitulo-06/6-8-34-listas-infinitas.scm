; fuentes: ML-7.24, ML-7.50, ML-7.51, ML-7.52, TFP-ej-fib-acumulador
; Dos flujos son iguales si tienen el mismo elemento en cada posición.
; Demostrar, por inducción sobre la posición k, que unos, naturales y
; fibonacci, de la sección 6.3, tienen los elementos que prometen; antes,
; sin inducción, que las secuencias como funciones de la posición cumplen
; las leyes de los flujos.
;;; contexto
; cabeza, cola, elemento, primeros, naturales-desde, unos, sumar-flujos y
; naturales, de la sección 6.3; fibonacci, del ejercicio 6-3-02.
; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: (flujo-de a) natural -> a
(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: entero -> (flujo-de entero)
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; firma: (flujo-de natural)
(define unos
  (cons 1 (delay unos)))

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; firma: (flujo-de natural)
(define naturales
  (cons 0 (delay (sumar-flujos unos naturales))))

; firma: (flujo-de natural)
(define fibonacci
  (cons 0 (delay (cons 1 (delay (sumar-flujos fibonacci (cola fibonacci)))))))

; fibonacci, de la sección 1.8, con otro nombre: aquí fibonacci es el
; flujo.
; firma: natural -> natural
(define (numero-de-fibonacci n)
  (if (< n 2)
      n
      (+ (numero-de-fibonacci (- n 1)) (numero-de-fibonacci (- n 2)))))

; resto-de-secuencia, antepuesta y mapa-de-secuencia, del ejemplo
; 6-3-secuencias: una secuencia es la función que da el elemento de cada
; posición.
; firma: (natural -> a) -> (natural -> a)
(define (resto-de-secuencia s)
  (lambda (i) (s (+ i 1))))

; firma: a (natural -> a) -> (natural -> a)
(define (antepuesta x s)
  (lambda (i)
    (if (= i 0)
        x
        (s (- i 1)))))

; firma: (a -> b) (natural -> a) -> (natural -> b)
(define (mapa-de-secuencia f s)
  (lambda (i) (f (s i))))

; Los testigos de las filas «escribir»: una posición k, dos flujos a y b,
; una secuencia s (los cuadrados), un valor x y una posición i.
(define k 6)
(define a (naturales-desde 10))
(define b fibonacci)
; firma: natural -> natural
(define (s i)
  (* i i))
(define x 100)
(define i 4)
;;; clasificar
; A. Las secuencias como funciones cumplen las leyes de los flujos, sin
; inducción: cada lado se aplica a una posición i cualquiera. Primero, el
; resto de una secuencia con x antepuesto es la secuencia; después,
; anteponer el primero al resto da la misma secuencia, en la posición 0 y
; en una i mayor que 0.
; opciones: definición de antepuesta, definición de resto-de-secuencia, definición de mapa-de-secuencia, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"((resto-de-secuencia (antepuesta x s)) i) = ((antepuesta x s) (+ i 1))" ; ⇒ definición de resto-de-secuencia
; El resto mira una posición más adelante.
"((antepuesta x s) (+ i 1)) = (s i)"                                       ; ⇒ definición de antepuesta
; i + 1 no es 0: la segunda rama del if, con (- (+ i 1) 1), que es i.
"((antepuesta (s 0) (resto-de-secuencia s)) 0) = (s 0)"                    ; ⇒ definición de antepuesta
; En la posición 0, la primera rama: el valor antepuesto.
"((antepuesta (s 0) (resto-de-secuencia s)) i) = ((resto-de-secuencia s) (- i 1))" ; ⇒ definición de antepuesta
; Con i mayor que 0, la segunda rama.
"((resto-de-secuencia s) (- i 1)) = (s (- i 1))"                          ; ⇒ no vale
; El resto mira una posición más adelante: (s (+ (- i 1) 1)), que es (s i). Con i = 4, 16 y no 9.
"((resto-de-secuencia s) (- i 1)) = (s (+ (- i 1) 1))"                    ; ⇒ definición de resto-de-secuencia
; El resto mira una posición más adelante.
"(s (+ (- i 1) 1)) = (s i)"                                                ; ⇒ aritmética
; Restar 1 y sumar 1. Con los dos casos, (antepuesta (s 0) (resto-de-secuencia s)) da lo mismo que s en toda posición.
"((mapa-de-secuencia f s) i) = (f (s i))"                                  ; ⇒ definición de mapa-de-secuencia
; El mapa es una composición: no hace falta ningún caso.
;;; clasificar
; B. unos tiene un 1 en cada posición: (elemento unos k) = 1, por
; inducción sobre k. Caso base, k = 0; paso, k mayor que 0, con la
; hipótesis inductiva (elemento unos (- k 1)) = 1.
; opciones: definición de cabeza, definición de cola, definición de elemento, definición de unos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(elemento unos 0) = (cabeza unos)"                                        ; ⇒ definición de elemento
; La primera rama del if de elemento.
"(cabeza unos) = 1"                                                        ; ⇒ definición de unos
; unos es el par de 1 y una promesa: su car es 1.
"(elemento unos k) = 1"                                                    ; ⇒ no vale
; Como primer paso, es lo que se quiere demostrar: la hipótesis solo lo da para k − 1.
"(elemento unos k) = (elemento (cola unos) (- k 1))"                       ; ⇒ definición de elemento
; La segunda rama, porque k no es 0.
"(elemento (cola unos) (- k 1)) = (elemento unos (- k 1))"                 ; ⇒ definición de unos
; Forzar la promesa de unos da unos otra vez: la cola de unos es unos. Así se lee «unos es 1 antepuesto a sí mismo».
"(elemento unos (- k 1)) = 1"                                              ; ⇒ hipótesis inductiva
; La posición anterior.
;;; clasificar
; C. sumar-flujos suma posición por posición: para todos los flujos a y b,
; (elemento (sumar-flujos a b) k) = (+ (elemento a k) (elemento b k)), por
; inducción sobre k. La hipótesis inductiva vale para todos los flujos, no
; solo para a y b: para todos los flujos u y v,
; (elemento (sumar-flujos u v) (- k 1)) = (+ (elemento u (- k 1)) (elemento v (- k 1))).
; opciones: definición de cabeza, definición de cola, definición de elemento, definición de sumar-flujos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(elemento (sumar-flujos a b) 0) = (cabeza (sumar-flujos a b))"            ; ⇒ definición de elemento
; El caso base, k = 0.
"(cabeza (sumar-flujos a b)) = (+ (cabeza a) (cabeza b))"                  ; ⇒ definición de sumar-flujos
; El car del par que arma sumar-flujos.
"(+ (cabeza a) (cabeza b)) = (+ (elemento a 0) (elemento b 0))"            ; ⇒ definición de elemento
; De derecha a izquierda, en los dos sumandos. Aquí termina el caso base.
"(elemento (sumar-flujos a b) k) = (elemento (cola (sumar-flujos a b)) (- k 1))" ; ⇒ definición de elemento
; El paso, k mayor que 0: la segunda rama de elemento.
"(cola (sumar-flujos a b)) = (sumar-flujos (cola a) (cola b))"             ; ⇒ definición de sumar-flujos
; cola fuerza la promesa del par, que es la suma de las dos colas.
"(elemento (sumar-flujos (cola a) (cola b)) (- k 1)) = (+ (elemento a (- k 1)) (elemento b (- k 1)))" ; ⇒ no vale
; La hipótesis se usa con u = (cola a) y v = (cola b), no con a y b: el resultado habla de las colas. Con los testigos, el lado izquierdo da 24 y el derecho 20.
"(elemento (sumar-flujos (cola a) (cola b)) (- k 1)) = (+ (elemento (cola a) (- k 1)) (elemento (cola b) (- k 1)))" ; ⇒ hipótesis inductiva
; Con las colas en el lugar de u y v: por eso la hipótesis tiene que valer para todos los flujos.
"(+ (elemento (cola a) (- k 1)) (elemento (cola b) (- k 1))) = (+ (elemento a k) (elemento b k))" ; ⇒ definición de elemento
; De derecha a izquierda: el elemento k de un flujo es el k − 1 de su cola.
;;; clasificar
; D. naturales, definido por su ecuación (0, y después unos más
; naturales), tiene en cada posición su número: (elemento naturales k) = k,
; por inducción sobre k. Usa B y C como propiedades ya probadas. Caso
; base, k = 0; paso, con la hipótesis (elemento naturales (- k 1)) = (- k 1).
; opciones: definición de cabeza, definición de cola, definición de elemento, definición de naturales, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(elemento naturales 0) = 0"                                               ; ⇒ definición de naturales
; elemento con 0 es la cabeza, y la cabeza de naturales es 0.
"(elemento naturales k) = (elemento (sumar-flujos unos naturales) (- k 1))" ; ⇒ definición de naturales
; elemento con k mayor que 0 mira la cola en k − 1, y forzar la promesa de naturales da (sumar-flujos unos naturales).
"(elemento (sumar-flujos unos naturales) (- k 1)) = (+ (elemento unos (- k 1)) (elemento naturales (- k 1)))" ; ⇒ propiedad ya probada
; La tabla C, con unos y naturales en el lugar de a y b.
"(+ (elemento unos (- k 1)) (elemento naturales (- k 1))) = (+ 1 (elemento naturales (- k 1)))" ; ⇒ propiedad ya probada
; La tabla B, en la posición k − 1.
"(+ 1 (elemento naturales (- k 1))) = (+ 1 (- k 1))"                       ; ⇒ hipótesis inductiva
; La posición anterior tiene su número.
"(+ 1 (elemento naturales (- k 1))) = (+ 1 (elemento naturales k))"        ; ⇒ no vale
; Correría una posición: el elemento k de naturales no es 1 más que sí mismo. La hipótesis habla de la posición k − 1.
"(+ 1 (- k 1)) = k"                                                        ; ⇒ aritmética
; Sumar 1 y restar 1.
;;; clasificar
; E. fibonacci, del ejercicio 6-3-02, tiene los números de Fibonacci:
; (elemento fibonacci k) = (numero-de-fibonacci k), por inducción completa
; sobre k. Hay dos casos base, k = 0 y k = 1; en el paso, k es mayor que 1,
; y la hipótesis supone la propiedad para todas las posiciones menores que
; k, en particular para k − 1 y k − 2.
; opciones: definición de cabeza, definición de cola, definición de elemento, definición de sumar-flujos, definición de fibonacci, definición de numero-de-fibonacci, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(elemento fibonacci 0) = 0"                                               ; ⇒ definición de fibonacci
; La cabeza de fibonacci es 0, y (numero-de-fibonacci 0) también.
"(elemento fibonacci 1) = (cabeza (cola fibonacci))"                       ; ⇒ definición de elemento
; Dos vueltas de elemento: la cola, y la cabeza de la cola.
"(cabeza (cola fibonacci)) = 1"                                            ; ⇒ definición de fibonacci
; Forzar la primera promesa da el par de 1, y (numero-de-fibonacci 1) es 1.
"(elemento fibonacci k) = (elemento (cola (cola fibonacci)) (- k 2))"      ; ⇒ definición de elemento
; Dos vueltas de elemento, porque k y k − 1 no son 0.
"(cola (cola fibonacci)) = (sumar-flujos fibonacci (cola fibonacci))"      ; ⇒ definición de fibonacci
; Forzar las dos promesas de la definición.
"(elemento (sumar-flujos fibonacci (cola fibonacci)) (- k 2)) = (+ (elemento fibonacci (- k 2)) (elemento (cola fibonacci) (- k 2)))" ; ⇒ propiedad ya probada
; La tabla C, con fibonacci y su cola en el lugar de a y b.
"(elemento (cola fibonacci) (- k 2)) = (elemento fibonacci (- k 3))"       ; ⇒ no vale
; Al revés: la cola está una posición adelantada, y su elemento k − 2 es el k − 1 de fibonacci. Con k = 6, 5 y no 2.
"(elemento (cola fibonacci) (- k 2)) = (elemento fibonacci (- k 1))"       ; ⇒ definición de elemento
; De derecha a izquierda.
"(+ (elemento fibonacci (- k 2)) (elemento fibonacci (- k 1))) = (+ (numero-de-fibonacci (- k 2)) (numero-de-fibonacci (- k 1)))" ; ⇒ hipótesis inductiva
; Las dos posiciones son menores que k: la hipótesis de la inducción completa vale para las dos. La de la inducción común solo daría la de k − 1.
"(+ (numero-de-fibonacci (- k 2)) (numero-de-fibonacci (- k 1))) = (numero-de-fibonacci k)" ; ⇒ definición de numero-de-fibonacci
; La segunda rama, leída de derecha a izquierda, porque k no es menor que 2.
;;; escribir
; Con los testigos del contexto: k es 6, a es (naturales-desde 10), b es
; fibonacci, s da el cuadrado de la posición, x es 100 e i es 4.
; ? Lo que queda de ((resto-de-secuencia (antepuesta x s)) i), escrito como
;   una sola llamada a s.
(s i)
; El resto de una secuencia con x antepuesto es la secuencia: 16. (s (+ i 1)) da 25, y (s (- i 1)), 9.
; ? Lo que queda de (elemento (sumar-flujos a b) k) después de aplicar la
;   definición de elemento y la de sumar-flujos, con la llamada sobre las
;   colas todavía sin reemplazar.
(elemento (sumar-flujos (cola a) (cola b)) (- k 1))
; La posición baja a k − 1 y los flujos pasan a sus colas: 16 + 8 = 24. Si se baja la posición sin pasar a las colas, da 15 + 5 = 20.
; ? Lo que la hipótesis de la inducción completa da para
;   (+ (elemento fibonacci (- k 2)) (elemento fibonacci (- k 1))),
;   escrito con numero-de-fibonacci.
(+ (numero-de-fibonacci (- k 2)) (numero-de-fibonacci (- k 1)))
; 3 + 5 = 8, que es el número de Fibonacci de la posición 6. Una respuesta con k − 1 y k da 5 + 8 = 13.
;;; predecir
; Las propiedades, comprobadas en las primeras posiciones: los flujos no
; se comparan, sus primeros elementos sí.
(equal? (primeros 30 unos) (map (lambda (n) 1) (primeros 30 naturales)))  ; ⇒ #t
; Treinta unos.
(equal? (primeros 30 (sumar-flujos a b))
        (map + (primeros 30 a) (primeros 30 b)))                           ; ⇒ #t
; La tabla C en treinta posiciones.
(equal? (primeros 30 naturales) (primeros 30 (naturales-desde 0)))         ; ⇒ #t
; La tabla D: el flujo de su ecuación y el de naturales-desde coinciden en treinta posiciones.
(equal? (primeros 20 fibonacci)
        (map numero-de-fibonacci (primeros 20 naturales)))                 ; ⇒ #t
; La tabla E en veinte posiciones. Ninguna fila mira la posición 31: un flujo tiene infinitas, y solo la inducción sobre la posición habla de todas.
