; fuentes: HtDP2e-ej-397
;;; propuesto
; Un empleado es una lista (legajo nombre tarifa): su número, su nombre
; y lo que cobra por hora. Una tarjeta de horario es un par
; (legajo . horas), con las horas de la semana; las tarjetas forman una
; tabla de legajos a horas, y no vienen en el orden de los empleados.
; salarios: la lista (nombre monto) de cada empleado, en el orden de los
; empleados; un empleado sin tarjeta no trabajó, y su monto es 0.
; legajos-sin-empleado: los legajos de las tarjetas que no son de ningún
; empleado, en el orden de las tarjetas.
; (salarios planta semana)
; ; ⇒ (("Ana Paz" 87500) ("Luis Ferro" 92400) ("Rita Sosa" 112000))
; (legajos-sin-empleado planta '((1203 . 40) (1999 . 10))) ; ⇒ (1999)

; valor-de, del texto, ya está escrita.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define planta
  '((1043 "Ana Paz" 2500)
    (1187 "Luis Ferro" 2200)
    (1203 "Rita Sosa" 2800)))

(define semana
  '((1203 . 40) (1043 . 35) (1187 . 42)))

; firma: (lista-de empleado) (tabla-de natural natural) -> (lista-de (lista cadena natural))
(define (salarios empleados tarjetas)
  ...)

; firma: (lista-de empleado) (tabla-de natural natural) -> (lista-de natural)
(define (legajos-sin-empleado empleados tarjetas)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define planta
  '((1043 "Ana Paz" 2500)
    (1187 "Luis Ferro" 2200)
    (1203 "Rita Sosa" 2800)))

(define semana
  '((1203 . 40) (1043 . 35) (1187 . 42)))

; salario: el registro (nombre monto) de un empleado. Sus horas se
; buscan en la tabla por su legajo, con 0 por omisión.
; firma: empleado (tabla-de natural natural) -> (lista cadena natural)
(define (salario empleado tarjetas)
  (list (car (cdr empleado))
        (* (car (cdr (cdr empleado)))
           (valor-de (car empleado) tarjetas 0))))

; El molde «transformar» sobre los empleados: la otra lista no se
; recorre a la par, se consulta.
; firma: (lista-de empleado) (tabla-de natural natural) -> (lista-de (lista cadena natural))
(define (salarios empleados tarjetas)
  (if (null? empleados)
      '()
      (cons (salario (car empleados) tarjetas)
            (salarios (cdr empleados) tarjetas))))

; La lista de empleados también es una tabla: cada registro tiene su
; clave, el legajo, en el car. assv la busca y devuelve el registro, o
; #f si el legajo no es de nadie.
; firma: (lista-de empleado) (tabla-de natural natural) -> (lista-de natural)
(define (legajos-sin-empleado empleados tarjetas)
  (cond ((null? tarjetas) '())
        ((assv (car (car tarjetas)) empleados)
         (legajos-sin-empleado empleados (cdr tarjetas)))
        (else (cons (car (car tarjetas))
                    (legajos-sin-empleado empleados (cdr tarjetas))))))
;;; alternativa con-assv
(define planta
  '((1043 "Ana Paz" 2500)
    (1187 "Luis Ferro" 2200)
    (1203 "Rita Sosa" 2800)))

(define semana
  '((1203 . 40) (1043 . 35) (1187 . 42)))

; horas-de: las horas de la tarjeta del legajo, con assv y cond con =>.
; firma: natural (tabla-de natural natural) -> natural
(define (horas-de legajo tarjetas)
  (cond ((assv legajo tarjetas) => cdr)
        (else 0)))

; firma: (lista-de empleado) (tabla-de natural natural) -> (lista-de (lista cadena natural))
(define (salarios empleados tarjetas)
  (if (null? empleados)
      '()
      (let ((legajo (car (car empleados)))
            (nombre (car (cdr (car empleados))))
            (tarifa (car (cdr (cdr (car empleados))))))
        (cons (list nombre (* tarifa (horas-de legajo tarjetas)))
              (salarios (cdr empleados) tarjetas)))))

; firma: (lista-de empleado) (tabla-de natural natural) -> (lista-de natural)
(define (legajos-sin-empleado empleados tarjetas)
  (cond ((null? tarjetas) '())
        ((assv (car (car tarjetas)) empleados)
         (legajos-sin-empleado empleados (cdr tarjetas)))
        (else (cons (car (car tarjetas))
                    (legajos-sin-empleado empleados (cdr tarjetas))))))
;;; pruebas
(probar "las tarjetas desordenadas"
        (salarios planta semana)
        '(("Ana Paz" 87500) ("Luis Ferro" 92400) ("Rita Sosa" 112000)))
(probar "las tarjetas en el orden de los empleados"
        (salarios planta '((1043 . 35) (1187 . 42) (1203 . 40)))
        '(("Ana Paz" 87500) ("Luis Ferro" 92400) ("Rita Sosa" 112000)))
(probar "un empleado sin tarjeta cobra 0"
        (salarios planta '((1203 . 10) (1043 . 20)))
        '(("Ana Paz" 50000) ("Luis Ferro" 0) ("Rita Sosa" 28000)))
(probar "sin empleados" (salarios '() semana) '())
(probar "sin tarjetas"
        (salarios planta '())
        '(("Ana Paz" 0) ("Luis Ferro" 0) ("Rita Sosa" 0)))
(probar "una tarjeta de más no cambia los salarios"
        (salarios planta '((1999 . 30) (1187 . 10)))
        '(("Ana Paz" 0) ("Luis Ferro" 22000) ("Rita Sosa" 0)))
(probar "todas las tarjetas son de empleados" (legajos-sin-empleado planta semana) '())
(probar "una tarjeta sin empleado"
        (legajos-sin-empleado planta '((1203 . 40) (1999 . 10) (1043 . 35)))
        '(1999))
(probar "dos tarjetas sin empleado, en su orden"
        (legajos-sin-empleado planta '((2001 . 8) (1187 . 42) (1500 . 12)))
        '(2001 1500))
(probar "sin empleados, ninguna tarjeta es de nadie"
        (legajos-sin-empleado '() '((1043 . 35) (1187 . 42)))
        '(1043 1187))
(probar "sin tarjetas" (legajos-sin-empleado planta '()) '())
