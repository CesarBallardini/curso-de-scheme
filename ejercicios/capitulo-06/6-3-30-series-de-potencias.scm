; fuentes: 61A-H11.X1, 6037-rec7, PY-fa19-disc11.exp, ML-7.35, ML-7.36
;;; propuesto
; Una serie de potencias a0 + a1 x + a2 x² + ... es el flujo de sus
; coeficientes a0, a1, a2, ... Todos los coeficientes, exactos.
; A. serie-exponencial: la de e^x, 1, 1, 1/2, 1/6, 1/24, ..., definida a
;    partir de sí misma: e^x es 1 más la integral de e^x.
; B. serie-coseno y serie-seno, cada una a partir de la otra: el seno es
;    la integral del coseno, y el coseno es 1 menos la integral del seno.
; C. producto-de-series: el producto de dos series.
; D. inversa-de-serie: la serie i tal que el producto de s por i es 1,
;    para una s cuyo coeficiente a0 es 1.
; E. aproximaciones-de-exponencial: el flujo de las sumas parciales de la
;    serie de e^x en el punto x: 1, 1 + x, 1 + x + x²/2, ...
;    (primeros 4 (aproximaciones-de-exponencial 1))  ; ⇒ (1 2 5/2 8/3)
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; sumar-flujos, del ejemplo 6-3-implicitos, y multiplicar-flujos, del
; ejemplo 6-3-factoriales.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

(define (multiplicar-flujos a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (multiplicar-flujos (cola a) (cola b)))))

; escalar-flujo, del ejercicio 6-3-06.
(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

; integral-de-serie, del ejercicio 6-3-21: a0/1, a1/2, a2/3, ... Son los
; coeficientes de la integral desde x¹: el término constante se
; antepone aparte.
; firma: (flujo-de numero) -> (flujo-de numero)
(define (integral-de-serie s)
  (let desde ((s s) (k 1))
    (cons (/ (cabeza s) k)
          (delay (desde (cola s) (+ k 1))))))

; sumas-parciales, del ejercicio 6-3-13: s0, s0 + s1, s0 + s1 + s2, ...
; firma: (flujo-de numero) -> (flujo-de numero)
(define (sumas-parciales s)
  (let desde ((s s) (suma (cabeza s)))
    (cons suma (delay (desde (cola s) (+ suma (cabeza (cola s))))))))

; firma: (flujo-de numero)
(define serie-exponencial
  ...)

; firma: (flujo-de numero)
(define serie-coseno
  ...)

; firma: (flujo-de numero)
(define serie-seno
  ...)

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (producto-de-series a b)
  ...)

; firma: (flujo-de numero) -> (flujo-de numero)
(define (inversa-de-serie s)
  ...)

; firma: numero -> (flujo-de numero)
(define (aproximaciones-de-exponencial x)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

(define (multiplicar-flujos a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (multiplicar-flujos (cola a) (cola b)))))

(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

(define (integral-de-serie s)
  (let desde ((s s) (k 1))
    (cons (/ (cabeza s) k)
          (delay (desde (cola s) (+ k 1))))))

(define (sumas-parciales s)
  (let desde ((s s) (suma (cabeza s)))
    (cons suma (delay (desde (cola s) (+ suma (cabeza (cola s))))))))

; e^x = 1 + la integral de e^x.
(define serie-exponencial
  (cons 1 (delay (integral-de-serie serie-exponencial))))

; cos x = 1 - la integral de sen x; sen x = 0 + la integral de cos x.
(define serie-coseno
  (cons 1 (delay (escalar-flujo -1 (integral-de-serie serie-seno)))))

(define serie-seno
  (cons 0 (delay (integral-de-serie serie-coseno))))

; (a0 + x A) · B = a0 B + x (A · B), donde A es la cola de a: el primer
; coeficiente es a0 b0, y el resto es a0 por la cola de b más el
; producto de la cola de a por b.
(define (producto-de-series a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (sumar-flujos (escalar-flujo (cabeza a) (cola b))
                             (producto-de-series (cola a) b)))))

; Con s = 1 + x R, la inversa cumple i = 1 - x (R · i): empieza en 1, y
; su cola es menos el producto de la cola de s por la propia inversa.
(define (inversa-de-serie s)
  (letrec ((inversa
            (cons 1 (delay (escalar-flujo -1 (producto-de-series (cola s) inversa))))))
    inversa))

; Los términos a_k x^k son los coeficientes por las potencias de x; sus
; sumas parciales, las aproximaciones.
(define (aproximaciones-de-exponencial x)
  (letrec ((potencias (cons 1 (delay (escalar-flujo x potencias)))))
    (sumas-parciales (multiplicar-flujos serie-exponencial potencias))))
;;; alternativa con-generadores
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

(define (integral-de-serie s)
  (let desde ((s s) (k 1))
    (cons (/ (cabeza s) k)
          (delay (desde (cola s) (+ k 1))))))

; El coeficiente k es 1/k!: cada uno es el anterior dividido por k.
(define serie-exponencial
  (let desde ((k 0) (coeficiente 1))
    (cons coeficiente (delay (desde (+ k 1) (/ coeficiente (+ k 1)))))))

(define serie-coseno
  (cons 1 (delay (escalar-flujo -1 (integral-de-serie serie-seno)))))

(define serie-seno
  (cons 0 (delay (integral-de-serie serie-coseno))))

; El coeficiente n del producto es la suma de a_i b_(n-i), para i de 0 a
; n. Se leen con elemento, que no arma pares de más.
(define (producto-de-series a b)
  (let desde ((n 0))
    (cons (let suma ((i 0) (total 0))
            (if (> i n)
                total
                (suma (+ i 1) (+ total (* (elemento a i) (elemento b (- n i)))))))
          (delay (desde (+ n 1))))))

(define (inversa-de-serie s)
  (letrec ((inversa
            (cons 1 (delay (escalar-flujo -1 (producto-de-series (cola s) inversa))))))
    inversa))

; Un generador con el término y la suma: el término k + 1 es el k por
; x/(k + 1).
(define (aproximaciones-de-exponencial x)
  (let desde ((k 0) (termino 1) (suma 1))
    (cons suma
          (delay (let ((siguiente (/ (* termino x) (+ k 1))))
                   (desde (+ k 1) siguiente (+ suma siguiente)))))))
;;; pruebas
(probar "los primeros coeficientes de e^x"
        (primeros 7 serie-exponencial)
        '(1 1 1/2 1/6 1/24 1/120 1/720))
(probar "el coeficiente 12 de e^x es 1/12!"
        (elemento serie-exponencial 12)
        1/479001600)
(probar "los coeficientes del seno"
        (primeros 8 serie-seno)
        '(0 1 0 -1/6 0 1/120 0 -1/5040))
(probar "los coeficientes del coseno"
        (primeros 8 serie-coseno)
        '(1 0 -1/2 0 1/24 0 -1/720 0))
(probar "1/(1 - x) al cuadrado: 1, 2, 3, 4, 5"
        (letrec ((unos (cons 1 (delay unos))))
          (primeros 5 (producto-de-series unos unos)))
        '(1 2 3 4 5))
(probar "e^x por e^x es e^(2x): 2^k/k!"
        (primeros 6 (producto-de-series serie-exponencial serie-exponencial))
        '(1 2 2 4/3 2/3 4/15))
(probar "el seno al cuadrado más el coseno al cuadrado es 1"
        (map +
             (primeros 7 (producto-de-series serie-seno serie-seno))
             (primeros 7 (producto-de-series serie-coseno serie-coseno)))
        '(1 0 0 0 0 0 0))
(probar "la inversa de 1/(1 - x) es 1 - x"
        (letrec ((unos (cons 1 (delay unos))))
          (primeros 5 (inversa-de-serie unos)))
        '(1 -1 0 0 0))
(probar "la inversa de e^x es e^(-x)"
        (primeros 6 (inversa-de-serie serie-exponencial))
        '(1 -1 1/2 -1/6 1/24 -1/120))
(probar "la inversa del coseno, la secante"
        (primeros 7 (inversa-de-serie serie-coseno))
        '(1 0 1/2 0 5/24 0 61/720))
(probar "una serie por su inversa da 1"
        (primeros 6 (producto-de-series serie-coseno (inversa-de-serie serie-coseno)))
        '(1 0 0 0 0 0))
(probar "las primeras aproximaciones de e"
        (primeros 5 (aproximaciones-de-exponencial 1))
        '(1 2 5/2 8/3 65/24))
(probar "las aproximaciones de e^2, exactas"
        (primeros 4 (aproximaciones-de-exponencial 2))
        '(1 3 5 19/3))
(probar-aprox "e, con 16 términos"
              (elemento (aproximaciones-de-exponencial 1) 15)
              2.718281828459045
              1e-9)
(probar-aprox "e^(-1), con 19 términos"
              (elemento (aproximaciones-de-exponencial -1) 18)
              0.36787944117144233
              1e-9)
(probar "en x = 0, todas las aproximaciones valen 1"
        (primeros 4 (aproximaciones-de-exponencial 0))
        '(1 1 1 1))
