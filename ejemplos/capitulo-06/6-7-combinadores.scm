; fuentes: —
; Los combinadores con nombre, como lambda de Scheme de un parámetro,
; currificadas como los términos. Cada uno se prueba con símbolos o con
; números que dejan ver qué hace con sus argumentos.

; I, la identidad: devuelve lo que recibe.
; firma: a -> a
(define i
  (lambda (x) x))

(i 'hola)                                      ; ⇒ hola

; K, la constante: recibe x y devuelve la función que siempre da x.
; Es el verdadero de la sección 6.6.
; firma: a -> (b -> a)
(define k
  (lambda (x) (lambda (y) x)))

((k 'lluvia) 'sol)                             ; ⇒ lluvia

; K aplicado a I descarta el primer argumento y devuelve el segundo:
; es el falso de la sección 6.6.
; firma: a -> (b -> b)
(define ki
  (k i))

((ki 'lluvia) 'sol)                            ; ⇒ sol

; S reparte su tercer argumento entre los dos primeros, y aplica el
; primer resultado al segundo.
; firma: (a -> (b -> c)) -> ((a -> b) -> (a -> c))
(define s
  (lambda (x) (lambda (y) (lambda (z) ((x z) (y z))))))

(((s k) k) 'hola)                              ; ⇒ hola
(((s k) i) 'hola)                              ; ⇒ hola

; B compone: aplica g y después f.
; firma: (b -> c) -> ((a -> b) -> (a -> c))
(define b
  (lambda (f) (lambda (g) (lambda (x) (f (g x))))))

(((b car) cdr) '(10 20 30))                    ; ⇒ 20

; B se puede armar con S y K, sin escribir ninguna lambda: S (K S) K.
(((((s (k s)) k) car) cdr) '(10 20 30))        ; ⇒ 20

; C intercambia los dos argumentos de una función currificada.
; firma: (a -> (b -> c)) -> (b -> (a -> c))
(define c
  (lambda (f) (lambda (x) (lambda (y) ((f y) x)))))

; firma: numero -> (numero -> numero)
(define resta
  (lambda (m) (lambda (n) (- m n))))

((resta 10) 1)                                 ; ⇒ 9
(((c resta) 10) 1)                             ; ⇒ -9

; C aplicado a K da otra vez KI: K elige el primero, y con los
; argumentos cambiados de lugar, elige el segundo.
(((c k) 'lluvia) 'sol)                         ; ⇒ sol

; W duplica: le da dos veces el mismo argumento a una función
; currificada. Con el producto, da el cuadrado.
; firma: (a -> (a -> b)) -> (a -> b)
(define w
  (lambda (f) (lambda (x) ((f x) x))))

; firma: numero -> (numero -> numero)
(define producto
  (lambda (m) (lambda (n) (* m n))))

((w producto) 7)                               ; ⇒ 49
((w resta) 7)                                  ; ⇒ 0

; ω, la autoaplicación: aplica su argumento a sí mismo. Aplicada a I da
; I; aplicada a K da una función que descarta un argumento y devuelve K.
; Sin firma: su argumento tendría que ser del tipo de las funciones que
; se reciben a sí mismas, y ese tipo no existe (recuadro de la sección).
(define omega
  (lambda (x) (x x)))

((omega i) 'hola)                              ; ⇒ hola
((((omega k) 'descartado) 'lluvia) 'sol)       ; ⇒ lluvia

; Z, el combinador de punto fijo que corre en Scheme (ejemplo
; 6-7-combinador-y).
; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

((z (lambda (suma)
      (lambda (n)
        (if (= n 0) 0 (+ n (suma (- n 1)))))))
 100)                                          ; ⇒ 5050

; Ω, Y y Θ no terminan en Scheme cuando se aplican: van como datos.
; Ω = (ω ω), Y = λf.(λx.(f (x x)) λx.(f (x x))),
; Θ = (λx.λy.(y ((x x) y)) λx.λy.(y ((x x) y))).
'((λ x (x x)) (λ x (x x)))                     ; ⇒ ((λ x (x x)) (λ x (x x)))
'(λ f ((λ x (f (x x))) (λ x (f (x x)))))       ; ⇒ (λ f ((λ x (f (x x))) (λ x (f (x x)))))
'((λ x (λ y (y ((x x) y)))) (λ x (λ y (y ((x x) y)))))   ; ⇒ ((λ x (λ y (y ((x x) y)))) (λ x (λ y (y ((x x) y)))))
