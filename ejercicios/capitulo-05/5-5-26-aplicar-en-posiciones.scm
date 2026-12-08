; fuentes: FRSF-rkt03-B4, FRSF-parcial-2C2018-ej3
;;; propuesto
; Las posiciones de una lista se cuentan desde 1, como en la cátedra.
; A. aplicada-en: la lista l con f aplicada solo al elemento de la
;    posición n (la Aplica de la cátedra). Si l tiene menos de n
;    elementos, queda igual.
; B. transformacion-en: recibe n y f y devuelve la función que, dada una
;    lista, da esa lista con f aplicada en la posición n.
; C. aplicadas-en-cada-posicion: la lista de las listas que salen de
;    aplicar f en la posición 1, en la 2, y así hasta la última (la
;    aplica-all de la cátedra). Sin recursión: con map y
;    transformacion-en.
; D. mapeo-de-consecutivos: f, de dos argumentos, aplicada a cada par de
;    elementos vecinos de l, el primero con el segundo, el segundo con el
;    tercero, y así (el mapeoPares de la cátedra): si l tiene k
;    elementos, k - 1 resultados.
; E. mapeos-sucesivos: los pasos de mapeo-encadenado, del ejercicio
;    5-5-01: la lista con f1 aplicada a cada elemento de l, después f2
;    aplicada a cada elemento de esa, y así; una lista por función.
; (aplicada-en - '(7 -3 5) 2)                    ; ⇒ (7 3 5)
; ((transformacion-en 3 -) '(7 -3 5))            ; ⇒ (7 -3 -5)
; (aplicadas-en-cada-posicion - '(7 -3 5))
; ; ⇒ ((-7 -3 5) (7 3 5) (7 -3 -5))
; (mapeo-de-consecutivos - '(10 4 1 0))          ; ⇒ (6 3 1)
; (mapeos-sucesivos (list abs -) '(7 -3))        ; ⇒ ((7 3) (-7 -3))

; intervalo, de la sección 3.6: los enteros de m a n.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> a) (lista-de a) natural-positivo -> (lista-de a)
(define (aplicada-en f l n)
  ...)

; firma: natural-positivo (a -> a) -> ((lista-de a) -> (lista-de a))
(define (transformacion-en n f)
  ...)

; firma: (a -> a) (lista-de a) -> (lista-de (lista-de a))
(define (aplicadas-en-cada-posicion f l)
  ...)

; firma: (a a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-consecutivos f l)
  ...)

; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de (lista-de a))
(define (mapeos-sucesivos fs l)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; En la posición 1, f se aplica al primero y el resto queda. En otra,
; el primero queda y se busca la posición n - 1 del resto.
; firma: (a -> a) (lista-de a) natural-positivo -> (lista-de a)
(define (aplicada-en f l n)
  (cond ((null? l) '())
        ((= n 1) (cons (f (car l)) (cdr l)))
        (else (cons (car l) (aplicada-en f (cdr l) (- n 1))))))

; firma: natural-positivo (a -> a) -> ((lista-de a) -> (lista-de a))
(define (transformacion-en n f)
  (lambda (l) (aplicada-en f l n)))

; Una posición por cada elemento, de 1 al largo de l.
; firma: (a -> a) (lista-de a) -> (lista-de (lista-de a))
(define (aplicadas-en-cada-posicion f l)
  (map (lambda (n) ((transformacion-en n f) l))
       (intervalo 1 (length l))))

; firma: (a a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-consecutivos f l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (f (car l) (cadr l))
            (mapeo-de-consecutivos f (cdr l)))))

; La primera lista sale de l; las siguientes, de la anterior.
; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de (lista-de a))
(define (mapeos-sucesivos fs l)
  (if (null? fs)
      '()
      (let ((siguiente (map (car fs) l)))
        (cons siguiente (mapeos-sucesivos (cdr fs) siguiente)))))
;;; alternativa con-construccion
; C con una construcción: la lista de las transformaciones, una por
; posición, aplicadas todas a la misma l. D con map de dos listas: l
; sin el último y l sin el primero.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (a -> a) (lista-de a) natural-positivo -> (lista-de a)
(define (aplicada-en f l n)
  (cond ((null? l) '())
        ((= n 1) (cons (f (car l)) (cdr l)))
        (else (cons (car l) (aplicada-en f (cdr l) (- n 1))))))

; firma: natural-positivo (a -> a) -> ((lista-de a) -> (lista-de a))
(define (transformacion-en n f)
  (lambda (l) (aplicada-en f l n)))

; firma: (a -> a) (lista-de a) -> (lista-de (lista-de a))
(define (aplicadas-en-cada-posicion f l)
  ((apply construccion
          (map (seccion-derecha transformacion-en f) (intervalo 1 (length l))))
   l))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-el-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-el-ultimo (cdr l)))))

; firma: (a a -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-consecutivos f l)
  (if (null? l)
      '()
      (map f (sin-el-ultimo l) (cdr l))))

; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de (lista-de a))
(define (mapeos-sucesivos fs l)
  (if (null? fs)
      '()
      (let ((siguiente (map (car fs) l)))
        (cons siguiente (mapeos-sucesivos (cdr fs) siguiente)))))
;;; pruebas
(probar "A: la primera posición" (aplicada-en (lambda (x) (+ x 1)) '(7 -3 5) 1) '(8 -3 5))
(probar "A: la del medio" (aplicada-en - '(7 -3 5) 2) '(7 3 5))
(probar "A: la última" (aplicada-en abs '(7 -3 -5) 3) '(7 -3 5))
(probar "A: más allá del final" (aplicada-en abs '(-1 -2) 5) '(-1 -2))
(probar "A: la lista vacía" (aplicada-en abs '() 1) '())
(probar "A: con símbolos" (aplicada-en symbol->string '(sol luna mar) 2) '(sol "luna" mar))
(probar "A: solo esa posición, aunque se repita el valor" (aplicada-en - '(4 4 4) 2) '(4 -4 4))

(probar "B: aplicada" ((transformacion-en 3 -) '(7 -3 5)) '(7 -3 -5))
(probar "B: otra función y otra posición"
        ((transformacion-en 1 (lambda (s) (string-append s "!"))) '("hola" "chau"))
        '("hola!" "chau"))
(probar "B: dos a la vez"
        (let ((primera (transformacion-en 1 -)) (segunda (transformacion-en 2 abs)))
          (list (primera '(1 -2 3)) (segunda '(1 -2 3))))
        '((-1 -2 3) (1 2 3)))

(probar "C: el ejemplo" (aplicadas-en-cada-posicion - '(7 -3 5)) '((-7 -3 5) (7 3 5) (7 -3 -5)))
(probar "C: otra función"
        (aplicadas-en-cada-posicion (lambda (x) (* 10 x)) '(1 2))
        '((10 2) (1 20)))
(probar "C: un solo elemento" (aplicadas-en-cada-posicion list '(a)) '(((a))))
(probar "C: la lista vacía" (aplicadas-en-cada-posicion abs '()) '())

(probar "D: diferencias" (mapeo-de-consecutivos - '(10 4 1 0)) '(6 3 1))
(probar "D: pares de vecinos" (mapeo-de-consecutivos cons '(a b c)) '((a . b) (b . c)))
(probar "D: ¿crece?" (mapeo-de-consecutivos < '(1 3 2 5)) '(#t #f #t))
(probar "D: un elemento" (mapeo-de-consecutivos + '(9)) '())
(probar "D: la lista vacía" (mapeo-de-consecutivos + '()) '())

(probar "E: el ejemplo" (mapeos-sucesivos (list abs -) '(7 -3)) '((7 3) (-7 -3)))
(probar "E: tres funciones"
        (mapeos-sucesivos (list (lambda (x) (+ x 1)) (lambda (x) (* x 2)) -) '(1 2 3))
        '((2 3 4) (4 6 8) (-4 -6 -8)))
(probar "E: sin funciones" (mapeos-sucesivos '() '(1 2)) '())
(probar "E: selectores" (mapeos-sucesivos (list cdr car) '((1 2 3) (a b c))) '(((2 3) (b c)) (2 b)))
