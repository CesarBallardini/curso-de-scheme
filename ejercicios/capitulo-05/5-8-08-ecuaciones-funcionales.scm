; fuentes: ML-6.138, ML-6.139, ML-6.140, ML-6.141, ML-6.142, ML-6.144
;;; propuesto
; Como mapeo en el ejemplo 5-8-map-como-ecuacion, cada función se
; escribe como una ecuación: su lado derecho es una condicional armada
; con las piezas del bloque, sin if ni cond. Las cuatro primeras están
; currificadas: reciben la función (y el valor de partida) y devuelven
; la función de listas.
; A. plegar-derecha f inicial.
; B. reduccion-derecha f, para listas no vacías.
; C. reduccion-izquierda f, para listas no vacías, con ultimo y
;    sin-ultimo.
; D. plegar-izquierda f inicial.
; E. emparejadas: recibe un par de listas y devuelve la lista de los
;    pares de elementos de la misma posición, hasta que alguna se acaba.
; ((plegar-derecha cons '(fin)) '(a b))        ; ⇒ (a b fin)
; ((reduccion-derecha -) '(10 4 3))            ; ⇒ 9
; ((reduccion-izquierda -) '(10 4 3))          ; ⇒ 3
; ((plegar-izquierda - 100) '(10 4 3))         ; ⇒ 83
; (emparejadas (cons '(a b c) '(1 2)))         ; ⇒ ((a . 1) (b . 2))

; De la sección 5.7.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Del ejercicio 5-5-16: op aplicada a lo que dan f y g.
; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; Del ejemplo 5-8-map-como-ecuacion: f transforma el car y g el cdr.
; firma: (a -> c) (b -> d) -> ((par a b) -> (par c d))
(define (producto-directo-de-pares f g)
  (lambda (par)
    (cons (f (car par)) (g (cdr par)))))

; f, de dos argumentos, aplicada a las dos partes de un par.
; firma: (a b -> c) -> ((par a b) -> c)
(define (aplicada-al-par f)
  (lambda (par) (f (car par) (cdr par))))

; Del ejercicio 3-2-10.
; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (plegar-derecha f inicial)
  ...)

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  ...)

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  ...)

; firma: (b a -> b) b -> ((lista-de a) -> b)
(define (plegar-izquierda f inicial)
  ...)

; firma: (par (lista-de a) (lista-de b)) -> (lista-de (par a b))
(define emparejadas
  ...)
;;; solucion
; Una lista no vacía es el par (primero . resto). Por la derecha, f
; junta el primero con lo que da el resto: el producto directo de
; identidad y la propia función. Por la izquierda, f junta lo que da la
; lista sin el último con el último. Cada lambda demora la llamada a la
; propia función hasta que hay una lista: sin ella, armar la función la
; volvería a armar sin fin.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (a -> c) (b -> d) -> ((par a b) -> (par c d))
(define (producto-directo-de-pares f g)
  (lambda (par)
    (cons (f (car par)) (g (cdr par)))))

; firma: (a b -> c) -> ((par a b) -> c)
(define (aplicada-al-par f)
  (lambda (par) (f (car par) (cdr par))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; A. Vacía: la constante inicial. Si no: f del primero y del resto
; plegado.
; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (plegar-derecha f inicial)
  (condicional null?
               (constante inicial)
               (lambda (l)
                 ((componer (aplicada-al-par f)
                            (producto-directo-de-pares
                             identidad
                             (plegar-derecha f inicial)))
                  l))))

; B. Como A, pero la lista de un elemento es la que termina, y da ese
; elemento.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (condicional (componer null? cdr)
               car
               (lambda (l)
                 ((componer (aplicada-al-par f)
                            (producto-directo-de-pares
                             identidad
                             (reduccion-derecha f)))
                  l))))

; C. f de la reducción sin el último y del último.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (condicional (componer null? cdr)
               car
               (lambda (l)
                 ((componer (aplicada-al-par f)
                            ((elevada cons)
                             (componer (reduccion-izquierda f) sin-ultimo)
                             ultimo))
                  l))))

; D. Como C, con la vacía como en A.
; firma: (b a -> b) b -> ((lista-de a) -> b)
(define (plegar-izquierda f inicial)
  (condicional null?
               (constante inicial)
               (lambda (l)
                 ((componer (aplicada-al-par f)
                            ((elevada cons)
                             (componer (plegar-izquierda f inicial) sin-ultimo)
                             ultimo))
                  l))))

; E. Si alguna lista es vacía, no hay pares. Si no: el par de los
; primeros, adelante de lo que dan los restos.
; firma: (par (lista-de a) (lista-de b)) -> booleano
(define (alguna-vacia? par)
  (or (null? (car par)) (null? (cdr par))))

; firma: (par (lista-de a) (lista-de b)) -> (lista-de (par a b))
(define emparejadas
  (condicional alguna-vacia?
               (constante '())
               (lambda (par)
                 (((elevada cons)
                   (producto-directo-de-pares car car)
                   (componer emparejadas (producto-directo-de-pares cdr cdr)))
                  par))))
;;; alternativa recursivas
; Las versiones de primer orden, con if, currificadas igual: cada una
; devuelve una lambda que recibe la lista.
; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (plegar-derecha f inicial)
  (lambda (l)
    (if (null? l)
        inicial
        (f (car l) ((plegar-derecha f inicial) (cdr l))))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        ((reduccion-izquierda f) (cons (f (car l) (cadr l)) (cddr l))))))

; firma: (b a -> b) b -> ((lista-de a) -> b)
(define (plegar-izquierda f inicial)
  (lambda (l)
    (if (null? l)
        inicial
        ((plegar-izquierda f (f inicial (car l))) (cdr l)))))

; firma: (par (lista-de a) (lista-de b)) -> (lista-de (par a b))
(define (emparejadas par)
  (if (or (null? (car par)) (null? (cdr par)))
      '()
      (cons (cons (caar par) (cadr par))
            (emparejadas (cons (cdar par) (cddr par))))))
;;; alternativa estado-en-un-par
; Por la izquierda sin ultimo ni sin-ultimo: una lista no vacía es el par
; (acumulado . resto). Un paso junta lo acumulado con el primero del
; resto; con un solo elemento, ese es el valor. Plegar desde inicial es
; reducir la lista con inicial adelante.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (a -> c) (b -> d) -> ((par a b) -> (par c d))
(define (producto-directo-de-pares f g)
  (lambda (par)
    (cons (f (car par)) (g (cdr par)))))

; firma: (a b -> c) -> ((par a b) -> c)
(define (aplicada-al-par f)
  (lambda (par) (f (car par) (cdr par))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> b) b -> ((lista-de a) -> b)
(define (plegar-derecha f inicial)
  (condicional null?
               (constante inicial)
               (lambda (l)
                 ((componer (aplicada-al-par f)
                            (producto-directo-de-pares
                             identidad
                             (plegar-derecha f inicial)))
                  l))))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (condicional (componer null? cdr)
               car
               (lambda (l)
                 ((componer (aplicada-al-par f)
                            (producto-directo-de-pares
                             identidad
                             (reduccion-derecha f)))
                  l))))

; El paso: de (a x . resto) a ((f a x) . resto).
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> (lista-no-vacia-de a))
(define (paso-por-la-izquierda f)
  ((elevada cons)
   (componer (aplicada-al-par f) (producto-directo-de-pares identidad car))
   (componer cdr cdr)))

; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-izquierda f)
  (condicional (componer null? cdr)
               car
               (lambda (l)
                 ((componer (reduccion-izquierda f) (paso-por-la-izquierda f))
                  l))))

; firma: (b a -> b) b -> ((lista-de a) -> b)
(define (plegar-izquierda f inicial)
  (componer (reduccion-izquierda f) (seccion-izquierda cons inicial)))

; firma: (par (lista-de a) (lista-de b)) -> booleano
(define (alguna-vacia? par)
  (or (null? (car par)) (null? (cdr par))))

; firma: (par (lista-de a) (lista-de b)) -> (lista-de (par a b))
(define emparejadas
  (condicional alguna-vacia?
               (constante '())
               (lambda (par)
                 (((elevada cons)
                   (producto-directo-de-pares car car)
                   (componer emparejadas (producto-directo-de-pares cdr cdr)))
                  par))))
;;; pruebas
(probar "A: cons desde (fin)" ((plegar-derecha cons '(fin)) '(a b)) '(a b fin))
(probar "A: la vacía da inicial" ((plegar-derecha + 0) '()) 0)
(probar "A: la resta, desde la derecha" ((plegar-derecha - 1) '(10 4 3)) 8)
(probar "A: una lambda"
        ((plegar-derecha (lambda (x resto) (cons (* x x) resto)) '()) '(1 2 3))
        '(1 4 9))
(probar "A: dos plegados a la vez"
        (let ((suma (plegar-derecha + 0))
              (copia (plegar-derecha cons '())))
          (list (suma '(1 2 3)) (copia '(1 2 3))))
        '(6 (1 2 3)))
(probar "B: la resta" ((reduccion-derecha -) '(10 4 3)) 9)
(probar "B: list muestra el anidamiento" ((reduccion-derecha list) '(1 2 3 4)) '(1 (2 (3 4))))
(probar "B: un solo elemento" ((reduccion-derecha car) '(sol)) 'sol)
(probar "B: la división" ((reduccion-derecha /) '(120 2 3)) 180)
(probar "C: la resta" ((reduccion-izquierda -) '(10 4 3)) 3)
(probar "C: list muestra el anidamiento" ((reduccion-izquierda list) '(1 2 3 4)) '(((1 2) 3) 4))
(probar "C: un solo elemento" ((reduccion-izquierda car) '(sol)) 'sol)
(probar "C: la división" ((reduccion-izquierda /) '(120 2 3 4)) 5)
(probar "C: cadenas" ((reduccion-izquierda string-append) '("ecu" "a" "cion")) "ecuacion")
(probar "D: la resta desde 100" ((plegar-izquierda - 100) '(10 4 3)) 83)
(probar "D: list muestra el anidamiento" ((plegar-izquierda list 'z) '(a b)) '((z a) b))
(probar "D: la vacía da inicial" ((plegar-izquierda + 7) '()) 7)
(probar "D: al revés"
        ((plegar-izquierda (lambda (acumulado x) (cons x acumulado)) '()) '(1 2 3))
        '(3 2 1))
(probar "D: dos plegados a la vez"
        (let ((desde-0 (plegar-izquierda - 0))
              (desde-50 (plegar-izquierda - 50)))
          (list (desde-0 '(5 5)) (desde-50 '(5 5))))
        '(-10 40))
(probar "E: la segunda es más corta" (emparejadas (cons '(a b c) '(1 2))) '((a . 1) (b . 2)))
(probar "E: la primera es más corta" (emparejadas (cons '(1 2 3) '(a))) '((1 . a)))
(probar "E: del mismo largo"
        (emparejadas (cons '(x y z) '(#t #f #t)))
        '((x . #t) (y . #f) (z . #t)))
(probar "E: una vacía" (emparejadas (cons '() '(1 2))) '())
(probar "E: con map" (map car (emparejadas (cons '(p q) '(r s)))) '(p q))
(probar-error "C: la vacía no tiene reducción" ((reduccion-izquierda +) '()))
(probar-error "B: la vacía no tiene reducción" ((reduccion-derecha +) '()))
;;; escribir
; Cada ecuación desplegada hasta que no queda ningún plegado: la cuenta
; que hace, con - y los números.
; ? ((plegar-derecha - 1) '(10 4 3)), desplegada.
(- 10 (- 4 (- 3 1)))
; El primero va afuera, y lo de adentro es el resto plegado; la vacía da el inicial, 1, que queda en la cuenta más profunda. Vale 8.
; ? ((reduccion-derecha -) '(10 4 3)), desplegada.
(- 10 (- 4 3))
; Como el anterior, pero la lista de un elemento, (3), da 3: no hay inicial. Vale 9.
; ? ((reduccion-izquierda -) '(10 4 3)), desplegada.
(- (- 10 4) 3)
; El último va afuera, y lo de adentro es la reducción de (10 4). Vale 3.
; ? ((plegar-izquierda - 1) '(10 4 3)), desplegada.
(- (- (- 1 10) 4) 3)
; Como el anterior, pero la vacía da el inicial, que queda en la cuenta más profunda, a la izquierda. Vale -16.
