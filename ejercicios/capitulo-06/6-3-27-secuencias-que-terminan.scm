; fuentes: ML-7.41, ML-7.77
;;; propuesto
; Un flujo que puede terminar es '(), el flujo vacío, o un par con un
; elemento y la promesa de otro flujo que puede terminar. Su contrato:
;   (flujo-vacio? flujo-vacio)               ⇒ #t
;   (flujo-vacio? (crea-flujo x p))          ⇒ #f
;   (cabeza (crea-flujo x p))                ⇒ x
;   (cola (crea-flujo x p))                  ⇒ el valor de (force p)
;   crea-flujo no fuerza la promesa p.
; A. flujo-vacio, flujo-vacio? y crea-flujo, que cumplen el contrato con
;    la cabeza y la cola de siempre.
; B. flujo-de-lista: el flujo de los elementos de una lista, en orden.
;    lista-de-flujo: la lista de los elementos de un flujo que termina.
; C. mapa-flujo: los (f x) de los x del flujo, que termina si el flujo
;    termina. Sin aplicar f a los elementos que nadie pide.
;    (lista-de-flujo (mapa-flujo list (flujo-de-lista '(a b))))
;                                                 ; ⇒ ((a) (b))
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (flujo-de a)
(define flujo-vacio
  ...)

; firma: (flujo-de a) -> booleano
(define (flujo-vacio? s)
  ...)

; firma: a (promesa-de (flujo-de a)) -> (flujo-de a)
(define (crea-flujo x p)
  ...)

; firma: (lista-de a) -> (flujo-de a)
(define (flujo-de-lista l)
  ...)

; firma: (flujo-de a) -> (lista-de a)
(define (lista-de-flujo s)
  ...)

; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; El flujo vacío es la lista vacía.
; firma: (flujo-de a)
(define flujo-vacio
  '())

; firma: (flujo-de a) -> booleano
(define (flujo-vacio? s)
  (null? s))

; El par del elemento y la promesa, sin forzarla.
; firma: a (promesa-de (flujo-de a)) -> (flujo-de a)
(define (crea-flujo x p)
  (cons x p))

; El primero, y la promesa del flujo del resto.
; firma: (lista-de a) -> (flujo-de a)
(define (flujo-de-lista l)
  (if (null? l)
      flujo-vacio
      (crea-flujo (car l) (delay (flujo-de-lista (cdr l))))))

; El primero, seguido de la lista del resto. No termina con un flujo
; infinito.
; firma: (flujo-de a) -> (lista-de a)
(define (lista-de-flujo s)
  (if (flujo-vacio? s)
      '()
      (cons (cabeza s) (lista-de-flujo (cola s)))))

; mapa-flujo del ejemplo 6-3-flujos, con el caso del flujo vacío.
; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (if (flujo-vacio? s)
      flujo-vacio
      (crea-flujo (f (cabeza s))
                  (delay (mapa-flujo f (cola s))))))
;;; alternativa sin-la-interfaz
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define flujo-vacio
  '())

(define (flujo-vacio? s)
  (null? s))

(define (crea-flujo x p)
  (cons x p))

; Las mismas definiciones, escritas con la representación: null?, cons
; y delay en lugar de flujo-vacio?, crea-flujo y flujo-vacio.
(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

; Con un acumulador: la lista al revés, y reverse al final.
(define (lista-de-flujo s)
  (let recorrido ((s s) (vistos '()))
    (if (null? s)
        (reverse vistos)
        (recorrido (force (cdr s)) (cons (car s) vistos)))))

(define (mapa-flujo f s)
  (if (null? s)
      '()
      (cons (f (car s)) (delay (mapa-flujo f (force (cdr s)))))))
;;; pruebas
(probar "el flujo vacío está vacío"
        (flujo-vacio? flujo-vacio)
        #t)
(probar "un flujo armado con crea-flujo no está vacío"
        (flujo-vacio? (crea-flujo 'a (delay flujo-vacio)))
        #f)
(probar "la cabeza y la cola de crea-flujo"
        (let ((s (crea-flujo 'a (delay (crea-flujo 'b (delay flujo-vacio))))))
          (list (cabeza s) (cabeza (cola s)) (flujo-vacio? (cola (cola s)))))
        '(a b #t))
(probar "crea-flujo no fuerza la promesa"
        (cabeza (crea-flujo 'a (delay (car '()))))
        'a)
(probar "ida y vuelta entre lista y flujo"
        (lista-de-flujo (flujo-de-lista '(r o j o)))
        '(r o j o))
(probar "la lista vacía da el flujo vacío"
        (flujo-vacio? (flujo-de-lista '()))
        #t)
(probar "el segundo de un flujo hecho de una lista"
        (cabeza (cola (flujo-de-lista '(sol luna estrella))))
        'luna)
(probar "la lista de un flujo armado a mano"
        (lista-de-flujo (cons 'x (delay (cons 'y (delay '())))))
        '(x y))
(probar "mapa-flujo sobre un flujo que termina"
        (lista-de-flujo (mapa-flujo (lambda (p) (list p p)) (flujo-de-lista '(ta te ti))))
        '((ta ta) (te te) (ti ti)))
(probar "mapa-flujo del flujo vacío"
        (flujo-vacio? (mapa-flujo car flujo-vacio))
        #t)
(probar "mapa-flujo sigue sirviendo para un flujo infinito"
        (primeros 4 (mapa-flujo (lambda (l) (cons 'b l))
                                (let siguientes ((l '()))
                                  (cons l (delay (siguientes (cons 'a l)))))))
        '((b) (b a) (b a a) (b a a a)))
(probar "mapa-flujo no aplica f a los elementos que nadie pide"
        (cabeza (mapa-flujo car (flujo-de-lista '((u n o) ()))))
        'u)
(probar "ni fuerza el resto para dar el primero"
        (cabeza (mapa-flujo car (crea-flujo '(d o s) (delay (car '())))))
        'd)
;;; clasificar
; Para cada frase sobre los flujos que pueden terminar y su contrato,
; elegir si es verdadera, si es falsa, o si el contrato no dice nada.
; opciones: verdadera, falsa, el-contrato-no-lo-dice
"(cabeza (cola (crea-flujo 1 (delay (crea-flujo 2 (delay flujo-vacio)))))) vale 2."   ; ⇒ verdadera
; La ley de la cola da (crea-flujo 2 (delay flujo-vacio)), y la de la cabeza, 2.
"(flujo-vacio? (cola (crea-flujo 1 (delay flujo-vacio)))) vale #t."                    ; ⇒ verdadera
; La cola es el valor de la promesa, flujo-vacio, y la primera ley dice que está vacío.
"Todo flujo llega al flujo vacío después de una cantidad finita de colas."             ; ⇒ falsa
; Los naturales de la sección cumplen el contrato y no llegan nunca: un flujo que puede terminar puede también no terminar.
"Los naturales de la sección cumplen el contrato."                                     ; ⇒ verdadera
; Ninguna ley obliga a terminar: cada par tiene un elemento y la promesa de otro flujo, que puede ser otro par, sin fin.
"(cabeza flujo-vacio) vale '()."                                                       ; ⇒ el-contrato-no-lo-dice
; Ninguna ley habla de la cabeza del flujo vacío: pedirla es un error de quien la pide. Con la representación elegida, es (car '()), que da error; otra representación podría dar otra cosa.
"(crea-flujo x p) calcula el valor de la promesa p."                                   ; ⇒ falsa
; La última ley dice lo contrario: el valor se calcula recién cuando se pide la cola.
"Si (flujo-vacio? s) vale #f, se puede pedir (cola s)."                                ; ⇒ verdadera
; Un flujo que no está vacío se armó con crea-flujo, y su cola es el valor de la promesa. Que ese cálculo termine es otra cuestión.
"La cantidad de elementos de un flujo que termina se puede contar sin forzar ninguna promesa." ; ⇒ falsa
; Contar exige llegar al flujo vacío, y cada paso es una cola, que fuerza una promesa. Es la diferencia con la lista de promesas del ejercicio 6-2-01.
"Pedir dos veces (cola s) da dos veces el mismo flujo."                                ; ⇒ verdadera
; La cola es el valor de (force p), y force devuelve el mismo valor cada vez: la segunda vez, sin calcularlo.
"El mapa-flujo del ejemplo 6-3-flujos, sin caso base, sirve para un flujo que termina." ; ⇒ falsa
; Cuando llega al final, pide la cabeza del flujo vacío, (car '()), y da error: no al armar el flujo, sino al pedir el par que sigue al último.
"crea-flujo puede recibir como segundo argumento algo que no sea una promesa."         ; ⇒ el-contrato-no-lo-dice
; La firma pide una promesa, y las leyes solo hablan de ese caso. Con otra cosa, cola haría force de algo que no es una promesa, que el informe R5RS deja a cada intérprete.
