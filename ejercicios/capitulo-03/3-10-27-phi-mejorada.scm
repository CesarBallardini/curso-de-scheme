; fuentes: L99-P37
;;; propuesto
; phi-de-factorizacion: φ(m) a partir de la factorización de m, dada como
; lista de pares (p e), cada primo p con su exponente e: el producto, para
; cada par, de (p - 1) · p^(e - 1).
; phi-mejorada: φ(m) para un natural m mayor que 0, con
; factores-con-multiplicidad y phi-de-factorizacion.
; (factores-con-multiplicidad 360) ; ⇒ ((2 3) (3 2) (5 1))
; (phi-de-factorizacion '((2 3) (3 2) (5 1))) ; ⇒ 96
; (phi-mejorada 10) ; ⇒ 4

; Ya están escritas: factores-con-multiplicidad, del ejercicio 3-7-33, con
; sus auxiliares, y phi, del ejercicio 2-7-14, para comparar.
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

; phi, del ejercicio 2-7-14: cuántos r entre 1 y m son coprimos con m.
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))

; firma: numero numero -> numero
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((coprimos? r m) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))

; firma: numero -> numero
(define (phi m)
  (coprimos-hasta m m))

; firma: (lista-de (lista natural natural)) -> natural
(define (phi-de-factorizacion f)
  ...)

; firma: natural -> natural
(define (phi-mejorada m)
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

; Cada par (p e) aporta (p - 1) · p^(e - 1); la factorización vacía, la
; de 1, da el producto vacío, 1.
; firma: (lista-de (lista natural natural)) -> natural
(define (phi-de-factorizacion f)
  (if (null? f)
      1
      (let ((p (car (car f)))
            (e (car (cdr (car f)))))
        (* (- p 1) (expt p (- e 1)) (phi-de-factorizacion (cdr f))))))

; firma: natural -> natural
(define (phi-mejorada m)
  (phi-de-factorizacion (factores-con-multiplicidad m)))
;;; alternativa con-acumulador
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

; Invariante: (phi-desde f a) = a · el producto de los factores de f.
; firma: (lista-de (lista natural natural)) natural -> natural
(define (phi-desde f a)
  (if (null? f)
      a
      (phi-desde (cdr f)
                 (* a
                    (- (car (car f)) 1)
                    (expt (car (car f)) (- (car (cdr (car f))) 1))))))

; firma: (lista-de (lista natural natural)) -> natural
(define (phi-de-factorizacion f)
  (phi-desde f 1))

; firma: natural -> natural
(define (phi-mejorada m)
  (phi-de-factorizacion (factores-con-multiplicidad m)))
;;; alternativa sin-exponentes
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

; producto-por-factor: con la lista de factores primos repetidos, en
; orden, cada factor seguido de otro igual multiplica por p, y el último
; de cada tramo, por p - 1.
; firma: (lista-de natural) -> natural
(define (producto-por-factor factores)
  (cond ((null? factores) 1)
        ((and (not (null? (cdr factores)))
              (= (car factores) (car (cdr factores))))
         (* (car factores) (producto-por-factor (cdr factores))))
        (else (* (- (car factores) 1) (producto-por-factor (cdr factores))))))

; firma: (lista-de (lista natural natural)) -> natural
(define (phi-de-factorizacion f)
  (if (null? f)
      1
      (let ((p (car (car f)))
            (e (car (cdr (car f)))))
        (* (- p 1) (expt p (- e 1)) (phi-de-factorizacion (cdr f))))))

; firma: natural -> natural
(define (phi-mejorada m)
  (producto-por-factor (factores-primos m)))
;;; pruebas
; phi, por la definición, para comparar.
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((= (mcd r m) 1) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))
(define (phi m)
  (coprimos-hasta m m))
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))
(define (iguales-hasta n)
  (let revisar ((m n))
    (cond ((= m 0) #t)
          ((= (phi-mejorada m) (phi m)) (revisar (- m 1)))
          (else m))))
(probar "phi-de-factorizacion: 360 = 2^3 3^2 5"
        (phi-de-factorizacion '((2 3) (3 2) (5 1)))
        96)
(probar "phi-de-factorizacion: la vacía" (phi-de-factorizacion '()) 1)
(probar "phi-de-factorizacion: un primo solo" (phi-de-factorizacion '((13 1))) 12)
(probar "phi-de-factorizacion: una potencia" (phi-de-factorizacion '((3 4))) 54)
(probar "phi-mejorada: 1" (phi-mejorada 1) 1)
(probar "phi-mejorada: 10" (phi-mejorada 10) 4)
(probar "phi-mejorada: un primo" (phi-mejorada 97) 96)
(probar "phi-mejorada: como phi, de 1 a 120" (iguales-hasta 120) #t)
(probar "phi-mejorada: cinco cifras" (phi-mejorada 10800) 2880)
(probar "phi-mejorada: una potencia de 2" (phi-mejorada 65536) 32768)
(probar "phi-mejorada: multiplicativa con coprimos"
        (= (phi-mejorada (* 16 81)) (* (phi-mejorada 16) (phi-mejorada 81)))
        #t)
(probar "phi-mejorada: la suma sobre los divisores de 36 es 36"
        (apply + (map phi-mejorada '(1 2 3 4 6 9 12 18 36)))
        36)
;;; escribir
; Cada valor, con la fórmula del enunciado, como un producto de números.
; ? φ(49): 49 es 7 al cuadrado.
(* (- 7 1) (expt 7 1))
; Un solo par, (7 2): (7 - 1) · 7 = 42. De los 49 números, los 7 múltiplos de 7 no son coprimos con 49.
; ? φ(360): 360 es 2^3 · 3^2 · 5.
(* (* (- 2 1) (expt 2 2)) (* (- 3 1) (expt 3 1)) (* (- 5 1) (expt 5 0)))
; 4 · 6 · 4 = 96.
; ? φ(1001): 1001 es 7 · 11 · 13.
(* (- 7 1) (- 11 1) (- 13 1))
; Con todos los exponentes en 1, cada primo aporta p - 1: 6 · 10 · 12 = 720.
