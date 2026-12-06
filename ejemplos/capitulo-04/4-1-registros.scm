; fuentes: ML-5-ej1, L5-ej6, L5-ej8, L8-ej2, L9-ej1, TLS-first, TLS-a-pair?, CS2500-S23-Lab3-mp1, CS2500-S23-Lab3-mp2, CS2500-S23-Lab3-mp3, CS2500-S23-Lab3-mp4, CS2500-S23-Lab3-mp5, HtDP2e-ej-80, C211-24-Lec8, C211-24-Lec9, C211-24-Lec11, COMP210-S03-Lab02, CS017-F07-HW2, FRSF-rkt01, DP-ej-coordenadas, MIC-ej-valores-compuestos
; Un registro es una lista etiquetada: el primer elemento dice qué es, y
; los demás son sus campos. Cada tipo de registro tiene un constructor,
; un selector por campo y un predicado. Fuera de ellos, nadie usa car ni
; cdr sobre el registro: es la regla de oro.

; Un punto del plano: (punto x y).
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; punto?: si x es un punto, por su etiqueta.
; firma: a -> booleano
(define (punto? x)
  (and (pair? x) (eq? (car x) 'punto)))

(define p (crea-punto 3 4))

p                                              ; ⇒ (punto 3 4)
(punto-x p)                                    ; ⇒ 3
(punto-y p)                                    ; ⇒ 4
(punto? p)                                     ; ⇒ #t
(punto? '(3 4))                                ; ⇒ #f
(punto? 7)                                     ; ⇒ #f

; Un segmento tiene dos puntos: un registro con registros adentro.
; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

; firma: a -> booleano
(define (segmento? x)
  (and (pair? x) (eq? (car x) 'segmento)))

; longitud-de-segmento: la distancia entre sus dos puntos. Solo usa los
; selectores: no sabe en qué lugar de la lista está cada coordenada.
; firma: segmento -> numero
(define (longitud-de-segmento s)
  (let ((dx (- (punto-x (segmento-fin s)) (punto-x (segmento-inicio s))))
        (dy (- (punto-y (segmento-fin s)) (punto-y (segmento-inicio s)))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; punto-medio: un punto nuevo, armado con el constructor.
; firma: segmento -> punto
(define (punto-medio s)
  (crea-punto (/ (+ (punto-x (segmento-inicio s)) (punto-x (segmento-fin s))) 2)
              (/ (+ (punto-y (segmento-inicio s)) (punto-y (segmento-fin s))) 2)))

(define lado (crea-segmento (crea-punto 1 1) (crea-punto 4 3)))

lado                                           ; ⇒ (segmento (punto 1 1) (punto 4 3))
(longitud-de-segmento lado)                    ; ⇒ 3.605551275463989
(punto-medio lado)                             ; ⇒ (punto 5/2 2)
(punto-x (segmento-fin lado))                  ; ⇒ 4

; Un empleado: (empleado nombre apellido tarifa horas), con la tarifa
; por hora y las horas trabajadas en el mes.
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> cadena
(define (empleado-nombre e)
  (cadr e))

; firma: empleado -> cadena
(define (empleado-apellido e)
  (caddr e))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; firma: a -> booleano
(define (empleado? x)
  (and (pair? x) (eq? (car x) 'empleado)))

; Tres funciones que consumen un empleado, escritas desde la plantilla:
; cada una usa los selectores de los campos que necesita.
; firma: empleado -> numero
(define (sueldo e)
  (* (empleado-tarifa e) (empleado-horas e)))

; supera-el-minimo?: si el sueldo es mayor que el mínimo dado.
; firma: empleado numero -> booleano
(define (supera-el-minimo? e minimo)
  (> (sueldo e) minimo))

; de-apellido?: si el empleado tiene ese apellido.
; firma: empleado cadena -> booleano
(define (de-apellido? e apellido)
  (string=? (empleado-apellido e) apellido))

(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define tomas (crea-empleado "Tomás" "Ríos" 3200 90))

(sueldo ana)                                   ; ⇒ 400000
(sueldo tomas)                                 ; ⇒ 288000
(supera-el-minimo? ana 300000)                 ; ⇒ #t
(supera-el-minimo? tomas 300000)               ; ⇒ #f
(de-apellido? tomas "Ríos")                    ; ⇒ #t
(empleado-nombre tomas)                        ; ⇒ "Tomás"

; El registro más chico: dos campos, sin etiqueta. Una lista de dos
; elementos ya es un par de datos, con su constructor y sus selectores.
; firma: a b -> par
(define (crea-par a b)
  (list a b))

; firma: par -> a
(define (primero par)
  (car par))

; firma: par -> b
(define (segundo par)
  (cadr par))

; par-de-dos?: si x es una lista de exactamente dos elementos.
; firma: a -> booleano
(define (par-de-dos? x)
  (and (pair? x) (pair? (cdr x)) (null? (cddr x))))

(crea-par 'mate 'cocido)                       ; ⇒ (mate cocido)
(segundo (crea-par 'mate 'cocido))             ; ⇒ cocido
(par-de-dos? '(mate cocido))                   ; ⇒ #t
(par-de-dos? '(mate))                          ; ⇒ #f
(par-de-dos? '((a b) (c d e)))                 ; ⇒ #t
