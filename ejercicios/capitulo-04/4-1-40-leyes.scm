; fuentes: ML-5.2, ML-5.7, ML-5.8, HtDP2e-ej-70
;;; propuesto
; Un constructor y sus selectores cumplen leyes. Con el empleado del
; texto, (empleado nombre apellido tarifa horas), ya escrito, escribir
; cada ley como un predicado que la comprueba con los datos que recibe:
; - ley-de-seleccion?: cada selector, aplicado al empleado que arma
;   crea-empleado con nombre, apellido, tarifa y horas, da su campo;
; - ley-de-reconstruccion?: armar un empleado con los cuatro campos de e
;   da un empleado igual a e;
; - ley-de-igualdad?: e1 y e2 son iguales (equal?) si y solo si tienen
;   los cuatro campos iguales;
; - ley-de-reemplazo?: empleado-con-tarifa, que también hay que escribir,
;   da un empleado cuya tarifa es la nueva y cuyos otros tres campos son
;   los de e.
; Después, completar la traza pasos: cada paso aplica una ley (un
; selector sobre el constructor da el campo) o una primitiva, a la
; primera subexpresión que se puede reducir, de izquierda a derecha. Un
; constructor aplicado a valores ya es un valor.
; (ley-de-seleccion? "Ana" "Paz" 2500 160) ; ⇒ #t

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

; firma: cadena cadena numero numero -> booleano
(define (ley-de-seleccion? nombre apellido tarifa horas)
  ...)

; firma: empleado -> booleano
(define (ley-de-reconstruccion? e)
  ...)

; firma: empleado empleado -> booleano
(define (ley-de-igualdad? e1 e2)
  ...)

; firma: empleado numero -> empleado
(define (empleado-con-tarifa e tarifa)
  ...)

; firma: empleado numero -> booleano
(define (ley-de-reemplazo? e tarifa)
  ...)

; El punto y el segmento del texto.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

(define pasos
  '((- (punto-x (segmento-fin (crea-segmento (crea-punto 1 2) (crea-punto 5 4))))
       (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    ...
    4))
;;; solucion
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

; Una igualdad por selector, todas juntas con and.
; firma: cadena cadena numero numero -> booleano
(define (ley-de-seleccion? nombre apellido tarifa horas)
  (let ((e (crea-empleado nombre apellido tarifa horas)))
    (and (equal? (empleado-nombre e) nombre)
         (equal? (empleado-apellido e) apellido)
         (equal? (empleado-tarifa e) tarifa)
         (equal? (empleado-horas e) horas))))

; firma: empleado -> booleano
(define (ley-de-reconstruccion? e)
  (equal? (crea-empleado (empleado-nombre e) (empleado-apellido e)
                         (empleado-tarifa e) (empleado-horas e))
          e))

; mismos-campos?: si los dos empleados tienen los cuatro campos iguales.
; firma: empleado empleado -> booleano
(define (mismos-campos? e1 e2)
  (and (equal? (empleado-nombre e1) (empleado-nombre e2))
       (equal? (empleado-apellido e1) (empleado-apellido e2))
       (equal? (empleado-tarifa e1) (empleado-tarifa e2))
       (equal? (empleado-horas e1) (empleado-horas e2))))

; «Si y solo si»: las dos preguntas tienen que dar lo mismo, las dos #t
; o las dos #f.
; firma: empleado empleado -> booleano
(define (ley-de-igualdad? e1 e2)
  (if (equal? e1 e2)
      (mismos-campos? e1 e2)
      (not (mismos-campos? e1 e2))))

; firma: empleado numero -> empleado
(define (empleado-con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e) (empleado-apellido e) tarifa (empleado-horas e)))

; firma: empleado numero -> booleano
(define (ley-de-reemplazo? e tarifa)
  (let ((nuevo (empleado-con-tarifa e tarifa)))
    (and (equal? (empleado-tarifa nuevo) tarifa)
         (equal? (empleado-nombre nuevo) (empleado-nombre e))
         (equal? (empleado-apellido nuevo) (empleado-apellido e))
         (equal? (empleado-horas nuevo) (empleado-horas e)))))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

(define pasos
  '((- (punto-x (segmento-fin (crea-segmento (crea-punto 1 2) (crea-punto 5 4))))
       (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    (- (punto-x (crea-punto 5 4))
       (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    (- 5 (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    (- 5 (punto-x (crea-punto 1 2)))
    (- 5 1)
    4))
;;; alternativa con-campos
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

; Los cuatro campos en una lista, comparada de una vez con la lista de
; los argumentos.
; firma: empleado -> (lista-de a)
(define (campos e)
  (list (empleado-nombre e) (empleado-apellido e) (empleado-tarifa e) (empleado-horas e)))

; firma: cadena cadena numero numero -> booleano
(define (ley-de-seleccion? nombre apellido tarifa horas)
  (equal? (campos (crea-empleado nombre apellido tarifa horas))
          (list nombre apellido tarifa horas)))

; firma: empleado -> booleano
(define (ley-de-reconstruccion? e)
  (equal? (crea-empleado (empleado-nombre e) (empleado-apellido e)
                         (empleado-tarifa e) (empleado-horas e))
          e))

; Dos booleanos iguales: eq? compara #t con #t y #f con #f.
; firma: empleado empleado -> booleano
(define (ley-de-igualdad? e1 e2)
  (eq? (equal? e1 e2) (equal? (campos e1) (campos e2))))

; firma: empleado numero -> empleado
(define (empleado-con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e) (empleado-apellido e) tarifa (empleado-horas e)))

; La tarifa nueva en el lugar de la tarifa, y los otros tres campos
; como estaban.
; firma: empleado numero -> booleano
(define (ley-de-reemplazo? e tarifa)
  (equal? (campos (empleado-con-tarifa e tarifa))
          (list (empleado-nombre e) (empleado-apellido e) tarifa (empleado-horas e))))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: punto punto -> segmento
(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))

; firma: segmento -> punto
(define (segmento-inicio s)
  (cadr s))

; firma: segmento -> punto
(define (segmento-fin s)
  (caddr s))

(define pasos
  '((- (punto-x (segmento-fin (crea-segmento (crea-punto 1 2) (crea-punto 5 4))))
       (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    (- (punto-x (crea-punto 5 4))
       (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    (- 5 (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
    (- 5 (punto-x (crea-punto 1 2)))
    (- 5 1)
    4))
;;; pruebas
(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define tomas (crea-empleado "Tomás" "Ríos" 3200 90))

(probar "selección: un empleado" (ley-de-seleccion? "Ana" "Paz" 2500 160) #t)
(probar "selección: otro empleado" (ley-de-seleccion? "Tomás" "Ríos" 3200 90) #t)
(probar "selección: tarifa y horas iguales" (ley-de-seleccion? "Eva" "Sosa" 100 100) #t)
(probar "reconstrucción: un empleado" (ley-de-reconstruccion? ana) #t)
(probar "reconstrucción: otro empleado" (ley-de-reconstruccion? tomas) #t)
(probar "igualdad: dos empleados iguales" (ley-de-igualdad? ana (crea-empleado "Ana" "Paz" 2500 160)) #t)
(probar "igualdad: dos empleados distintos" (ley-de-igualdad? ana tomas) #t)
(probar "igualdad: distintos en un solo campo" (ley-de-igualdad? ana (crea-empleado "Ana" "Paz" 2500 161)) #t)
(probar "igualdad: un campo que los selectores no ven"
        (ley-de-igualdad? '(empleado "Ana" "Paz" 2500 160 legajo-1) '(empleado "Ana" "Paz" 2500 160 legajo-2))
        #f)
(probar "empleado con otra tarifa" (empleado-con-tarifa ana 2800) (crea-empleado "Ana" "Paz" 2800 160))
(probar "el original no cambia"
        (list (empleado-tarifa (empleado-con-tarifa ana 2800)) (empleado-tarifa ana))
        '(2800 2500))
(probar "reemplazo: subir la tarifa" (ley-de-reemplazo? ana 2800) #t)
(probar "reemplazo: la misma tarifa" (ley-de-reemplazo? tomas 3200) #t)

(probar "la traza tiene seis pasos" (length pasos) 6)
(probar "el segundo paso" (cadr pasos)
        '(- (punto-x (crea-punto 5 4))
            (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4))))))
(probar "la traza completa"
        pasos
        '((- (punto-x (segmento-fin (crea-segmento (crea-punto 1 2) (crea-punto 5 4))))
             (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
          (- (punto-x (crea-punto 5 4))
             (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
          (- 5 (punto-x (segmento-inicio (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))))
          (- 5 (punto-x (crea-punto 1 2)))
          (- 5 1)
          4))

; Un empleado-con-tarifa que también cambia las horas: la ley lo
; descubre.
(define (empleado-con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e) (empleado-apellido e) tarifa tarifa))

(probar "con un reemplazo que cambia otro campo: la ley falla" (ley-de-reemplazo? ana 2800) #f)

; Una representación rota: el constructor guarda el apellido antes que
; el nombre, y los selectores no se enteraron. Las leyes lo descubren.
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado apellido nombre tarifa horas))

(probar "con el constructor roto: la ley de selección falla" (ley-de-seleccion? "Ana" "Paz" 2500 160) #f)
(probar "con el constructor roto: la de reconstrucción también"
        (ley-de-reconstruccion? (crea-empleado "Ana" "Paz" 2500 160))
        #f)
(probar "con el constructor roto: si nombre y apellido coinciden, no se nota"
        (ley-de-seleccion? "Paz" "Paz" 2500 160)
        #t)

; Otra representación, correcta: un par de pares, sin etiqueta. Las
; leyes siguen valiendo.
(define (crea-empleado nombre apellido tarifa horas)
  (cons (cons nombre apellido) (cons tarifa horas)))
(define (empleado-nombre e) (car (car e)))
(define (empleado-apellido e) (cdr (car e)))
(define (empleado-tarifa e) (car (cdr e)))
(define (empleado-horas e) (cdr (cdr e)))
(define (empleado-con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e) (empleado-apellido e) tarifa (empleado-horas e)))

(probar "con pares: la representación cambió" (crea-empleado "Ana" "Paz" 2500 160) '(("Ana" . "Paz") 2500 . 160))
(probar "con pares: selección" (ley-de-seleccion? "Ana" "Paz" 2500 160) #t)
(probar "con pares: reconstrucción" (ley-de-reconstruccion? (crea-empleado "Tomás" "Ríos" 3200 90)) #t)
(probar "con pares: igualdad"
        (ley-de-igualdad? (crea-empleado "Ana" "Paz" 2500 160) (crea-empleado "Ana" "Paz" 2500 160))
        #t)
(probar "con pares: reemplazo" (ley-de-reemplazo? (crea-empleado "Ana" "Paz" 2500 160) 2800) #t)
