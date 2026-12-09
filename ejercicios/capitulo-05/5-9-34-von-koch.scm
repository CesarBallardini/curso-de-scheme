; fuentes: L99-P92
;;; propuesto
; La conjetura de Von Koch: los n nodos de cualquier árbol se pueden
; numerar del 1 al n de modo que las diferencias (en valor absoluto)
; entre los números de los extremos de sus n - 1 aristas sean todas
; distintas, es decir, que sean 1, 2, ..., n - 1. Los árboles son
; n-arios, como en la sección 4.4: (valor hijo ...), con símbolos
; distintos como valores. Una numeración es una tabla de la sección 3.9:
; ((a . 3) (b . 1) ...).
;
; A. nodos-nario: los valores del árbol en preorden. aristas-nario: las
;    aristas (padre hijo): primero las de la raíz con cada hijo, en el
;    orden de los hijos, y después las de cada hijo, en orden. Las dos
;    con map y mapeo-aplanado, sin recursión mutua.
;    (aristas-nario '(a (b (d) (e)) (c))) ; ⇒ ((a b) (a c) (b d) (b e))
; B. numeracion-elegante?: ¿la numeración f da diferencias distintas en
;    las aristas as?
; C. numeraciones-elegantes: todas las numeraciones elegantes de un
;    grafo con nodos ns y aristas as, una por cada permutación de los
;    números del 1 al n (cada número para el nodo del mismo lugar de ns),
;    en el orden de permutaciones. Un grafo con un ciclo no tiene
;    ninguna.
; D. numeracion-de-von-koch: una numeración elegante del árbol a (la
;    primera de C), o #f si no tiene.

; La barrera de los árboles n-arios, del ejemplo 4-4-arbol-y-bosque.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Del ★ 5-9-01: permutaciones, con mapeo-aplanado (sección 5.2) y
; sin-primero (sección 3.2).
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 3-8-03, con member en lugar de pertenece?.
; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((member (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; A.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (nodos-nario a)
  ...)

; firma: (arbol-nario-de a) -> (lista-de (lista-de a))
(define (aristas-nario a)
  ...)

; B.
; firma: (tabla-de a natural-positivo) (lista-de (lista-de a)) -> booleano
(define (numeracion-elegante? f as)
  ...)

; C.
; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (tabla-de a natural-positivo))
(define (numeraciones-elegantes ns as)
  ...)

; D.
; firma: (arbol-nario-de a) -> (o-falso (tabla-de a natural-positivo))
(define (numeracion-de-von-koch a)
  ...)
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((member (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; El valor, y después los nodos de cada hijo, pegados.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (nodos-nario a)
  (cons (nodo-valor a) (mapeo-aplanado nodos-nario (nodo-hijos a))))

; Una arista por hijo, desde la raíz, y las de cada subárbol, pegadas.
; firma: (arbol-nario-de a) -> (lista-de (lista-de a))
(define (aristas-nario a)
  (append (map (lambda (h) (list (nodo-valor a) (nodo-valor h)))
               (nodo-hijos a))
          (mapeo-aplanado aristas-nario (nodo-hijos a))))

; firma: (tabla-de a natural-positivo) (lista-de (lista-de a)) -> booleano
(define (numeracion-elegante? f as)
  (todos-distintos?
   (map (lambda (a) (abs (- (cdr (assq (car a) f)) (cdr (assq (cadr a) f)))))
        as)))

; Generar: una numeración por cada orden de 1, ..., n. Probar: B.
; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (tabla-de a natural-positivo))
(define (numeraciones-elegantes ns as)
  (filtrar (lambda (f) (numeracion-elegante? f as))
           (map (lambda (p) (map cons ns p))
                (permutaciones (intervalo 1 (length ns))))))

; firma: (arbol-nario-de a) -> (o-falso (tabla-de a natural-positivo))
(define (numeracion-de-von-koch a)
  (let ((todas (numeraciones-elegantes (nodos-nario a) (aristas-nario a))))
    (if (null? todas)
        #f
        (car todas))))
;;; alternativa podando
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((member (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; El valor, y después los nodos de cada hijo, pegados.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (nodos-nario a)
  (cons (nodo-valor a) (mapeo-aplanado nodos-nario (nodo-hijos a))))

; Una arista por hijo, desde la raíz, y las de cada subárbol, pegadas.
; firma: (arbol-nario-de a) -> (lista-de (lista-de a))
(define (aristas-nario a)
  (append (map (lambda (h) (list (nodo-valor a) (nodo-valor h)))
               (nodo-hijos a))
          (mapeo-aplanado aristas-nario (nodo-hijos a))))

; firma: (tabla-de a natural-positivo) (lista-de (lista-de a)) -> booleano
(define (numeracion-elegante? f as)
  (todos-distintos?
   (map (lambda (a) (abs (- (cdr (assq (car a) f)) (cdr (assq (cadr a) f)))))
        as)))

; Los nodos se numeran de a uno, en el orden de ns, y la numeración a
; medias se prueba en cada paso: solo las aristas con los dos extremos
; ya numerados, que tienen que dar diferencias distintas. Una rama que
; repite una diferencia se abandona sin numerar el resto.
; firma: (tabla-de a natural-positivo) (lista-de (lista-de a)) -> booleano
(define (parcial-elegante? f as)
  (numeracion-elegante?
   f
   (filtrar (lambda (a) (and (assq (car a) f) (assq (cadr a) f))) as)))

; completadas: las numeraciones elegantes que extienden f (al revés) a
; los nodos que faltan, con los números libres.
; firma: (lista-de a) (lista-de (lista-de a)) (lista-de natural-positivo) (tabla-de a natural-positivo) -> (lista-de (tabla-de a natural-positivo))
(define (completadas faltan as libres f)
  (if (null? faltan)
      (list (reverse f))
      (mapeo-aplanado
       (lambda (k)
         (let ((g (cons (cons (car faltan) k) f)))
           (if (parcial-elegante? g as)
               (completadas (cdr faltan) as (sin-primero k libres) g)
               '())))
       libres)))

; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (tabla-de a natural-positivo))
(define (numeraciones-elegantes ns as)
  (completadas ns as (intervalo 1 (length ns)) '()))

; firma: (arbol-nario-de a) -> (o-falso (tabla-de a natural-positivo))
(define (numeracion-de-von-koch a)
  (let ((todas (numeraciones-elegantes (nodos-nario a) (aristas-nario a))))
    (if (null? todas)
        #f
        (car todas))))
;;; pruebas
(probar "A. los nodos de un árbol de cinco, en preorden"
        (nodos-nario '(a (b (d) (e)) (c))) '(a b d e c))
(probar "A. los nodos de una hoja" (nodos-nario '(a)) '(a))
(probar "A. los nodos de un camino" (nodos-nario '(a (b (c (d))))) '(a b c d))
(probar "A. las aristas de un árbol de cinco"
        (aristas-nario '(a (b (d) (e)) (c))) '((a b) (a c) (b d) (b e)))
(probar "A. una hoja no tiene aristas" (aristas-nario '(a)) '())
(probar "A. las aristas de un camino"
        (aristas-nario '(a (b (c (d))))) '((a b) (b c) (c d)))
(probar "B. un camino numerado 1 4 2 3: diferencias 3 2 1"
        (numeracion-elegante? '((a . 1) (b . 4) (c . 2) (d . 3)) '((a b) (b c) (c d)))
        #t)
(probar "B. un camino numerado en orden: tres veces 1"
        (numeracion-elegante? '((a . 1) (b . 2) (c . 3) (d . 4)) '((a b) (b c) (c d)))
        #f)
(probar "B. una estrella con el 1 en el centro"
        (numeracion-elegante? '((a . 1) (b . 2) (c . 3) (d . 4)) '((a b) (a c) (a d)))
        #t)
(probar "B. sin aristas" (numeracion-elegante? '((a . 1)) '()) #t)
(probar "C. el camino de cuatro tiene cuatro"
        (let ((fs (numeraciones-elegantes '(a b c d) '((a b) (b c) (c d)))))
          (list (length fs)
                (if (member '((a . 1) (b . 4) (c . 2) (d . 3)) fs) #t #f)))
        '(4 #t))
(probar "C. la estrella de cuatro tiene doce"
        (length (numeraciones-elegantes '(a b c d) '((a b) (a c) (a d))))
        12)
(probar "C. un triángulo no tiene ninguna"
        (numeraciones-elegantes '(a b c) '((a b) (b c) (c a))) '())
(probar "C. un cuadrado no tiene ninguna"
        (numeraciones-elegantes '(a b c d) '((a b) (b c) (c d) (d a))) '())
(probar "C. un árbol de seis nodos tiene 48"
        (length (numeraciones-elegantes '(a b c d e f)
                                        '((a b) (a c) (a d) (d e) (d f))))
        48)
(probar "D. una hoja sola" (numeracion-de-von-koch '(a)) '((a . 1)))
(probar "D. seis nodos: números del 1 al 6, diferencias del 1 al 5"
        (let* ((f (numeracion-de-von-koch '(a (b (d) (e)) (c (f)))))
               (numero (lambda (x) (cdr (assq x f))))
               (diferencias (map (lambda (a) (abs (- (numero (car a)) (numero (cadr a)))))
                                 '((a b) (a c) (b d) (b e) (c f)))))
          (list (apply + (map (lambda (k) (if (member k (map cdr f)) 1 0))
                              '(1 2 3 4 5 6)))
                (apply + (map (lambda (k) (if (member k diferencias) 1 0))
                              '(1 2 3 4 5)))))
        '(6 5))
(probar "D. un camino de cinco"
        (let* ((f (numeracion-de-von-koch '(a (b (c (d (e)))))))
               (numero (lambda (x) (cdr (assq x f)))))
          (map (lambda (a) (abs (- (numero (car a)) (numero (cadr a)))))
               '((a b) (b c) (c d) (d e))))
        '(4 3 2 1))
