; fuentes: TSPL-3.2-ej7, PDR-RES-005, CA-ej-factorial-iterativo, CA-ej-cadena-iterativa, CA-ej-factorial-product-let
; Recursivo: cada llamada espera el resultado de la siguiente para multiplicar.
(define (factorial-recursivo n)
  (let hasta ((k n))
    (if (= k 0)
        1
        (* k (hasta (- k 1))))))
(factorial-recursivo 5)                       ; ⇒ 120

; Iterativo: el producto ya hecho viaja en el acumulador.
(define (factorial-iterativo n)
  (let producto ((k n) (acumulado 1))
    (if (= k 0)
        acumulado
        (producto (- k 1) (* k acumulado)))))
(factorial-iterativo 0)                       ; ⇒ 1
(factorial-iterativo 5)                       ; ⇒ 120
(factorial-iterativo 20)                      ; ⇒ 2432902008176640000

; Los dos valores nuevos se pasan a la vez: Fibonacci con dos acumuladores.
(define (fibonacci-iterativo n)
  (let paso ((actual 0) (siguiente 1) (faltan n))
    (if (= faltan 0)
        actual
        (paso siguiente (+ actual siguiente) (- faltan 1)))))
(fibonacci-iterativo 0)                       ; ⇒ 0
(fibonacci-iterativo 10)                      ; ⇒ 55
