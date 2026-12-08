; fuentes: COMP210-S03-Ex2-2, PY-fa17-lab13.compose-all, CS2500-F14-Ex2-4b
;;; propuesto
; plegar-derecha, plegar-izquierda, componer y elevada ya están
; escritas. Ninguna de las tres funciones se llama a sí misma: cada una
; es un solo plegado.
; A. encadenada: recibe una lista de funciones de un argumento y
;    devuelve la función que las aplica en orden: primero la primera,
;    al resultado la segunda, y así. Con la lista vacía, la función que
;    devuelve su argumento sin cambios.
; B. suma-de-valores-en: la suma de los valores de las funciones de fs
;    en x, sin apply.
; C. suma-de-funciones: la función que en x vale la suma de los valores
;    de las funciones de fs en x.
; ((encadenada (list cdr car)) '(1 2 3))               ; ⇒ 2
; (suma-de-valores-en (list abs - (lambda (x) (* 3 x))) -5) ; ⇒ -5
; ((suma-de-funciones (list abs -)) -3)                ; ⇒ 6

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  ...)

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  ...)

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; Cada función f se aplica antes que la cadena del resto: va a la
; derecha de componer. La cadena de ninguna es la identidad.
; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (plegar-derecha (lambda (f resto) (componer resto f))
                  (lambda (x) x)
                  fs))

; Cada función suma su valor en x a lo que dieron las demás.
; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (plegar-derecha (lambda (f suma) (+ (f x) suma)) 0 fs))

; La operación es la suma de dos funciones, y la suma de ninguna es la
; función que vale 0 en todas partes.
; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (plegar-derecha (elevada +) (lambda (x) 0) fs))
;;; alternativa con-plegar-izquierda
; Por la izquierda, lo acumulado es la cadena de las funciones ya
; pasadas, y la nueva se aplica después: va a la izquierda de componer.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (plegar-izquierda (lambda (hecha f) (componer f hecha))
                    (lambda (x) x)
                    fs))

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (plegar-izquierda (lambda (suma f) (+ suma (f x))) 0 fs))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (plegar-izquierda (elevada +) (lambda (x) 0) fs))
;;; alternativa con-voltear
; La lambda de la solución es componer con los argumentos dados vuelta:
; (voltear componer), de la sección 5.3. La suma de los valores, como
; tubería: map de los valores y un plegado con +.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (plegar-derecha (voltear componer) (lambda (x) x) fs))

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (plegar-derecha + 0 (map (lambda (f) (f x)) fs)))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (lambda (x) (suma-de-valores-en fs x)))
;;; alternativa con-recursion
; Las tres con su propia recursión, como en la sección 5.5: la forma de
; plegar-derecha, escrita a mano. Pasan las mismas pruebas.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (if (null? fs)
      (lambda (x) x)
      (componer (encadenada (cdr fs)) (car fs))))

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (if (null? fs)
      0
      (+ ((car fs) x) (suma-de-valores-en (cdr fs) x))))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (if (null? fs)
      (lambda (x) 0)
      ((elevada +) (car fs) (suma-de-funciones (cdr fs)))))
;;; pruebas
(probar "A: car después de cdr" ((encadenada (list cdr car)) '(1 2 3)) 2)
(probar "A: cdr después de car" ((encadenada (list car cdr)) '((1 2) 3)) '(2))
(probar "A: sin funciones, la identidad" ((encadenada '()) 'colcha) 'colcha)
(probar "A: una sola función" ((encadenada (list abs)) -7) 7)
(probar "A: el orden importa"
        (list ((encadenada (list (lambda (x) (+ x 1)) (lambda (x) (* x x)))) 3)
              ((encadenada (list (lambda (x) (* x x)) (lambda (x) (+ x 1)))) 3))
        '(16 10))
(probar "A: tres funciones" ((encadenada (list - abs (lambda (x) (* 10 x)))) 4) 40)
(probar "A: devuelve un procedimiento" (procedure? (encadenada (list car))) #t)
(probar "A: dos cadenas a la vez"
        (let ((f (encadenada (list cdr cdr car))) (g (encadenada (list reverse car))))
          (list (f '(a b c d)) (g '(a b c d))))
        '(c d))

(probar "B: tres funciones" (suma-de-valores-en (list abs - (lambda (x) (* 3 x))) -5) -5)
(probar "B: ninguna suma 0" (suma-de-valores-en '() 9) 0)
(probar "B: una sola" (suma-de-valores-en (list (lambda (x) (* x x))) 6) 36)
(probar "B: sobre una lista" (suma-de-valores-en (list length car cadr) '(4 10)) 16)
(probar "B: racionales" (suma-de-valores-en (list (lambda (x) (/ x 2)) (lambda (x) (/ x 3))) 1) 5/6)

(probar "C: se anulan" ((suma-de-funciones (list abs -)) 5) 0)
(probar "C: el doble del valor absoluto" ((suma-de-funciones (list abs -)) -3) 6)
(probar "C: ninguna vale 0" ((suma-de-funciones '()) 7) 0)
(probar "C: tres funciones" ((suma-de-funciones (list abs - (lambda (x) (* x x)))) -3) 15)
(probar "C: sobre listas" ((suma-de-funciones (list length length car)) '(5 1)) 9)
(probar "C: dos a la vez"
        (let ((f (suma-de-funciones (list abs -)))
              (g (suma-de-funciones (list (lambda (x) (* x x)) (lambda (x) (* x x))))))
          (list (f -2) (g -2)))
        '(4 8))
;;; contexto
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: numero -> numero
(define (doble x)
  (* 2 x))
;;; predecir
((plegar-derecha componer (lambda (x) x) (list sucesor doble)) 5) ; ⇒ 11
; Es la compuesta del ejemplo 5-6-plegar-derecha: sucesor de doble de 5. La última función se aplica primero.
((plegar-derecha componer (lambda (x) x) (list doble sucesor)) 5) ; ⇒ 12
; Con el orden de la lista dado vuelta, primero sucesor (6) y después doble.
((plegar-izquierda componer (lambda (x) x) (list sucesor doble)) 5) ; ⇒ 11
; Por la izquierda sale ((identidad ∘ sucesor) ∘ doble), la misma función: componer es asociativa y la identidad es su neutro, así que la dirección del plegado no cambia nada. Lo que cambia el orden es el lugar de cada función en componer.
((plegar-derecha componer (lambda (x) x) '()) 5) ; ⇒ 5
; Sin funciones queda el valor inicial, la identidad.
(plegar-derecha componer (lambda (x) x) (list sucesor doble)) ; ⇒ procedimiento
; El plegado de una lista de funciones con componer da una función; todavía no se aplicó a nada.
((plegar-derecha componer 0 (list sucesor doble)) 5) ; ⇒ error
; El valor inicial equivocado: 0 es el neutro de la suma, no el de la composición. La cadena termina aplicando 0, que no es un procedimiento.
