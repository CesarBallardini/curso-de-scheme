; fuentes: ML-8.28, PLLC-4.14
;;; propuesto
; Las listas codificadas del ejercicio 6-6-08 y el combinador z de la
; sección. Escribir listas-iguales?, que recibe, de a uno, la igualdad
; de los elementos, una lista y otra, y devuelve verdadero si las dos
; listas tienen los mismos elementos en el mismo orden, y falso si no:
; un booleano codificado. La recursión, con z: ninguna definición se
; nombra a sí misma. Las ramas de cada elección van demoradas en
; lambda sin parámetros, como en la sección 6.6.
;    (como-booleano
;     (((listas-iguales? numeros-iguales?) (de-lista '(1 2))) (de-lista '(1 2))))  ; ⇒ #t

; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; La lista codificada con los elementos de una lista de Scheme.
; firma: (lista-de a) -> (lista-codificada-de a)
(define (de-lista l)
  (if (null? l)
      lista-vacia
      ((con-primero (car l)) (de-lista (cdr l)))))

; La igualdad de dos números de Scheme, como booleano codificado.
; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (m) (lambda (n) (if (= m n) verdadero falso))))

; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; firma: (a -> (a -> booleano-codificado)) -> ((lista-codificada-de a) -> ((lista-codificada-de a) -> booleano-codificado))
(define listas-iguales?
  ...)
;;; solucion
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; firma: (lista-de a) -> (lista-codificada-de a)
(define (de-lista l)
  (if (null? l)
      lista-vacia
      ((con-primero (car l)) (de-lista (cdr l)))))

; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (m) (lambda (n) (if (= m n) verdadero falso))))

; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; Tres casos. Si la primera está vacía, son iguales si la segunda
; también lo está. Si no, y la segunda está vacía, son distintas. Si no,
; los primeros tienen que ser iguales, y los restos también. Cada
; elección es un booleano aplicado a dos lambda sin parámetros, y la
; elegida se llama: solo se calcula la rama que hace falta.
; firma: (a -> (a -> booleano-codificado)) -> ((lista-codificada-de a) -> ((lista-codificada-de a) -> booleano-codificado))
(define listas-iguales?
  (lambda (igual?)
    (z (lambda (iguales?)
         (lambda (l1)
           (lambda (l2)
             ((((vacia? l1)
                (lambda () (vacia? l2)))
               (lambda ()
                 ((((vacia? l2)
                    (lambda () falso))
                   (lambda ()
                     (((((igual? (primero l1)) (primero l2))
                       (lambda () ((iguales? (resto l1)) (resto l2))))
                      (lambda () falso)))))))))))))))
;;; alternativa con-y-codificado
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; firma: (lista-codificada-de a)
(define lista-vacia
  ((par verdadero) verdadero))

; firma: (lista-codificada-de a) -> booleano-codificado
(define vacia?
  (lambda (l) (izquierda l)))

; firma: a -> ((lista-codificada-de a) -> (lista-codificada-de a))
(define con-primero
  (lambda (x) (lambda (l) ((par falso) ((par x) l)))))

; firma: (lista-codificada-de a) -> a
(define primero
  (lambda (l) (izquierda (derecha l))))

; firma: (lista-codificada-de a) -> (lista-codificada-de a)
(define resto
  (lambda (l) (derecha (derecha l))))

; firma: (lista-de a) -> (lista-codificada-de a)
(define (de-lista l)
  (if (null? l)
      lista-vacia
      ((con-primero (car l)) (de-lista (cdr l)))))

; firma: numero -> (numero -> booleano-codificado)
(define numeros-iguales?
  (lambda (m) (lambda (n) (if (= m n) verdadero falso))))

; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; La conjunción codificada de la sección 6.6, y, recibe sus dos
; argumentos ya calculados: la comparación de los restos se hace aunque
; los primeros sean distintos. Termina igual, porque las listas son
; finitas, pero trabaja de más. Los dos casos con alguna vacía se
; juntan: si alguna está vacía, son iguales cuando las dos lo están.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; firma: (a -> (a -> booleano-codificado)) -> ((lista-codificada-de a) -> ((lista-codificada-de a) -> booleano-codificado))
(define listas-iguales?
  (lambda (igual?)
    (z (lambda (iguales?)
         (lambda (l1)
           (lambda (l2)
             (((((o (vacia? l1)) (vacia? l2))
                (lambda () ((y (vacia? l1)) (vacia? l2))))
               (lambda ()
                 ((y ((igual? (primero l1)) (primero l2)))
                  ((iguales? (resto l1)) (resto l2))))))))))))
;;; pruebas
(probar "dos listas vacías son iguales"
        (como-booleano (((listas-iguales? numeros-iguales?) lista-vacia) lista-vacia))
        #t)
(probar "la misma lista de tres números"
        (como-booleano (((listas-iguales? numeros-iguales?) (de-lista '(4 8 15))) (de-lista '(4 8 15))))
        #t)
(probar "un elemento distinto en el medio"
        (como-booleano (((listas-iguales? numeros-iguales?) (de-lista '(4 8 15))) (de-lista '(4 9 15))))
        #f)
(probar "la primera más corta"
        (como-booleano (((listas-iguales? numeros-iguales?) (de-lista '(4 8))) (de-lista '(4 8 15))))
        #f)
(probar "la segunda más corta"
        (como-booleano (((listas-iguales? numeros-iguales?) (de-lista '(4 8 15))) (de-lista '(4 8))))
        #f)
(probar "una vacía y otra no"
        (como-booleano (((listas-iguales? numeros-iguales?) lista-vacia) (de-lista '(1))))
        #f)
(probar "con otra igualdad de elementos: la de los símbolos"
        (como-booleano
         (((listas-iguales? (lambda (a) (lambda (b) (if (eq? a b) verdadero falso))))
           (de-lista '(sol luna)))
          (de-lista '(sol luna))))
        #t)
(probar "la igualdad de los elementos decide: módulo 10"
        (como-booleano
         (((listas-iguales? (lambda (m) (lambda (n) (if (= (remainder m 10) (remainder n 10)) verdadero falso))))
           (de-lista '(13 27)))
          (de-lista '(3 7))))
        #t)
