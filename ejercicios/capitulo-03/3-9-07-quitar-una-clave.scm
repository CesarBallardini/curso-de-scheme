; fuentes: ML-4.87, CS2500-F16-Ex2-1
;;; propuesto
; sin-pares-de: la tabla sin ningún par de la clave. A diferencia de
; sin-clave, de la sección, quita también los pares tapados. Completar
; sus cuatro huecos.
; agenda-sin: una agenda plana (nombre numero nombre numero ...) sin
; ningún nombre igual a nombre, ni el número que lo sigue.
; (sin-pares-de 'bruno '((bruno . bruni) (ana . anita) (bruno . beto)))
; ; ⇒ ((ana . anita))
; (agenda-sin 'ana '(ana 4561 bruno 4417 ana 4990)) ; ⇒ (bruno 4417)

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-pares-de clave tabla)
  (cond ((null? tabla) ...)
        ((equal? (car (car tabla)) clave) ...)
        (else (cons ... ...))))

; firma: simbolo (lista-de simbolo o natural) -> (lista-de simbolo o natural)
(define (agenda-sin nombre agenda)
  ...)
;;; solucion
; El molde «filtrar» sobre los pares: se saltea cada par de la clave, y
; la recursión sigue después de saltearlo.
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-pares-de clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (sin-pares-de clave (cdr tabla)))
        (else (cons (car tabla) (sin-pares-de clave (cdr tabla))))))

; La agenda se recorre de a dos: el nombre es el car, el número el cadr,
; y el resto empieza en el cddr.
; firma: simbolo (lista-de simbolo o natural) -> (lista-de simbolo o natural)
(define (agenda-sin nombre agenda)
  (cond ((null? agenda) '())
        ((equal? (car agenda) nombre) (agenda-sin nombre (cdr (cdr agenda))))
        (else (cons (car agenda)
                    (cons (car (cdr agenda))
                          (agenda-sin nombre (cdr (cdr agenda))))))))
;;; alternativa repitiendo-sin-clave
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; Mientras la clave esté, se quita su primer par con sin-clave. Cada
; vuelta la tabla tiene un par menos, así que termina.
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-pares-de clave tabla)
  (if (assoc clave tabla)
      (sin-pares-de clave (sin-clave clave tabla))
      tabla))

; agenda-plana: la tabla convertida en agenda plana.
; firma: (tabla-de simbolo natural) -> (lista-de simbolo o natural)
(define (agenda-plana tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla))
            (cons (cdr (car tabla)) (agenda-plana (cdr tabla))))))

; tabla-de-agenda: la agenda plana convertida en tabla.
; firma: (lista-de simbolo o natural) -> (tabla-de simbolo natural)
(define (tabla-de-agenda agenda)
  (if (null? agenda)
      '()
      (cons (cons (car agenda) (car (cdr agenda)))
            (tabla-de-agenda (cdr (cdr agenda))))))

; La agenda pasa a tabla, se le quitan los pares, y vuelve a ser plana.
; firma: simbolo (lista-de simbolo o natural) -> (lista-de simbolo o natural)
(define (agenda-sin nombre agenda)
  (agenda-plana (sin-pares-de nombre (tabla-de-agenda agenda))))
;;; pruebas
(define apodos-nuevos '((bruno . bruni) (ana . anita) (bruno . beto) (carla . caro)))

(probar "quita el par tapado también"
        (sin-pares-de 'bruno apodos-nuevos)
        '((ana . anita) (carla . caro)))
(probar "una clave que está una vez"
        (sin-pares-de 'carla apodos-nuevos)
        '((bruno . bruni) (ana . anita) (bruno . beto)))
(probar "una clave que no está" (sin-pares-de 'dario apodos-nuevos) apodos-nuevos)
(probar "la tabla vacía" (sin-pares-de 'ana '()) '())
(probar "todos los pares son de la clave" (sin-pares-de 'x '((x . 1) (x . 2))) '())
(probar "la clave ya no tiene valor"
        (assoc 'bruno (sin-pares-de 'bruno apodos-nuevos))
        #f)
(probar "claves que son listas"
        (sin-pares-de '(1 2) '(((1 2) . a) ((2 1) . b) ((1 2) . c)))
        '(((2 1) . b)))
(probar "agenda: dos apariciones" (agenda-sin 'ana '(ana 4561 bruno 4417 ana 4990)) '(bruno 4417))
(probar "agenda: un nombre que no está"
        (agenda-sin 'eva '(ana 4561 bruno 4417))
        '(ana 4561 bruno 4417))
(probar "agenda: vacía" (agenda-sin 'ana '()) '())
(probar "agenda: solo ese nombre" (agenda-sin 'ana '(ana 1 ana 2)) '())
