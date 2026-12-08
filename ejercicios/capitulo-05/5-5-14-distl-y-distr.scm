; fuentes: ML-6.50, ML-6.51, ML-6.79
;;; propuesto
; distribuido-a-izquierda y distribuido-a-derecha, del ejercicio 5-2-05,
; sin lambda y sin que se llamen a sí mismas.
; A. distribuido-a-izquierda: map de la composición de dos secciones de
;    cons.
; B. distribuido-a-derecha: map de una sección, o de una composición de
;    secciones.
; (distribuido-a-izquierda 'x '(a b)) ; ⇒ ((x a) (x b))
; (distribuido-a-derecha '(a b) 'x)   ; ⇒ ((a x) (b x))

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  ...)

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; (x y) es (cons x (cons y '())): primero el cons de adentro, que pone y
; delante de la vacía, y después el de afuera, que pone x delante.
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (map (componer (seccion-izquierda cons x) (seccion-derecha cons '())) l))

; (y x) es (cons y (cons x '())): el cons de adentro no depende de y, y
; (list x) queda fijo a la derecha.
; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (map (seccion-derecha cons (list x)) l))
;;; alternativa con-list
; list recibe cualquier cantidad de argumentos: una sola sección de list
; arma la lista de dos.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (map (seccion-izquierda list x) l))

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (map (seccion-derecha list x) l))
;;; alternativa con-reverse
; La de derecha es la de izquierda con cada lista dada vuelta: un map
; después de otro, o un solo map de la composición.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (map (componer (seccion-izquierda cons x) (seccion-derecha cons '())) l))

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (map (componer reverse (seccion-izquierda list x)) l))
;;; pruebas
; Las versiones recursivas, para comparar.
(define (distribuido-a-izquierda-recursivo x l)
  (if (null? l)
      '()
      (cons (list x (car l)) (distribuido-a-izquierda-recursivo x (cdr l)))))
(define (distribuido-a-derecha-recursivo l x)
  (if (null? l)
      '()
      (cons (list (car l) x) (distribuido-a-derecha-recursivo (cdr l) x))))
(probar "A: el ejemplo" (distribuido-a-izquierda 'x '(a b)) '((x a) (x b)))
(probar "A: la vacía" (distribuido-a-izquierda 1 '()) '())
(probar "A: como la recursiva, con números"
        (distribuido-a-izquierda 0 '(1 2 3)) (distribuido-a-izquierda-recursivo 0 '(1 2 3)))
(probar "A: como la recursiva, una lista como x"
        (distribuido-a-izquierda '(p q) '(1 ())) (distribuido-a-izquierda-recursivo '(p q) '(1 ())))
(probar "A: cadenas" (distribuido-a-izquierda "té" '("con" "sin")) '(("té" "con") ("té" "sin")))
(probar "B: el ejemplo" (distribuido-a-derecha '(a b) 'x) '((a x) (b x)))
(probar "B: la vacía" (distribuido-a-derecha '() 1) '())
(probar "B: como la recursiva, con números"
        (distribuido-a-derecha '(1 2 3) 0) (distribuido-a-derecha-recursivo '(1 2 3) 0))
(probar "B: como la recursiva, una lista como x"
        (distribuido-a-derecha '(1 (a)) '(p q)) (distribuido-a-derecha-recursivo '(1 (a)) '(p q)))
(probar "B: la lista vacía como x" (distribuido-a-derecha '(a) '()) '((a ())))
;;; contexto
; componer, las secciones y la construcción, de las secciones 5.3 y 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))
;;; predecir
((seccion-derecha cons '()) 'b)                ; ⇒ (b)
; (cons 'b '()): la sección pone su argumento delante de la vacía.
((seccion-izquierda cons 'x) '(b))             ; ⇒ (x b)
; (cons 'x '(b)): pone x delante de la lista que recibe.
((componer (seccion-izquierda cons 'x) (seccion-derecha cons '())) 'b)
                                               ; ⇒ (x b)
; Primero la de la derecha, que da (b), y a eso la de la izquierda, que da (x b): las dos filas de arriba, en fila.
((componer (seccion-derecha cons '()) (seccion-izquierda cons 'x)) 'b)
                                               ; ⇒ ((x . b))
; En el otro orden, primero (cons 'x 'b), que es el par con punto (x . b), y después ese par delante de la vacía: una lista de un elemento, que es un par.
((seccion-derecha cons (list 'x)) 'b)          ; ⇒ (b x)
; (cons 'b '(x)): la lista (x) está fija a la derecha, y b se pone delante.
((construccion (lambda (y) 'x) (lambda (y) y)) 'b)
                                               ; ⇒ (x b)
; La construcción aplica las dos funciones a b y junta los resultados en una lista: la primera da siempre x, y la segunda da b.
;;; escribir
; ? C. La lista que da (distribuido-a-izquierda 'q '(1 2 3)), con map y
;   una construcción de dos funciones: sin distribuido-a-izquierda, sin
;   cons ni list.
(map (construccion (lambda (y) 'q) (lambda (y) y)) '(1 2 3))
; Para cada y, la construcción da (q y): la función constante q y la que devuelve su argumento. Es la definición de varios niveles de MacLennan.
; ? D. La lista que da (distribuido-a-derecha '(1 2 3) 'q), del mismo
;   modo.
(map (construccion (lambda (y) y) (lambda (y) 'q)) '(1 2 3))
; Las mismas dos funciones, en el otro orden.
