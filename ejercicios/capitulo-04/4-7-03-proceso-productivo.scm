; fuentes: FRSF-parcial-1C2023-ej4
;;; propuesto
; Una transición es (desde (actividad costo tiempo) hasta). Usar estos
; selectores, sin car ni cdr sobre una transición.
; firma: transicion -> simbolo
(define (transicion-desde t)
  (car t))

; firma: transicion -> simbolo
(define (transicion-actividad t)
  (car (cadr t)))

(define panaderia
  '((pedido (amasar 6 30) masa)
    (masa (leudar 1 90) leudada)
    (masa (estirar 2 10) estirada)
    (leudada (estirar 2 10) estirada)
    (leudada (hornear 9 40) horneada)
    (estirada (cortar 1 5) cortada)
    (cortada (hornear 9 25) horneada)
    (horneada (embolsar 3 5) listo)))

; nodo-hasta: el estado al que lleva la transición.
; firma: transicion -> simbolo
(define (nodo-hasta t)
  ...)

; transicion: la transición del proceso gp que sale de desde con la
; actividad; #f si no hay ninguna.
; firma: (lista-de transicion) simbolo simbolo -> transicion o #f
(define (transicion gp desde actividad)
  ...)

; actividades: los nombres de las actividades, sin repetir, en el orden
; en que aparecen por primera vez.
; firma: (lista-de transicion) -> (lista-de simbolo)
(define (actividades gp)
  ...)

; proceso-valido?: info es (inicial final (actividad ...)). ¿Llevan las
; actividades, una después de la otra, desde inicial hasta final?
; firma: (lista-de transicion) (lista simbolo simbolo (lista-de simbolo)) -> booleano
(define (proceso-valido? gp info)
  ...)
;;; solucion
; firma: transicion -> simbolo
(define (transicion-desde t)
  (car t))

; firma: transicion -> simbolo
(define (transicion-actividad t)
  (car (cadr t)))

(define panaderia
  '((pedido (amasar 6 30) masa)
    (masa (leudar 1 90) leudada)
    (masa (estirar 2 10) estirada)
    (leudada (estirar 2 10) estirada)
    (leudada (hornear 9 40) horneada)
    (estirada (cortar 1 5) cortada)
    (cortada (hornear 9 25) horneada)
    (horneada (embolsar 3 5) listo)))

; firma: transicion -> simbolo
(define (nodo-hasta t)
  (caddr t))

; Una búsqueda en una lista, como assq, con dos condiciones.
; firma: (lista-de transicion) simbolo simbolo -> transicion o #f
(define (transicion gp desde actividad)
  (cond ((null? gp) #f)
        ((and (eq? (transicion-desde (car gp)) desde)
              (eq? (transicion-actividad (car gp)) actividad))
         (car gp))
        (else (transicion (cdr gp) desde actividad))))

; actividades-sin: las actividades de gp que no están en vistas, sin
; repetir; vistas crece con cada actividad que se agrega.
; firma: (lista-de transicion) (lista-de simbolo) -> (lista-de simbolo)
(define (actividades-sin gp vistas)
  (cond ((null? gp) '())
        ((memq (transicion-actividad (car gp)) vistas)
         (actividades-sin (cdr gp) vistas))
        (else
         (cons (transicion-actividad (car gp))
               (actividades-sin (cdr gp)
                                (cons (transicion-actividad (car gp)) vistas))))))

; firma: (lista-de transicion) -> (lista-de simbolo)
(define (actividades gp)
  (actividades-sin gp '()))

; estado-alcanzado: el estado al que se llega desde estado haciendo las
; actividades en orden; #f si alguna no se puede hacer donde toca.
; firma: (lista-de transicion) simbolo (lista-de simbolo) -> simbolo o #f
(define (estado-alcanzado gp estado acts)
  (if (null? acts)
      estado
      (let ((t (transicion gp estado (car acts))))
        (if t
            (estado-alcanzado gp (nodo-hasta t) (cdr acts))
            #f))))

; firma: (lista-de transicion) (lista simbolo simbolo (lista-de simbolo)) -> booleano
(define (proceso-valido? gp info)
  (eq? (estado-alcanzado gp (car info) (caddr info))
       (cadr info)))
;;; alternativa con-sin-repetidos
; firma: transicion -> simbolo
(define (transicion-desde t)
  (car t))

; firma: transicion -> simbolo
(define (transicion-actividad t)
  (car (cadr t)))

(define panaderia
  '((pedido (amasar 6 30) masa)
    (masa (leudar 1 90) leudada)
    (masa (estirar 2 10) estirada)
    (leudada (estirar 2 10) estirada)
    (leudada (hornear 9 40) horneada)
    (estirada (cortar 1 5) cortada)
    (cortada (hornear 9 25) horneada)
    (horneada (embolsar 3 5) listo)))

; firma: transicion -> simbolo
(define (nodo-hasta t)
  (caddr t))

; firma: (lista-de transicion) simbolo simbolo -> transicion o #f
(define (transicion gp desde actividad)
  (cond ((null? gp) #f)
        ((and (eq? (transicion-desde (car gp)) desde)
              (eq? (transicion-actividad (car gp)) actividad))
         (car gp))
        (else (transicion (cdr gp) desde actividad))))

; nombres: la actividad de cada transición, con repetidos.
; firma: (lista-de transicion) -> (lista-de simbolo)
(define (nombres gp)
  (if (null? gp)
      '()
      (cons (transicion-actividad (car gp)) (nombres (cdr gp)))))

; sin-todos y sin-repetidos, de la sección 3.9: sin-repetidos deja la
; primera aparición de cada elemento.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (lista-de transicion) -> (lista-de simbolo)
(define (actividades gp)
  (sin-repetidos (nombres gp)))

; Como estado-final del autómata de la sección 3.9, con un estado
; «trabado», #f, del que no se sale.
; firma: (lista-de transicion) simbolo (lista-de simbolo) -> simbolo o #f
(define (estado-alcanzado gp estado acts)
  (cond ((not estado) #f)
        ((null? acts) estado)
        (else
         (let ((t (transicion gp estado (car acts))))
           (estado-alcanzado gp (and t (nodo-hasta t)) (cdr acts))))))

; firma: (lista-de transicion) (lista simbolo simbolo (lista-de simbolo)) -> booleano
(define (proceso-valido? gp info)
  (eq? (estado-alcanzado gp (car info) (caddr info))
       (cadr info)))
;;; pruebas
(define pan-de-prueba
  '((pedido (amasar 6 30) masa)
    (masa (leudar 1 90) leudada)
    (masa (estirar 2 10) estirada)
    (leudada (estirar 2 10) estirada)
    (leudada (hornear 9 40) horneada)
    (estirada (cortar 1 5) cortada)
    (cortada (hornear 9 25) horneada)
    (horneada (embolsar 3 5) listo)))
(define taller-de-prueba
  '((orden (medir 5 15) medida)
    (medida (cortar 12 30) cortada)
    (cortada (lijar 8 20) lijada)
    (cortada (pintar 20 45) pintada)
    (lijada (pintar 20 45) pintada)
    (pintada (armar 15 60) armada)))
(probar "a: el destino de una transición"
        (nodo-hasta '(masa (estirar 2 10) estirada))
        'estirada)
(probar "a: otro destino" (nodo-hasta '(horneada (embolsar 3 5) listo)) 'listo)
(probar "b: estirar desde la masa" (transicion pan-de-prueba 'masa 'estirar)
        '(masa (estirar 2 10) estirada))
(probar "b: estirar desde la leudada" (transicion pan-de-prueba 'leudada 'estirar)
        '(leudada (estirar 2 10) estirada))
(probar "b: la masa no se hornea" (transicion pan-de-prueba 'masa 'hornear) #f)
(probar "b: del estado final no sale nada" (transicion pan-de-prueba 'listo 'amasar) #f)
(probar "b: con nodo-hasta"
        (nodo-hasta (transicion taller-de-prueba 'cortada 'lijar))
        'lijada)
(probar "c: las actividades del pan" (actividades pan-de-prueba)
        '(amasar leudar estirar hornear cortar embolsar))
(probar "c: las del taller" (actividades taller-de-prueba)
        '(medir cortar lijar pintar armar))
(probar "c: sin transiciones" (actividades '()) '())
(probar "d: pan de molde"
        (proceso-valido? pan-de-prueba '(pedido listo (amasar leudar hornear embolsar)))
        #t)
(probar "d: facturas sin leudar"
        (proceso-valido? pan-de-prueba '(pedido listo (amasar estirar cortar hornear embolsar)))
        #t)
(probar "d: el camino más largo"
        (proceso-valido? pan-de-prueba
                         '(pedido listo (amasar leudar estirar cortar hornear embolsar)))
        #t)
(probar "d: una actividad que no sale de ese estado"
        (proceso-valido? pan-de-prueba '(pedido listo (amasar hornear embolsar)))
        #f)
(probar "d: las actividades están pero en otro orden"
        (proceso-valido? pan-de-prueba '(pedido listo (amasar leudar embolsar hornear)))
        #f)
(probar "d: termina en otro estado"
        (proceso-valido? pan-de-prueba '(pedido listo (amasar leudar hornear)))
        #f)
(probar "d: un tramo del medio"
        (proceso-valido? pan-de-prueba '(masa horneada (leudar hornear)))
        #t)
(probar "d: sin actividades, el inicial tiene que ser el final"
        (proceso-valido? taller-de-prueba '(medida medida ()))
        #t)
(probar "d: el taller"
        (proceso-valido? taller-de-prueba '(orden armada (medir cortar pintar armar)))
        #t)
; Otra representación: la transición sin la lista interna,
; (desde actividad costo tiempo hasta). Cambian los selectores; las
; funciones tienen que seguir andando.
(define (transicion-desde t)
  (car t))
(define (transicion-actividad t)
  (cadr t))
(define (nodo-hasta t)
  (car (cddddr t)))
(define pan-plano
  '((pedido amasar 6 30 masa)
    (masa leudar 1 90 leudada)
    (masa estirar 2 10 estirada)
    (leudada estirar 2 10 estirada)
    (leudada hornear 9 40 horneada)
    (estirada cortar 1 5 cortada)
    (cortada hornear 9 25 horneada)
    (horneada embolsar 3 5 listo)))
(probar "otra representación: una transición" (transicion pan-plano 'leudada 'hornear)
        '(leudada hornear 9 40 horneada))
(probar "otra representación: una que no está" (transicion pan-plano 'masa 'cortar) #f)
(probar "otra representación: las actividades" (actividades pan-plano)
        '(amasar leudar estirar hornear cortar embolsar))
(probar "otra representación: un proceso válido"
        (proceso-valido? pan-plano '(pedido listo (amasar estirar cortar hornear embolsar)))
        #t)
(probar "otra representación: uno que no"
        (proceso-valido? pan-plano '(pedido listo (amasar cortar hornear embolsar)))
        #f)
