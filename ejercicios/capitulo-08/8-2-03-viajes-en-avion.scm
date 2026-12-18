; fuentes: FRBA08-G5-2
;;; propuesto
; Un vuelo: (origen destino salida llegada). Las ciudades son símbolos, y
; las horas, minutos contados desde el comienzo del viaje: el minuto 0
; es la medianoche del primer día, y el 1500, la una de la mañana del
; segundo.
; firma: simbolo simbolo natural natural -> vuelo
(define (crea-vuelo origen destino salida llegada)
  (list origen destino salida llegada))

; firma: vuelo -> simbolo
(define (vuelo-origen v) (car v))
; firma: vuelo -> simbolo
(define (vuelo-destino v) (cadr v))
; firma: vuelo -> natural
(define (vuelo-salida v) (caddr v))
; firma: vuelo -> natural
(define (vuelo-llegada v) (cadddr v))

; Un pasajero: (nombre itinerario), con los vuelos en el orden en que
; los tomó.
; firma: cadena (lista-de vuelo) -> pasajero
(define (crea-pasajero nombre itinerario)
  (list nombre itinerario))

; firma: pasajero -> cadena
(define (pasajero-nombre p) (car p))
; firma: pasajero -> (lista-de vuelo)
(define (pasajero-itinerario p) (cadr p))

; Los viajes de cuatro pasajeros en marzo. Los pasajeros son inventados.
(define pasajeros-de-marzo
  (list (crea-pasajero "Lucía"
                       (list (crea-vuelo 'buenos-aires 'mendoza 420 535)
                             (crea-vuelo 'mendoza 'bariloche 600 720)
                             (crea-vuelo 'bariloche 'buenos-aires 2040 2180)))
        (crea-pasajero "Tomás"
                       (list (crea-vuelo 'buenos-aires 'salta 360 500)
                             (crea-vuelo 'jujuy 'buenos-aires 1800 1950)))
        (crea-pasajero "Marina"
                       (list (crea-vuelo 'rosario 'buenos-aires 300 350)
                             (crea-vuelo 'buenos-aires 'ushuaia 480 690)
                             (crea-vuelo 'calafate 'buenos-aires 4500 4690)))
        (crea-pasajero "Joaquín"
                       '())))

; filtrar, alguno? y todos?, de la sección 5.4, y los dos plegados, de
; la 5.6 (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; A. minutos-volados: los minutos que el pasajero pasó en el aire, con
;    recursión. B. minutos-volados-con-plegado: lo mismo, con un plegado y
;    sin recursión.
;    (minutos-volados (pasajero-itinerario (car pasajeros-de-marzo))) ; ⇒ 375
; firma: (lista-de vuelo) -> natural
(define (minutos-volados itinerario)
  ...)

; firma: (lista-de vuelo) -> natural
(define (minutos-volados-con-plegado itinerario)
  ...)

; C. pares-consecutivos: cada elemento con el siguiente, como en la
;    sección 7.2.
;    (pares-consecutivos '(a b c)) ; ⇒ ((a b) (b c))
; firma: (lista-de a) -> (lista-de (lista a a))
(define (pares-consecutivos l)
  ...)

; D. tramos-por-tierra: un par (desde hasta) por cada vez que el destino
;    de un vuelo no es el origen del siguiente, en orden.
;    (tramos-por-tierra (pasajero-itinerario (cadr pasajeros-de-marzo)))
;    ; ⇒ ((salta jujuy))
; firma: (lista-de vuelo) -> (lista-de (lista simbolo simbolo))
(define (tramos-por-tierra itinerario)
  ...)

; E. paso-por?: si la ciudad es el origen o el destino de algún vuelo.
;    (paso-por? 'ushuaia (pasajero-itinerario (caddr pasajeros-de-marzo))) ; ⇒ #t
; firma: simbolo (lista-de vuelo) -> booleano
(define (paso-por? ciudad itinerario)
  ...)

; F. nombres-que-cumplen: los nombres de los pasajeros que cumplen un
;    criterio. G. nombres-que-cumplen-todos: los de los que cumplen todos
;    los criterios de una lista. Los dos, en el orden de la lista.
;    (nombres-que-cumplen (lambda (p) (paso-por? 'buenos-aires (pasajero-itinerario p)))
;                         pasajeros-de-marzo)
;    ; ⇒ ("Lucía" "Tomás" "Marina")
;    (nombres-que-cumplen-todos
;     (list (lambda (p) (paso-por? 'buenos-aires (pasajero-itinerario p)))
;           (lambda (p) (null? (tramos-por-tierra (pasajero-itinerario p)))))
;     pasajeros-de-marzo)
;    ; ⇒ ("Lucía")
; firma: (pasajero -> booleano) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen criterio pasajeros)
  ...)

; firma: (lista-de (pasajero -> booleano)) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen-todos criterios pasajeros)
  ...)
;;; solucion
; Un vuelo: (origen destino salida llegada). Las ciudades son símbolos, y
; las horas, minutos contados desde el comienzo del viaje: el minuto 0
; es la medianoche del primer día, y el 1500, la una de la mañana del
; segundo.
; firma: simbolo simbolo natural natural -> vuelo
(define (crea-vuelo origen destino salida llegada)
  (list origen destino salida llegada))

; firma: vuelo -> simbolo
(define (vuelo-origen v) (car v))
; firma: vuelo -> simbolo
(define (vuelo-destino v) (cadr v))
; firma: vuelo -> natural
(define (vuelo-salida v) (caddr v))
; firma: vuelo -> natural
(define (vuelo-llegada v) (cadddr v))

; Un pasajero: (nombre itinerario), con los vuelos en el orden en que
; los tomó.
; firma: cadena (lista-de vuelo) -> pasajero
(define (crea-pasajero nombre itinerario)
  (list nombre itinerario))

; firma: pasajero -> cadena
(define (pasajero-nombre p) (car p))
; firma: pasajero -> (lista-de vuelo)
(define (pasajero-itinerario p) (cadr p))

; filtrar, alguno? y todos?, de la sección 5.4, y los dos plegados, de
; la 5.6 (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; duracion: los minutos de un vuelo.
; firma: vuelo -> natural
(define (duracion v)
  (- (vuelo-llegada v) (vuelo-salida v)))

; El molde «acumular»: la duración del primero más la del resto.
; firma: (lista-de vuelo) -> natural
(define (minutos-volados itinerario)
  (if (null? itinerario)
      0
      (+ (duracion (car itinerario)) (minutos-volados (cdr itinerario)))))

; La columna de las duraciones, sumada.
; firma: (lista-de vuelo) -> natural
(define (minutos-volados-con-plegado itinerario)
  (plegar-derecha + 0 (map duracion itinerario)))

; firma: (lista-de a) -> (lista-de (lista a a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; Los pares de vuelos seguidos en los que el destino del primero no es el
; origen del segundo; de cada uno, las dos ciudades.
; firma: (lista-de vuelo) -> (lista-de (lista simbolo simbolo))
(define (tramos-por-tierra itinerario)
  (map (lambda (par) (list (vuelo-destino (car par)) (vuelo-origen (cadr par))))
       (filtrar (lambda (par)
                  (not (eq? (vuelo-destino (car par)) (vuelo-origen (cadr par)))))
                (pares-consecutivos itinerario))))

; firma: simbolo (lista-de vuelo) -> booleano
(define (paso-por? ciudad itinerario)
  (alguno? (lambda (v) (or (eq? (vuelo-origen v) ciudad)
                           (eq? (vuelo-destino v) ciudad)))
           itinerario))

; firma: (pasajero -> booleano) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen criterio pasajeros)
  (map pasajero-nombre (filtrar criterio pasajeros)))

; Un pasajero sirve si todos los criterios lo aceptan: todos? recorre la
; lista de criterios, y cada uno se aplica al pasajero.
; firma: (lista-de (pasajero -> booleano)) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen-todos criterios pasajeros)
  (nombres-que-cumplen (lambda (p) (todos? (lambda (c) (c p)) criterios))
                       pasajeros))
;;; alternativa sin-pares
; Un vuelo: (origen destino salida llegada). Las ciudades son símbolos, y
; las horas, minutos contados desde el comienzo del viaje: el minuto 0
; es la medianoche del primer día, y el 1500, la una de la mañana del
; segundo.
; firma: simbolo simbolo natural natural -> vuelo
(define (crea-vuelo origen destino salida llegada)
  (list origen destino salida llegada))

; firma: vuelo -> simbolo
(define (vuelo-origen v) (car v))
; firma: vuelo -> simbolo
(define (vuelo-destino v) (cadr v))
; firma: vuelo -> natural
(define (vuelo-salida v) (caddr v))
; firma: vuelo -> natural
(define (vuelo-llegada v) (cadddr v))

; Un pasajero: (nombre itinerario), con los vuelos en el orden en que
; los tomó.
; firma: cadena (lista-de vuelo) -> pasajero
(define (crea-pasajero nombre itinerario)
  (list nombre itinerario))

; firma: pasajero -> cadena
(define (pasajero-nombre p) (car p))
; firma: pasajero -> (lista-de vuelo)
(define (pasajero-itinerario p) (cadr p))

; filtrar, alguno? y todos?, de la sección 5.4, y los dos plegados, de
; la 5.6 (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; duracion: los minutos de un vuelo.
; firma: vuelo -> natural
(define (duracion v)
  (- (vuelo-llegada v) (vuelo-salida v)))

; El molde «acumular»: la duración del primero más la del resto.
; firma: (lista-de vuelo) -> natural
(define (minutos-volados itinerario)
  (if (null? itinerario)
      0
      (+ (duracion (car itinerario)) (minutos-volados (cdr itinerario)))))

; La columna de las duraciones, sumada.
; firma: (lista-de vuelo) -> natural
(define (minutos-volados-con-plegado itinerario)
  (plegar-derecha + 0 (map duracion itinerario)))

; firma: (lista-de a) -> (lista-de (lista a a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; Sin la lista de pares: la recursión mira los dos primeros vuelos y
; sigue desde el segundo.
; firma: (lista-de vuelo) -> (lista-de (lista simbolo simbolo))
(define (tramos-por-tierra itinerario)
  (cond ((or (null? itinerario) (null? (cdr itinerario))) '())
        ((eq? (vuelo-destino (car itinerario)) (vuelo-origen (cadr itinerario)))
         (tramos-por-tierra (cdr itinerario)))
        (else (cons (list (vuelo-destino (car itinerario)) (vuelo-origen (cadr itinerario)))
                    (tramos-por-tierra (cdr itinerario))))))

; firma: simbolo (lista-de vuelo) -> booleano
(define (paso-por? ciudad itinerario)
  (alguno? (lambda (v) (or (eq? (vuelo-origen v) ciudad)
                           (eq? (vuelo-destino v) ciudad)))
           itinerario))

; firma: (pasajero -> booleano) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen criterio pasajeros)
  (map pasajero-nombre (filtrar criterio pasajeros)))

; Un pasajero sirve si todos los criterios lo aceptan: todos? recorre la
; lista de criterios, y cada uno se aplica al pasajero.
; firma: (lista-de (pasajero -> booleano)) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen-todos criterios pasajeros)
  (nombres-que-cumplen (lambda (p) (todos? (lambda (c) (c p)) criterios))
                       pasajeros))
;;; alternativa un-solo-criterio
; Un vuelo: (origen destino salida llegada). Las ciudades son símbolos, y
; las horas, minutos contados desde el comienzo del viaje: el minuto 0
; es la medianoche del primer día, y el 1500, la una de la mañana del
; segundo.
; firma: simbolo simbolo natural natural -> vuelo
(define (crea-vuelo origen destino salida llegada)
  (list origen destino salida llegada))

; firma: vuelo -> simbolo
(define (vuelo-origen v) (car v))
; firma: vuelo -> simbolo
(define (vuelo-destino v) (cadr v))
; firma: vuelo -> natural
(define (vuelo-salida v) (caddr v))
; firma: vuelo -> natural
(define (vuelo-llegada v) (cadddr v))

; Un pasajero: (nombre itinerario), con los vuelos en el orden en que
; los tomó.
; firma: cadena (lista-de vuelo) -> pasajero
(define (crea-pasajero nombre itinerario)
  (list nombre itinerario))

; firma: pasajero -> cadena
(define (pasajero-nombre p) (car p))
; firma: pasajero -> (lista-de vuelo)
(define (pasajero-itinerario p) (cadr p))

; filtrar, alguno? y todos?, de la sección 5.4, y los dos plegados, de
; la 5.6 (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; duracion: los minutos de un vuelo.
; firma: vuelo -> natural
(define (duracion v)
  (- (vuelo-llegada v) (vuelo-salida v)))

; El molde «acumular»: la duración del primero más la del resto.
; firma: (lista-de vuelo) -> natural
(define (minutos-volados itinerario)
  (if (null? itinerario)
      0
      (+ (duracion (car itinerario)) (minutos-volados (cdr itinerario)))))

; La columna de las duraciones, sumada.
; firma: (lista-de vuelo) -> natural
(define (minutos-volados-con-plegado itinerario)
  (plegar-derecha + 0 (map duracion itinerario)))

; firma: (lista-de a) -> (lista-de (lista a a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; Los pares de vuelos seguidos en los que el destino del primero no es el
; origen del segundo; de cada uno, las dos ciudades.
; firma: (lista-de vuelo) -> (lista-de (lista simbolo simbolo))
(define (tramos-por-tierra itinerario)
  (map (lambda (par) (list (vuelo-destino (car par)) (vuelo-origen (cadr par))))
       (filtrar (lambda (par)
                  (not (eq? (vuelo-destino (car par)) (vuelo-origen (cadr par)))))
                (pares-consecutivos itinerario))))

; firma: simbolo (lista-de vuelo) -> booleano
(define (paso-por? ciudad itinerario)
  (alguno? (lambda (v) (or (eq? (vuelo-origen v) ciudad)
                           (eq? (vuelo-destino v) ciudad)))
           itinerario))

; firma: (pasajero -> booleano) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen criterio pasajeros)
  (map pasajero-nombre (filtrar criterio pasajeros)))

; Los criterios, plegados en uno solo: el de la lista vacía acepta a
; todos, y cada criterio se junta con el del resto con and.
; firma: (lista-de (pasajero -> booleano)) (lista-de pasajero) -> (lista-de cadena)
(define (nombres-que-cumplen-todos criterios pasajeros)
  (nombres-que-cumplen (plegar-derecha (lambda (c resto) (lambda (p) (and (c p) (resto p))))
                                       (lambda (p) #t)
                                       criterios)
                       pasajeros))
;;; pruebas
(define pasajeros-de-marzo
  (list (crea-pasajero "Lucía"
                       (list (crea-vuelo 'buenos-aires 'mendoza 420 535)
                             (crea-vuelo 'mendoza 'bariloche 600 720)
                             (crea-vuelo 'bariloche 'buenos-aires 2040 2180)))
        (crea-pasajero "Tomás"
                       (list (crea-vuelo 'buenos-aires 'salta 360 500)
                             (crea-vuelo 'jujuy 'buenos-aires 1800 1950)))
        (crea-pasajero "Marina"
                       (list (crea-vuelo 'rosario 'buenos-aires 300 350)
                             (crea-vuelo 'buenos-aires 'ushuaia 480 690)
                             (crea-vuelo 'calafate 'buenos-aires 4500 4690)))
        (crea-pasajero "Joaquín"
                       '())))
(define pasajeros-de-abril
  (list (crea-pasajero "Paula"
                       (list (crea-vuelo 'santa-fe 'mendoza 400 480)))
        (crea-pasajero "Ramiro"
                       (list (crea-vuelo 'salta 'buenos-aires 300 440)
                             (crea-vuelo 'rosario 'mendoza 900 1010)
                             (crea-vuelo 'san-juan 'buenos-aires 2000 2115)
                             (crea-vuelo 'buenos-aires 'posadas 2200 2310)))
        (crea-pasajero "Sofía"
                       (list (crea-vuelo 'posadas 'buenos-aires 500 610)
                             (crea-vuelo 'buenos-aires 'posadas 1500 1610)
                             (crea-vuelo 'posadas 'buenos-aires 3000 3110)))
        (crea-pasajero "Valentín"
                       (list (crea-vuelo 'esquel 'buenos-aires 600 750)
                             (crea-vuelo 'buenos-aires 'trelew 2500 2620)
                             (crea-vuelo 'puerto-madryn 'esquel 3000 3070)))))
(probar "minutos-volados de Lucía" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-marzo 0))) 375)
(probar "minutos-volados-con-plegado de Lucía" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-marzo 0))) 375)
(probar "minutos-volados de Tomás" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-marzo 1))) 290)
(probar "minutos-volados-con-plegado de Tomás" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-marzo 1))) 290)
(probar "minutos-volados de Marina" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-marzo 2))) 450)
(probar "minutos-volados-con-plegado de Marina" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-marzo 2))) 450)
(probar "minutos-volados de Joaquín" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-marzo 3))) 0)
(probar "minutos-volados-con-plegado de Joaquín" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-marzo 3))) 0)
(probar "minutos-volados de Paula" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-abril 0))) 80)
(probar "minutos-volados-con-plegado de Paula" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-abril 0))) 80)
(probar "minutos-volados de Ramiro" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-abril 1))) 475)
(probar "minutos-volados-con-plegado de Ramiro" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-abril 1))) 475)
(probar "minutos-volados de Sofía" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-abril 2))) 330)
(probar "minutos-volados-con-plegado de Sofía" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-abril 2))) 330)
(probar "minutos-volados de Valentín" (minutos-volados (pasajero-itinerario (list-ref pasajeros-de-abril 3))) 340)
(probar "minutos-volados-con-plegado de Valentín" (minutos-volados-con-plegado (pasajero-itinerario (list-ref pasajeros-de-abril 3))) 340)
(probar "pares-consecutivos de tres" (pares-consecutivos '(a b c)) '((a b) (b c)))
(probar "pares-consecutivos de uno" (pares-consecutivos '(a)) '())
(probar "pares-consecutivos de la vacía" (pares-consecutivos '()) '())
(probar "pares-consecutivos de números" (pares-consecutivos '(4 7 7 1)) '((4 7) (7 7) (7 1)))
(probar "tramos-por-tierra de Lucía" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-marzo 0))) '())
(probar "tramos-por-tierra de Tomás" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-marzo 1))) '((salta jujuy)))
(probar "tramos-por-tierra de Marina" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-marzo 2))) '((ushuaia calafate)))
(probar "tramos-por-tierra de Joaquín" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-marzo 3))) '())
(probar "tramos-por-tierra de Paula" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-abril 0))) '())
(probar "tramos-por-tierra de Ramiro" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-abril 1))) '((buenos-aires rosario) (mendoza san-juan)))
(probar "tramos-por-tierra de Sofía" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-abril 2))) '())
(probar "tramos-por-tierra de Valentín" (tramos-por-tierra (pasajero-itinerario (list-ref pasajeros-de-abril 3))) '((trelew puerto-madryn)))
(probar "paso-por? un destino" (paso-por? 'ushuaia (pasajero-itinerario (list-ref pasajeros-de-marzo 2))) #t)
(probar "paso-por? el primer origen" (paso-por? 'rosario (pasajero-itinerario (list-ref pasajeros-de-marzo 2))) #t)
(probar "paso-por? una ciudad a la que llegó por tierra" (paso-por? 'jujuy (pasajero-itinerario (list-ref pasajeros-de-marzo 1))) #t)
(probar "paso-por? una ciudad que no tocó" (paso-por? 'mendoza (pasajero-itinerario (list-ref pasajeros-de-marzo 1))) #f)
(probar "paso-por? sin vuelos" (paso-por? 'buenos-aires (pasajero-itinerario (list-ref pasajeros-de-marzo 3))) #f)
(probar "paso-por? el último destino" (paso-por? 'posadas (pasajero-itinerario (list-ref pasajeros-de-abril 1))) #t)
(probar "paso-por? un origen del medio" (paso-por? 'puerto-madryn (pasajero-itinerario (list-ref pasajeros-de-abril 3))) #t)
(probar "paso-por? otra ciudad" (paso-por? 'rosario (pasajero-itinerario (list-ref pasajeros-de-abril 0))) #f)
(probar "nombres-que-cumplen más de dos vuelos, pasajeros-de-marzo" (nombres-que-cumplen (lambda (p) (> (length (pasajero-itinerario p)) 2)) pasajeros-de-marzo) '("Lucía" "Marina"))
(probar "nombres-que-cumplen-todos sin criterios, pasajeros-de-marzo" (nombres-que-cumplen-todos '() pasajeros-de-marzo) '("Lucía" "Tomás" "Marina" "Joaquín"))
(probar "nombres-que-cumplen-todos con dos criterios, pasajeros-de-marzo" (nombres-que-cumplen-todos (list (lambda (p) (> (length (pasajero-itinerario p)) 2)) (lambda (p) (and (pair? (pasajero-itinerario p)) (< (vuelo-salida (car (pasajero-itinerario p))) 400)))) pasajeros-de-marzo) '("Marina"))
(probar "nombres-que-cumplen más de dos vuelos, pasajeros-de-abril" (nombres-que-cumplen (lambda (p) (> (length (pasajero-itinerario p)) 2)) pasajeros-de-abril) '("Ramiro" "Sofía" "Valentín"))
(probar "nombres-que-cumplen-todos sin criterios, pasajeros-de-abril" (nombres-que-cumplen-todos '() pasajeros-de-abril) '("Paula" "Ramiro" "Sofía" "Valentín"))
(probar "nombres-que-cumplen-todos con dos criterios, pasajeros-de-abril" (nombres-que-cumplen-todos (list (lambda (p) (> (length (pasajero-itinerario p)) 2)) (lambda (p) (and (pair? (pasajero-itinerario p)) (< (vuelo-salida (car (pasajero-itinerario p))) 400)))) pasajeros-de-abril) '("Ramiro"))
(probar "nombres-que-cumplen sin vuelos" (nombres-que-cumplen (lambda (p) (null? (pasajero-itinerario p))) pasajeros-de-marzo) '("Joaquín"))
(probar "nombres-que-cumplen cuando nadie cumple" (nombres-que-cumplen (lambda (p) (null? (pasajero-itinerario p))) pasajeros-de-abril) '())
(probar "nombres-que-cumplen sin pasajeros" (nombres-que-cumplen (lambda (p) (> (length (pasajero-itinerario p)) 2)) '()) '())
(probar "nombres-que-cumplen-todos con un criterio da lo mismo que nombres-que-cumplen" (nombres-que-cumplen-todos (list (lambda (p) (and (pair? (pasajero-itinerario p)) (< (vuelo-salida (car (pasajero-itinerario p))) 400)))) pasajeros-de-abril) '("Ramiro"))
(probar "nombres-que-cumplen-todos con criterios incompatibles" (nombres-que-cumplen-todos (list (lambda (p) (> (length (pasajero-itinerario p)) 2)) (lambda (p) (null? (pasajero-itinerario p)))) pasajeros-de-marzo) '())
