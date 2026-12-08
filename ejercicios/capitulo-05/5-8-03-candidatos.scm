; fuentes: Q1-19, Q1-20, Q1-21, Q1-22, Q1-23
; Candidatos para el caso recursivo de repetida, en el hueco de
;   (define (repetida f n)
;     (if (= n 0)
;         identidad
;         <hueco>))
; Después, dos candidatos equivocados, aplicados.
;;; contexto
; componer, de la sección 5.5, e identidad, de la sección 5.7.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: numero -> numero
(define (cuadrado x)
  (* x x))
;;; clasificar
; correcto: (repetida f n) aplica f n veces, y f se aplica después de
; las n - 1 veces. orden invertido: también aplica f n veces, pero f se
; aplica antes de las n - 1 veces. valor equivocado: no da un error, pero
; ((repetida cuadrado 3) 2) no da 256. error: ((repetida cuadrado 3) 2)
; da un error.
; opciones: correcto, orden invertido, valor equivocado, error
(lambda (x) (f ((repetida f (- n 1)) x)))      ; ⇒ correcto
; La función que recibe x, le aplica f n - 1 veces y después una vez más: n veces. Es la alternativa con-lambda del ★ 5-8-01.
(lambda (x) ((repetida f (- n 1)) (f x)))      ; ⇒ orden invertido
; Primero f, después las n - 1 veces. Da el mismo valor, porque f compuesta consigo misma no depende del orden: f después de f n - 1 veces y f n - 1 veces después de f son las dos f n veces.
(lambda (x) (componer f (repetida f (- n 1)))) ; ⇒ valor equivocado
; componer ya devuelve la función: envolverla en una lambda hace una función que recibe x, no lo usa, y devuelve otra función. ((repetida cuadrado 3) 2) da un procedimiento, no 256.
((repetida f (- n 1)) (f x))                   ; ⇒ error
; Aquí no hay ninguna lambda que reciba x: x es una variable libre, y la evaluación se detiene con «variable no definida» en cuanto n no es 0.
(componer f (repetida f (- n 1)))              ; ⇒ correcto
; La solución del ★ 5-8-01: f después de n - 1 veces f, sin nombrar el argumento.
(componer (repetida f (- n 1)) f)              ; ⇒ orden invertido
; La alternativa f-primero del ★: las n - 1 veces después de f.
(f (repetida f (- n 1)))                       ; ⇒ error
; f se aplica a una función: (cuadrado (repetida cuadrado 2)) intenta multiplicar un procedimiento por sí mismo.
(lambda (x) (f (repetida f (- n 1) x)))        ; ⇒ error
; repetida recibe dos argumentos y aquí recibe tres: la versión repetida de dos argumentos es version-repetida, del ejemplo 5-8-version-repetida.
(repetida (componer f f) (- n 1))              ; ⇒ valor equivocado
; Cada llamada duplica la función y resta uno a n, hasta n = 0, que da identidad: el resultado es siempre la identidad, y ((repetida cuadrado 3) 2) da 2. La alternativa por-mitades del ★ divide n por 2, no le resta 1.
(componer f f)                                 ; ⇒ valor equivocado
; f dos veces, cualquiera sea n: da 16, el cuadrado del cuadrado de 2.
(lambda (x) ((componer f (repetida f (- n 1))) x))
                                               ; ⇒ correcto
; La composición, aplicada a x dentro de una lambda que recibe x: la misma función que la composición sola.
;;; predecir
; Cada candidato equivocado, con su propio nombre.
(define (repetida-sin-aplicar f n)
  (if (= n 0)
      identidad
      (lambda (x) (componer f (repetida-sin-aplicar f (- n 1))))))
((repetida-sin-aplicar cuadrado 0) 2)          ; ⇒ 2
; Con n = 0 no se llega al hueco: es la identidad.
((repetida-sin-aplicar cuadrado 3) 2)          ; ⇒ procedimiento
; El 2 entra en una lambda que no lo usa, y sale la composición.
(((repetida-sin-aplicar cuadrado 1) 2) 5)      ; ⇒ 25
; La composición que sale es cuadrado después de la identidad: aplicada a 5, da 25. El 2 se perdió.
(define (repetida-de-a-pares f n)
  (if (= n 0)
      identidad
      (repetida-de-a-pares (componer f f) (- n 1))))
((repetida-de-a-pares cuadrado 3) 2)           ; ⇒ 2
; Tres llamadas, con cuadrado compuesto dos, cuatro y ocho veces, y la última da identidad.
((repetida-de-a-pares (lambda (x) (+ x 1)) 10) 0)
                                               ; ⇒ 0
; Siempre la identidad: n baja de a uno hasta 0, y en 0 la función acumulada se descarta.
