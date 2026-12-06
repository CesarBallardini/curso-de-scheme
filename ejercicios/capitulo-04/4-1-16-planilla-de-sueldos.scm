; fuentes: ML-5.3, HtDP2e-ej-166, PF-1..7, ML-5.1
;;; propuesto
; El empleado de 4-1-registros, (empleado nombre apellido tarifa horas),
; con la tarifa por hora y las horas del mes, ya está escrito con su
; sueldo. Un recibo es (recibo nombre monto), y un puesto,
; (puesto empleado sucursal), dice en qué sucursal trabaja un empleado.
; Escribir:
; A. total-de-tarifas: la suma de las tarifas de una lista de empleados;
; B. recibos: un recibo por empleado, con el nombre y el apellido
;    separados por un espacio, y el sueldo como monto;
; C. empleados-con-horas: recibe una lista de empleados y otra de horas,
;    y da cada empleado con las horas que le corresponden por posición
;    (un registro nuevo); si una lista es más larga, lo que sobra no se usa;
; D. sueldo-de-sucursal: la suma de los sueldos de los empleados de una
;    sucursal, en una lista de puestos.
; Fuera del constructor y los selectores, nada de car ni cdr sobre un
; registro (sobre una lista de registros, sí).
; (recibos (list (crea-empleado "Ana" "Paz" 2500 160)))
; ; ⇒ ((recibo "Ana Paz" 400000))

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

; firma: empleado -> numero
(define (sueldo e)
  (* (empleado-tarifa e) (empleado-horas e)))

; firma: cadena numero -> recibo
(define (crea-recibo nombre monto)
  (list 'recibo nombre monto))

; firma: recibo -> cadena
(define (recibo-nombre r)
  (cadr r))

; firma: recibo -> numero
(define (recibo-monto r)
  (caddr r))

; firma: empleado simbolo -> puesto
(define (crea-puesto empleado sucursal)
  (list 'puesto empleado sucursal))

; firma: puesto -> empleado
(define (puesto-empleado p)
  (cadr p))

; firma: puesto -> simbolo
(define (puesto-sucursal p)
  (caddr p))

; firma: (lista-de empleado) -> numero
(define (total-de-tarifas empleados)
  ...)

; firma: (lista-de empleado) -> (lista-de recibo)
(define (recibos empleados)
  ...)

; firma: (lista-de empleado) (lista-de numero) -> (lista-de empleado)
(define (empleados-con-horas empleados horas)
  ...)

; firma: (lista-de puesto) simbolo -> numero
(define (sueldo-de-sucursal puestos sucursal)
  ...)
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

; firma: empleado -> numero
(define (sueldo e)
  (* (empleado-tarifa e) (empleado-horas e)))

; firma: cadena numero -> recibo
(define (crea-recibo nombre monto)
  (list 'recibo nombre monto))

; firma: recibo -> cadena
(define (recibo-nombre r)
  (cadr r))

; firma: recibo -> numero
(define (recibo-monto r)
  (caddr r))

; firma: empleado simbolo -> puesto
(define (crea-puesto empleado sucursal)
  (list 'puesto empleado sucursal))

; firma: puesto -> empleado
(define (puesto-empleado p)
  (cadr p))

; firma: puesto -> simbolo
(define (puesto-sucursal p)
  (caddr p))

; A. El molde «acumular»: car y cdr recorren la lista, y el selector lee
; cada empleado.
; firma: (lista-de empleado) -> numero
(define (total-de-tarifas empleados)
  (if (null? empleados)
      0
      (+ (empleado-tarifa (car empleados))
         (total-de-tarifas (cdr empleados)))))

; B. Lo que se hace con un empleado va en su propia función.
; firma: empleado -> recibo
(define (recibo-de e)
  (crea-recibo (string-append (empleado-nombre e) " " (empleado-apellido e))
               (sueldo e)))

; firma: (lista-de empleado) -> (lista-de recibo)
(define (recibos empleados)
  (if (null? empleados)
      '()
      (cons (recibo-de (car empleados)) (recibos (cdr empleados)))))

; C. Cambiar un campo es construir otro registro.
; firma: empleado numero -> empleado
(define (empleado-con-horas e horas)
  (crea-empleado (empleado-nombre e) (empleado-apellido e) (empleado-tarifa e) horas))

; Dos listas a la vez, como cremallera del ejercicio 3-5-04: se termina
; cuando se termina cualquiera.
; firma: (lista-de empleado) (lista-de numero) -> (lista-de empleado)
(define (empleados-con-horas empleados horas)
  (if (or (null? empleados) (null? horas))
      '()
      (cons (empleado-con-horas (car empleados) (car horas))
            (empleados-con-horas (cdr empleados) (cdr horas)))))

; D. Acumular con una condición: el puesto suma si es de la sucursal.
; firma: (lista-de puesto) simbolo -> numero
(define (sueldo-de-sucursal puestos sucursal)
  (cond ((null? puestos) 0)
        ((eq? (puesto-sucursal (car puestos)) sucursal)
         (+ (sueldo (puesto-empleado (car puestos)))
            (sueldo-de-sucursal (cdr puestos) sucursal)))
        (else (sueldo-de-sucursal (cdr puestos) sucursal))))
;;; alternativa con-acumulador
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

; firma: empleado -> numero
(define (sueldo e)
  (* (empleado-tarifa e) (empleado-horas e)))

; firma: cadena numero -> recibo
(define (crea-recibo nombre monto)
  (list 'recibo nombre monto))

; firma: recibo -> cadena
(define (recibo-nombre r)
  (cadr r))

; firma: recibo -> numero
(define (recibo-monto r)
  (caddr r))

; firma: empleado simbolo -> puesto
(define (crea-puesto empleado sucursal)
  (list 'puesto empleado sucursal))

; firma: puesto -> empleado
(define (puesto-empleado p)
  (cadr p))

; firma: puesto -> simbolo
(define (puesto-sucursal p)
  (caddr p))

; A y D con un acumulador, como en la sección 3.7.
; firma: (lista-de empleado) -> numero
(define (total-de-tarifas empleados)
  (let sumar ((resto empleados) (total 0))
    (if (null? resto)
        total
        (sumar (cdr resto) (+ total (empleado-tarifa (car resto)))))))

; B. Sin función auxiliar: el recibo se arma en la misma recursión.
; firma: (lista-de empleado) -> (lista-de recibo)
(define (recibos empleados)
  (if (null? empleados)
      '()
      (let ((e (car empleados)))
        (cons (crea-recibo (string-append (empleado-nombre e) " " (empleado-apellido e))
                           (sueldo e))
              (recibos (cdr empleados))))))

; C.
; firma: (lista-de empleado) (lista-de numero) -> (lista-de empleado)
(define (empleados-con-horas empleados horas)
  (cond ((null? empleados) '())
        ((null? horas) '())
        (else
         (let ((e (car empleados)))
           (cons (crea-empleado (empleado-nombre e) (empleado-apellido e)
                                (empleado-tarifa e) (car horas))
                 (empleados-con-horas (cdr empleados) (cdr horas)))))))

; firma: (lista-de puesto) simbolo -> numero
(define (sueldo-de-sucursal puestos sucursal)
  (let sumar ((resto puestos) (total 0))
    (cond ((null? resto) total)
          ((eq? (puesto-sucursal (car resto)) sucursal)
           (sumar (cdr resto) (+ total (sueldo (puesto-empleado (car resto))))))
          (else (sumar (cdr resto) total)))))
;;; pruebas
(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define tomas (crea-empleado "Tomás" "Ríos" 3200 90))
(define irene (crea-empleado "Irene" "Sosa" 2800 0))
(define plantel (list ana tomas irene))

(probar "A: sin empleados" (total-de-tarifas '()) 0)
(probar "A: uno" (total-de-tarifas (list ana)) 2500)
(probar "A: tres" (total-de-tarifas plantel) 8500)

(probar "B: sin empleados" (recibos '()) '())
(probar "B: uno" (recibos (list ana)) (list (crea-recibo "Ana Paz" 400000)))
(probar "B: tres, en orden"
        (recibos plantel)
        (list (crea-recibo "Ana Paz" 400000)
              (crea-recibo "Tomás Ríos" 288000)
              (crea-recibo "Irene Sosa" 0)))
(probar "B: el monto de un recibo" (recibo-monto (car (recibos (list tomas)))) 288000)

(probar "C: sin empleados" (empleados-con-horas '() '(10 20)) '())
(probar "C: las horas de cada uno"
        (empleados-con-horas (list ana irene) '(100 120))
        (list (crea-empleado "Ana" "Paz" 2500 100) (crea-empleado "Irene" "Sosa" 2800 120)))
(probar "C: sobran empleados" (length (empleados-con-horas plantel '(8))) 1)
(probar "C: sobran horas" (length (empleados-con-horas (list ana) '(8 9 10))) 1)
(probar "C: los sueldos con las horas nuevas"
        (recibos (empleados-con-horas (list tomas irene) '(10 20)))
        (list (crea-recibo "Tomás Ríos" 32000) (crea-recibo "Irene Sosa" 56000)))
(probar "C: el original no cambia"
        (let ((nuevos (empleados-con-horas (list ana) '(1))))
          (list (empleado-horas (car nuevos)) (empleado-horas ana)))
        '(1 160))

(define puestos
  (list (crea-puesto ana 'centro)
        (crea-puesto tomas 'casa-matriz)
        (crea-puesto (crea-empleado "Rosa" "Vega" 3000 100) 'centro)
        (crea-puesto irene 'casa-matriz)))

(probar "D: sin puestos" (sueldo-de-sucursal '() 'centro) 0)
(probar "D: la sucursal centro" (sueldo-de-sucursal puestos 'centro) 700000)
(probar "D: la casa matriz" (sueldo-de-sucursal puestos 'casa-matriz) 288000)
(probar "D: una sucursal sin empleados" (sueldo-de-sucursal puestos 'puerto) 0)
