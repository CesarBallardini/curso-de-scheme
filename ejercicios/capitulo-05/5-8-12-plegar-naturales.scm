; fuentes: COMP210-S03-HW8-4, COMP210-S03-Ex3-1
;;; propuesto
; Un natural es 0 o el sucesor de otro natural (sección 2.5).
; A. plegar-natural: en 0 da inicial; en n, combina n con el plegado de
;    n - 1, con f: (f n (f (- n 1) ... (f 1 inicial))).
;    (plegar-natural list 'fin 2)                ; ⇒ (2 (1 fin))
; B. plegar-natural-izquierda: f recibe lo acumulado y el natural, y el
;    proceso es iterativo: (f (... (f (f inicial n) (- n 1)) ...) 1).
;    (plegar-natural-izquierda list 'ini 2)      ; ⇒ ((ini 2) 1)
; C. Con ellas, sin recursión: factorial y suma-hasta, la suma de 1 a n,
;    y uno-hasta, la lista de 1 a n.
;    (uno-hasta 4)                               ; ⇒ (1 2 3 4)
; D. repetida, la función que aplica f n veces, con plegar-natural,
;    componer e identidad, sin recursión.
;    ((repetida (lambda (x) (* 2 x)) 3) 1)       ; ⇒ 8

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.7.
; firma: a -> a
(define (identidad x)
  x)

; firma: (natural-positivo b -> b) b natural -> b
(define (plegar-natural f inicial n)
  ...)

; firma: (b natural-positivo -> b) b natural -> b
(define (plegar-natural-izquierda f inicial n)
  ...)

; firma: natural -> natural-positivo
(define (factorial n)
  ...)

; firma: natural -> natural
(define (suma-hasta n)
  ...)

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  ...)

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; La plantilla de los naturales, con el caso 0 y la combinación como
; argumentos.
; firma: (natural-positivo b -> b) b natural -> b
(define (plegar-natural f inicial n)
  (if (= n 0)
      inicial
      (f n (plegar-natural f inicial (- n 1)))))

; Lo acumulado viaja como argumento: la llamada recursiva es de cola.
; firma: (b natural-positivo -> b) b natural -> b
(define (plegar-natural-izquierda f inicial n)
  (if (= n 0)
      inicial
      (plegar-natural-izquierda f (f inicial n) (- n 1))))

; firma: natural -> natural-positivo
(define (factorial n)
  (plegar-natural * 1 n))

; firma: natural -> natural
(define (suma-hasta n)
  (plegar-natural + 0 n))

; Por izquierda, el último en agregarse adelante es el 1.
; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (plegar-natural-izquierda (lambda (l k) (cons k l)) '() n))

; El natural k no se usa: cada vuelta agrega una f a la composición.
; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (plegar-natural (lambda (k g) (componer f g)) identidad n))
;;; alternativa por-izquierda
; Las de C y D con el plegado por izquierda: el producto y la suma dan
; lo mismo en cualquier orden, y la composición de f consigo misma
; también. uno-hasta, por derecha, agrega cada k al final.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (natural-positivo b -> b) b natural -> b
(define (plegar-natural f inicial n)
  (if (= n 0)
      inicial
      (f n (plegar-natural f inicial (- n 1)))))

; Con un let con nombre: el mismo proceso iterativo.
; firma: (b natural-positivo -> b) b natural -> b
(define (plegar-natural-izquierda f inicial n)
  (let vuelta ((acumulado inicial) (k n))
    (if (= k 0)
        acumulado
        (vuelta (f acumulado k) (- k 1)))))

; firma: natural -> natural-positivo
(define (factorial n)
  (plegar-natural-izquierda * 1 n))

; firma: natural -> natural
(define (suma-hasta n)
  (plegar-natural-izquierda + 0 n))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (plegar-natural (lambda (k l) (append l (list k))) '() n))

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (plegar-natural-izquierda (lambda (g k) (componer g f)) identidad n))
;;; alternativa plegando-el-valor
; repetida sin componer: la función devuelta recibe x y pliega los
; naturales con x como valor inicial; cada vuelta aplica f una vez más.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (natural-positivo b -> b) b natural -> b
(define (plegar-natural f inicial n)
  (if (= n 0)
      inicial
      (f n (plegar-natural f inicial (- n 1)))))

; firma: (b natural-positivo -> b) b natural -> b
(define (plegar-natural-izquierda f inicial n)
  (if (= n 0)
      inicial
      (plegar-natural-izquierda f (f inicial n) (- n 1))))

; firma: natural -> natural-positivo
(define (factorial n)
  (plegar-natural * 1 n))

; firma: natural -> natural
(define (suma-hasta n)
  (plegar-natural + 0 n))

; firma: natural -> (lista-de natural-positivo)
(define (uno-hasta n)
  (plegar-natural-izquierda (lambda (l k) (cons k l)) '() n))

; firma: (a -> a) natural -> (a -> a)
(define (repetida f n)
  (lambda (x)
    (plegar-natural (lambda (k resto) (f resto)) x n)))
;;; pruebas
(probar "A: con list, el anidamiento" (plegar-natural list 'fin 3) '(3 (2 (1 fin))))
(probar "A: con cons, de n a 1" (plegar-natural cons '() 4) '(4 3 2 1))
(probar "A: con la resta" (plegar-natural - 0 4) 2)
(probar "A: en 0 da inicial" (plegar-natural + 'nada 0) 'nada)
(probar "A: sin usar el natural" (plegar-natural (lambda (k r) (+ r 2)) 0 5) 10)
(probar "A: con los cuadrados" (plegar-natural (lambda (k r) (+ (* k k) r)) 0 3) 14)
(probar "B: con list, el anidamiento"
        (plegar-natural-izquierda list 'ini 3)
        '(((ini 3) 2) 1))
(probar "B: con la resta" (plegar-natural-izquierda - 0 4) -10)
(probar "B: en 0 da inicial" (plegar-natural-izquierda * 'nada 0) 'nada)
(probar "B: con cons al revés"
        (plegar-natural-izquierda (lambda (l k) (cons k l)) '(fin) 3)
        '(1 2 3 fin))
(probar "B: muchas vueltas" (plegar-natural-izquierda + 0 10000) 50005000)
(probar "C: factorial de 5" (factorial 5) 120)
(probar "C: factorial de 0" (factorial 0) 1)
(probar "C: factorial de 15" (factorial 15) 1307674368000)
(probar "C: suma-hasta 100" (suma-hasta 100) 5050)
(probar "C: suma-hasta 0" (suma-hasta 0) 0)
(probar "C: uno-hasta 5" (uno-hasta 5) '(1 2 3 4 5))
(probar "C: uno-hasta 0" (uno-hasta 0) '())
(probar "D: el doble tres veces" ((repetida (lambda (x) (* 2 x)) 3) 1) 8)
(probar "D: cero veces es la identidad" ((repetida car 0) 'sol) 'sol)
(probar "D: cdr dos veces" ((repetida cdr 2) '(a b c)) '(c))
(probar "D: con cadenas"
        ((repetida (lambda (s) (string-append s "na")) 2) "ba")
        "banana")
(probar "D: devuelve un procedimiento" (procedure? (repetida abs 3)) #t)
(probar "D: dos a la vez"
        (let ((f (repetida (lambda (x) (+ x 1)) 2))
              (g (repetida (lambda (x) (* x 10)) 3)))
          (list (f 0) (g 1) (f 5)))
        '(2 1000 7))
(probar-error "D: f tiene que ser una función" ((repetida 5 2) 1))
