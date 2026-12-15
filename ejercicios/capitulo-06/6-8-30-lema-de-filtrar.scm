; fuentes: ML-6.39
; Demostrar tres leyes de los filtros: filtrar una concatenación es
; concatenar los filtros; lo que toma tomar-mientras, delante de lo que
; deja descartar-mientras, rearma la lista; y un elemento está en el
; filtro si y solo si cumple la pregunta y está en la lista, que incluye el
; lema «no se pierde ninguno».
;;; contexto
; filtrar, de la sección 5.4; concatenada, de la sección 3.3; pertenece?,
; de la sección 3.2; tomar-mientras y descartar-mientras, del ejercicio
; 5-4-14.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (tomar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (tomar-mientras p (cdr l))))
        (else '())))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (descartar-mientras p l)
  (cond ((null? l) '())
        ((p (car l)) (descartar-mientras p (cdr l)))
        (else l)))

; Los testigos de las filas «escribir»: en los pasos, la lista es (cons x r).
(define x 4)
(define r '(6 3 8))
(define t '(2 5))

; listas-al-azar, del ejemplo 6-8-listas, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))
;;; clasificar
; Filtrar una concatenación: para toda pregunta p que termina con los
; elementos, y todas las listas s y t,
;   (filtrar p (concatenada s t)) = (concatenada (filtrar p s) (filtrar p t)).
; Por inducción sobre s. En el paso, s es (cons x r), y hay dos casos,
; según (p x).
; opciones: definición de filtrar, definición de concatenada, definición de pertenece?, definición de tomar-mientras, definición de descartar-mientras, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(filtrar p (concatenada '() t)) = (filtrar p t)"                            ; ⇒ definición de concatenada
; La primera rama del if.
"(filtrar p t) = (concatenada '() (filtrar p t))"                             ; ⇒ definición de concatenada
; La primera rama, de derecha a izquierda.
"(concatenada '() (filtrar p t)) = (concatenada (filtrar p '()) (filtrar p t))" ; ⇒ definición de filtrar
; La primera cláusula de filtrar, de derecha a izquierda: (filtrar p '()) es '().
"(filtrar p (concatenada (cons x r) t)) = (filtrar p (cons x (concatenada r t)))" ; ⇒ definición de concatenada
; La segunda rama: x queda adelante. Vale en los dos casos.
"Si (p x) es #t: (filtrar p (cons x (concatenada r t))) = (cons x (filtrar p (concatenada r t)))" ; ⇒ definición de filtrar
; La segunda cláusula: x se queda.
"Si (p x) es #t: (cons x (filtrar p (concatenada r t))) = (cons x (concatenada (filtrar p r) (filtrar p t)))" ; ⇒ hipótesis inductiva
; Filtrar la concatenación del resto.
"Si (p x) es #t: (cons x (concatenada (filtrar p r) (filtrar p t))) = (concatenada (cons x (filtrar p r)) (filtrar p t))" ; ⇒ definición de concatenada
; La segunda rama, de derecha a izquierda.
"Si (p x) es #t: (concatenada (cons x (filtrar p r)) (filtrar p t)) = (concatenada (filtrar p (cons x r)) (filtrar p t))" ; ⇒ definición de filtrar
; La segunda cláusula, de derecha a izquierda.
"Si (p x) es #f: (filtrar p (cons x (concatenada r t))) = (cons x (filtrar p (concatenada r t)))" ; ⇒ no vale
; Si x no cumple, filtrar lo saca: es la tercera cláusula, sin cons.
"Si (p x) es #f: (filtrar p (cons x (concatenada r t))) = (filtrar p (concatenada r t))" ; ⇒ definición de filtrar
; La tercera cláusula.
"Si (p x) es #f: (filtrar p (concatenada r t)) = (concatenada (filtrar p r) (filtrar p t))" ; ⇒ hipótesis inductiva
; Filtrar la concatenación del resto.
"Si (p x) es #f: (concatenada (filtrar p r) (filtrar p t)) = (concatenada (filtrar p (cons x r)) (filtrar p t))" ; ⇒ definición de filtrar
; La tercera cláusula, de derecha a izquierda: (filtrar p (cons x r)) es (filtrar p r).
;;; clasificar
; Tomar y descartar rearman la lista (ejercicio 5-4-14): para toda pregunta
; p y toda lista l,
;   (concatenada (tomar-mientras p l) (descartar-mientras p l)) = l.
; Por inducción sobre l. En el paso, l es (cons x r), y hay dos casos.
; opciones: definición de filtrar, definición de concatenada, definición de pertenece?, definición de tomar-mientras, definición de descartar-mientras, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada (tomar-mientras p '()) (descartar-mientras p '())) = (concatenada '() (descartar-mientras p '()))" ; ⇒ definición de tomar-mientras
; La primera cláusula.
"(concatenada '() (descartar-mientras p '())) = (descartar-mientras p '())" ; ⇒ definición de concatenada
; La primera rama del if.
"(descartar-mientras p '()) = '()"                                            ; ⇒ definición de descartar-mientras
; La primera cláusula.
"Si (p x) es #f: (concatenada (tomar-mientras p (cons x r)) (descartar-mientras p (cons x r))) = (concatenada '() (descartar-mientras p (cons x r)))" ; ⇒ definición de tomar-mientras
; La tercera cláusula: el primero no cumple, y no se toma nada.
"Si (p x) es #f: (concatenada '() (descartar-mientras p (cons x r))) = (concatenada '() (cons x r))" ; ⇒ definición de descartar-mientras
; La tercera cláusula: queda la lista entera.
"Si (p x) es #f: (concatenada '() (cons x r)) = (cons x r)"                  ; ⇒ definición de concatenada
; La primera rama. Este caso no usó la hipótesis.
"Si (p x) es #t: (concatenada (tomar-mientras p (cons x r)) (descartar-mientras p (cons x r))) = (concatenada (cons x (tomar-mientras p r)) (descartar-mientras p (cons x r)))" ; ⇒ definición de tomar-mientras
; La segunda cláusula: x se toma.
"Si (p x) es #t: (descartar-mientras p (cons x r)) = (cons x (descartar-mientras p r))" ; ⇒ no vale
; Si x cumple, descartar-mientras lo descarta: sin cons. Con los testigos, x = 4 es par, y quedaría dos veces.
"Si (p x) es #t: (concatenada (cons x (tomar-mientras p r)) (descartar-mientras p (cons x r))) = (concatenada (cons x (tomar-mientras p r)) (descartar-mientras p r))" ; ⇒ definición de descartar-mientras
; La segunda cláusula: x se descarta.
"Si (p x) es #t: (concatenada (cons x (tomar-mientras p r)) (descartar-mientras p r)) = (cons x (concatenada (tomar-mientras p r) (descartar-mientras p r)))" ; ⇒ definición de concatenada
; La segunda rama.
"Si (p x) es #t: (cons x (concatenada (tomar-mientras p r) (descartar-mientras p r))) = (cons x r)" ; ⇒ hipótesis inductiva
; Tomar y descartar rearman el resto.
;;; clasificar
; Estar en el filtro (ML-6.39, el lema «no se pierde ninguno», y los
; otros dos lemas de la sección 5.4 a la vez): para toda pregunta p que
; da #t o #f, todo valor y y toda lista l,
;   (pertenece? y (filtrar p l)) = (and (p y) (pertenece? y l)).
; Por inducción sobre l. En el paso, l es (cons x r), y hay dos casos. Las
; tres primeras filas del paso valen para los dos casos. «Aritmética»
; incluye las leyes de los booleanos.
; opciones: definición de filtrar, definición de concatenada, definición de pertenece?, definición de tomar-mientras, definición de descartar-mientras, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (filtrar p '())) = (pertenece? y '())"                         ; ⇒ definición de filtrar
; La primera cláusula.
"(pertenece? y '()) = (and (p y) (pertenece? y '()))"                         ; ⇒ aritmética
; Los dos lados son #f: (pertenece? y '()) es #f, y (and b #f) es #f, si (p y) termina.
"(and (p y) (pertenece? y (cons x r))) = (and (p y) (or (equal? x y) (pertenece? y r)))" ; ⇒ definición de pertenece?
; El lado derecho: pertenece? sobre un cons, con or.
"(and (p y) (or (equal? x y) (pertenece? y r))) = (or (and (p y) (equal? x y)) (and (p y) (pertenece? y r)))" ; ⇒ aritmética
; La distributiva del and sobre el or.
"(and (p y) (pertenece? y r)) = (pertenece? y (filtrar p r))"                 ; ⇒ hipótesis inductiva
; De derecha a izquierda: la hipótesis sobre r.
"Si (p x) es #t: (pertenece? y (filtrar p (cons x r))) = (pertenece? y (cons x (filtrar p r)))" ; ⇒ definición de filtrar
; La segunda cláusula: x se queda.
"Si (p x) es #t: (pertenece? y (cons x (filtrar p r))) = (or (equal? x y) (pertenece? y (filtrar p r)))" ; ⇒ definición de pertenece?
; pertenece? sobre un cons, con or.
"Si (p x) es #t: (and (p y) (equal? x y)) = (equal? x y)"                    ; ⇒ aritmética
; Si y es x, (p y) es (p x), que es #t. Los dos lados llegan a (or (equal? x y) (pertenece? y (filtrar p r))).
"Si (p x) es #f: (pertenece? y (filtrar p (cons x r))) = (pertenece? y (filtrar p r))" ; ⇒ definición de filtrar
; La tercera cláusula: x se saca.
"Si (p x) es #f: (and (p y) (equal? x y)) = (equal? x y)"                    ; ⇒ no vale
; Si y es x, (p y) es #f: el and da #f, no #t. Con p = even?, x = 3 e y = 3, el lado izquierdo es #f y el derecho #t.
"Si (p x) es #f: (and (p y) (equal? x y)) = #f"                               ; ⇒ aritmética
; Si y es x, (p y) es #f; si no, (equal? x y) es #f. Los dos lados llegan a (pertenece? y (filtrar p r)).
;;; escribir
; Con los testigos del contexto: x es 4, r es (6 3 8) y t es (2 5). La
; pregunta es even?.
; ? Como 4 es par, lo que queda de (filtrar even? (concatenada (cons x r) t))
;   después de aplicar las definiciones de concatenada y de filtrar, con la
;   llamada sobre el resto sin evaluar.
(cons x (filtrar even? (concatenada r t)))
; (4 6 8 2). Una respuesta sin el cons pierde el 4: (6 8 2).
; ? Lo que hay que poner delante de (descartar-mientras even? (cons x r))
;   para rearmar (cons x r).
(tomar-mientras even? (cons x r))
; (4 6): los pares del principio. Lo que queda es (3 8). Con (filtrar even? (cons x r)) da (4 6 8): el 8 quedaría dos veces.
; ? (pertenece? 8 (filtrar even? r)), sin filtrar, con and, even? y
;   pertenece?.
(and (even? 8) (pertenece? 8 r))
; #t: 8 es par y está en r.
;;; predecir
; Las tres leyes en 200 pares de listas al azar. En la tercera, y recorre
; los elementos de las dos listas del par.
(define primeras (listas-al-azar 200 30))
(define segundas (listas-al-azar 200 3))
(equal? (map (lambda (u v) (filtrar even? (concatenada u v))) primeras segundas)
        (map (lambda (u v) (concatenada (filtrar even? u) (filtrar even? v))) primeras segundas)) ; ⇒ #t
; Filtrar una concatenación.
(equal? (map (lambda (u) (concatenada (tomar-mientras (lambda (k) (< k 50)) u)
                                      (descartar-mientras (lambda (k) (< k 50)) u)))
             primeras)
        primeras) ; ⇒ #t
; Tomar y descartar rearman cada lista.
(equal? (map (lambda (u v)
               (map (lambda (y) (pertenece? y (filtrar even? u))) (concatenada u v)))
             primeras segundas)
        (map (lambda (u v)
               (map (lambda (y) (and (even? y) (pertenece? y u))) (concatenada u v)))
             primeras segundas)) ; ⇒ #t
; Estar en el filtro. Ninguna falla en 200 casos; lo demuestran las tablas.
