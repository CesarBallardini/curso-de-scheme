; fuentes: ML-10.4, ML-10.11
;;; propuesto
; Reglas que no son las de Scheme: reescriben datos. Un natural se escribe
; con 0 y suc: 2 es (suc (suc 0)).
;   (d)  un dígito d, de 1 a 9, se reescribe como (suc d-1): 3 es (suc 2)
;   (m1) (mas (suc m) n)  se reescribe como  (suc (mas m n))
;   (m2) (mas 0 n)        se reescribe como  n
; A. Aplicar (d) y después (m1) a (mas 3 2): tres expresiones.
(define traza-a
  '((mas 3 2)
    ...))
; B. Seguir desde la última de A hasta que no quede ningún mas ni ningún
;    dígito salvo 0. Un dígito se reescribe solo cuando es el primer
;    argumento de mas, o cuando ya no queda ningún mas.
(define traza-b
  '((suc (mas 2 2))
    ...))
; Las reglas de la pertenencia a una secuencia, escrita con prefijo y nil:
;   (p1) (pertenece x nil)            se reescribe como  falso
;   (p2) (pertenece x (prefijo x z))  se reescribe como  verdadero
;   (p3) si no, (pertenece x (prefijo y z))  como  (pertenece x z)
; C y D. Reducir las dos expresiones hasta falso o verdadero.
(define traza-c
  '((pertenece uva (prefijo pera (prefijo uva (prefijo kiwi nil))))
    ...))
(define traza-d
  '((pertenece mango (prefijo pera (prefijo uva nil)))
    ...))
;;; solucion
(define traza-a
  '((mas 3 2)
    (mas (suc 2) 2)
    (suc (mas 2 2))))
(define traza-b
  '((suc (mas 2 2))
    (suc (mas (suc 1) 2))
    (suc (suc (mas 1 2)))
    (suc (suc (mas (suc 0) 2)))
    (suc (suc (suc (mas 0 2))))
    (suc (suc (suc 2)))
    (suc (suc (suc (suc 1))))
    (suc (suc (suc (suc (suc 0)))))))
(define traza-c
  '((pertenece uva (prefijo pera (prefijo uva (prefijo kiwi nil))))
    (pertenece uva (prefijo uva (prefijo kiwi nil)))
    verdadero))
(define traza-d
  '((pertenece mango (prefijo pera (prefijo uva nil)))
    (pertenece mango (prefijo uva nil))
    (pertenece mango nil)
    falso))
;;; pruebas
(probar "A: (d) y después (m1)" traza-a '((mas 3 2) (mas (suc 2) 2) (suc (mas 2 2))))
(probar "B: el 2 del primer argumento, como (suc 1)"
        (and (member '(suc (mas (suc 1) 2)) traza-b) #t)
        #t)
(probar "B: pasa por (suc (suc (suc (mas 0 2))))"
        (and (member '(suc (suc (suc (mas 0 2)))) traza-b) #t)
        #t)
(probar "B: (m2) deja (suc (suc (suc 2)))"
        (and (member '(suc (suc (suc 2))) traza-b) #t)
        #t)
(probar "B: termina en cinco suc y un 0"
        (list-ref traza-b (- (length traza-b) 1))
        '(suc (suc (suc (suc (suc 0))))))
(probar "C: (p3) y después (p2)"
        traza-c
        '((pertenece uva (prefijo pera (prefijo uva (prefijo kiwi nil))))
          (pertenece uva (prefijo uva (prefijo kiwi nil)))
          verdadero))
(probar "D: (p3), (p3) y (p1)"
        traza-d
        '((pertenece mango (prefijo pera (prefijo uva nil)))
          (pertenece mango (prefijo uva nil))
          (pertenece mango nil)
          falso))
