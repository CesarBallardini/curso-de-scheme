; fuentes: UNAM-P2-E3, FRSF-parcial-1C2015-ej3
;;; propuesto
; Un polinomio es la lista de sus coeficientes, desde el término
; independiente: 3 + 2x² es (3 0 2).
; suma-de-polinomios y resta-de-polinomios, de largos cualesquiera; la
; resta puede dejar ceros al final.
; por-escalar: cada coeficiente multiplicado por k.
; derivada: la derivada del polinomio.
; valor-en: el valor del polinomio en x.
; (suma-de-polinomios '(1 2) '(0 0 5)) ; ⇒ (1 2 5)
; (derivada '(3 0 2)) ; ⇒ (0 4)
; (valor-en '(3 0 2) 2) ; ⇒ 11

; suma-de-tuplas, de la sección, ya escrita.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (suma-de-tuplas t1 t2)
  (cond ((null? t1) t2)
        ((null? t2) t1)
        (else (cons (+ (car t1) (car t2))
                    (suma-de-tuplas (cdr t1) (cdr t2))))))

; firma: polinomio polinomio -> polinomio
(define (suma-de-polinomios p q)
  ...)

; firma: numero polinomio -> polinomio
(define (por-escalar k p)
  ...)

; firma: polinomio polinomio -> polinomio
(define (resta-de-polinomios p q)
  ...)

; firma: polinomio -> polinomio
(define (derivada p)
  ...)

; firma: polinomio numero -> numero
(define (valor-en p x)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (suma-de-tuplas t1 t2)
  (cond ((null? t1) t2)
        ((null? t2) t1)
        (else (cons (+ (car t1) (car t2))
                    (suma-de-tuplas (cdr t1) (cdr t2))))))

; firma: polinomio polinomio -> polinomio
(define (suma-de-polinomios p q)
  (suma-de-tuplas p q))

; firma: numero polinomio -> polinomio
(define (por-escalar k p)
  (if (null? p)
      '()
      (cons (* k (car p)) (por-escalar k (cdr p)))))

; firma: polinomio polinomio -> polinomio
(define (resta-de-polinomios p q)
  (suma-de-tuplas p (por-escalar -1 q)))

; derivada-desde: los coeficientes de p multiplicados por k, k + 1, …
; firma: numero polinomio -> polinomio
(define (derivada-desde k p)
  (if (null? p)
      '()
      (cons (* k (car p)) (derivada-desde (+ k 1) (cdr p)))))

; El término independiente desaparece, y el coeficiente de x^k pasa a
; multiplicar a x^(k-1), por k.
; firma: polinomio -> polinomio
(define (derivada p)
  (if (null? p)
      '()
      (derivada-desde 1 (cdr p))))

; Regla de Horner: a0 + x (a1 + x (a2 + …)).
; firma: polinomio numero -> numero
(define (valor-en p x)
  (if (null? p)
      0
      (+ (car p) (* x (valor-en (cdr p) x)))))
;;; pruebas
(probar "suma" (suma-de-polinomios '(1 2) '(0 0 5)) '(1 2 5))
(probar "suma del mismo largo" (suma-de-polinomios '(1 1) '(2 -1)) '(3 0))
(probar "por escalar" (por-escalar 3 '(1 0 -2)) '(3 0 -6))
(probar "resta" (resta-de-polinomios '(5 4 3) '(1 1)) '(4 3 3))
(probar "resta más larga" (resta-de-polinomios '(1) '(0 2)) '(1 -2))
(probar "resta que se anula" (resta-de-polinomios '(1 2) '(1 2)) '(0 0))
(probar "derivada" (derivada '(3 0 2)) '(0 4))
(probar "derivada de x³" (derivada '(0 0 0 1)) '(0 0 3))
(probar "derivada de una constante" (derivada '(7)) '())
(probar "valor" (valor-en '(3 0 2) 2) 11)
(probar "valor en cero" (valor-en '(3 0 2) 0) 3)
(probar "valor del polinomio cero" (valor-en '() 5) 0)
