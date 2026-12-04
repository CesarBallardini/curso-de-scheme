; fuentes: TEC-EX-13, UCO-T4-EJ3
;;; propuesto
; raiz-por-biseccion de x ≥ 0: la raíz está entre 0 y el mayor de 1 y x.
; Mientras el intervalo mida tolerancia o más, se mira el punto medio: si su
; cuadrado pasa de x, la raíz está en la mitad de abajo; si no, en la de
; arriba. Al terminar, se devuelve el punto medio del último intervalo.
; (raiz-por-biseccion 9 1e-9) ; ⇒ 3.0000000000..., con error menor que 1e-9
(define (raiz-por-biseccion x tolerancia)
  ...)
;;; solucion
(define (raiz-por-biseccion x tolerancia)
  (let buscar ((bajo 0.0) (alto (exact->inexact (max 1 x))))
    (let ((medio (/ (+ bajo alto) 2)))
      (cond ((< (- alto bajo) tolerancia) medio)
            ((> (* medio medio) x) (buscar bajo medio))
            (else (buscar medio alto))))))
;;; pruebas
(probar-aprox "(raiz-por-biseccion 9 1e-9)" (raiz-por-biseccion 9 1e-9) 3 1e-8)
(probar-aprox "(raiz-por-biseccion 2 1e-9)" (raiz-por-biseccion 2 1e-9) 1.4142135623730951 1e-8)
(probar-aprox "(raiz-por-biseccion 1/4 1e-9)" (raiz-por-biseccion 1/4 1e-9) 0.5 1e-8)
(probar-aprox "(raiz-por-biseccion 0 1e-9)" (raiz-por-biseccion 0 1e-9) 0 1e-8)
(probar-aprox "(raiz-por-biseccion 1000000 1e-6)" (raiz-por-biseccion 1000000 1e-6) 1000 1e-5)
