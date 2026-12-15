; fuentes: ML-6.12, ML-6.13, ML-6.56
; Demostrar leyes de mapeo: con la lista vacía, con la concatenación y con
; la composición, (mapeo f (mapeo g l)) = (mapeo (componer f g) l). Y
; decir dónde está definido cada lado de otras identidades de mapeo.
;;; contexto
; mapeo, de la sección 5.1; largo, de la sección 3.1; concatenada, de la
; sección 3.3; componer, de la sección 5.5.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Dos funciones para los testigos.
; firma: numero -> numero
(define (doble n)
  (* 2 n))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; Los testigos de las filas «escribir»: en los pasos, la lista es (cons x r).
(define x 3)
(define r '(1 4))
(define s '(5 2))
(define t '(7))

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
; Mapear la vacía (ML-6.12): (null? (mapeo f l)) = (null? l). Sin
; inducción: un caso por cada forma de l. La otra ley de ML-6.12 sin
; concatenación, (largo (mapeo f l)) = (largo l), ya está demostrada en el
; texto de la sección.
; opciones: definición de mapeo, definición de concatenada, definición de componer, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(null? (mapeo f '())) = (null? '())"                                       ; ⇒ definición de mapeo
; La primera rama del if: mapear la vacía da la vacía.
"(null? (mapeo f (cons x r))) = (null? (cons (f x) (mapeo f r)))"           ; ⇒ definición de mapeo
; La segunda rama del if.
"(null? (cons (f x) (mapeo f r))) = #f"                                     ; ⇒ definición de null?
; Un par no es la lista vacía.
"(null? (mapeo f (cons x r))) = (null? (mapeo f r))"                        ; ⇒ no vale
; Con r = '(), el lado izquierdo es #f y el derecho #t: mapeo no saca elementos.
"#f = (null? (cons x r))"                                                   ; ⇒ definición de null?
; De derecha a izquierda: los dos lados son #f.
;;; clasificar
; Mapear una concatenación (ML-6.12):
;   (mapeo f (concatenada s t)) = (concatenada (mapeo f s) (mapeo f t)).
; Por inducción sobre s, la lista que recorre concatenada. En el paso, s
; es (cons x r), con la hipótesis para r.
; opciones: definición de mapeo, definición de concatenada, definición de componer, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(mapeo f (concatenada '() t)) = (mapeo f t)"                               ; ⇒ definición de concatenada
; La primera rama del if de concatenada.
"(mapeo f t) = (concatenada '() (mapeo f t))"                               ; ⇒ definición de concatenada
; La primera rama, de derecha a izquierda.
"(concatenada '() (mapeo f t)) = (concatenada (mapeo f '()) (mapeo f t))"   ; ⇒ definición de mapeo
; La primera rama del if de mapeo, de derecha a izquierda.
"(mapeo f (concatenada (cons x r) t)) = (mapeo f (cons x (concatenada r t)))" ; ⇒ definición de concatenada
; La segunda rama: el primero de (cons x r) queda adelante.
"(mapeo f (cons x (concatenada r t))) = (cons (f x) (mapeo f (concatenada r t)))" ; ⇒ definición de mapeo
; La segunda rama del if de mapeo.
"(cons (f x) (mapeo f (concatenada r t))) = (cons (f x) (concatenada (mapeo f r) t))" ; ⇒ no vale
; Los elementos de t también pasan por f. Con f = doble, x = 3, r = (1 4) y t = (7), el lado izquierdo termina en 14 y el derecho en 7.
"(cons (f x) (mapeo f (concatenada r t))) = (cons (f x) (concatenada (mapeo f r) (mapeo f t)))" ; ⇒ hipótesis inductiva
; Mapear la concatenación del resto.
"(cons (f x) (concatenada (mapeo f r) (mapeo f t))) = (concatenada (cons (f x) (mapeo f r)) (mapeo f t))" ; ⇒ definición de concatenada
; La segunda rama de concatenada, de derecha a izquierda.
"(concatenada (cons (f x) (mapeo f r)) (mapeo f t)) = (concatenada (mapeo f (cons x r)) (mapeo f t))" ; ⇒ definición de mapeo
; La segunda rama de mapeo, de derecha a izquierda.
;;; clasificar
; Mapear dos veces (ML-6.56): para todas las funciones f y g que terminan
; con los elementos, y toda lista l,
;   (mapeo f (mapeo g l)) = (mapeo (componer f g) l).
; Por inducción sobre l. En el paso, l es (cons x r).
; opciones: definición de mapeo, definición de concatenada, definición de componer, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(mapeo f (mapeo g '())) = (mapeo f '())"                                   ; ⇒ definición de mapeo
; La primera rama del if, adentro.
"(mapeo f '()) = (mapeo (componer f g) '())"                                ; ⇒ definición de mapeo
; Las dos son '().
"(mapeo f (mapeo g (cons x r))) = (mapeo f (cons (g x) (mapeo g r)))"       ; ⇒ definición de mapeo
; La segunda rama, adentro.
"(mapeo f (cons (g x) (mapeo g r))) = (cons (f (g x)) (mapeo f (mapeo g r)))" ; ⇒ definición de mapeo
; La segunda rama, afuera: f se aplica al primero, que es (g x).
"(cons (f (g x)) (mapeo f (mapeo g r))) = (cons (f (g x)) (mapeo (componer f g) r))" ; ⇒ hipótesis inductiva
; Mapear dos veces el resto.
"(cons (f (g x)) (mapeo (componer f g) r)) = (cons ((componer f g) x) (mapeo (componer f g) r))" ; ⇒ definición de componer
; De derecha a izquierda: ((componer f g) x) es (f (g x)).
"(cons ((componer f g) x) (mapeo (componer f g) r)) = (mapeo (componer f g) (cons x r))" ; ⇒ definición de mapeo
; La segunda rama, de derecha a izquierda.
"(mapeo f (mapeo g l)) = (mapeo (componer g f) l)"                          ; ⇒ no vale
; El orden importa: primero se aplica g. Con doble y sucesor, 2(n + 1) no es 2n + 1.
;;; clasificar
; Dónde está definido cada lado (ML-6.13). En Scheme, los argumentos se
; evalúan antes de la llamada (sección 6.1): (mapeo f l) aplica f a todos
; los elementos antes de que car o list-ref elijan uno. Para cada
; expresión, elegir cuándo termina sin error.
; opciones: l no vacía y f termina en todos, l no vacía y f termina en el primero, l no vacía y f termina en todos menos el primero, k menor que el largo y f termina en todos, k menor que el largo y f termina en el de la posición k
(car (mapeo f l))                                                           ; ⇒ l no vacía y f termina en todos
; mapeo arma la lista entera antes de que car tome el primero.
(f (car l))                                                                 ; ⇒ l no vacía y f termina en el primero
; Solo se aplica f al primero: por eso este lado está definido en más casos.
(cdr (mapeo f l))                                                           ; ⇒ l no vacía y f termina en todos
; También el primero, aunque cdr lo descarte.
(mapeo f (cdr l))                                                           ; ⇒ l no vacía y f termina en todos menos el primero
; El primero no pasa por f.
(list-ref (mapeo f l) k)                                                    ; ⇒ k menor que el largo y f termina en todos
; Otra vez la lista entera.
(f (list-ref l k))                                                          ; ⇒ k menor que el largo y f termina en el de la posición k
; Un solo elemento.
;;; predecir
; Las identidades de ML-6.13, cuando un lado está definido y el otro no:
; doce dividido cada elemento, en una lista con un 0 al final.
(define (doce-sobre n) (/ 12 n))
(define con-cero '(4 3 0))
(doce-sobre (car con-cero))            ; ⇒ 3
; Solo se divide 12 por 4.
(car (mapeo doce-sobre con-cero))      ; ⇒ error
; mapeo divide también por 0 antes de que car elija el primero: este lado no está definido.
(mapeo doce-sobre (cdr con-cero))      ; ⇒ error
; El 0 está en el resto.
(doce-sobre (list-ref con-cero 1))     ; ⇒ 4
; Solo el de la posición 1.
;;; escribir
; Con los testigos del contexto: x es 3, r es (1 4), s es (5 2) y t es (7);
; doble y sucesor son las del contexto.
; ? Lo que queda de (mapeo doble (concatenada (cons x r) t)) después de
;   aplicar las definiciones de concatenada y de mapeo, con la llamada sobre
;   el resto sin evaluar.
(cons (doble x) (mapeo doble (concatenada r t)))
; (6 2 8 14). Una respuesta que no mapea t, (cons (doble x) (concatenada (mapeo doble r) t)), da (6 2 8 7).
; ? (mapeo doble (mapeo sucesor s)), con un solo mapeo y componer.
(mapeo (componer doble sucesor) s)
; (12 6): primero sucesor y después doble. Con (componer sucesor doble) da (11 5).
; ? (car (mapeo doble s)), sin mapeo.
(doble (car s))
; 10: el primero de los dobles es el doble del primero.
;;; predecir
; Las leyes de la concatenación y de la composición, en 200 pares de
; listas al azar.
(define primeras (listas-al-azar 200 29))
(define segundas (listas-al-azar 200 92))
(equal? (map (lambda (u v) (mapeo doble (concatenada u v))) primeras segundas)
        (map (lambda (u v) (concatenada (mapeo doble u) (mapeo doble v))) primeras segundas)) ; ⇒ #t
; La concatenación, en 200 pares.
(equal? (map (lambda (u) (mapeo doble (mapeo sucesor u))) primeras)
        (map (lambda (u) (mapeo (componer doble sucesor) u)) primeras)) ; ⇒ #t
; La composición, en 200 listas. Ninguna falla, pero 200 no son todas: lo demuestran las tablas.
