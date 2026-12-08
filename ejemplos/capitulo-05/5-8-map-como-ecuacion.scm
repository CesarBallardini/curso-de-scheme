; fuentes: ML-6-ej14, ML-6.149, ML-13.6
; mapeo definido por una ecuación entre funciones: «mapeo de f» es una
; construcción condicional. Si la lista es vacía, queda como está; si
; no, se aplica f al primero y «mapeo de f» al resto.

; De la sección 5.7.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> a
(define (identidad x)
  x)

; El producto directo de la sección 5.5, sobre un par: f transforma el
; car y g el cdr. Una lista no vacía es un par: su primero y su resto.
; firma: (a -> c) (b -> d) -> ((par a b) -> (par c d))
(define (producto-directo-de-pares f g)
  (lambda (par)
    (cons (f (car par)) (g (cdr par)))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

((producto-directo-de-pares sucesor length) '(1 . (a b c)))
                                               ; ⇒ (2 . 3)
((producto-directo-de-pares sucesor identidad) '(1 2 3))
                                               ; ⇒ (2 2 3)

; La ecuación: mapeo de f es identidad para la vacía, y el producto de f
; con mapeo de f para un par. La lambda que envuelve al producto hace
; que (mapeo f) se pida recién cuando hay una lista que transformar.
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (mapeo f)
  (condicional null?
               identidad
               (lambda (l) ((producto-directo-de-pares f (mapeo f)) l))))

(mapeo sucesor)                                ; ⇒ #<procedure>
((mapeo sucesor) '(1 2 3))                     ; ⇒ (2 3 4)
((mapeo sucesor) '())                          ; ⇒ ()
((mapeo car) '((a 1) (b 2) (c 3)))             ; ⇒ (a b c)

; mapeo de f es una función de listas: se puede nombrar sin nombrar la
; lista, y pasar a otra función.
(define sucesores (mapeo sucesor))
(sucesores '(10 20))                           ; ⇒ (11 21)
((mapeo sucesores) '((1 2) () (3)))            ; ⇒ ((2 3) () (4))

; Desplegar la ecuación: cambiar (mapeo f) por su propio lado derecho.
; Desplegada una vez, con el (mapeo f) que queda cambiado por identidad,
; da la función que transforma los dos primeros y deja el resto igual.
; Esta no necesita la lambda: no se llama a sí misma.
; firma: (a -> a) -> ((lista-de a) -> (lista-de a))
(define (mapeo-de-los-dos-primeros f)
  (condicional null?
               identidad
               (producto-directo-de-pares
                f
                (condicional null?
                             identidad
                             (producto-directo-de-pares f identidad)))))

((mapeo-de-los-dos-primeros sucesor) '(1 2 3 4))
                                               ; ⇒ (2 3 3 4)
((mapeo-de-los-dos-primeros sucesor) '(7))     ; ⇒ (8)
((mapeo-de-los-dos-primeros sucesor) '())      ; ⇒ ()
