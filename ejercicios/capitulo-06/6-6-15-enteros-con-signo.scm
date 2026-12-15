; fuentes: ML-8.48, ROJ-P2, ROJ-P3, ROJ-P6
;;; propuesto
; Un entero se codifica como un par (signo, magnitud): la izquierda es
; un booleano codificado, verdadero si el entero es negativo, y la
; derecha es un natural de MacLennan, su valor absoluto. El cero tiene
; una sola representación: su signo es siempre falso. Escribir:
; - crea-entero, que recibe el signo y la magnitud y arma el entero,
;   con el signo falso si la magnitud es cero;
; - negativo? y magnitud, los selectores;
; - entero-codificado (desde un entero de Scheme) y como-entero (a un
;   entero de Scheme);
; - negado, suma-entera, resta-entera y producto-entero.
; Las de dos argumentos van sin currificar, como suma. Las operaciones
; de los naturales ya están escritas; resta trunca en cero.
;    (como-entero (suma-entera (entero-codificado 5) (entero-codificado -3)))  ; ⇒ 2
;    (como-entero (negado (entero-codificado 4)))                           ; ⇒ -4

; Booleanos, del ejemplo 6-6-booleanos.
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

; Pares, del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Naturales de MacLennan, del ejercicio 6-6-04.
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

; La suma, del ejercicio 6-6-04; la resta, el producto y menor?, como
; en el ejercicio 6-6-10. Las ramas de si van demoradas.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))

; m - n, o cero si n es mayor que m.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; firma: booleano-codificado natural-codificado -> entero-codificado
(define (crea-entero negativo m)
  ...)

; firma: entero-codificado -> booleano-codificado
(define (negativo? e)
  ...)

; firma: entero-codificado -> natural-codificado
(define (magnitud e)
  ...)

; firma: entero -> entero-codificado
(define (entero-codificado k)
  ...)

; firma: entero-codificado -> entero
(define (como-entero e)
  ...)

; firma: entero-codificado -> entero-codificado
(define (negado e)
  ...)

; firma: entero-codificado entero-codificado -> entero-codificado
(define (suma-entera a b)
  ...)

; firma: entero-codificado entero-codificado -> entero-codificado
(define (resta-entera a b)
  ...)

; firma: entero-codificado entero-codificado -> entero-codificado
(define (producto-entero a b)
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

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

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
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; El signo queda verdadero solo si se pidió negativo y la magnitud no es
; cero: así el cero tiene una sola representación.
; firma: booleano-codificado natural-codificado -> entero-codificado
(define (crea-entero negativo m)
  ((par ((y negativo) (no (cero? m)))) m))

; firma: entero-codificado -> booleano-codificado
(define (negativo? e)
  (izquierda e))

; firma: entero-codificado -> natural-codificado
(define (magnitud e)
  (derecha e))

; firma: entero -> entero-codificado
(define (entero-codificado k)
  (if (< k 0)
      (crea-entero verdadero (natural-codificado (- k)))
      (crea-entero falso (natural-codificado k))))

; firma: entero-codificado -> entero
(define (como-entero e)
  (if (como-booleano (negativo? e))
      (- (como-natural (magnitud e)))
      (como-natural (magnitud e))))

; firma: entero-codificado -> entero-codificado
(define (negado e)
  (crea-entero (no (negativo? e)) (magnitud e)))

; Dos enteros tienen el mismo signo si los dos son negativos o ninguno
; lo es.
; firma: entero-codificado entero-codificado -> booleano-codificado
(define (mismo-signo? a b)
  (((si (negativo? a)) (negativo? b)) (no (negativo? b))))

; Con el mismo signo se suman las magnitudes. Con signos distintos se
; resta la magnitud menor de la mayor, y queda el signo de la mayor. Las
; ramas no son recursivas: se calculan las dos, y si elige una.
; firma: entero-codificado entero-codificado -> entero-codificado
(define (suma-entera a b)
  (((si (mismo-signo? a b))
    (crea-entero (negativo? a) (suma (magnitud a) (magnitud b))))
   (((si (menor? (magnitud a) (magnitud b)))
     (crea-entero (negativo? b) (resta (magnitud b) (magnitud a))))
    (crea-entero (negativo? a) (resta (magnitud a) (magnitud b))))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (resta-entera a b)
  (suma-entera a (negado b)))

; El producto es negativo si los signos difieren; crea-entero corrige el
; signo cuando el producto es cero.
; firma: entero-codificado entero-codificado -> entero-codificado
(define (producto-entero a b)
  (crea-entero (no (mismo-signo? a b))
               (producto (magnitud a) (magnitud b))))
;;; alternativa diferencia-de-naturales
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

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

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
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (producto m n)
  ((((si (cero? n))
     (lambda () cero))
    (lambda () (suma m (producto m (predecesor n)))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Otra representación: un entero es un par de naturales (p, q) y vale
; p - q. El 2 es (2, 0), pero también (5, 3): cada entero tiene muchas
; representaciones, y ninguna operación necesita elegir por el signo.
; firma: booleano-codificado natural-codificado -> entero-codificado
(define (crea-entero negativo m)
  (((si negativo) ((par cero) m)) ((par m) cero)))

; Negativo si lo que se resta es más que lo que se suma.
; firma: entero-codificado -> booleano-codificado
(define (negativo? e)
  (menor? (izquierda e) (derecha e)))

; Una de las dos restas truncadas es cero, y la otra es el valor absoluto.
; firma: entero-codificado -> natural-codificado
(define (magnitud e)
  (suma (resta (izquierda e) (derecha e))
        (resta (derecha e) (izquierda e))))

; firma: entero -> entero-codificado
(define (entero-codificado k)
  (if (< k 0)
      (crea-entero verdadero (natural-codificado (- k)))
      (crea-entero falso (natural-codificado k))))

; firma: entero-codificado -> entero
(define (como-entero e)
  (- (como-natural (izquierda e)) (como-natural (derecha e))))

; firma: entero-codificado -> entero-codificado
(define (negado e)
  ((par (derecha e)) (izquierda e)))

; (p - q) + (r - s) = (p + r) - (q + s)
; firma: entero-codificado entero-codificado -> entero-codificado
(define (suma-entera a b)
  ((par (suma (izquierda a) (izquierda b)))
   (suma (derecha a) (derecha b))))

; firma: entero-codificado entero-codificado -> entero-codificado
(define (resta-entera a b)
  (suma-entera a (negado b)))

; (p - q)(r - s) = (pr + qs) - (ps + qr)
; firma: entero-codificado entero-codificado -> entero-codificado
(define (producto-entero a b)
  ((par (suma (producto (izquierda a) (izquierda b))
              (producto (derecha a) (derecha b))))
   (suma (producto (izquierda a) (derecha b))
         (producto (derecha a) (izquierda b)))))
;;; pruebas
(probar "crea-entero arma un negativo"
        (como-booleano (negativo? (crea-entero verdadero (natural-codificado 3))))
        #t)
(probar "magnitud devuelve el valor absoluto"
        (como-natural (magnitud (crea-entero verdadero (natural-codificado 3))))
        3)
(probar "crea-entero arma un positivo"
        (como-booleano (negativo? (crea-entero falso (natural-codificado 2))))
        #f)
(probar "el cero nunca es negativo, aunque se lo pida"
        (como-booleano (negativo? (crea-entero verdadero cero)))
        #f)
(probar "entero-codificado de -4: negativo, de magnitud 4"
        (list (como-booleano (negativo? (entero-codificado -4)))
              (como-natural (magnitud (entero-codificado -4))))
        '(#t 4))
(probar "como-entero deshace entero-codificado"
        (map (lambda (k) (como-entero (entero-codificado k))) '(-6 -1 0 1 6))
        '(-6 -1 0 1 6))
(probar "negado de un positivo"
        (como-entero (negado (entero-codificado 5)))
        -5)
(probar "negado de un negativo"
        (como-entero (negado (entero-codificado -2)))
        2)
(probar "negado del cero no es negativo"
        (como-booleano (negativo? (negado (entero-codificado 0))))
        #f)
(probar "suma de dos positivos"
        (como-entero (suma-entera (entero-codificado 2) (entero-codificado 3)))
        5)
(probar "suma de dos negativos"
        (como-entero (suma-entera (entero-codificado -4) (entero-codificado -2)))
        -6)
(probar "suma con signos distintos, gana el positivo"
        (como-entero (suma-entera (entero-codificado 5) (entero-codificado -3)))
        2)
(probar "suma con signos distintos, gana el negativo"
        (como-entero (suma-entera (entero-codificado -5) (entero-codificado 3)))
        -2)
(probar "un entero más su opuesto da un cero no negativo"
        (let ((s (suma-entera (entero-codificado 3) (entero-codificado -3))))
          (list (como-entero s) (como-booleano (negativo? s))))
        '(0 #f))
(probar "resta que cruza el cero"
        (como-entero (resta-entera (entero-codificado 2) (entero-codificado 5)))
        -3)
(probar "resta de dos negativos"
        (como-entero (resta-entera (entero-codificado -1) (entero-codificado -4)))
        3)
(probar "resta desde el cero"
        (como-entero (resta-entera (entero-codificado 0) (entero-codificado 6)))
        -6)
(probar "producto de signos distintos"
        (como-entero (producto-entero (entero-codificado -3) (entero-codificado 4)))
        -12)
(probar "producto de dos negativos"
        (como-entero (producto-entero (entero-codificado -2) (entero-codificado -3)))
        6)
(probar "producto por cero: cero, no negativo"
        (let ((p (producto-entero (entero-codificado -5) (entero-codificado 0))))
          (list (como-entero p) (como-booleano (negativo? p))))
        '(0 #f))
