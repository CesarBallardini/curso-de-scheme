; fuentes: DP-3.3-2
;;; propuesto
; Una posición del plano tiene dos variantes:
; - cartesiana, con la abscisa y la ordenada: (cartesiano 1 2);
; - polar, con la distancia al origen y el ángulo en radianes, medido
;   desde el semieje x positivo: (polar 2 0.5).
; Ya están escritos los constructores, los predicados y los selectores.
; Escribir, con una cláusula por variante:
; - cartesiano-de: la misma posición en la variante cartesiana;
; - polar-de: la misma posición en la variante polar, con el ángulo
;   entre -pi y pi (atan con dos argumentos lo da: (atan y x));
; - distancia-al-origen: la distancia de la posición al origen;
; - rotado: la posición girada alfa radianes alrededor del origen, en la
;   misma variante que la recibida.
; Una posición que ya está en la variante pedida se devuelve igual.
; (cartesiano-de (crea-polar 2 0.5)) ; ⇒ (cartesiano 1.7551651237807455 0.958851077208406)
; (polar-de (crea-cartesiano 1 2)) ; ⇒ (polar 2.23606797749979 1.1071487177940904)
; (rotado (crea-polar 2 0.5) 0.25) ; ⇒ (polar 2 0.75)

(define pi 3.141592653589793)

; firma: numero numero -> posicion
(define (crea-cartesiano x y)
  (list 'cartesiano x y))

; firma: numero numero -> posicion
(define (crea-polar radio angulo)
  (list 'polar radio angulo))

; firma: posicion -> booleano
(define (cartesiano? p)
  (eq? (car p) 'cartesiano))

; firma: posicion -> booleano
(define (polar? p)
  (eq? (car p) 'polar))

; firma: posicion -> numero
(define (cartesiano-x p)
  (cadr p))

; firma: posicion -> numero
(define (cartesiano-y p)
  (caddr p))

; firma: posicion -> numero
(define (polar-radio p)
  (cadr p))

; firma: posicion -> numero
(define (polar-angulo p)
  (caddr p))

; firma: posicion -> posicion
(define (cartesiano-de p)
  ...)

; firma: posicion -> posicion
(define (polar-de p)
  ...)

; firma: posicion -> numero
(define (distancia-al-origen p)
  ...)

; firma: posicion numero -> posicion
(define (rotado p alfa)
  ...)
;;; solucion
(define pi 3.141592653589793)

; firma: numero numero -> posicion
(define (crea-cartesiano x y)
  (list 'cartesiano x y))

; firma: numero numero -> posicion
(define (crea-polar radio angulo)
  (list 'polar radio angulo))

; firma: posicion -> booleano
(define (cartesiano? p)
  (eq? (car p) 'cartesiano))

; firma: posicion -> booleano
(define (polar? p)
  (eq? (car p) 'polar))

; firma: posicion -> numero
(define (cartesiano-x p)
  (cadr p))

; firma: posicion -> numero
(define (cartesiano-y p)
  (caddr p))

; firma: posicion -> numero
(define (polar-radio p)
  (cadr p))

; firma: posicion -> numero
(define (polar-angulo p)
  (caddr p))

; De polar a cartesiano: x = r cos a, y = r sen a.
; firma: posicion -> posicion
(define (cartesiano-de p)
  (if (cartesiano? p)
      p
      (crea-cartesiano (* (polar-radio p) (cos (polar-angulo p)))
                       (* (polar-radio p) (sin (polar-angulo p))))))

; De cartesiano a polar: r es la hipotenusa, y atan con dos argumentos
; da el ángulo del cuadrante correcto.
; firma: posicion -> posicion
(define (polar-de p)
  (if (polar? p)
      p
      (let ((x (cartesiano-x p))
            (y (cartesiano-y p)))
        (crea-polar (sqrt (+ (* x x) (* y y))) (atan y x)))))

; En la variante polar, la distancia ya está guardada.
; firma: posicion -> numero
(define (distancia-al-origen p)
  (if (polar? p)
      (polar-radio p)
      (sqrt (+ (* (cartesiano-x p) (cartesiano-x p))
               (* (cartesiano-y p) (cartesiano-y p))))))

; En la variante polar, girar es sumar al ángulo; una cartesiana se
; gira con las fórmulas de la rotación.
; firma: posicion numero -> posicion
(define (rotado p alfa)
  (if (polar? p)
      (crea-polar (polar-radio p) (+ (polar-angulo p) alfa))
      (let ((x (cartesiano-x p))
            (y (cartesiano-y p)))
        (crea-cartesiano (- (* x (cos alfa)) (* y (sin alfa)))
                         (+ (* x (sin alfa)) (* y (cos alfa)))))))
;;; alternativa por-polares
(define pi 3.141592653589793)

; firma: numero numero -> posicion
(define (crea-cartesiano x y)
  (list 'cartesiano x y))

; firma: numero numero -> posicion
(define (crea-polar radio angulo)
  (list 'polar radio angulo))

; firma: posicion -> booleano
(define (cartesiano? p)
  (eq? (car p) 'cartesiano))

; firma: posicion -> booleano
(define (polar? p)
  (eq? (car p) 'polar))

; firma: posicion -> numero
(define (cartesiano-x p)
  (cadr p))

; firma: posicion -> numero
(define (cartesiano-y p)
  (caddr p))

; firma: posicion -> numero
(define (polar-radio p)
  (cadr p))

; firma: posicion -> numero
(define (polar-angulo p)
  (caddr p))

; firma: posicion -> posicion
(define (cartesiano-de p)
  (if (cartesiano? p)
      p
      (crea-cartesiano (* (polar-radio p) (cos (polar-angulo p)))
                       (* (polar-radio p) (sin (polar-angulo p))))))

; firma: posicion -> posicion
(define (polar-de p)
  (if (polar? p)
      p
      (let ((x (cartesiano-x p))
            (y (cartesiano-y p)))
        (crea-polar (sqrt (+ (* x x) (* y y))) (atan y x)))))

; Cualquier posición se pasa a polar, que tiene la distancia guardada.
; firma: posicion -> numero
(define (distancia-al-origen p)
  (polar-radio (polar-de p)))

; Girar siempre en polares, y volver a la variante recibida.
; firma: posicion numero -> posicion
(define (rotado p alfa)
  (let ((girado (crea-polar (polar-radio (polar-de p))
                            (+ (polar-angulo (polar-de p)) alfa))))
    (if (polar? p)
        girado
        (cartesiano-de girado))))
;;; pruebas
(define c (crea-cartesiano 1 2))
(define p (crea-polar 2 0.5))

(probar "una cartesiana ya está en cartesianas" (cartesiano-de c) c)
(probar "una polar ya está en polares" (polar-de p) p)
(probar "de polar a cartesiano: la variante" (cartesiano? (cartesiano-de p)) #t)
(probar-aprox "de polar a cartesiano: x" (cartesiano-x (cartesiano-de p)) 1.7551651237807455 1e-9)
(probar-aprox "de polar a cartesiano: y" (cartesiano-y (cartesiano-de p)) 0.958851077208406 1e-9)
(probar "de cartesiano a polar: la variante" (polar? (polar-de c)) #t)
(probar-aprox "de cartesiano a polar: radio" (polar-radio (polar-de c)) 2.23606797749979 1e-9)
(probar-aprox "de cartesiano a polar: ángulo" (polar-angulo (polar-de c)) 1.1071487177940904 1e-9)
(probar-aprox "el ángulo en el tercer cuadrante"
              (polar-angulo (polar-de (crea-cartesiano -1 -1)))
              -2.356194490192345
              1e-9)
(probar-aprox "el ángulo en el segundo cuadrante"
              (polar-angulo (polar-de (crea-cartesiano -1 1)))
              2.356194490192345
              1e-9)
(probar-aprox "ida y vuelta: x" (cartesiano-x (cartesiano-de (polar-de c))) 1 1e-9)
(probar-aprox "ida y vuelta: y" (cartesiano-y (cartesiano-de (polar-de c))) 2 1e-9)
(probar-aprox "la distancia de una cartesiana" (distancia-al-origen c) 2.23606797749979 1e-9)
(probar-aprox "la distancia de una polar" (distancia-al-origen p) 2 1e-9)
(probar "girar una polar: la variante" (polar? (rotado p 0.25)) #t)
(probar-aprox "girar una polar: radio" (polar-radio (rotado p 0.25)) 2 1e-9)
(probar-aprox "girar una polar: ángulo" (polar-angulo (rotado p 0.25)) 0.75 1e-9)
(probar "girar una cartesiana: la variante" (cartesiano? (rotado c (/ pi 2))) #t)
(probar-aprox "girar una cartesiana: x" (cartesiano-x (rotado c (/ pi 2))) -2 1e-9)
(probar-aprox "girar una cartesiana: y" (cartesiano-y (rotado c (/ pi 2))) 1 1e-9)
(probar "la original no cambia"
        (let ((girada (rotado c 0.5)))
          (list (cartesiano? girada) c))
        (list #t (crea-cartesiano 1 2)))
