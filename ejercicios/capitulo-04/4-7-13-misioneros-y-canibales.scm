; fuentes: HtDP2e-mp-33.2, HtDP2e-ej-521, HtDP2e-ej-522, HtDP2e-ej-523, HtDP2e-ej-524
;;; propuesto
; Un estado: cuántos misioneros y cuántos caníbales hay en la orilla
; izquierda, y en qué orilla está el bote (izq o der). En la derecha
; están los que faltan para tres y tres.
; firma: natural natural simbolo -> estado
(define (crea-estado m c bote)
  (list m c bote))

; firma: estado -> natural
(define (estado-misioneros e)
  (car e))

; firma: estado -> natural
(define (estado-canibales e)
  (cadr e))

; firma: estado -> simbolo
(define (estado-bote e)
  (caddr e))

(define inicial (crea-estado 3 3 'izq))

; Lo que puede llevar el bote en un viaje: (misioneros . canibales).
(define viajes '((1 . 0) (2 . 0) (0 . 1) (0 . 2) (1 . 1)))

; Parte A. ¿Están todos en la orilla derecha?
; firma: estado -> booleano
(define (final? e)
  ...)

; ¿Está cada cantidad entre 0 y 3, y en ninguna orilla hay misioneros en
; minoría frente a los caníbales?
; firma: estado -> booleano
(define (valido? e)
  ...)

; Parte B. Los estados válidos a los que se pasa con un viaje del bote,
; uno por cada viaje de viajes que da un estado válido, en ese orden.
; firma: estado -> (lista-de estado)
(define (siguientes e)
  ...)

; Parte C. La sucesión de estados, de e hasta el final, con la menor
; cantidad de viajes; #f si no hay ninguna.
; firma: estado -> (lista-de estado) o #f
(define (solucion e)
  ...)
;;; solucion
; firma: natural natural simbolo -> estado
(define (crea-estado m c bote)
  (list m c bote))

; firma: estado -> natural
(define (estado-misioneros e)
  (car e))

; firma: estado -> natural
(define (estado-canibales e)
  (cadr e))

; firma: estado -> simbolo
(define (estado-bote e)
  (caddr e))

(define inicial (crea-estado 3 3 'izq))

(define viajes '((1 . 0) (2 . 0) (0 . 1) (0 . 2) (1 . 1)))

; firma: estado -> booleano
(define (final? e)
  (and (= (estado-misioneros e) 0)
       (= (estado-canibales e) 0)
       (eq? (estado-bote e) 'der)))

; orilla-segura?: sin misioneros, o con tantos como caníbales o más.
; firma: entero entero -> booleano
(define (orilla-segura? m c)
  (or (= m 0) (>= m c)))

; firma: estado -> booleano
(define (valido? e)
  (let ((m (estado-misioneros e))
        (c (estado-canibales e)))
    (and (<= 0 m 3)
         (<= 0 c 3)
         (orilla-segura? m c)
         (orilla-segura? (- 3 m) (- 3 c)))))

; despues-del-viaje: el bote cruza con v, que sale de la orilla donde
; está el bote.
; firma: estado (par-de natural natural) -> estado
(define (despues-del-viaje e v)
  (if (eq? (estado-bote e) 'izq)
      (crea-estado (- (estado-misioneros e) (car v))
                   (- (estado-canibales e) (cdr v))
                   'der)
      (crea-estado (+ (estado-misioneros e) (car v))
                   (+ (estado-canibales e) (cdr v))
                   'izq)))

; firma: (lista-de (par-de natural natural)) estado -> (lista-de estado)
(define (siguientes-con vs e)
  (cond ((null? vs) '())
        ((valido? (despues-del-viaje e (car vs)))
         (cons (despues-del-viaje e (car vs)) (siguientes-con (cdr vs) e)))
        (else (siguientes-con (cdr vs) e))))

; firma: estado -> (lista-de estado)
(define (siguientes e)
  (siguientes-con viajes e))

; Como en el camino más corto de la sección: cada camino va al revés, y
; no se vuelve a un estado que ya está en él. Los estados son listas: se
; comparan con member, no con memq.
; firma: (lista-de estado) (lista-de estado) -> (lista-de (lista-de estado))
(define (extendidos es camino)
  (cond ((null? es) '())
        ((member (car es) camino) (extendidos (cdr es) camino))
        (else (cons (cons (car es) camino) (extendidos (cdr es) camino)))))

; firma: (lista-de (lista-de estado)) -> (lista-de estado) o #f
(define (solucion-desde pendientes)
  (cond ((null? pendientes) #f)
        ((final? (car (car pendientes))) (reverse (car pendientes)))
        (else
         (solucion-desde (append (cdr pendientes)
                                 (extendidos (siguientes (car (car pendientes)))
                                             (car pendientes)))))))

; firma: estado -> (lista-de estado) o #f
(define (solucion e)
  (solucion-desde (list (list e))))
;;; alternativa estados-ya-vistos
; firma: natural natural simbolo -> estado
(define (crea-estado m c bote)
  (list m c bote))

; firma: estado -> natural
(define (estado-misioneros e)
  (car e))

; firma: estado -> natural
(define (estado-canibales e)
  (cadr e))

; firma: estado -> simbolo
(define (estado-bote e)
  (caddr e))

(define inicial (crea-estado 3 3 'izq))

(define viajes '((1 . 0) (2 . 0) (0 . 1) (0 . 2) (1 . 1)))

; Cuántos hay de cada lado, sin cuentas: el estado final es uno solo.
; firma: estado -> booleano
(define (final? e)
  (equal? e (crea-estado 0 0 'der)))

; firma: entero entero -> booleano
(define (orilla-segura? m c)
  (or (= m 0) (>= m c)))

; firma: estado -> booleano
(define (valido? e)
  (let ((m (estado-misioneros e))
        (c (estado-canibales e)))
    (and (<= 0 m 3)
         (<= 0 c 3)
         (orilla-segura? m c)
         (orilla-segura? (- 3 m) (- 3 c)))))

; El signo dice hacia dónde va el bote: los que cruzan se restan de la
; orilla izquierda si sale de ella, y se suman si vuelve.
; firma: estado (par-de natural natural) -> estado
(define (despues-del-viaje e v)
  (let ((signo (if (eq? (estado-bote e) 'izq) -1 1)))
    (crea-estado (+ (estado-misioneros e) (* signo (car v)))
                 (+ (estado-canibales e) (* signo (cdr v)))
                 (if (eq? (estado-bote e) 'izq) 'der 'izq))))

; firma: (lista-de (par-de natural natural)) estado -> (lista-de estado)
(define (siguientes-con vs e)
  (if (null? vs)
      '()
      (let ((nuevo (despues-del-viaje e (car vs)))
            (resto (siguientes-con (cdr vs) e)))
        (if (valido? nuevo)
            (cons nuevo resto)
            resto))))

; firma: estado -> (lista-de estado)
(define (siguientes e)
  (siguientes-con viajes e))

; Además de no volver a un estado del propio camino, no se extiende
; ningún camino a un estado al que ya llegó otro: el primero que llegó
; lo hizo con menos viajes o con los mismos.
; firma: (lista-de estado) (lista-de estado) (lista-de estado) -> (lista-de (lista-de estado))
(define (extendidos es camino vistos)
  (cond ((null? es) '())
        ((member (car es) vistos) (extendidos (cdr es) camino vistos))
        (else (cons (cons (car es) camino) (extendidos (cdr es) camino (cons (car es) vistos))))))

; firma: (lista-de estado) -> (lista-de estado)
(define (primeros-estados caminos)
  (if (null? caminos)
      '()
      (cons (car (car caminos)) (primeros-estados (cdr caminos)))))

; firma: (lista-de (lista-de estado)) (lista-de estado) -> (lista-de estado) o #f
(define (solucion-desde pendientes vistos)
  (cond ((null? pendientes) #f)
        ((final? (car (car pendientes))) (reverse (car pendientes)))
        (else
         (let ((nuevos (extendidos (siguientes (car (car pendientes)))
                                   (car pendientes)
                                   vistos)))
           (solucion-desde (append (cdr pendientes) nuevos)
                           (append (primeros-estados nuevos) vistos))))))

; firma: estado -> (lista-de estado) o #f
(define (solucion e)
  (solucion-desde (list (list e)) (list e)))
;;; pruebas
; Para comprobar una solución sin depender de cuál de las más cortas da.
(define (ref-valido? e)
  (let ((m (car e)) (c (cadr e)))
    (and (<= 0 m 3) (<= 0 c 3)
         (or (= m 0) (>= m c))
         (or (= (- 3 m) 0) (>= (- 3 m) (- 3 c))))))
(define (ref-viaje? a b)
  (let ((dm (abs (- (car a) (car b))))
        (dc (abs (- (cadr a) (cadr b)))))
    (and (not (eq? (caddr a) (caddr b)))
         (<= 1 (+ dm dc) 2)
         (if (eq? (caddr a) 'izq)
             (and (<= (car b) (car a)) (<= (cadr b) (cadr a)))
             (and (>= (car b) (car a)) (>= (cadr b) (cadr a)))))))
(define (ref-sucesion? es)
  (or (null? (cdr es))
      (and (ref-valido? (car es))
           (ref-valido? (cadr es))
           (ref-viaje? (car es) (cadr es))
           (ref-sucesion? (cdr es)))))
(define (ref-solucion? es desde)
  (and (pair? es)
       (equal? (car es) desde)
       (equal? (car (reverse es)) '(0 0 der))
       (ref-sucesion? es)))
(probar "A: el final" (final? (crea-estado 0 0 'der)) #t)
(probar "A: todos cruzaron pero el bote quedó del otro lado" (final? (crea-estado 0 0 'izq)) #f)
(probar "A: el inicial no es el final" (final? (crea-estado 3 3 'izq)) #f)
(probar "A: el inicial es válido" (valido? (crea-estado 3 3 'izq)) #t)
(probar "A: misioneros en minoría a la izquierda" (valido? (crea-estado 2 3 'izq)) #f)
(probar "A: misioneros en minoría a la derecha" (valido? (crea-estado 1 0 'der)) #f)
(probar "A: sin misioneros no hay peligro" (valido? (crea-estado 0 3 'der)) #t)
(probar "A: tres misioneros y un caníbal" (valido? (crea-estado 3 1 'izq)) #t)
(probar "A: fuera de rango" (valido? (crea-estado 4 0 'izq)) #f)
(probar "A: negativo" (valido? (crea-estado 0 -1 'der)) #f)
(probar "B: desde el inicial" (siguientes (crea-estado 3 3 'izq))
        '((3 2 der) (3 1 der) (2 2 der)))
(probar "B: el bote vuelve" (siguientes (crea-estado 3 1 'der)) '((3 2 izq) (3 3 izq)))
(probar "B: casi al final" (siguientes (crea-estado 1 1 'izq))
        '((0 1 der) (0 0 der)))
(probar "C: una solución desde el inicial" (ref-solucion? (solucion (crea-estado 3 3 'izq)) '(3 3 izq))
        #t)
(probar "C: once viajes, doce estados" (length (solucion (crea-estado 3 3 'izq))) 12)
(probar "C: un solo viaje" (solucion (crea-estado 1 1 'izq)) '((1 1 izq) (0 0 der)))
(probar "C: ya en el final" (solucion (crea-estado 0 0 'der)) '((0 0 der)))
(probar "C: desde la mitad" (ref-solucion? (solucion (crea-estado 2 2 'der)) '(2 2 der)) #t)
