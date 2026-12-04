; fuentes: L99-P36, FRBA08-G3-1.16, TSPL-3.2.7
;;; propuesto
; factores-con-multiplicidad: la factorización de un natural n mayor que
; 0 como lista de pares (p m): el primo p aparece m veces. Se arma con
; factores-primos (★ 3-7-02) y codificada (sección 3.5), que da los pares
; al revés, (m p).
; mcm-por-factores: el mínimo común múltiplo de dos naturales mayores que
; 0, a partir de sus factorizaciones: cada primo de cualquiera de las dos,
; con el mayor de sus dos exponentes.
; factores-rapidos: los mismos factores que factores-primos, probando
; divisores solo hasta la raíz del número que queda, con una sola división
; por candidato y salteando los pares después del 2.
; (factores-con-multiplicidad 315) ; ⇒ ((3 2) (5 1) (7 1))
; (mcm-por-factores 12 18) ; ⇒ 36

; factores-primos (★ 3-7-02).
; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (cond ((= n 1) '())
        ((= (remainder n d) 0)
         (cons d (factores-desde (quotient n d) d)))
        (else (factores-desde n (+ d 1)))))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))

; codificada (sección 3.5): cada tramo de iguales como (cantidad elemento).
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (empaquetada l)
  (if (null? l)
      '()
      (let ((del-resto (empaquetada (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((equal? (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de corrida)
(define (corridas-contadas paquetes)
  (if (null? paquetes)
      '()
      (cons (list (largo (car paquetes)) (car (car paquetes)))
            (corridas-contadas (cdr paquetes)))))

; firma: (lista-de a) -> (lista-de corrida)
(define (codificada l)
  (corridas-contadas (empaquetada l)))

; firma: natural -> (lista-de (lista natural natural))
(define (factores-con-multiplicidad n)
  ...)

; firma: natural natural -> natural
(define (mcm-por-factores a b)
  ...)

; firma: natural -> (lista-de natural)
(define (factores-rapidos n)
  ...)
;;; solucion
; firma: natural natural -> (lista-de natural)
(define (factores-desde n d)
  (cond ((= n 1) '())
        ((= (remainder n d) 0)
         (cons d (factores-desde (quotient n d) d)))
        (else (factores-desde n (+ d 1)))))

; firma: natural -> (lista-de natural)
(define (factores-primos n)
  (factores-desde n 2))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (empaquetada l)
  (if (null? l)
      '()
      (let ((del-resto (empaquetada (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((equal? (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))

; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de corrida)
(define (corridas-contadas paquetes)
  (if (null? paquetes)
      '()
      (cons (list (largo (car paquetes)) (car (car paquetes)))
            (corridas-contadas (cdr paquetes)))))

; firma: (lista-de a) -> (lista-de corrida)
(define (codificada l)
  (corridas-contadas (empaquetada l)))

; primo-adelante: cada corrida (m p) dada vuelta, como (p m).
; firma: (lista-de (lista natural natural)) -> (lista-de (lista natural natural))
(define (primo-adelante corridas)
  (if (null? corridas)
      '()
      (cons (list (car (cdr (car corridas))) (car (car corridas)))
            (primo-adelante (cdr corridas)))))

; firma: natural -> (lista-de (lista natural natural))
(define (factores-con-multiplicidad n)
  (primo-adelante (codificada (factores-primos n))))

; factorizacion-del-mcm: dos factorizaciones ordenadas por primo,
; mezcladas como en la sección 3.6; un primo de las dos va con el mayor
; exponente.
; firma: (lista-de (lista natural natural)) (lista-de (lista natural natural))
;        -> (lista-de (lista natural natural))
(define (factorizacion-del-mcm f g)
  (cond ((null? f) g)
        ((null? g) f)
        ((< (car (car f)) (car (car g)))
         (cons (car f) (factorizacion-del-mcm (cdr f) g)))
        ((> (car (car f)) (car (car g)))
         (cons (car g) (factorizacion-del-mcm f (cdr g))))
        (else (cons (list (car (car f))
                          (max (car (cdr (car f))) (car (cdr (car g)))))
                    (factorizacion-del-mcm (cdr f) (cdr g))))))

; valor-desde: a por el número que la factorización f representa.
; Invariante: (valor-desde f a) = a · p1^m1 · p2^m2 · ...
; firma: (lista-de (lista natural natural)) natural -> natural
(define (valor-desde f a)
  (if (null? f)
      a
      (valor-desde (cdr f) (* a (expt (car (car f)) (car (cdr (car f))))))))

; firma: natural natural -> natural
(define (mcm-por-factores a b)
  (valor-desde (factorizacion-del-mcm (factores-con-multiplicidad a)
                                      (factores-con-multiplicidad b))
               1))

; rapidos-desde: como factores-desde, con tres mejoras. Si d * d pasa a n,
; n no tiene divisores entre d y su raíz, y es primo. El cociente se
; calcula una vez, y se pregunta si divide con una multiplicación. Después
; del 2, el candidato sube de a dos.
; firma: natural natural -> (lista-de natural)
(define (rapidos-desde n d)
  (cond ((= n 1) '())
        ((> (* d d) n) (list n))
        (else
         (let ((q (quotient n d)))
           (if (= (* q d) n)
               (cons d (rapidos-desde q d))
               (rapidos-desde n (if (= d 2) 3 (+ d 2))))))))

; firma: natural -> (lista-de natural)
(define (factores-rapidos n)
  (rapidos-desde n 2))
;;; pruebas
(probar "315" (factores-con-multiplicidad 315) '((3 2) (5 1) (7 1)))
(probar "un primo" (factores-con-multiplicidad 13) '((13 1)))
(probar "una potencia" (factores-con-multiplicidad 64) '((2 6)))
(probar "el 1" (factores-con-multiplicidad 1) '())
(probar "mcm de 12 y 18" (mcm-por-factores 12 18) 36)
(probar "mcm de coprimos" (mcm-por-factores 8 15) 120)
(probar "mcm con el 1" (mcm-por-factores 1 7) 7)
(probar "mcm como lcm" (mcm-por-factores 360 84) (lcm 360 84))
(probar "rápidos de 315" (factores-rapidos 315) '(3 3 5 7))
(probar "rápidos de una potencia de 2" (factores-rapidos 32) '(2 2 2 2 2))
(probar "rápidos de un primo grande" (factores-rapidos 1000003) '(1000003))
(probar "rápidos como factores-primos" (factores-rapidos 123456) (factores-primos 123456))
(probar "rápidos de 1" (factores-rapidos 1) '())
