; fuentes: ML-8.47, PLLC-4.3
;;; propuesto
; Un natural en binario es una lista codificada de bits, y un bit es un
; booleano codificado: verdadero es 1 y falso es 0. El primer elemento
; es el bit menos significativo: el seis, 110 en binario, es la lista
; (falso verdadero verdadero). El cero es la lista vacía. Una lista
; puede traer ceros de más al final, que no cambian el número: los
; ceros a la izquierda de 0110. Escribir:
; - siguiente-binario, que recibe un natural en binario y devuelve el
;   siguiente, con acarreo;
; - suma-binaria, que recibe dos y devuelve su suma, bit a bit;
; - igual-binario? y menor-binario?, que comparan dos naturales en
;   binario y devuelven un booleano codificado; los ceros de más no
;   cuentan.
; Si los datos no traen ceros de más, los resultados tampoco. Ninguna
; pasa por los números de Scheme: las conversiones son para probar. Las
; funciones recursivas eligen con si y las ramas demoradas en
; (lambda () ...), como en el ejemplo 6-6-booleanos: si no, la
; recursión no termina.
;    (como-natural-binario (siguiente-binario (binario-codificado 7)))  ; ⇒ 8
;    (como-natural-binario
;     (suma-binaria (binario-codificado 13) (binario-codificado 7)))   ; ⇒ 20
;    (como-booleano
;     (menor-binario? (binario-codificado 3) (binario-codificado 12))) ; ⇒ #t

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

; Del ejercicio 6-6-08.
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

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))

; Las conversiones, para probar.
; firma: binario-codificado -> natural
(define (como-natural-binario b)
  (if (como-booleano (vacia? b))
      0
      (+ (if (como-booleano (primero b)) 1 0)
         (* 2 (como-natural-binario (resto b))))))

; firma: natural -> binario-codificado
(define (binario-codificado k)
  (if (= k 0)
      lista-vacia
      ((con-primero (if (odd? k) verdadero falso))
       (binario-codificado (quotient k 2)))))

; firma: binario-codificado -> binario-codificado
(define (siguiente-binario b)
  ...)

; firma: binario-codificado binario-codificado -> binario-codificado
(define (suma-binaria a b)
  ...)

; firma: binario-codificado binario-codificado -> booleano-codificado
(define (igual-binario? a b)
  ...)

; firma: binario-codificado binario-codificado -> booleano-codificado
(define (menor-binario? a b)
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

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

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

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))

; firma: binario-codificado -> natural
(define (como-natural-binario b)
  (if (como-booleano (vacia? b))
      0
      (+ (if (como-booleano (primero b)) 1 0)
         (* 2 (como-natural-binario (resto b))))))

; firma: natural -> binario-codificado
(define (binario-codificado k)
  (if (= k 0)
      lista-vacia
      ((con-primero (if (odd? k) verdadero falso))
       (binario-codificado (quotient k 2)))))

; El cero da 1. Un último bit 0 pasa a 1 y el resto queda igual; un
; último bit 1 pasa a 0 y lleva uno al siguiente del resto.
; firma: binario-codificado -> binario-codificado
(define (siguiente-binario b)
  ((((si (vacia? b))
     (lambda () ((con-primero verdadero) lista-vacia)))
    (lambda ()
      ((((si (primero b))
         (lambda () ((con-primero falso) (siguiente-binario (resto b)))))
        (lambda () ((con-primero verdadero) (resto b)))))))))

; Verdadero cuando los dos bits son distintos: el bit de una suma sin
; acarreo.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o-exclusivo
  (lambda (p) (lambda (q) ((p (no q)) q))))

; Cada vuelta suma un bit de cada uno y el acarreo c que llega: el bit
; del resultado es 1 si hay uno o tres unos, y el acarreo que sigue es 1
; si hay dos o tres. Cuando una lista se acaba, queda la otra, con el
; acarreo sumado si es 1.
; firma: binario-codificado binario-codificado booleano-codificado -> binario-codificado
(define (suma-con-acarreo a b c)
  ((((si (vacia? a))
     (lambda () (((si c) (siguiente-binario b)) b)))
    (lambda ()
      ((((si (vacia? b))
         (lambda () (((si c) (siguiente-binario a)) a)))
        (lambda ()
          (let ((p (primero a))
                (q (primero b)))
            ((con-primero ((o-exclusivo ((o-exclusivo p) q)) c))
             (suma-con-acarreo (resto a)
                               (resto b)
                               ((o ((y p) q)) ((y c) ((o p) q)))))))))))))

; firma: binario-codificado binario-codificado -> binario-codificado
(define (suma-binaria a b)
  (suma-con-acarreo a b falso))

; Verdadero cuando todos los bits son 0, también la lista vacía.
; firma: binario-codificado -> booleano-codificado
(define (cero-binario? b)
  ((((si (vacia? b))
     (lambda () verdadero))
    (lambda () ((y (no (primero b))) (cero-binario? (resto b)))))))

; Si una lista se acaba, la otra tiene que ser cero; si no, los últimos
; bits son iguales y el resto también.
; firma: binario-codificado binario-codificado -> booleano-codificado
(define (igual-binario? a b)
  ((((si (vacia? a))
     (lambda () (cero-binario? b)))
    (lambda ()
      ((((si (vacia? b))
         (lambda () (cero-binario? a)))
        (lambda ()
          ((y (no ((o-exclusivo (primero a)) (primero b))))
           (igual-binario? (resto a) (resto b))))))))))

; Los bits altos deciden: a es menor si su resto es menor, o si los
; restos son iguales y el último bit de a es 0 y el de b es 1.
; firma: binario-codificado binario-codificado -> booleano-codificado
(define (menor-binario? a b)
  ((((si (vacia? a))
     (lambda () (no (cero-binario? b))))
    (lambda ()
      ((((si (vacia? b))
         (lambda () falso))
        (lambda ()
          ((o (menor-binario? (resto a) (resto b)))
           ((y (igual-binario? (resto a) (resto b)))
            ((y (no (primero a))) (primero b)))))))))))
;;; alternativa sin-si
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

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

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))

; firma: binario-codificado -> natural
(define (como-natural-binario b)
  (if (como-booleano (vacia? b))
      0
      (+ (if (como-booleano (primero b)) 1 0)
         (* 2 (como-natural-binario (resto b))))))

; firma: natural -> binario-codificado
(define (binario-codificado k)
  (if (= k 0)
      lista-vacia
      ((con-primero (if (odd? k) verdadero falso))
       (binario-codificado (quotient k 2)))))

; (si c) se comporta como c: el booleano mismo elige entre las dos
; ramas demoradas, sin si.
; firma: binario-codificado -> binario-codificado
(define (siguiente-binario b)
  ((((vacia? b)
     (lambda () ((con-primero verdadero) lista-vacia)))
    (lambda ()
      ((((primero b)
         (lambda () ((con-primero falso) (siguiente-binario (resto b)))))
        (lambda () ((con-primero verdadero) (resto b)))))))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o-exclusivo
  (lambda (p) (lambda (q) ((p (no q)) q))))

; firma: binario-codificado binario-codificado booleano-codificado -> binario-codificado
(define (suma-con-acarreo a b c)
  ((((vacia? a)
     (lambda () ((c (siguiente-binario b)) b)))
    (lambda ()
      ((((vacia? b)
         (lambda () ((c (siguiente-binario a)) a)))
        (lambda ()
          (let ((p (primero a))
                (q (primero b)))
            ((con-primero ((o-exclusivo ((o-exclusivo p) q)) c))
             (suma-con-acarreo (resto a)
                               (resto b)
                               ((o ((y p) q)) ((y c) ((o p) q)))))))))))))

; firma: binario-codificado binario-codificado -> binario-codificado
(define (suma-binaria a b)
  (suma-con-acarreo a b falso))

; firma: binario-codificado -> booleano-codificado
(define (cero-binario? b)
  ((((vacia? b)
     (lambda () verdadero))
    (lambda () ((y (no (primero b))) (cero-binario? (resto b)))))))

; firma: binario-codificado binario-codificado -> booleano-codificado
(define (igual-binario? a b)
  ((((vacia? a)
     (lambda () (cero-binario? b)))
    (lambda ()
      ((((vacia? b)
         (lambda () (cero-binario? a)))
        (lambda ()
          ((y (no ((o-exclusivo (primero a)) (primero b))))
           (igual-binario? (resto a) (resto b))))))))))

; firma: binario-codificado binario-codificado -> booleano-codificado
(define (menor-binario? a b)
  ((((vacia? a)
     (lambda () (no (cero-binario? b))))
    (lambda ()
      ((((vacia? b)
         (lambda () falso))
        (lambda ()
          ((o (menor-binario? (resto a) (resto b)))
           ((y (igual-binario? (resto a) (resto b)))
            ((y (no (primero a))) (primero b)))))))))))
;;; alternativa con-acumulador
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

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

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

; firma: (lista-codificada-de a) -> (lista-de a)
(define (como-lista l)
  (if (como-booleano (vacia? l))
      '()
      (cons (primero l) (como-lista (resto l)))))

; firma: binario-codificado -> natural
(define (como-natural-binario b)
  (if (como-booleano (vacia? b))
      0
      (+ (if (como-booleano (primero b)) 1 0)
         (* 2 (como-natural-binario (resto b))))))

; firma: natural -> binario-codificado
(define (binario-codificado k)
  (if (= k 0)
      lista-vacia
      ((con-primero (if (odd? k) verdadero falso))
       (binario-codificado (quotient k 2)))))

; firma: binario-codificado -> binario-codificado
(define (siguiente-binario b)
  ((((si (vacia? b))
     (lambda () ((con-primero verdadero) lista-vacia)))
    (lambda ()
      ((((si (primero b))
         (lambda () ((con-primero falso) (siguiente-binario (resto b)))))
        (lambda () ((con-primero verdadero) (resto b)))))))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o-exclusivo
  (lambda (p) (lambda (q) ((p (no q)) q))))

; firma: binario-codificado binario-codificado booleano-codificado -> binario-codificado
(define (suma-con-acarreo a b c)
  ((((si (vacia? a))
     (lambda () (((si c) (siguiente-binario b)) b)))
    (lambda ()
      ((((si (vacia? b))
         (lambda () (((si c) (siguiente-binario a)) a)))
        (lambda ()
          (let ((p (primero a))
                (q (primero b)))
            ((con-primero ((o-exclusivo ((o-exclusivo p) q)) c))
             (suma-con-acarreo (resto a)
                               (resto b)
                               ((o ((y p) q)) ((y c) ((o p) q)))))))))))))

; firma: binario-codificado binario-codificado -> binario-codificado
(define (suma-binaria a b)
  (suma-con-acarreo a b falso))

; firma: binario-codificado -> booleano-codificado
(define (cero-binario? b)
  ((((si (vacia? b))
     (lambda () verdadero))
    (lambda () ((y (no (primero b))) (cero-binario? (resto b)))))))

; Una sola pasada, de los bits bajos a los altos: bajos dice si a es
; menor que b mirando solo los bits ya recorridos. Un par de bits
; distintos manda sobre lo anterior: a es menor si el bit de b es el 1.
; firma: binario-codificado binario-codificado booleano-codificado -> booleano-codificado
(define (menor-con-bajos a b bajos)
  ((((si (vacia? a))
     (lambda () (((si (cero-binario? b)) bajos) verdadero)))
    (lambda ()
      ((((si (vacia? b))
         (lambda () (((si (cero-binario? a)) bajos) falso)))
        (lambda ()
          (menor-con-bajos (resto a)
                           (resto b)
                           (((si ((o-exclusivo (primero a)) (primero b)))
                             (primero b))
                            bajos)))))))))

; firma: binario-codificado binario-codificado -> booleano-codificado
(define (menor-binario? a b)
  (menor-con-bajos a b falso))

; Iguales es que ninguno sea menor que el otro.
; firma: binario-codificado binario-codificado -> booleano-codificado
(define (igual-binario? a b)
  ((y (no (menor-binario? a b))) (no (menor-binario? b a))))
;;; pruebas
(probar "el siguiente del cero es el uno"
        (como-natural-binario (siguiente-binario lista-vacia))
        1)
(probar "el siguiente de 19 es 20"
        (como-natural-binario (siguiente-binario (binario-codificado 19)))
        20)
(probar "el siguiente de 111 es 1000, sin ceros de más"
        (map como-booleano (como-lista (siguiente-binario (binario-codificado 7))))
        '(#f #f #f #t))
(probar "el siguiente de 1010 es 1011"
        (map como-booleano (como-lista (siguiente-binario (binario-codificado 10))))
        '(#t #t #f #t))
(probar "13 más 7"
        (como-natural-binario
         (suma-binaria (binario-codificado 13) (binario-codificado 7)))
        20)
(probar "15 más 1 acarrea hasta el final"
        (como-natural-binario
         (suma-binaria (binario-codificado 15) (binario-codificado 1)))
        16)
(probar "sumar cero, de un lado y del otro"
        (list (como-natural-binario
               (suma-binaria (binario-codificado 9) lista-vacia))
              (como-natural-binario
               (suma-binaria lista-vacia (binario-codificado 9))))
        '(9 9))
(probar "5 más 3 es 1000, sin ceros de más"
        (map como-booleano
             (como-lista (suma-binaria (binario-codificado 5) (binario-codificado 3))))
        '(#f #f #f #t))
(probar "cero más cero es la lista vacía"
        (como-lista (suma-binaria lista-vacia lista-vacia))
        '())
(probar "6 más 6, con un dato con ceros de más"
        (como-natural-binario
         (suma-binaria ((con-primero falso)
                        ((con-primero verdadero)
                         ((con-primero verdadero)
                          ((con-primero falso) lista-vacia))))
                       (binario-codificado 6)))
        12)
(probar "12 es igual a 12"
        (como-booleano (igual-binario? (binario-codificado 12) (binario-codificado 12)))
        #t)
(probar "12 no es igual a 13"
        (como-booleano (igual-binario? (binario-codificado 12) (binario-codificado 13)))
        #f)
(probar "6 no es igual a 12, aunque tengan los mismos unos"
        (como-booleano (igual-binario? (binario-codificado 6) (binario-codificado 12)))
        #f)
(probar "el cero es igual a 00"
        (como-booleano (igual-binario? lista-vacia
                                       ((con-primero falso)
                                        ((con-primero falso) lista-vacia))))
        #t)
(probar "100 es igual a 0100"
        (como-booleano (igual-binario? ((con-primero falso)
                                        ((con-primero falso)
                                         ((con-primero verdadero)
                                          ((con-primero falso) lista-vacia))))
                                       (binario-codificado 4)))
        #t)
(probar "3 es menor que 12"
        (como-booleano (menor-binario? (binario-codificado 3) (binario-codificado 12)))
        #t)
(probar "12 no es menor que 3"
        (como-booleano (menor-binario? (binario-codificado 12) (binario-codificado 3)))
        #f)
(probar "17 no es menor que 17"
        (como-booleano (menor-binario? (binario-codificado 17) (binario-codificado 17)))
        #f)
(probar "18 es menor que 20, y 20 no es menor que 18"
        (list (como-booleano (menor-binario? (binario-codificado 18) (binario-codificado 20)))
              (como-booleano (menor-binario? (binario-codificado 20) (binario-codificado 18))))
        '(#t #f))
(probar "0 es menor que 1"
        (como-booleano (menor-binario? lista-vacia (binario-codificado 1)))
        #t)
(probar "00 no es menor que el cero"
        (como-booleano (menor-binario? ((con-primero falso)
                                        ((con-primero falso) lista-vacia))
                                       lista-vacia))
        #f)
