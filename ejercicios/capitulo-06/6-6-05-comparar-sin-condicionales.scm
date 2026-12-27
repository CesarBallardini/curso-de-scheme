; fuentes: ML-8.46
;;; propuesto
; Con igual? y menor? del ejercicio 6-6-10, y los conectivos no, y, o,
; escribir las otras cuatro comparaciones de naturales de MacLennan:
; distinto?, mayor?, menor-o-igual? y mayor-o-igual?. Cada una devuelve
; un booleano codificado, y se escribe sin si, sin if y sin recursión:
; solo combinando las funciones dadas.
;    (como-booleano (mayor? (natural-codificado 5) (natural-codificado 2)))          ; ⇒ #t
;    (como-booleano (menor-o-igual? (natural-codificado 4) (natural-codificado 4)))  ; ⇒ #t

; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; Del ejercicio 6-6-02.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Los naturales de MacLennan, del ejercicio 6-6-04.
; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; Del ejercicio 6-6-10: si m es igual a n, y si m es menor que n.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (igual? m n)
  ((((si (cero? m))
     (lambda () (cero? n)))
    (lambda ()
      ((((si (cero? n))
         (lambda () falso))
        (lambda () (igual? (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (distinto? m n)
  ...)

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor? m n)
  ...)

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor-o-igual? m n)
  ...)

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor-o-igual? m n)
  ...)
;;; solucion
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(define no
  (lambda (p) ((p falso) verdadero)))

(define y
  (lambda (p) (lambda (q) ((p q) falso))))

(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

(define izquierda
  (lambda (p) (p verdadero)))

(define derecha
  (lambda (p) (p falso)))

(define cero
  ((par verdadero) verdadero))

(define sucesor
  (lambda (n) ((par falso) n)))

(define cero?
  (lambda (n) (izquierda n)))

(define predecesor
  (lambda (n) (derecha n)))

(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

(define (igual? m n)
  ((((si (cero? m))
     (lambda () (cero? n)))
    (lambda ()
      ((((si (cero? n))
         (lambda () falso))
        (lambda () (igual? (predecesor m) (predecesor n)))))))))

(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Distintos: no iguales.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (distinto? m n)
  (no (igual? m n)))

; m es mayor que n si n es menor que m: los argumentos se dan vuelta.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor? m n)
  (menor? n m))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor-o-igual? m n)
  ((o (menor? m n)) (igual? m n)))

; Mayor o igual: no menor.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor-o-igual? m n)
  (no (menor? m n)))
;;; alternativa solo-con-menor
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(define no
  (lambda (p) ((p falso) verdadero)))

(define y
  (lambda (p) (lambda (q) ((p q) falso))))

(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

(define izquierda
  (lambda (p) (p verdadero)))

(define derecha
  (lambda (p) (p falso)))

(define cero
  ((par verdadero) verdadero))

(define sucesor
  (lambda (n) ((par falso) n)))

(define cero?
  (lambda (n) (izquierda n)))

(define predecesor
  (lambda (n) (derecha n)))

(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

(define (igual? m n)
  ((((si (cero? m))
     (lambda () (cero? n)))
    (lambda ()
      ((((si (cero? n))
         (lambda () falso))
        (lambda () (igual? (predecesor m) (predecesor n)))))))))

(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Sin igual?, con menor?, no y o: dos naturales distintos son uno menor
; que el otro, y m <= n es que n no sea menor que m.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (distinto? m n)
  ((o (menor? m n)) (menor? n m)))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor? m n)
  (menor? n m))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor-o-igual? m n)
  (no (menor? n m)))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor-o-igual? m n)
  (no (menor? m n)))
;;; alternativa unas-con-otras
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(define no
  (lambda (p) ((p falso) verdadero)))

(define y
  (lambda (p) (lambda (q) ((p q) falso))))

(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

(define izquierda
  (lambda (p) (p verdadero)))

(define derecha
  (lambda (p) (p falso)))

(define cero
  ((par verdadero) verdadero))

(define sucesor
  (lambda (n) ((par falso) n)))

(define cero?
  (lambda (n) (izquierda n)))

(define predecesor
  (lambda (n) (derecha n)))

(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

(define (igual? m n)
  ((((si (cero? m))
     (lambda () (cero? n)))
    (lambda ()
      ((((si (cero? n))
         (lambda () falso))
        (lambda () (igual? (predecesor m) (predecesor n)))))))))

(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Cada comparación nueva usa las anteriores: mayor-o-igual? es
; menor-o-igual? con los argumentos al revés.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor? m n)
  (menor? n m))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor-o-igual? m n)
  (no (mayor? m n)))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (mayor-o-igual? m n)
  (menor-o-igual? n m))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (distinto? m n)
  ((o (menor? m n)) (mayor? m n)))
;;; pruebas
(probar "tres y tres no son distintos"
        (como-booleano (distinto? (natural-codificado 3) (natural-codificado 3)))
        #f)
(probar "dos y cinco son distintos"
        (como-booleano (distinto? (natural-codificado 2) (natural-codificado 5)))
        #t)
(probar "cinco y dos son distintos"
        (como-booleano (distinto? (natural-codificado 5) (natural-codificado 2)))
        #t)
(probar "cero y uno son distintos"
        (como-booleano (distinto? (natural-codificado 0) (natural-codificado 1)))
        #t)
(probar "cinco es mayor que dos"
        (como-booleano (mayor? (natural-codificado 5) (natural-codificado 2)))
        #t)
(probar "dos no es mayor que cinco"
        (como-booleano (mayor? (natural-codificado 2) (natural-codificado 5)))
        #f)
(probar "cuatro no es mayor que cuatro"
        (como-booleano (mayor? (natural-codificado 4) (natural-codificado 4)))
        #f)
(probar "dos es menor o igual que cinco"
        (como-booleano (menor-o-igual? (natural-codificado 2) (natural-codificado 5)))
        #t)
(probar "cuatro es menor o igual que cuatro"
        (como-booleano (menor-o-igual? (natural-codificado 4) (natural-codificado 4)))
        #t)
(probar "cinco no es menor o igual que dos"
        (como-booleano (menor-o-igual? (natural-codificado 5) (natural-codificado 2)))
        #f)
(probar "cinco es mayor o igual que dos"
        (como-booleano (mayor-o-igual? (natural-codificado 5) (natural-codificado 2)))
        #t)
(probar "cero es mayor o igual que cero"
        (como-booleano (mayor-o-igual? (natural-codificado 0) (natural-codificado 0)))
        #t)
(probar "dos no es mayor o igual que cinco"
        (como-booleano (mayor-o-igual? (natural-codificado 2) (natural-codificado 5)))
        #f)
(probar "uno no es mayor o igual que tres"
        (como-booleano (mayor-o-igual? (natural-codificado 1) (natural-codificado 3)))
        #f)
