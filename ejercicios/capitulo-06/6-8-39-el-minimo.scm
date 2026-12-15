; fuentes: ML-4.56
; La especificación del mínimo de un conjunto no vacío s: es un elemento
; de s, y no hay otro menor. Demostrar, por inducción sobre s, que
; minimo-del-conjunto la cumple; y que la implementación de MacLennan, el
; primero del conjunto ordenado, da lo mismo.
;;; contexto
; pertenece?, de la sección 3.8; vacio?, alguno, sin-ese,
; minimo-del-conjunto, insertado-en-orden y en-orden-por-insercion, del
; ejercicio 3-8-22. Un conjunto es una lista sin repetidos.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) -> booleano
(define (vacio? s)
  (null? s))

; firma: (conjunto-no-vacio-de a) -> a
(define (alguno s)
  (car s))

; firma: (conjunto-no-vacio-de a) -> (conjunto-de a)
(define (sin-ese s)
  (cdr s))

; firma: (conjunto-no-vacio-de numero) -> numero
(define (minimo-del-conjunto s)
  (if (vacio? (sin-ese s))
      (alguno s)
      (min (alguno s) (minimo-del-conjunto (sin-ese s)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (conjunto-de numero) -> (lista-de numero)
(define (en-orden-por-insercion s)
  (if (vacio? s)
      '()
      (insertado-en-orden (alguno s) (en-orden-por-insercion (sin-ese s)))))

; Los testigos de las filas «escribir»: en el paso, s es (cons x r), con
; r no vacío.
(define x 1)
(define r '(7 2 9))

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
; A. minimo-del-conjunto cumple la especificación, por inducción sobre el
; conjunto no vacío s: (1) (pertenece? (minimo-del-conjunto s) s) es #t;
; (2) para todo y que pertenece a s, (<= (minimo-del-conjunto s) y) es #t.
; El caso base es un conjunto de un elemento, (list x). En el paso, s es
; (cons x r) con r no vacío, y la hipótesis inductiva es (1) y (2) para r.
; opciones: definición de pertenece?, definición de minimo-del-conjunto, definición de insertado-en-orden, definición de en-orden-por-insercion, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(minimo-del-conjunto (list x)) = x"                                       ; ⇒ definición de minimo-del-conjunto
; El caso base: (sin-ese s) es vacío, y el mínimo es el único elemento. Pertenece, y es menor o igual que sí mismo.
"(minimo-del-conjunto (cons x r)) = (min x (minimo-del-conjunto r))"       ; ⇒ definición de minimo-del-conjunto
; El paso: r no es vacío, y el mínimo compara x con el mínimo del resto.
"(minimo-del-conjunto (cons x r)) = (minimo-del-conjunto r)"               ; ⇒ no vale
; Se olvidó x: con los testigos, 1 y 2.
"Si x ≤ (minimo-del-conjunto r): (pertenece? (min x (minimo-del-conjunto r)) (cons x r)) = (pertenece? x (cons x r))" ; ⇒ aritmética
; min da el menor de los dos, que es x.
"(pertenece? x (cons x r)) = #t"                                           ; ⇒ definición de pertenece?
; x es el car.
"Si x > (minimo-del-conjunto r): (pertenece? (min x (minimo-del-conjunto r)) (cons x r)) = (pertenece? (minimo-del-conjunto r) (cons x r))" ; ⇒ aritmética
; Ahora min da el mínimo del resto.
"(pertenece? (minimo-del-conjunto r) (cons x r)) = #t"                     ; ⇒ hipótesis inductiva
; Por (1) para r, el mínimo de r pertenece a r, y entonces a (cons x r): pertenece? lo encuentra en el cdr.
"Si y pertenece a r: (<= (min x (minimo-del-conjunto r)) y) = #t"          ; ⇒ hipótesis inductiva
; Por (2) para r, el mínimo de r es menor o igual que y, y min no es mayor que el mínimo de r.
"(<= (min x (minimo-del-conjunto r)) x) = #t"                              ; ⇒ aritmética
; min no es mayor que x. Los elementos de (cons x r) son x y los de r: con las dos filas, (2) vale para (cons x r).
;;; clasificar
; B. La implementación de MacLennan: el primero del conjunto ordenado.
; Primero, sin inducción, un lema para toda lista l no vacía:
; (car (insertado-en-orden x l)) = (min x (car l)). Después, por inducción
; sobre el conjunto no vacío s,
; (car (en-orden-por-insercion s)) = (minimo-del-conjunto s), con la
; hipótesis (car (en-orden-por-insercion r)) = (minimo-del-conjunto r).
; opciones: definición de pertenece?, definición de minimo-del-conjunto, definición de insertado-en-orden, definición de en-orden-por-insercion, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"Si x ≤ (car l): (car (insertado-en-orden x l)) = x"                       ; ⇒ definición de insertado-en-orden
; La segunda cláusula pone x delante de l.
"Si x > (car l): (car (insertado-en-orden x l)) = x"                       ; ⇒ no vale
; La tercera cláusula deja (car l) adelante y lleva x más adentro: el primero es (car l).
"Si x > (car l): (car (insertado-en-orden x l)) = (car l)"                 ; ⇒ definición de insertado-en-orden
; En los dos casos, el primero es el menor de x y (car l): (min x (car l)).
"(car (en-orden-por-insercion (list x))) = x"                              ; ⇒ definición de en-orden-por-insercion
; El caso base: el resto ordenado es vacío, y la primera cláusula de insertado-en-orden da (list x). Es (minimo-del-conjunto (list x)).
"(car (en-orden-por-insercion (cons x r))) = (car (insertado-en-orden x (en-orden-por-insercion r)))" ; ⇒ definición de en-orden-por-insercion
; El paso: x se inserta en el resto ordenado.
"(car (insertado-en-orden x (en-orden-por-insercion r))) = (min x (car (en-orden-por-insercion r)))" ; ⇒ propiedad ya probada
; El lema, con l = (en-orden-por-insercion r), que no es vacía porque r no lo es: insertado-en-orden nunca da la vacía.
"(min x (car (en-orden-por-insercion r))) = (min x (minimo-del-conjunto r))" ; ⇒ hipótesis inductiva
; Adentro de min.
"(min x (minimo-del-conjunto r)) = (minimo-del-conjunto (cons x r))"       ; ⇒ definición de minimo-del-conjunto
; De derecha a izquierda, porque r no es vacío.
;;; escribir
; Con los testigos del contexto: x es 1 y r es (7 2 9).
; ? (minimo-del-conjunto (cons x r)), escrito con min y el mínimo de r.
(min x (minimo-del-conjunto r))
; El menor entre 1 y 2: 1. Sin x, el mínimo de r da 2.
; ? (car (insertado-en-orden x (en-orden-por-insercion r))), escrito con
;   min y el primero del resto ordenado.
(min x (car (en-orden-por-insercion r)))
; El resto ordenado es (2 7 9); x = 1 va adelante: 1. Sin min, el primero del resto da 2.
; ? El mínimo de (cons 5 r), escrito con min y el mínimo de r.
(min 5 (minimo-del-conjunto r))
; Ahora gana el mínimo del resto: 2. Una respuesta que da el elemento nuevo, 5, se equivoca.
;;; predecir
; La especificación y la implementación de MacLennan, en conjuntos no
; vacíos al azar (conjunto-de quita los repetidos).
(define (conjunto-de l)
  (if (null? l)
      '()
      (let ((resto (conjunto-de (cdr l))))
        (if (pertenece? (car l) resto)
            resto
            (cons (car l) resto)))))
(define conjuntos
  (map conjunto-de
       (map (lambda (l) (cons 50 l)) (listas-al-azar 200 391))))
(define (cumple? s)
  (let ((m (minimo-del-conjunto s)))
    (and (pertenece? m s)
         (equal? (map (lambda (y) (<= m y)) s) (map (lambda (y) #t) s))
         (= (car (en-orden-por-insercion s)) m))))
(equal? (map cumple? conjuntos) (map (lambda (s) #t) conjuntos))           ; ⇒ #t
; 200 conjuntos no vacíos (cada uno tiene al menos el 50). Las tablas lo demuestran para todos.
