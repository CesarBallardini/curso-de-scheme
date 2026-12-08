; fuentes: CA-5.16, ML-6.44, PY-sp23-lab11.composed, CS2500-F14-Ex2-4a, TSPL-2.6.2, FT98-PS3-T5, CS3-fa04-mt2-P4a, ST98-PS2-T4, FA02-Q1-1, MIC-ej-componer
;;; propuesto
; A. componer: recibe dos funciones de un argumento, f y g, y devuelve la
;    función que aplica primero g y después f al resultado.
; B. Con componer, car y cdr, sin nombrar la lista: sin-los-dos-primeros
;    (la lista sin sus dos primeros elementos, el cddr de R5RS) y tercero
;    (su tercer elemento, el caddr).
; C. autocompuesta: recibe una función f de un argumento y devuelve f
;    compuesta consigo misma, con componer.
; ((componer abs -) 4)                             ; ⇒ 4
; (sin-los-dos-primeros '(a b c d))                ; ⇒ (c d)
; (tercero '(a b c d))                             ; ⇒ c
; ((autocompuesta cdr) '(a b c d))                 ; ⇒ (c d)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define sin-los-dos-primeros
  ...)

; firma: (lista-de a) -> a
(define tercero
  ...)

; firma: (a -> a) -> (a -> a)
(define (autocompuesta f)
  ...)
;;; solucion
; La función que se devuelve recibe x, le aplica g y al resultado, f.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; cddr es cdr después de cdr.
; firma: (lista-de a) -> (lista-de a)
(define sin-los-dos-primeros (componer cdr cdr))

; caddr es car después de cddr.
; firma: (lista-de a) -> a
(define tercero (componer car sin-los-dos-primeros))

; firma: (a -> a) -> (a -> a)
(define (autocompuesta f)
  (componer f f))
;;; alternativa nombrando-los-datos
; Cada función recibe su dato con nombre: la versión de primer orden,
; antes de componer.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-los-dos-primeros l)
  (cdr (cdr l)))

; firma: (lista-de a) -> a
(define (tercero l)
  (car (cdr (cdr l))))

; autocompuesta es dos-veces, del ejemplo 5-1-dos-veces.
; firma: (a -> a) -> (a -> a)
(define (autocompuesta f)
  (lambda (x) (f (f x))))
;;; alternativa tres-funciones
; tercero también es car después de cdr después de cdr: dos componer
; anidados. Da lo mismo cuál par se compone primero.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (lista-de a) -> (lista-de a)
(define sin-los-dos-primeros (componer cdr cdr))

; firma: (lista-de a) -> a
(define tercero (componer (componer car cdr) cdr))

; firma: (a -> a) -> (a -> a)
(define (autocompuesta f)
  (componer f f))
;;; pruebas
(probar "A: el ejemplo" ((componer abs -) 4) 4)
(probar "A: la de la derecha va primero"
        (list ((componer (lambda (x) (* x 10)) (lambda (x) (+ x 1))) 2)
              ((componer (lambda (x) (+ x 1)) (lambda (x) (* x 10))) 2))
        '(30 21))
(probar "A: car después de cdr" ((componer car cdr) '(sol luna mar)) 'luna)
(probar "A: de cadenas a números" ((componer even? string-length) "mate") #t)
(probar "A: da un procedimiento" (procedure? (componer car cdr)) #t)
(probar "A: dos composiciones a la vez"
        (let ((f (componer length cdr)) (g (componer list length)))
          (list (f '(a b c)) (g '(a b c))))
        '(2 (3)))
(probar-error "A: recibe dos funciones" (componer car))
(probar "B: sin-los-dos-primeros" (sin-los-dos-primeros '(a b c d)) '(c d))
(probar "B: sin-los-dos-primeros de dos" (sin-los-dos-primeros '(1 2)) '())
(probar "B: igual que cddr" (sin-los-dos-primeros '((1) (2) (3))) (cddr '((1) (2) (3))))
(probar-error "B: de uno solo, un error" (sin-los-dos-primeros '(1)))
(probar "B: tercero" (tercero '(a b c d)) 'c)
(probar "B: tercero de listas" (tercero '((1 2) (3) (4 5))) '(4 5))
(probar "B: igual que caddr" (tercero '(x y z)) (caddr '(x y z)))
(probar-error "B: de dos, un error" (tercero '(a b)))
(probar "C: cdr dos veces" ((autocompuesta cdr) '(a b c d)) '(c d))
(probar "C: abs dos veces" ((autocompuesta abs) -5) 5)
(probar "C: una lambda" ((autocompuesta (lambda (x) (* x 3))) 2) 18)
(probar "C: cadenas" ((autocompuesta (lambda (s) (string-append s "!"))) "hola") "hola!!")
(probar "C: dos a la vez"
        (let ((f (autocompuesta (lambda (x) (+ x 1))))
              (g (autocompuesta (lambda (x) (- x 10)))))
          (list (f 0) (g 0)))
        '(2 -20))
(probar "C: autocompuesta de autocompuesta, cuatro veces"
        (((autocompuesta autocompuesta) (lambda (x) (+ x 1))) 0)
        4)
;;; contexto
; componer, de la parte A (la del ejemplo 5-5-componer), y dos funciones
; de números.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))
;;; predecir
((componer sucesor cuadrado) 3)                ; ⇒ 10
; Primero el cuadrado, 9, y después el sucesor: 10.
((componer cuadrado sucesor) 3)                ; ⇒ 16
; Al revés: primero el sucesor, 4, y después su cuadrado.
(componer cuadrado sucesor)                    ; ⇒ procedimiento
; Sin aplicarla a nada, la composición es una función: componer devuelve una lambda.
((componer sucesor sucesor) 3)                 ; ⇒ 5
; Una función compuesta consigo misma: dos veces el sucesor.
((componer car cdr) '(a b c))                  ; ⇒ b
; El car del cdr: el segundo.
((componer cdr car) '(a b c))                  ; ⇒ error
; Primero car, que da el símbolo a, y después (cdr 'a), que es un error.
((componer cdr car) '((a b) c))                ; ⇒ (b)
; Ahora el car es la lista (a b), y su cdr es (b).
((componer sucesor length) '(x y))             ; ⇒ 3
; length da 2, y sucesor, 3.
((componer length sucesor) '(x y))             ; ⇒ error
; Primero sucesor, que intenta sumar 1 a una lista.
((componer list sucesor) 4)                    ; ⇒ (5)
; list de un argumento arma una lista de un elemento.
(componer 3 4)                                 ; ⇒ procedimiento
; componer no aplica nada al recibir sus argumentos: arma la lambda, que guarda 3 y 4 sin mirarlos.
((componer 3 4) 5)                             ; ⇒ error
; Al aplicarla, (4 5) intenta aplicar el número 4.
((componer (lambda (+) (+ 10 4)) (lambda (x) x)) -)
                                               ; ⇒ 6
; La identidad devuelve el procedimiento -, y la primera lambda lo recibe en su parámetro llamado +: (+ 10 4) es ahí (- 10 4).
