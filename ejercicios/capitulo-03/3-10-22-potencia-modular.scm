; fuentes: CA-ej-potencia-modular, CA-4.3, CA-4.4, CA-ej-firma-digital, FT98-PS1-T2, ST98-PS2-T3
;;; propuesto
; Todas reciben un módulo m mayor que 1, y devuelven b^n mod m.
; potencia-modular: con la idea de potencia-rapida, tomando el resto
; módulo m después de cada multiplicación, para que los números no
; crezcan.
; producto-por-potencia-modular: a · b^n mod m, iterativa, como
; producto-por-potencia-rapida.
; potencia-modular-iterativa: con producto-por-potencia-modular.
; multiplicaciones-de-potencia-modular-en-arbol: cuántas multiplicaciones
; hace potencia-modular-en-arbol con el exponente n.
; (potencia-modular 2 10 1000) ; ⇒ 24
; (multiplicaciones-de-potencia-modular-en-arbol 4) ; ⇒ 7

; Ya están escritas, del ejemplo 3-10-potencia-rapida.
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero natural -> numero
(define (potencia-rapida b n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-rapida b (quotient n 2))))
        (else (* b (potencia-rapida b (- n 1))))))

; Parte el exponente, pero calcula dos veces la misma mitad.
; firma: natural natural natural -> natural
(define (potencia-modular-en-arbol b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (* (potencia-modular-en-arbol b (quotient n 2) m)
                                 (potencia-modular-en-arbol b (quotient n 2) m))
                              m))
        (else (remainder (* b (potencia-modular-en-arbol b (- n 1) m)) m))))

; firma: natural natural natural -> natural
(define (potencia-modular b n m)
  ...)

; firma: natural natural natural natural -> natural
(define (producto-por-potencia-modular a b n m)
  ...)

; firma: natural natural natural -> natural
(define (potencia-modular-iterativa b n m)
  ...)

; firma: natural -> natural
(define (multiplicaciones-de-potencia-modular-en-arbol n)
  ...)
;;; solucion
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero natural -> numero
(define (potencia-rapida b n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-rapida b (quotient n 2))))
        (else (* b (potencia-rapida b (- n 1))))))

; firma: natural natural natural -> natural
(define (potencia-modular-en-arbol b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (* (potencia-modular-en-arbol b (quotient n 2) m)
                                 (potencia-modular-en-arbol b (quotient n 2) m))
                              m))
        (else (remainder (* b (potencia-modular-en-arbol b (- n 1) m)) m))))

; potencia-rapida, con el resto después de cada multiplicación: la mitad
; se calcula una vez, y cuadrado la usa dos veces.
; firma: natural natural natural -> natural
(define (potencia-modular b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (cuadrado (potencia-modular b (quotient n 2) m)) m))
        (else (remainder (* b (potencia-modular b (- n 1) m)) m))))

; Invariante: (producto-por-potencia-modular a b n m) = a · b^n mod m.
; firma: natural natural natural natural -> natural
(define (producto-por-potencia-modular a b n m)
  (cond ((= n 0) (remainder a m))
        ((even? n) (producto-por-potencia-modular a (remainder (cuadrado b) m) (quotient n 2) m))
        (else (producto-por-potencia-modular (remainder (* a b) m) b (- n 1) m))))

; firma: natural natural natural -> natural
(define (potencia-modular-iterativa b n m)
  (producto-por-potencia-modular 1 b n m))

; La gemela de potencia-modular-en-arbol: con n par, una multiplicación y
; las de las dos mitades, que son iguales.
; firma: natural -> natural
(define (multiplicaciones-de-potencia-modular-en-arbol n)
  (cond ((= n 0) 0)
        ((even? n) (+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient n 2)))))
        (else (+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- n 1))))))
;;; alternativa con-let
; La mitad con let, como en Concrete Abstractions, en lugar de cuadrado.
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero natural -> numero
(define (potencia-rapida b n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-rapida b (quotient n 2))))
        (else (* b (potencia-rapida b (- n 1))))))

; firma: natural natural natural -> natural
(define (potencia-modular-en-arbol b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (* (potencia-modular-en-arbol b (quotient n 2) m)
                                 (potencia-modular-en-arbol b (quotient n 2) m))
                              m))
        (else (remainder (* b (potencia-modular-en-arbol b (- n 1) m)) m))))

; firma: natural natural natural -> natural
(define (potencia-modular b n m)
  (cond ((= n 0) 1)
        ((even? n) (let ((mitad (potencia-modular b (quotient n 2) m)))
                     (remainder (* mitad mitad) m)))
        (else (remainder (* b (potencia-modular b (- n 1) m)) m))))

; firma: natural natural natural natural -> natural
(define (producto-por-potencia-modular a b n m)
  (cond ((= n 0) (remainder a m))
        ((even? n) (producto-por-potencia-modular a (remainder (cuadrado b) m) (quotient n 2) m))
        (else (producto-por-potencia-modular (remainder (* a b) m) b (- n 1) m))))

; firma: natural natural natural -> natural
(define (potencia-modular-iterativa b n m)
  (producto-por-potencia-modular 1 b n m))

; firma: natural -> natural
(define (multiplicaciones-de-potencia-modular-en-arbol n)
  (cond ((= n 0) 0)
        ((even? n) (+ 1 (* 2 (multiplicaciones-de-potencia-modular-en-arbol (quotient n 2)))))
        (else (+ 1 (multiplicaciones-de-potencia-modular-en-arbol (- n 1))))))
;;; pruebas
; Un sistema de firmas en miniatura: el módulo es el producto de dos
; primos, verificar es elevar al cubo, y firmar, elevar a un exponente
; secreto de trece cifras.
(define modulo-publico 2000077000111)
(define exponente-secreto 1333382666715)
(probar "potencia-modular: 2^10 mod 1000" (potencia-modular 2 10 1000) 24)
(probar "potencia-modular: exponente 0" (potencia-modular 5 0 7) 1)
(probar "potencia-modular: como el resto de la potencia"
        (potencia-modular 3 13 7)
        (remainder (potencia-rapida 3 13) 7))
(probar "potencia-modular: las tres últimas cifras de 2^100"
        (potencia-modular 2 100 1000)
        376)
(probar "potencia-modular: exponente de 31 cifras"
        (potencia-modular 7 (expt 10 30) 1000003)
        944884)
(probar "potencia-modular: firmar y verificar"
        (potencia-modular (potencia-modular 4242 exponente-secreto modulo-publico) 3 modulo-publico)
        4242)
(probar "potencia-modular: la firma"
        (potencia-modular 4242 exponente-secreto modulo-publico)
        625861351022)
(probar "producto-por-potencia-modular: el invariante"
        (producto-por-potencia-modular 5 3 13 7)
        (remainder (* 5 (potencia-rapida 3 13)) 7))
(probar "iterativa: 2^10 mod 1000" (potencia-modular-iterativa 2 10 1000) 24)
(probar "iterativa: exponente 0" (potencia-modular-iterativa 5 0 7) 1)
(probar "iterativa: como la recursiva"
        (potencia-modular-iterativa 7 (expt 10 30) 1000003)
        (potencia-modular 7 (expt 10 30) 1000003))
(probar "iterativa: la firma"
        (potencia-modular-iterativa 4242 exponente-secreto modulo-publico)
        625861351022)
(probar "iterativa: como la en árbol"
        (potencia-modular-iterativa 3 1000 7)
        (potencia-modular-en-arbol 3 1000 7))
(probar "en árbol: exponente 0" (multiplicaciones-de-potencia-modular-en-arbol 0) 0)
(probar "en árbol: exponente 4" (multiplicaciones-de-potencia-modular-en-arbol 4) 7)
(probar "en árbol: exponente 13" (multiplicaciones-de-potencia-modular-en-arbol 13) 20)
(probar "en árbol: una potencia de 2 hace 2n - 1"
        (multiplicaciones-de-potencia-modular-en-arbol 1024)
        2047)
(probar "en árbol: entre n y 2n - 1"
        (let ((m (multiplicaciones-de-potencia-modular-en-arbol 1000)))
          (and (<= 1000 m) (<= m 1999)))
        #t)
;;; contexto
(define (cuadrado x)
  (* x x))

(define (potencia-modular-en-arbol b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (* (potencia-modular-en-arbol b (quotient n 2) m)
                                 (potencia-modular-en-arbol b (quotient n 2) m))
                              m))
        (else (remainder (* b (potencia-modular-en-arbol b (- n 1) m)) m))))

(define (multiplicaciones-de-potencia-rapida n)
  (cond ((= n 0) 0)
        ((even? n) (+ 1 (multiplicaciones-de-potencia-rapida (quotient n 2))))
        (else (+ 1 (multiplicaciones-de-potencia-rapida (- n 1))))))
;;; predecir
(remainder (* 123456789 987654321) 1000)      ; ⇒ 269
; Las tres últimas cifras de un producto solo dependen de las tres últimas cifras de cada factor.
(remainder (* 789 321) 1000)                   ; ⇒ 269
; El mismo resto con factores mucho más chicos: por eso se puede tomar el resto después de cada multiplicación.
(potencia-modular-en-arbol 3 13 7)             ; ⇒ 3
; 3^13 = 1594323, y 1594323 = 7 · 227760 + 3.
(remainder (expt 3 13) 7)                      ; ⇒ 3
; El mismo valor: la versión en árbol es correcta, aunque lenta.
(multiplicaciones-de-potencia-rapida 1000)     ; ⇒ 15
; La potencia modular rápida hace las mismas multiplicaciones que potencia-rapida: tomar el resto no agrega ninguna.
(multiplicaciones-de-potencia-rapida 1333382666715) ; ⇒ 65
; El exponente secreto tiene 41 cifras binarias y 25 unos: 40 + 25 multiplicaciones, para un número de más de un billón.
;;; clasificar
; ¿Cómo crece el tiempo (las multiplicaciones) de cada versión, según el exponente n?
; opciones: constante, logarítmico, lineal, exponencial
"Multiplicar b por la potencia de n - 1, recursiva." ; ⇒ lineal
; n multiplicaciones.
"La misma, iterativa, con un acumulador." ; ⇒ lineal
; También n: el acumulador ahorra espacio, no multiplicaciones.
"potencia-modular-en-arbol" ; ⇒ lineal
; Entre n y 2n - 1: parte el exponente, pero calcula dos veces cada mitad.
"potencia-modular" ; ⇒ logarítmico
; Con una sola mitad, a lo sumo dos multiplicaciones por cifra binaria de n.
"potencia-modular-iterativa" ; ⇒ logarítmico
; Las mismas multiplicaciones, sin nada pendiente.
;;; clasificar
; ¿Y el espacio, las multiplicaciones que quedan pendientes en el punto más profundo?
; opciones: constante, logarítmico, lineal, exponencial
"Multiplicar b por la potencia de n - 1, recursiva." ; ⇒ lineal
; Quedan n multiplicaciones pendientes: con un exponente de trece cifras, no alcanza la memoria.
"La misma, iterativa, con un acumulador." ; ⇒ constante
; No queda nada pendiente; pero tarda n pasos.
"potencia-modular-en-arbol" ; ⇒ logarítmico
; La profundidad del árbol: cada dos niveles, el exponente se parte por la mitad.
"potencia-modular" ; ⇒ logarítmico
; La misma profundidad.
"potencia-modular-iterativa" ; ⇒ constante
; Lo pendiente viaja en a: logarítmica en tiempo, constante en espacio.
