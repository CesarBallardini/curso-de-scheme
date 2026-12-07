; fuentes: ML-6.37, ML-6.38, PRE-3.3c, ML-6.20, PY-sp22-hw07.curry-consume
;;; propuesto
; currificar, del ejemplo 5-3-currificar: de una función de dos
; argumentos, la que los recibe de a uno.
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

; A. descurrificar: de una función currificada, la de dos argumentos.
; ((descurrificar (currificar -)) 10 3)          ; ⇒ 7
; firma: ...
(define (descurrificar g)
  ...)

; B. voltear: de una función de dos argumentos, la que los recibe en el
; otro orden.
; ((voltear -) 1 10)                             ; ⇒ 9
; firma: ...
(define (voltear f)
  ...)

; C. aplicada-de-a-uno: aplica una función currificada a los elementos
; de una lista, uno por vez: el primero a g, el segundo a lo que dio, y
; así. Con la lista vacía, da g sin aplicarla.
; (aplicada-de-a-uno (currificar +) '(2 3))      ; ⇒ 5
(define (aplicada-de-a-uno g argumentos)
  ...)
;;; solucion
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

; Lo que devuelve recibe los dos argumentos juntos, y se los da a g de
; a uno: primero x, y al resultado, y.
; firma: (a -> (b -> c)) -> (a b -> c)
(define (descurrificar g)
  (lambda (x y) ((g x) y)))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; Cada vuelta aplica g al primer argumento y sigue con lo que dio y con
; el resto de la lista. Cuando no quedan argumentos, g es el resultado.
; firma: (a -> ... (a -> b)) (lista-de a) -> b, un nivel por argumento
(define (aplicada-de-a-uno g argumentos)
  (if (null? argumentos)
      g
      (aplicada-de-a-uno (g (car argumentos)) (cdr argumentos))))
;;; alternativa con-let-con-nombre
; aplicada-de-a-uno con un let con nombre: actual es lo que se lleva
; aplicado hasta ahora, y resto, los argumentos que faltan.
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

; firma: (a -> (b -> c)) -> (a b -> c)
(define (descurrificar g)
  (lambda (x y) ((g x) y)))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (a -> ... (a -> b)) (lista-de a) -> b, un nivel por argumento
(define (aplicada-de-a-uno g argumentos)
  (let recorrido ((actual g) (resto argumentos))
    (if (null? resto)
        actual
        (recorrido (actual (car resto)) (cdr resto)))))
;;; pruebas
(probar "descurrificar de currificar -" ((descurrificar (currificar -)) 10 3) 7)
(probar "descurrificar de currificar cons" ((descurrificar (currificar cons)) 1 '(2 3)) '(1 2 3))
(probar "descurrificar de currificar expt" ((descurrificar (currificar expt)) 2 5) 32)
(probar "descurrificar de una lambda currificada"
        ((descurrificar (lambda (x) (lambda (y) (list y x)))) 'a 'b) '(b a))
(probar "currificar de descurrificar, ida y vuelta"
        (((currificar (descurrificar (lambda (x) (lambda (y) (- x y))))) 9) 4) 5)
(probar "dos descurrificadas a la vez"
        (let ((f (descurrificar (currificar -)))
              (g (descurrificar (currificar expt))))
          (list (f 2 5) (g 2 5)))
        '(-3 32))
(probar-error "descurrificada con un argumento" ((descurrificar (currificar -)) 10))
(probar "voltear -" ((voltear -) 1 10) 9)
(probar "voltear cons" ((voltear cons) 1 2) '(2 . 1))
(probar "voltear list" ((voltear list) 'a 'b) '(b a))
(probar "voltear dos veces" ((voltear (voltear -)) 1 10) -9)
(probar "voltear sort: el comparador primero" ((voltear sort) < '(3 1 2)) '(1 2 3))
(probar "currificar sort por el comparador"
        (let ((creciente ((currificar (voltear sort)) <))
              (decreciente ((currificar (voltear sort)) >)))
          (list (creciente '(3 1 2)) (decreciente '(3 1 2))))
        '((1 2 3) (3 2 1)))
(probar "aplicada-de-a-uno con dos niveles" (aplicada-de-a-uno (currificar +) '(2 3)) 5)
(probar "aplicada-de-a-uno respeta el orden" (aplicada-de-a-uno (currificar -) '(2 3)) -1)
(probar "aplicada-de-a-uno con tres niveles"
        (aplicada-de-a-uno (lambda (x) (lambda (y) (lambda (z) (- x (* y z))))) '(20 3 4)) 8)
(probar "aplicada-de-a-uno sin argumentos da g" ((aplicada-de-a-uno abs '()) -4) 4)
(probar "aplicada-de-a-uno con menos argumentos da una función"
        ((aplicada-de-a-uno (currificar expt) '(2)) 10) 1024)
(probar "aplicada-de-a-uno con un nivel" (aplicada-de-a-uno abs '(-7)) 7)
(probar-error "aplicada-de-a-uno con argumentos de más" (aplicada-de-a-uno (currificar +) '(1 2 3)))
;;; contexto
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))
;;; predecir
(((currificar cons) 1) '(2 3))                 ; ⇒ (1 2 3)
; (currificar cons) es (lambda (x) (lambda (y) (cons x y))); aplicada a 1 da (lambda (y) (cons 1 y)), y esa, aplicada a (2 3), da (cons 1 '(2 3)).
((currificar cons) 1)                          ; ⇒ procedimiento
; Falta el segundo argumento: el valor es la lambda que antepone 1.
((currificar cons) 1 '(2 3))                   ; ⇒ error
; La lambda de afuera recibe un solo argumento, el primero. Los dos juntos no entran.
(((currificar cons) '(2 3)) 1)                 ; ⇒ ((2 3) . 1)
; El primero que llega es el car: la lista queda adelante y el 1 en el cdr, en un par con punto.
(map ((currificar cons) 0) '((1) () (2 3)))    ; ⇒ ((0 1) (0) (0 2 3))
; ((currificar cons) 0) es la función que antepone 0, como (seccion-izquierda cons 0) del ejemplo 5-3-secciones.
(map (lambda (g) (g '())) (map (currificar cons) '(a b c)))
                                               ; ⇒ ((a) (b) (c))
; El map de adentro da tres funciones, la que antepone a, la que antepone b y la que antepone c; el de afuera aplica cada una a la lista vacía.
;;; escribir
; Cada firma como una lista citada, como en el ejercicio 5-1-17: una
; función de un argumento es (t -> u), una de dos, (t u -> v), y una
; currificada, (t -> (u -> v)). Las variables de tipo se llaman a, b, c
; en el orden en que aparecen, de izquierda a derecha.
; ? La firma de currificar.
'((a b -> c) -> (a -> (b -> c)))
; Recibe una función de dos argumentos y devuelve una que los recibe de a uno: la de un a, que devuelve la de un b, que da el c.
; ? La firma de descurrificar.
'((a -> (b -> c)) -> (a b -> c))
; La de currificar, con las dos funciones cambiadas de lado de la flecha principal.
; ? La firma de voltear.
'((a b -> c) -> (b a -> c))
; Los tipos de los argumentos se cambian de lugar con los argumentos: lo que antes iba primero ahora va segundo.
