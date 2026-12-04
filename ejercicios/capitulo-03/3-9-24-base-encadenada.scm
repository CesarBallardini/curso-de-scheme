; fuentes: CS2500-F16-Ex1-5
;;; propuesto
; Una base de propiedades es #f, la base vacía, o una lista
; (domicilio precio resto), donde domicilio es una cadena, precio un
; natural y resto otra base.
; precio-de: el precio de la propiedad de una dirección, o #f si la
; base no la tiene.
; cantidad-de-propiedades: cuántas propiedades tiene una base.
; como-tabla: la misma base como lista de asociación de direcciones a
; precios, en el mismo orden.
; (precio-de "Belgrano 120" barrio) ; ⇒ 85000
; (cantidad-de-propiedades barrio) ; ⇒ 3

(define barrio
  '("Mitre 702" 64000
    ("Belgrano 120" 85000
     ("San Martin 45" 120000 #f))))

; firma: cadena base -> natural o #f
(define (precio-de domicilio base)
  ...)

; firma: base -> natural
(define (cantidad-de-propiedades base)
  ...)

; firma: base -> (tabla-de cadena natural)
(define (como-tabla base)
  ...)
;;; solucion
(define barrio
  '("Mitre 702" 64000
    ("Belgrano 120" 85000
     ("San Martin 45" 120000 #f))))

; La plantilla sale de la forma de los datos: el caso de la base vacía
; pregunta por #f, no por null?, y la recursión va por el tercer
; elemento, no por el cdr.
; firma: cadena base -> natural o #f
(define (precio-de domicilio base)
  (cond ((not base) #f)
        ((string=? (car base) domicilio) (car (cdr base)))
        (else (precio-de domicilio (car (cdr (cdr base)))))))

; length no sirve: cuenta los tres elementos del primer nodo.
; firma: base -> natural
(define (cantidad-de-propiedades base)
  (if (not base)
      0
      (+ 1 (cantidad-de-propiedades (car (cdr (cdr base)))))))

; firma: base -> (tabla-de cadena natural)
(define (como-tabla base)
  (if (not base)
      '()
      (cons (cons (car base) (car (cdr base)))
            (como-tabla (car (cdr (cdr base)))))))
;;; alternativa por-la-tabla
(define barrio
  '("Mitre 702" 64000
    ("Belgrano 120" 85000
     ("San Martin 45" 120000 #f))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; Primero se pasa la base a la forma conocida; después, las
; herramientas de la sección: valor-de con #f por omisión, y length.
; firma: base -> (tabla-de cadena natural)
(define (como-tabla base)
  (if (not base)
      '()
      (cons (cons (car base) (car (cdr base)))
            (como-tabla (car (cdr (cdr base)))))))

; firma: cadena base -> natural o #f
(define (precio-de domicilio base)
  (valor-de domicilio (como-tabla base) #f))

; firma: base -> natural
(define (cantidad-de-propiedades base)
  (length (como-tabla base)))
;;; pruebas
(probar "la primera" (precio-de "Mitre 702" barrio) 64000)
(probar "la del medio" (precio-de "Belgrano 120" barrio) 85000)
(probar "la última" (precio-de "San Martin 45" barrio) 120000)
(probar "una dirección que no está" (precio-de "Rivadavia 9" barrio) #f)
(probar "en la base vacía" (precio-de "Mitre 702" #f) #f)
(probar "tres propiedades" (cantidad-de-propiedades barrio) 3)
(probar "una propiedad" (cantidad-de-propiedades '("Rivadavia 9" 50000 #f)) 1)
(probar "la base vacía" (cantidad-de-propiedades #f) 0)
(probar "como tabla"
        (como-tabla barrio)
        '(("Mitre 702" . 64000) ("Belgrano 120" . 85000) ("San Martin 45" . 120000)))
(probar "la base vacía como tabla" (como-tabla #f) '())
(probar "una dirección repetida: vale la primera"
        (precio-de "Mitre 702" '("Mitre 702" 64000 ("Mitre 702" 70000 #f)))
        64000)
;;; contexto
(define calle
  '("Mitre 702" 64000
    ("Belgrano 120" 85000 #f)))
;;; predecir
(car calle)                                    ; ⇒ "Mitre 702"
; El primer elemento del primer nodo: la primera dirección.
(car (cdr calle))                              ; ⇒ 64000
; El segundo elemento: su precio.
(car (cdr (cdr calle)))                        ; ⇒ ("Belgrano 120" 85000 #f)
; El tercer elemento es el resto de la base: otro nodo entero.
(length calle)                                 ; ⇒ 3
; length cuenta los elementos del primer nodo, no las propiedades: la base tiene dos.
(length (car (cdr (cdr calle))))               ; ⇒ 3
; El segundo nodo también es una lista de tres elementos, aunque sea el último de la base.
(car (cdr (cdr (car (cdr (cdr calle))))))      ; ⇒ #f
; El resto del último nodo es #f, la base vacía: donde una lista tendría ().
