; fuentes: CS3-fa02-mt2-P1d
;;; propuesto
; La última diferencia de una lista de números es hasta-un-numero, del
; ejercicio 3-6-19: las diferencias absolutas entre vecinos, otra vez y
; otra vez, hasta que queda un número. Para una terna (a b c) es
; | |b - a| - |c - b| |.
; (hasta-un-numero '(0 1 3)) ; ⇒ 1
;
; A. ternas-distintas: todas las ternas (x y z) de elementos distintos
;    de la lista l (que no tiene repetidos), con tres generadores
;    anidados: x recorre l; y, los de l distintos de x; z, los de l
;    distintos de x y de y.
;    (ternas-distintas '(1 2 3)) ; ⇒ las 6, en cualquier orden
; B. ternas-con-ultima-diferencia: las ternas de dígitos distintos (del
;    0 al 9: son 720) cuya última diferencia es k.
; C. dos-ternas-disjuntas: dos ternas de B que no comparten ningún
;    dígito, como la lista (t u), o #f si no hay. Se busca así: la
;    primera terna t de B que tiene alguna compañera u después de ella
;    en B, y la primera de esas u.

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; Del ejercicio 3-5-31.
; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (abs (- (car (cdr l)) (car l)))
            (diferencias-absolutas (cdr l)))))

; Del ejercicio 3-6-19: la última diferencia.
; firma: (lista-no-vacia-de numero) -> numero
(define (hasta-un-numero l)
  (if (null? (cdr l))
      (car l)
      (hasta-un-numero (diferencias-absolutas l))))

; A.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (ternas-distintas l)
  ...)

; B.
; firma: natural -> (lista-de (lista-de natural))
(define (ternas-con-ultima-diferencia k)
  ...)

; C.
; firma: natural -> (o-falso (lista-de (lista-de natural)))
(define (dos-ternas-disjuntas k)
  ...)
;;; solucion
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (abs (- (car (cdr l)) (car l)))
            (diferencias-absolutas (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (hasta-un-numero l)
  (if (null? (cdr l))
      (car l)
      (hasta-un-numero (diferencias-absolutas l))))

; Tres generadores anidados: los dos de afuera con mapeo-aplanado, para
; que las listas de ternas no queden anidadas; el de adentro con map,
; porque cada z da una sola terna. Cada generador filtra los elementos
; ya elegidos.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (ternas-distintas l)
  (mapeo-aplanado
   (lambda (x)
     (mapeo-aplanado
      (lambda (y)
        (map (lambda (z) (list x y z))
             (filtrar (lambda (z) (not (member z (list x y)))) l)))
      (filtrar (lambda (y) (not (equal? y x))) l)))
   l))

; Generar las 720 ternas y probar cada una.
; firma: natural -> (lista-de (lista-de natural))
(define (ternas-con-ultima-diferencia k)
  (filtrar (lambda (t) (= (hasta-un-numero t) k))
           (ternas-distintas (intervalo 0 9))))

; ¿Ningún elemento de t está en u?
; firma: (lista-de natural) (lista-de natural) -> booleano
(define (disjuntas? t u)
  (todos? (lambda (d) (not (memv d u))) t))

; La primera terna que tiene una compañera disjunta más adelante, y la
; primera de esas compañeras; #f si ninguna terna tiene compañera.
; firma: natural -> (o-falso (lista-de (lista-de natural)))
(define (dos-ternas-disjuntas k)
  (let buscada ((ternas (ternas-con-ultima-diferencia k)))
    (if (null? ternas)
        #f
        (let ((disjuntas (filtrar (lambda (u) (disjuntas? (car ternas) u))
                                  (cdr ternas))))
          (if (null? disjuntas)
              (buscada (cdr ternas))
              (list (car ternas) (car disjuntas)))))))
;;; alternativa con-combinaciones
; Las ternas son las permutaciones de las combinaciones de tres: primero
; se eligen los tres elementos, después su orden. Las ternas salen en
; otro orden, y por eso C puede encontrar otro par.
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (abs (- (car (cdr l)) (car l)))
            (diferencias-absolutas (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (hasta-un-numero l)
  (if (null? (cdr l))
      (car l)
      (hasta-un-numero (diferencias-absolutas l))))

; Del ejemplo 5-2-combinaciones.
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

; De la sección 3.2.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; Del ★ 5-9-01.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (ternas-distintas l)
  (mapeo-aplanado permutaciones (combinaciones 3 l)))

; firma: natural -> (lista-de (lista-de natural))
(define (ternas-con-ultima-diferencia k)
  (filtrar (lambda (t) (= (hasta-un-numero t) k))
           (ternas-distintas (intervalo 0 9))))

; firma: (lista-de natural) (lista-de natural) -> booleano
(define (disjuntas? t u)
  (todos? (lambda (d) (not (memv d u))) t))

; firma: natural -> (o-falso (lista-de (lista-de natural)))
(define (dos-ternas-disjuntas k)
  (let buscada ((ternas (ternas-con-ultima-diferencia k)))
    (if (null? ternas)
        #f
        (let ((disjuntas (filtrar (lambda (u) (disjuntas? (car ternas) u))
                                  (cdr ternas))))
          (if (null? disjuntas)
              (buscada (cdr ternas))
              (list (car ternas) (car disjuntas)))))))
;;; pruebas
(probar "A. de tres elementos: las seis, en cualquier orden"
        (let ((ts (ternas-distintas '(1 2 3))))
          (list (length ts)
                (apply + (map (lambda (t) (if (member t ts) 1 0))
                              '((1 2 3) (1 3 2) (2 1 3) (2 3 1) (3 1 2) (3 2 1))))))
        '(6 6))
(probar "A. de dos elementos no hay ninguna" (ternas-distintas '(a b)) '())
(probar "A. de cuatro: 24, todas sin repetidos"
        (let ((ts (ternas-distintas '(a b c d))))
          (list (length ts)
                (apply + (map (lambda (t)
                                (if (or (eq? (car t) (cadr t))
                                        (eq? (car t) (caddr t))
                                        (eq? (cadr t) (caddr t)))
                                    0
                                    1))
                              ts))))
        '(24 24))
(probar "A. de los diez dígitos son 720"
        (length (ternas-distintas '(0 1 2 3 4 5 6 7 8 9))) 720)
(probar "B. con última diferencia 1 hay 208"
        (length (ternas-con-ultima-diferencia 1)) 208)
(probar "B. con última diferencia 8, las cuatro"
        (let ((ts (ternas-con-ultima-diferencia 8)))
          (list (length ts)
                (apply + (map (lambda (t) (if (member t ts) 1 0))
                              '((0 9 8) (1 0 9) (8 9 0) (9 0 1))))))
        '(4 4))
(probar "B. con última diferencia 9 no hay ninguna"
        (ternas-con-ultima-diferencia 9) '())
(probar "B. todas las de 5 tienen última diferencia 5"
        (let ((ts (ternas-con-ultima-diferencia 5)))
          (list (length ts)
                (apply + (map (lambda (t)
                                (if (= (abs (- (abs (- (cadr t) (car t)))
                                               (abs (- (caddr t) (cadr t)))))
                                       5)
                                    1
                                    0))
                              ts))))
        '(56 56))
(probar "C. con 1: dos ternas, seis dígitos distintos, última diferencia 1"
        (let ((par (dos-ternas-disjuntas 1))
              (ultima (lambda (t)
                        (abs (- (abs (- (cadr t) (car t)))
                                (abs (- (caddr t) (cadr t))))))))
          (let ((seis (append (car par) (cadr par))))
            (list (length par)
                  (ultima (car par))
                  (ultima (cadr par))
                  (apply + (map (lambda (d) (if (memv d seis) 1 0))
                                '(0 1 2 3 4 5 6 7 8 9))))))
        '(2 1 1 6))
(probar "C. con 7: una de las cuatro parejas que hay"
        (let ((par (dos-ternas-disjuntas 7)))
          (if (or (member par '(((0 8 7) (2 1 9)) ((0 8 7) (9 1 2))
                                ((2 1 9) (7 8 0)) ((7 8 0) (9 1 2))))
                  (member (list (cadr par) (car par))
                          '(((0 8 7) (2 1 9)) ((0 8 7) (9 1 2))
                            ((2 1 9) (7 8 0)) ((7 8 0) (9 1 2)))))
              #t
              #f))
        #t)
(probar "C. con 8 hay ternas, pero todas tienen el 0 y el 9"
        (dos-ternas-disjuntas 8) #f)
(probar "C. con 9 no hay ternas" (dos-ternas-disjuntas 9) #f)
