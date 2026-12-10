; fuentes: C311-a7-B
;;; propuesto
; tribonacci: 0, 1, 1, y después cada elemento es la suma de los tres
; anteriores. Definirlo a partir de sí mismo, con sumar-flujos.
;    (primeros 8 tribonacci)            ; ⇒ (0 1 1 2 4 7 13 24)
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; sumar-flujos, del ejemplo 6-3-implicitos.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; firma: (flujo-de natural)
(define tribonacci
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; 0, 1, 1, y la suma del flujo con su cola y con la cola de su cola: el
; elemento k + 3 es el k más el k + 1 más el k + 2.
(define tribonacci
  (cons 0 (delay
           (cons 1 (delay
                    (cons 1 (delay
                             (sumar-flujos tribonacci
                                           (sumar-flujos (cola tribonacci)
                                                         (cola (cola tribonacci)))))))))))
;;; alternativa con-generador
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; Un generador que lleva los tres últimos elementos como argumentos: a
; es el que va adelante, y el que sigue a c es a + b + c.
(define tribonacci
  (let desde ((a 0) (b 1) (c 1))
    (cons a (delay (desde b c (+ a b c))))))
;;; alternativa sumar-tres-flujos
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; Una combinación de tres flujos, posición por posición, en lugar de
; dos sumar-flujos anidados.
; firma: (flujo-de numero) (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (sumar-tres-flujos a b c)
  (cons (+ (cabeza a) (cabeza b) (cabeza c))
        (delay (sumar-tres-flujos (cola a) (cola b) (cola c)))))

(define tribonacci
  (cons 0 (delay
           (cons 1 (delay
                    (cons 1 (delay
                             (sumar-tres-flujos tribonacci
                                                (cola tribonacci)
                                                (cola (cola tribonacci))))))))))
;;; pruebas
(probar "los tres primeros"
        (primeros 3 tribonacci)
        '(0 1 1))
(probar "los primeros quince"
        (primeros 15 tribonacci)
        '(0 1 1 2 4 7 13 24 44 81 149 274 504 927 1705))
(probar "Tribonacci en la posición 100"
        (elemento tribonacci 100)
        98079530178586034536500564)
(probar "cada uno es la suma de los tres anteriores"
        (- (elemento tribonacci 60)
           (elemento tribonacci 59)
           (elemento tribonacci 58)
           (elemento tribonacci 57))
        0)
(probar "el elemento 60"
        (elemento tribonacci 60)
        2544489349890656)
