; fuentes: L99-P27
;;; propuesto
; A. agrupamientos: todas las maneras de repartir los elementos de l, una
;    lista sin repetidos, en grupos disjuntos con las cantidades dadas: el
;    primer grupo tiene (car cantidades) elementos, el segundo el que
;    sigue, y así. Las cantidades suman el largo de l; si suman más, no
;    hay ningún agrupamiento. Cada agrupamiento es la lista de sus grupos,
;    en el orden de las cantidades, y cada grupo tiene sus elementos en el
;    orden de l. Los agrupamientos van en el orden de las combinaciones
;    del primer grupo, y para cada una, en el de los agrupamientos del
;    resto. Con combinaciones, mapeo-aplanado, antepuesto-a-cada-una y
;    diferencia.
; B. cantidad-de-agrupamientos: cuántos agrupamientos hay, sin armarlos:
;    n! / (k1! · k2! · … · km!), con n la suma de las cantidades k1 … km.
;    Sin recursión propia: con factorial, apply y map.
; (agrupamientos '(1 2) '(a b c))
; ; ⇒ (((a) (b c)) ((b) (a c)) ((c) (a b)))
; (cantidad-de-agrupamientos '(1 2)) ; ⇒ 3

; antepuesto-a-cada-una, combinaciones y mapeo-aplanado, del ejemplo
; 5-2-combinaciones.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; sin-primero (sección 3.2) y diferencia (ejercicio 3-8-05): los
; elementos de a que no están en b, en el orden de a.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (if (null? b)
      a
      (diferencia (sin-primero (car b) a) (cdr b))))

; factorial, del ejemplo 1-8-factorial.
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: (lista-de natural) (conjunto-de a) -> (lista-de (lista-de (conjunto-de a)))
(define (agrupamientos cantidades l)
  ...)

; firma: (lista-de natural) -> natural
(define (cantidad-de-agrupamientos cantidades)
  ...)
;;; solucion
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (if (null? b)
      a
      (diferencia (sin-primero (car b) a) (cdr b))))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; Sin cantidades hay una sola manera de repartir: ningún grupo. Si no,
; para cada elección del primer grupo, ese grupo va delante de cada
; agrupamiento de lo que queda en las cantidades que quedan.
; firma: (lista-de natural) (conjunto-de a) -> (lista-de (lista-de (conjunto-de a)))
(define (agrupamientos cantidades l)
  (if (null? cantidades)
      (list '())
      (mapeo-aplanado
       (lambda (grupo)
         (antepuesto-a-cada-una grupo
                                (agrupamientos (cdr cantidades)
                                               (diferencia l grupo))))
       (combinaciones (car cantidades) l))))

; El coeficiente multinomial.
; firma: (lista-de natural) -> natural
(define (cantidad-de-agrupamientos cantidades)
  (/ (factorial (apply + cantidades))
     (apply * (map factorial cantidades))))
;;; alternativa con-apply-append
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: natural (lista-de a) -> (lista-de (lista-de a))
(define (combinaciones k l)
  (cond ((= k 0) '(()))
        ((null? l) '())
        (else (append (antepuesto-a-cada-una (car l)
                                             (combinaciones (- k 1) (cdr l)))
                      (combinaciones k (cdr l))))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (if (null? b)
      a
      (diferencia (sin-primero (car b) a) (cdr b))))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; mapeo-aplanado es append aplicado a la lista que da map: sin él, la
; misma cuenta con apply.
; firma: (lista-de natural) (conjunto-de a) -> (lista-de (lista-de (conjunto-de a)))
(define (agrupamientos cantidades l)
  (if (null? cantidades)
      (list '())
      (apply append
             (map (lambda (grupo)
                    (antepuesto-a-cada-una grupo
                                           (agrupamientos (cdr cantidades)
                                                          (diferencia l grupo))))
                  (combinaciones (car cantidades) l)))))

; Elegido el primer grupo entre los n, quedan n − k1 elementos para el
; resto: el producto de los números combinatorios, como en el ejercicio
; 3-10-17.
; firma: natural natural -> natural
(define (numero-combinatorio n k)
  (/ (factorial n) (* (factorial k) (factorial (- n k)))))

; firma: (lista-de natural) -> natural
(define (cantidad-de-agrupamientos cantidades)
  (if (null? cantidades)
      1
      (* (numero-combinatorio (apply + cantidades) (car cantidades))
         (cantidad-de-agrupamientos (cdr cantidades)))))
;;; pruebas
(define personas '(ana beto ciro dora eli fede gabi hugo irma))

(probar "A: el ejemplo" (agrupamientos '(1 2) '(a b c))
        '(((a) (b c)) ((b) (a c)) ((c) (a b))))
(probar "A: un solo grupo" (agrupamientos '(3) '(a b c)) '(((a b c))))
(probar "A: ningún grupo" (agrupamientos '() '()) '(()))
(probar "A: grupos de uno" (agrupamientos '(1 1) '(x y)) '(((x) (y)) ((y) (x))))
(probar "A: dos y dos"
        (agrupamientos '(2 2) '(1 2 3 4))
        '(((1 2) (3 4)) ((1 3) (2 4)) ((1 4) (2 3))
          ((2 3) (1 4)) ((2 4) (1 3)) ((3 4) (1 2))))
(probar "A: suman más que el largo" (agrupamientos '(2 2) '(a b c)) '())
(probar "A: los nueve en 2, 3 y 4"
        (length (agrupamientos '(2 3 4) personas)) 1260)
(probar "A: el primero de los nueve"
        (car (agrupamientos '(2 3 4) personas))
        '((ana beto) (ciro dora eli) (fede gabi hugo irma)))
(probar "A: el último de los nueve"
        (list-ref (agrupamientos '(2 3 4) personas) 1259)
        '((hugo irma) (eli fede gabi) (ana beto ciro dora)))
(probar "A: los nueve en 2, 2 y 5"
        (length (agrupamientos '(2 2 5) personas)) 756)
(probar "B: el ejemplo" (cantidad-de-agrupamientos '(1 2)) 3)
(probar "B: 2, 3 y 4" (cantidad-de-agrupamientos '(2 3 4)) 1260)
(probar "B: 2, 2 y 5" (cantidad-de-agrupamientos '(2 2 5)) 756)
(probar "B: un solo grupo" (cantidad-de-agrupamientos '(6)) 1)
(probar "B: ningún grupo" (cantidad-de-agrupamientos '()) 1)
(probar "B: grupos de uno" (cantidad-de-agrupamientos '(1 1 1 1)) 24)
(probar "A y B: la misma cuenta"
        (length (agrupamientos '(1 2 2) '(a b c d e)))
        (cantidad-de-agrupamientos '(1 2 2)))
