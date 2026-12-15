; fuentes: MIC-4.3, MIC-4.4
;;; propuesto
; Con el combinador z de la sección, y sin ninguna definición que se
; nombre a sí misma, escribir:
; A. sumatoria, que recibe una función f y devuelve la función que, dado
;    un natural n, da f(0) + f(1) + … + f(n).
; B. sumatoria-con-paso, que recibe f, después un paso p positivo, y
;    devuelve la función que, dado n, da f(n) + f(n - p) + f(n - 2p) + …,
;    con los términos mientras el número no sea negativo.
;    ((sumatoria doble) 4)                      ; ⇒ 20
;    (((sumatoria-con-paso doble) 3) 10)        ; ⇒ 44

; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; firma: numero -> numero
(define doble
  (lambda (x) (* 2 x)))

; firma: (natural -> numero) -> (natural -> numero)
(define sumatoria
  ...)

; firma: (entero -> numero) -> (natural-positivo -> (natural -> numero))
(define sumatoria-con-paso
  ...)
;;; solucion
; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; firma: numero -> numero
(define doble
  (lambda (x) (* 2 x)))

; La fábrica recibe «la sumatoria de f» y la usa para n - 1. f queda
; libre en la fábrica, ligada por la lambda de afuera.
; firma: (natural -> numero) -> (natural -> numero)
(define sumatoria
  (lambda (f)
    (z (lambda (suma)
         (lambda (n)
           (if (= n 0)
               (f 0)
               (+ (f n) (suma (- n 1)))))))))

; El caso base es el primer número negativo: ahí ya no se suma nada.
; firma: (entero -> numero) -> (natural-positivo -> (natural -> numero))
(define sumatoria-con-paso
  (lambda (f)
    (lambda (p)
      (z (lambda (suma)
           (lambda (n)
             (if (< n 0)
                 0
                 (+ (f n) (suma (- n p))))))))))
;;; alternativa una-sola-fabrica
; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; firma: numero -> numero
(define doble
  (lambda (x) (* 2 x)))

; La sumatoria de A es la de B con paso 1: f(n) + f(n - 1) + … + f(0).
; firma: (entero -> numero) -> (natural-positivo -> (natural -> numero))
(define sumatoria-con-paso
  (lambda (f)
    (lambda (p)
      (z (lambda (suma)
           (lambda (n)
             (if (< n 0)
                 0
                 (+ (f n) (suma (- n p))))))))))

; firma: (natural -> numero) -> (natural -> numero)
(define sumatoria
  (lambda (f) ((sumatoria-con-paso f) 1)))
;;; alternativa de-abajo-hacia-arriba
; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; firma: numero -> numero
(define doble
  (lambda (x) (* 2 x)))

; La recursión sube desde 0 hasta n, con el término actual y el tope
; currificados: z arma funciones de un argumento.
; firma: (natural -> numero) -> (natural -> numero)
(define sumatoria
  (lambda (f)
    (lambda (n)
      (((z (lambda (suma)
             (lambda (k)
               (lambda (tope)
                 (if (> k tope)
                     0
                     (+ (f k) ((suma (+ k 1)) tope)))))))
        0)
       n))))

; firma: (entero -> numero) -> (natural-positivo -> (natural -> numero))
(define sumatoria-con-paso
  (lambda (f)
    (lambda (p)
      (z (lambda (suma)
           (lambda (n)
             (if (< n 0)
                 0
                 (+ (f n) (suma (- n p))))))))))
;;; pruebas
(probar "la sumatoria del doble hasta 4"
        ((sumatoria doble) 4)
        20)
(probar "la sumatoria hasta 0 es f(0)"
        ((sumatoria (lambda (x) (+ x 7))) 0)
        7)
(probar "la suma de los cuadrados hasta 10"
        ((sumatoria (lambda (x) (* x x))) 10)
        385)
(probar "con paso 3 desde 10: 10, 7, 4 y 1"
        (((sumatoria-con-paso doble) 3) 10)
        44)
(probar "con un paso que divide: 12, 8, 4 y 0"
        (((sumatoria-con-paso (lambda (x) x)) 4) 12)
        24)
(probar "con paso 1 es la sumatoria"
        (((sumatoria-con-paso doble) 1) 4)
        20)
(probar "con un paso mayor que n: un solo término"
        (((sumatoria-con-paso (lambda (x) (+ x 1))) 9) 5)
        6)
