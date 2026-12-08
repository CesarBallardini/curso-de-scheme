; fuentes: FRBA08-G4-1.2
;;; propuesto
; A. transformadas-segun: recibe un predicado p, dos funciones f y g y
;    una lista l, y devuelve la lista con f aplicada a los elementos que
;    cumplen p y g aplicada a los demás, con condicional y map.
; B. llevados-a-pares: cada impar pasa al par siguiente, y los pares
;    quedan como están.
; Las notas de un curso van de 1 a 10, y aprueba quien tiene todas sus
; notas de 4 para arriba. Un curso es una lista con las notas de cada
; alumno.
; C. notas-elegidas: de cada alumno, la nota más alta si aprobó, y la
;    más baja si no.
; D. textos-finales: de cada alumno, "aprobó" o "no aprobó".
; Las cuatro, con transformadas-segun.
; (transformadas-segun even? - abs '(4 -3 -2 5))   ; ⇒ (-4 3 2 5)
; (llevados-a-pares '(5 8 11 1 0))                 ; ⇒ (6 8 12 2 0)
; (notas-elegidas '((7 5 9 4) (8 3 6 10)))         ; ⇒ (9 3)

; Las piezas de la sección.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; todos?, de la sección 5.4, y aprobo?, del ejercicio 5-4-10: si todas
; las notas llegan al umbral.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  (todos? (lambda (n) (>= n umbral)) notas))

(define curso '((7 5 9 4) (8 3 6 10) (4 4 5 6) (2 9 7 8)))

; firma: (a -> booleano) (a -> b) (a -> b) (lista-de a) -> (lista-de b)
(define (transformadas-segun p f g l)
  ...)

; firma: (lista-de entero) -> (lista-de entero)
(define (llevados-a-pares l)
  ...)

; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (notas-elegidas curso)
  ...)

; firma: (lista-de (lista-de natural)) -> (lista-de cadena)
(define (textos-finales curso)
  ...)
;;; solucion
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  (todos? (lambda (n) (>= n umbral)) notas))

; La construcción condicional transforma un elemento; map, la lista.
; firma: (a -> booleano) (a -> b) (a -> b) (lista-de a) -> (lista-de b)
(define (transformadas-segun p f g l)
  (map (condicional p f g) l))

; Los impares suman uno; los pares, la identidad.
; firma: (lista-de entero) -> (lista-de entero)
(define (llevados-a-pares l)
  (transformadas-segun odd? (lambda (n) (+ n 1)) identidad l))

; firma: (lista-de natural) -> booleano
(define (aprobado-con-4? notas)
  (aprobo? 4 notas))

; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (notas-elegidas curso)
  (transformadas-segun aprobado-con-4?
                       (lambda (notas) (apply max notas))
                       (lambda (notas) (apply min notas))
                       curso))

; Las dos ramas no miran las notas: son funciones constantes.
; firma: (lista-de (lista-de natural)) -> (lista-de cadena)
(define (textos-finales curso)
  (transformadas-segun aprobado-con-4?
                       (constante "aprobó")
                       (constante "no aprobó")
                       curso))
;;; alternativa con-lambda
; La versión directa: una lambda con un if en cada map, sin condicional.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  (todos? (lambda (n) (>= n umbral)) notas))

; firma: (a -> booleano) (a -> b) (a -> b) (lista-de a) -> (lista-de b)
(define (transformadas-segun p f g l)
  (map (lambda (x) (if (p x) (f x) (g x))) l))

; firma: (lista-de entero) -> (lista-de entero)
(define (llevados-a-pares l)
  (map (lambda (n) (if (odd? n) (+ n 1) n)) l))

; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (notas-elegidas curso)
  (map (lambda (notas)
         (if (aprobo? 4 notas)
             (apply max notas)
             (apply min notas)))
       curso))

; firma: (lista-de (lista-de natural)) -> (lista-de cadena)
(define (textos-finales curso)
  (map (lambda (notas)
         (if (aprobo? 4 notas) "aprobó" "no aprobó"))
       curso))
;;; alternativa la-funcion-elegida
; En notas-elegidas, la condicional elige una función de listas de
; números (max o min), y se le aplica apply a la elegida.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: natural (lista-de natural) -> booleano
(define (aprobo? umbral notas)
  (todos? (lambda (n) (>= n umbral)) notas))

; firma: (a -> booleano) (a -> b) (a -> b) (lista-de a) -> (lista-de b)
(define (transformadas-segun p f g l)
  (map (condicional p f g) l))

; firma: (lista-de entero) -> (lista-de entero)
(define (llevados-a-pares l)
  (transformadas-segun even? identidad (lambda (n) (+ n 1)) l))

; firma: (lista-de natural) -> booleano
(define (aprobado-con-4? notas)
  (aprobo? 4 notas))

; firma: (lista-de (lista-de natural)) -> (lista-de natural)
(define (notas-elegidas curso)
  (map (lambda (notas)
         (apply ((condicional aprobado-con-4? (constante max) (constante min)) notas)
                notas))
       curso))

; firma: (lista-de (lista-de natural)) -> (lista-de cadena)
(define (textos-finales curso)
  (map (condicional aprobado-con-4? (constante "aprobó") (constante "no aprobó"))
       curso))
;;; pruebas
(probar "transformadas-segun: el ejemplo"
        (transformadas-segun even? - abs '(4 -3 -2 5))
        '(-4 3 2 5))
(probar "transformadas-segun: la lista vacía" (transformadas-segun even? - abs '()) '())
(probar "transformadas-segun: todos cumplen"
        (transformadas-segun number? (lambda (n) (* n n)) (lambda (n) 0) '(1 2 3))
        '(1 4 9))
(probar "transformadas-segun: de símbolos a cadenas"
        (transformadas-segun (lambda (s) (eq? s 'sol)) (lambda (s) "SOL") symbol->string
                             '(luna sol mar))
        '("luna" "SOL" "mar"))
(probar "transformadas-segun: f y g de tipos distintos al elemento"
        (transformadas-segun null? (lambda (l) 0) length '((a b) () (c)))
        '(2 0 1))
(probar "llevados-a-pares" (llevados-a-pares '(5 8 11 1 0)) '(6 8 12 2 0))
(probar "llevados-a-pares: negativos" (llevados-a-pares '(-3 -2 -1)) '(-2 -2 0))
(probar "llevados-a-pares: vacía" (llevados-a-pares '()) '())
(probar "llevados-a-pares: solo pares" (llevados-a-pares '(2 4 6)) '(2 4 6))
(probar "notas-elegidas del curso"
        (notas-elegidas '((7 5 9 4) (8 3 6 10) (4 4 5 6) (2 9 7 8)))
        '(9 3 6 2))
(probar "notas-elegidas: un aprobado con una sola nota" (notas-elegidas '((4))) '(4))
(probar "notas-elegidas: un aplazo con una sola nota" (notas-elegidas '((3))) '(3))
(probar "notas-elegidas: curso vacío" (notas-elegidas '()) '())
(probar "notas-elegidas: el 4 aprueba, el 3 no"
        (notas-elegidas '((10 4) (10 3)))
        '(10 3))
(probar "textos-finales del curso"
        (textos-finales '((7 5 9 4) (8 3 6 10) (4 4 5 6) (2 9 7 8)))
        '("aprobó" "no aprobó" "aprobó" "no aprobó"))
(probar "textos-finales: curso vacío" (textos-finales '()) '())
(probar "textos-finales: todos aprobados"
        (textos-finales '((10 9) (4 5 6)))
        '("aprobó" "aprobó"))
;;; escribir
; La firma como una lista citada, con las variables de tipo a, b, c… en
; el orden en que aparecen, cada una tan general como se pueda.
; ? La firma de transformadas-segun.
'((a -> booleano) (a -> b) (a -> b) (lista-de a) -> (lista-de b))
; p, f y g reciben los elementos de l: los tres tienen el mismo tipo de entrada, a. f y g devuelven lo que va en el resultado, y por eso tienen el mismo tipo de salida, b, que puede no ser a: en textos-finales, a es una lista de notas y b, una cadena.
; ? La firma de transformadas-segun cuando g es identidad: la de una función que recibe p, f y l.
'((a -> booleano) (a -> a) (lista-de a) -> (lista-de a))
; identidad devuelve lo mismo que recibe. Como g da elementos del resultado, b tiene que ser a, y entonces f también va de a en a. Es la firma de aplicada-si, de la sección 5.3, sin currificar.
