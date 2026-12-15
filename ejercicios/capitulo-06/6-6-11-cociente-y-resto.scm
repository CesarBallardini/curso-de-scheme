; fuentes: ML-8.43, ML-8.45, ML-8.38, ROJ-P4, MIC-ej-division, MIC-4.6
;;; propuesto
; Sobre los naturales de MacLennan, con resta y menor? del ejercicio
; 6-6-10, escribir:
; - cociente-y-resto, que recibe m y n, con n distinto de cero, y
;   devuelve el par codificado (cociente, resto) de dividir m por n: si
;   m es menor que n, el cociente es cero y el resto es m; si no, se
;   divide m - n por n, y el cociente es uno más;
; - cociente y resto-de-division, cada uno por separado, a partir de
;   cociente-y-resto.
; La elección va con si y las ramas demoradas, como en el ejercicio
; 6-6-10.
;    (como-natural (cociente (natural-codificado 9) (natural-codificado 2)))           ; ⇒ 4
;    (como-natural (resto-de-division (natural-codificado 9) (natural-codificado 2)))  ; ⇒ 1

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

; Del ejercicio 6-6-10: la resta truncada en cero, y si m es menor
; que n.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> booleano-codificado
(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; firma: natural-codificado natural-codificado -> (par-codificado-de natural-codificado natural-codificado)
(define (cociente-y-resto m n)
  ...)

; firma: natural-codificado natural-codificado -> natural-codificado
(define (cociente m n)
  ...)

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resto-de-division m n)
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

(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Si m < n, el par (0, m). Si no, la división de m - n por n da (q, r),
; y la de m da (q + 1, r): el let guarda esa división para usarla dos
; veces sin calcularla dos veces.
; firma: natural-codificado natural-codificado -> (par-codificado-de natural-codificado natural-codificado)
(define (cociente-y-resto m n)
  ((((si (menor? m n))
     (lambda () ((par cero) m)))
    (lambda ()
      (let ((anterior (cociente-y-resto (resta m n) n)))
        ((par (sucesor (izquierda anterior))) (derecha anterior)))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (cociente m n)
  (izquierda (cociente-y-resto m n)))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resto-de-division m n)
  (derecha (cociente-y-resto m n)))
;;; alternativa como-maclennan
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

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

(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; Del ejercicio 6-6-10.
; firma: natural-codificado natural-codificado -> booleano-codificado
(define (igual? m n)
  ((((si (cero? m))
     (lambda () (cero? n)))
    (lambda ()
      ((((si (cero? n))
         (lambda () falso))
        (lambda () (igual? (predecesor m) (predecesor n)))))))))

; La definición de MacLennan tiene un caso más: dividir por uno da
; (m, 0) de una vez, sin restar m veces.
; firma: natural-codificado natural-codificado -> (par-codificado-de natural-codificado natural-codificado)
(define (cociente-y-resto m n)
  ((((si (igual? n (sucesor cero)))
     (lambda () ((par m) cero)))
    (lambda ()
      ((((si (menor? m n))
         (lambda () ((par cero) m)))
        (lambda ()
          (let ((anterior (cociente-y-resto (resta m n) n)))
            ((par (sucesor (izquierda anterior))) (derecha anterior))))))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (cociente m n)
  (izquierda (cociente-y-resto m n)))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resto-de-division m n)
  (derecha (cociente-y-resto m n)))
;;; alternativa con-acumulador
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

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

(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda ()
      ((((si (cero? m))
         (lambda () cero))
        (lambda () (resta (predecesor m) (predecesor n)))))))))

(define (menor? m n)
  ((((si (cero? n))
     (lambda () falso))
    (lambda ()
      ((((si (cero? m))
         (lambda () verdadero))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))

; El cociente se cuenta mientras se resta: q empieza en cero y gana uno
; por cada n que se le quita a r.
; firma: natural-codificado natural-codificado -> (par-codificado-de natural-codificado natural-codificado)
(define (cociente-y-resto m n)
  (let vuelta ((q cero) (r m))
    ((((si (menor? r n))
       (lambda () ((par q) r)))
      (lambda () (vuelta (sucesor q) (resta r n)))))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (cociente m n)
  (izquierda (cociente-y-resto m n)))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (resto-de-division m n)
  (derecha (cociente-y-resto m n)))
;;; pruebas
(probar "nueve entre dos"
        ((cociente-y-resto (natural-codificado 9) (natural-codificado 2))
         (lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))
        '(4 1))
(probar "nueve entre tres"
        ((cociente-y-resto (natural-codificado 9) (natural-codificado 3))
         (lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))
        '(3 0))
(probar "dos entre cinco"
        ((cociente-y-resto (natural-codificado 2) (natural-codificado 5))
         (lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))
        '(0 2))
(probar "cero entre tres"
        ((cociente-y-resto (natural-codificado 0) (natural-codificado 3))
         (lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))
        '(0 0))
(probar "siete entre uno"
        ((cociente-y-resto (natural-codificado 7) (natural-codificado 1))
         (lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))
        '(7 0))
(probar "ocho entre ocho"
        ((cociente-y-resto (natural-codificado 8) (natural-codificado 8))
         (lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))
        '(1 0))
(probar "el cociente de nueve entre cuatro"
        (como-natural (cociente (natural-codificado 9) (natural-codificado 4)))
        2)
(probar "el cociente de seis entre siete"
        (como-natural (cociente (natural-codificado 6) (natural-codificado 7)))
        0)
(probar "el resto de nueve entre cuatro"
        (como-natural (resto-de-division (natural-codificado 9) (natural-codificado 4)))
        1)
(probar "el resto de seis entre siete"
        (como-natural (resto-de-division (natural-codificado 6) (natural-codificado 7)))
        6)
(probar "el resto de cinco entre cinco"
        (como-natural (resto-de-division (natural-codificado 5) (natural-codificado 5)))
        0)
;;; clasificar
; Decidir si cada frase es verdadera o falsa.
; opciones: verdadera, falsa
"En la suma, la resta y el producto, la llamada recursiva recibe el predecesor de un argumento; en la división recibe m − n, que baja de a n unidades." ; ⇒ verdadera
; Por eso la recursión de la división no sigue la forma de los naturales, cero o sucesor de otro, sino que salta: de 9 a 7, a 5, a 3, a 1.
"Para saber cuándo parar, la división tiene que comparar el dividendo con el divisor: no alcanza con preguntar si un argumento es el cero." ; ⇒ verdadera
; El caso base es m < n, una comparación que a su vez es recursiva. Las otras tres paran cuando un argumento llega al cero.
"Con el divisor cero, la recursión de cociente-y-resto no termina." ; ⇒ verdadera
; m − 0 es m, y ningún natural es menor que cero: la llamada recursiva recibe los mismos argumentos, una y otra vez. Por eso el enunciado pide un divisor distinto de cero.
"La división da dos resultados, el cociente y el resto, y por eso conviene escribirla como una función que devuelve un par." ; ⇒ verdadera
; Los dos salen de la misma recursión: calcularlos por separado repetiría todo el trabajo.
"La recursión de la división usa la resta y la comparación, que también son recursivas." ; ⇒ verdadera
; Como el producto, que usa la suma: cada vuelta de la división hace un recorrido entero de resta y otro de menor?.
"La división es más complicada porque los naturales de MacLennan no tienen predecesor." ; ⇒ falsa
; Lo tienen, y es un solo selector: la derecha del par. El que es difícil es el predecesor de los numerales de Church.
"La división no se puede escribir por recursión: hace falta un ciclo con una variable que cambia." ; ⇒ falsa
; cociente-y-resto es recursiva, y su alternativa con acumulador es un ciclo escrito como recursión de cola, sin ninguna variable que cambie.
"La recursión de la división termina por la misma razón que la de la suma: el segundo argumento baja de a uno hasta el cero." ; ⇒ falsa
; El divisor n no cambia nunca. Lo que baja es el dividendo, de a n unidades, y termina porque n no es el cero: en algún momento m es menor que n.
