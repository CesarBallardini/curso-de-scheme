; fuentes: UCO-P2-E5, UCO-P2-E6
;;; propuesto
; 1. posicion-de-rectas: dos rectas a x + b y + c = 0, cada una dada como la
;    lista (a b c). Devuelve coinciden, paralelas, perpendiculares o
;    secantes. Son paralelas (o coinciden) si a1 b2 - a2 b1 = 0; coinciden
;    si además a1 c2 - a2 c1 = 0 y b1 c2 - b2 c1 = 0; son perpendiculares si
;    a1 a2 + b1 b2 = 0.
; 2. posicion-de-circunferencias: dos circunferencias dadas por su centro,
;    un par (x . y), y su radio. Devuelve uno de ocho símbolos: iguales,
;    concentricas, tangentes-exteriores, exteriores, tangentes-interiores,
;    interiores (una dentro de la otra), secantes-por-dentro (se cortan, y
;    el centro de una está dentro de la otra) y secantes-por-fuera.
;    Conviene comparar el cuadrado de la distancia entre los centros con
;    (r1 + r2)² y (r1 - r2)²: así todo queda exacto.
; Los casos más restrictivos van primero.
; (posicion-de-rectas '(1 -1 0) '(1 1 -4)) ; ⇒ perpendiculares

; firma: (lista-de numero) (lista-de numero) -> simbolo
(define (posicion-de-rectas r1 r2)
  ...)

; firma: (par-de numero numero) numero (par-de numero numero) numero -> simbolo
(define (posicion-de-circunferencias c1 r1 c2 r2)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> simbolo
(define (posicion-de-rectas r1 r2)
  (let ((a1 (car r1)) (b1 (cadr r1)) (c1 (caddr r1))
        (a2 (car r2)) (b2 (cadr r2)) (c2 (caddr r2)))
    (cond ((and (= (- (* a1 b2) (* a2 b1)) 0)
                (= (- (* a1 c2) (* a2 c1)) 0)
                (= (- (* b1 c2) (* b2 c1)) 0))
           'coinciden)
          ((= (- (* a1 b2) (* a2 b1)) 0) 'paralelas)
          ((= (+ (* a1 a2) (* b1 b2)) 0) 'perpendiculares)
          (else 'secantes))))

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (distancia-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (par-de numero numero) numero (par-de numero numero) numero -> simbolo
(define (posicion-de-circunferencias c1 r1 c2 r2)
  (let ((d2 (distancia-al-cuadrado c1 c2)))
    (cond ((and (= d2 0) (= r1 r2)) 'iguales)
          ((= d2 0) 'concentricas)
          ((= d2 (cuadrado (+ r1 r2))) 'tangentes-exteriores)
          ((> d2 (cuadrado (+ r1 r2))) 'exteriores)
          ((= d2 (cuadrado (- r1 r2))) 'tangentes-interiores)
          ((< d2 (cuadrado (- r1 r2))) 'interiores)
          ((< d2 (cuadrado (max r1 r2))) 'secantes-por-dentro)
          (else 'secantes-por-fuera))))
;;; pruebas
(probar "(posicion-de-rectas '(1 -1 0) '(1 1 -4))" (posicion-de-rectas '(1 -1 0) '(1 1 -4)) 'perpendiculares)
(probar "la misma recta, con otros coeficientes" (posicion-de-rectas '(1 -1 0) '(2 -2 0)) 'coinciden)
(probar "y = 2 y 2y = 4" (posicion-de-rectas '(0 1 -2) '(0 2 -4)) 'coinciden)
(probar "paralelas" (posicion-de-rectas '(1 -1 0) '(2 -2 5)) 'paralelas)
(probar "y = 2 e y = -3" (posicion-de-rectas '(0 1 -2) '(0 1 3)) 'paralelas)
(probar "secantes" (posicion-de-rectas '(1 -1 0) '(1 2 3)) 'secantes)
(probar "iguales" (posicion-de-circunferencias '(0 . 0) 5 '(0 . 0) 5) 'iguales)
(probar "concéntricas" (posicion-de-circunferencias '(0 . 0) 5 '(0 . 0) 2) 'concentricas)
(probar "tangentes exteriores" (posicion-de-circunferencias '(0 . 0) 3 '(5 . 0) 2) 'tangentes-exteriores)
(probar "exteriores" (posicion-de-circunferencias '(0 . 0) 3 '(10 . 0) 2) 'exteriores)
(probar "tangentes interiores" (posicion-de-circunferencias '(0 . 0) 5 '(3 . 0) 2) 'tangentes-interiores)
(probar "interiores" (posicion-de-circunferencias '(0 . 0) 5 '(1 . 0) 2) 'interiores)
(probar "secantes por dentro" (posicion-de-circunferencias '(0 . 0) 5 '(4 . 0) 3) 'secantes-por-dentro)
(probar "secantes por fuera" (posicion-de-circunferencias '(0 . 0) 3 '(5 . 0) 3) 'secantes-por-fuera)
(probar "con el radio menor primero" (posicion-de-circunferencias '(3 . 0) 2 '(0 . 0) 5) 'tangentes-interiores)
(probar "en diagonal" (posicion-de-circunferencias '(1 . 1) 2 '(4 . 5) 3) 'tangentes-exteriores)
