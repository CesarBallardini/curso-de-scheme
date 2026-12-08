; fuentes: FRSF-guia2-ej27, L7-ej12, 61A-H2.1f, UA06-C2-E7, PY-sp23-lab11.repeat, PY-fa19-lab11.apply-many, UA-P05-E1a, MITP-ps2cnt-T2.4, FA02-Q1-1
;;; propuesto
; repetida recibe una función f de un argumento y un natural n, y
; devuelve la función que aplica f n veces. Escribirla con componer, sin
; nombrar el argumento de la función que se devuelve: aplicar f cero
; veces es la identidad.
; ((repetida (lambda (x) (* 2 x)) 3) 1)        ; ⇒ 8
; ((repetida cdr 2) '(a b c d))                ; ⇒ (c d)
; ((repetida car 0) 'sol)                      ; ⇒ sol

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.7.
; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  ...)
;;; solucion
; Cero veces es la identidad; n veces es f después de n - 1 veces.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (if (= n 0)
      identidad
      (componer f (repetida f (- n 1)))))
;;; alternativa f-primero
; n veces es también n - 1 veces después de f: f se aplica primero.
; Como f conmuta consigo misma, da lo mismo.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (if (= n 0)
      identidad
      (componer (repetida f (- n 1)) f)))
;;; alternativa con-lambda
; La versión de primer orden: la función que se devuelve nombra su
; argumento y aplica f al resultado de las n - 1 veces.
; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (if (= n 0)
      (lambda (x) x)
      (lambda (x) (f ((repetida f (- n 1)) x)))))
;;; alternativa con-version-repetida
; La del ejemplo 5-8-version-repetida: un procedimiento de dos
; argumentos, nombrado con un define interno, al que se le fija n.
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))
;;; alternativa por-mitades
; Con n par, f n veces es (f compuesta consigo misma) n/2 veces: la
; cantidad de composiciones crece como el logaritmo de n.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (cond ((= n 0) identidad)
        ((even? n) (repetida (componer f f) (quotient n 2)))
        (else (componer f (repetida f (- n 1))))))
;;; pruebas
(probar "el doble tres veces" ((repetida (lambda (x) (* 2 x)) 3) 1) 8)
(probar "cero veces es la identidad" ((repetida car 0) 'sol) 'sol)
(probar "una vez es la función" ((repetida (lambda (x) (- x 7)) 1) 10) 3)
(probar "cdr dos veces" ((repetida cdr 2) '(a b c d)) '(c d))
(probar "el cuadrado dos veces" ((repetida (lambda (x) (* x x)) 2) 5) 625)
(probar "el sucesor mil veces" ((repetida (lambda (n) (+ n 1)) 1000) 0) 1000)
(probar "cadenas" ((repetida (lambda (s) (string-append s "ja")) 3) "") "jajaja")
(probar "devuelve un procedimiento" (procedure? (repetida abs 4)) #t)
(probar "dos a la vez"
        (let ((f (repetida (lambda (x) (+ x 1)) 2))
              (g (repetida (lambda (x) (* x 10)) 3)))
          (list (f 0) (g 1) (f 5)))
        '(2 1000 7))
(probar "el doble más uno, tres veces"
        ((repetida (lambda (x) (+ (* 2 x) 1)) 3) 0)
        7)
(probar "m veces después de n veces es m + n veces"
        (let ((f (repetida (lambda (x) (+ x 1)) 4))
              (g (repetida (lambda (x) (+ x 1)) 3)))
          (f (g 0)))
        7)
(probar "n veces de m veces es m · n veces"
        ((repetida (repetida (lambda (x) (+ x 1)) 3) 4) 0)
        12)
(probar "con map" (map (repetida (lambda (x) (* 3 x)) 2) '(1 2 3)) '(9 18 27))
(probar-error "no se aplica a lo que no es función" ((repetida 5 2) 1))
;;; contexto
; repetida como en el ejemplo 5-8-version-repetida, y dos funciones de
; números.
; firma: (a -> a) -> (a natural -> a)
(define (version-repetida f)
  (define (aplicada x n)
    (if (= n 0)
        x
        (aplicada (f x) (- n 1))))
  aplicada)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x) ((version-repetida f) x n)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))
;;; predecir
((repetida cuadrado 2) 3)                      ; ⇒ 81
; El cuadrado de 3 es 9, y el de 9, 81.
((repetida cuadrado 3) 2)                      ; ⇒ 256
; 2, 4, 16, 256: el exponente se duplica en cada vuelta, 2 a la 2³.
((repetida cuadrado 0) 7)                      ; ⇒ 7
; Cero veces: el valor queda como estaba.
(repetida cuadrado 2)                          ; ⇒ procedimiento
; Sin aplicarla a nada, repetida devuelve una función.
((repetida sucesor 5) 10)                      ; ⇒ 15
; Sumar uno cinco veces es sumar cinco.
((repetida (repetida sucesor 3) 4) 0)          ; ⇒ 12
; La función repetida es «sumar 3», y repetida cuatro veces suma 12: las veces se multiplican.
((repetida (repetida cuadrado 2) 2) 2)         ; ⇒ 65536
; Elevar a la cuarta, dos veces: 2 a la 4 es 16, y 16 a la 4 es 65536.
((repetida cuadrado 2) '(3))                   ; ⇒ error
; El cuadrado de una lista es un error: * recibe números.
