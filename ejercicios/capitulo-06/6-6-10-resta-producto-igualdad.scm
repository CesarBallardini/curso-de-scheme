; fuentes: ML-8.34, ML-8.36, ML-8.39, ML-8.40, ROJ-3.4-comparar, ROJ-P1, TAPL-5.2.5, TAPL-5.2.7, MIC-ej-potencia, MIC-ej-resta, MIC-ej-comparaciones, MIC-4.5
;;; propuesto
; Sobre los naturales de MacLennan del ejercicio 6-6-04, escribir por
; recursión, como suma:
; - resta, m - n, truncada en cero: si n es mayor que m, da el cero;
; - producto, m * n, con el cero como caso base;
; - igual?, si m y n son iguales, como booleano codificado;
; - menor?, si m es menor que n, como booleano codificado.
; Cada elección va con si y las ramas demoradas en lambda sin
; parámetros, como en suma: Scheme calcula las dos ramas antes de
; llamar, y la rama recursiva calculada siempre no termina.
;    (como-natural (resta (natural-codificado 5) (natural-codificado 2)))    ; ⇒ 3
;    (como-booleano (menor? (natural-codificado 2) (natural-codificado 5)))  ; ⇒ #t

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

; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ...)

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ...)

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (igual? m n)
  ...)

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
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

(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; m - n, truncada en cero: si n es mayor que m, da el cero.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; m * 0 es 0, y m * n es m + m * (n - 1).
; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; Se toma el predecesor de los dos hasta que uno llega al cero.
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
;;; alternativa con-la-resta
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

(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; m - n, truncada en cero: si n es mayor que m, da el cero.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; m * 0 es 0, y m * n es m + m * (n - 1).
; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; m = n si las dos restas truncadas dan cero: ni m le gana a n, ni n
; a m. Sin recursión propia: la hace resta.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (igual? m n)
  ((y (cero? (resta m n))) (cero? (resta n m))))

; m < n si a n le sobra algo después de quitarle m.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  (no (cero? (resta n m))))
;;; alternativa con-predecesor-truncado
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

(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; El predecesor del cero es el cero. Las dos ramas se calculan, pero
; ninguna es recursiva: no hace falta demorarlas.
; firma: natural-codificado -> natural-codificado
(define predecesor-truncado
  (lambda (k) (((si (cero? k)) cero) (predecesor k))))

; m - n es el predecesor de m - (n - 1): se quita una unidad por vuelta.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (predecesor-truncado (resta m (predecesor n)))))))

; m * 0 es 0, y m * n es m + m * (n - 1).
; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; Se toma el predecesor de los dos hasta que uno llega al cero.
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
;;; pruebas
(probar "cinco menos dos"
        (como-natural (resta (natural-codificado 5) (natural-codificado 2)))
        3)
(probar "menos cero"
        (como-natural (resta (natural-codificado 4) (natural-codificado 0)))
        4)
(probar "un número menos sí mismo"
        (como-natural (resta (natural-codificado 6) (natural-codificado 6)))
        0)
(probar "la resta truncada en cero"
        (como-natural (resta (natural-codificado 2) (natural-codificado 5)))
        0)
(probar "cero menos algo"
        (como-natural (resta (natural-codificado 0) (natural-codificado 3)))
        0)
(probar "tres por dos"
        (como-natural (producto (natural-codificado 3) (natural-codificado 2)))
        6)
(probar "dos por tres"
        (como-natural (producto (natural-codificado 2) (natural-codificado 3)))
        6)
(probar "por cero"
        (como-natural (producto (natural-codificado 5) (natural-codificado 0)))
        0)
(probar "cero por"
        (como-natural (producto (natural-codificado 0) (natural-codificado 4)))
        0)
(probar "uno por seis"
        (como-natural (producto (natural-codificado 1) (natural-codificado 6)))
        6)
(probar "tres es igual a tres"
        (como-booleano (igual? (natural-codificado 3) (natural-codificado 3)))
        #t)
(probar "cero es igual a cero"
        (como-booleano (igual? (natural-codificado 0) (natural-codificado 0)))
        #t)
(probar "tres no es igual a cuatro"
        (como-booleano (igual? (natural-codificado 3) (natural-codificado 4)))
        #f)
(probar "cinco no es igual a dos"
        (como-booleano (igual? (natural-codificado 5) (natural-codificado 2)))
        #f)
(probar "cero no es igual a dos"
        (como-booleano (igual? (natural-codificado 0) (natural-codificado 2)))
        #f)
(probar "dos es menor que cinco"
        (como-booleano (menor? (natural-codificado 2) (natural-codificado 5)))
        #t)
(probar "cero es menor que uno"
        (como-booleano (menor? (natural-codificado 0) (natural-codificado 1)))
        #t)
(probar "cinco no es menor que dos"
        (como-booleano (menor? (natural-codificado 5) (natural-codificado 2)))
        #f)
(probar "cuatro no es menor que cuatro"
        (como-booleano (menor? (natural-codificado 4) (natural-codificado 4)))
        #f)
(probar "cero no es menor que cero"
        (como-booleano (menor? (natural-codificado 0) (natural-codificado 0)))
        #f)
