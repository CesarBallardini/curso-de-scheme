; fuentes: ML-3.18, ML-3.19, TFP-ej-induccion-estructural
; Demostrar, por inducción sobre la lista, que para todo dato y y todas
; las listas l, s y t:
; A. (pertenece? y l) es #t si y solo si hay una posición i, de 0 a
;    (largo l) menos 1, con (list-ref l i) igual a y;
; B. (pertenece? y (concatenada s t)) = (or (pertenece? y s) (pertenece? y t)).
; C. Decir cuántas hipótesis inductivas tiene cada caso de otras
;    inducciones estructurales.
;;; contexto
; largo, de la sección 3.1; pertenece?, del ejemplo 3-2-pertenece;
; concatenada, de la sección 3.3.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; en-alguna-posicion?: la especificación de A, para la última tabla: si
; y está en la posición i de l o en alguna posterior, mirando con list-ref.
; firma: a (lista-de a) natural -> booleano
(define (en-alguna-posicion? y l i)
  (and (< i (largo l))
       (or (equal? (list-ref l i) y)
           (en-alguna-posicion? y l (+ i 1)))))

; Los testigos de las filas «escribir»: en el paso, la lista es (cons x r).
(define y 'cafe)
(define x 'te)
(define r '(mate cafe))
(define s (cons x r))
(define t '(cacao))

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
; A. Pertenecer es estar en alguna posición, por inducción sobre la lista.
; El caso base, la lista '(), y el paso, la lista (cons x r), con la
; hipótesis inductiva: (pertenece? y r) es #t si y solo si y está en
; alguna posición de r.
; Elegir lo que justifica cada afirmación, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de pertenece?, definición de list-ref, definición de largo, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y '()) = #f"                                 ; ⇒ definición de pertenece?
; La primera cláusula del cond.
"(largo '()) = 0, y no hay ninguna posición i con 0 ≤ i < 0" ; ⇒ definición de largo
; La lista vacía no tiene posiciones: los dos lados del «si y solo si» son falsos, y el caso base termina.
"(pertenece? y (cons x r)) = (or (equal? x y) (pertenece? y r))" ; ⇒ definición de pertenece?
; El paso: las dos últimas cláusulas, con car x y cdr r.
"(list-ref (cons x r) 0) = x"                             ; ⇒ definición de list-ref
; La posición 0 es el car.
"(list-ref (cons x r) (+ i 1)) = (list-ref r i)"          ; ⇒ definición de list-ref
; Cada posición i + 1 de (cons x r) es la posición i de r: las posiciones de r corridas en uno.
"(list-ref (cons x r) i) = (list-ref r i)"                ; ⇒ no vale
; Le falta correr la posición: con los testigos, la posición 1 de s es mate, y la 1 de r es cafe.
"(pertenece? y r) es #t si y solo si y está en una posición i de r, con i < (largo r)" ; ⇒ hipótesis inductiva
; La pregunta sobre el resto. Entonces y está en (cons x r) si es x, la posición 0, o si está en una posición i de r, que es la i + 1 de (cons x r).
"(largo (cons x r)) = (+ 1 (largo r))"                    ; ⇒ definición de largo
; Las posiciones de (cons x r) son la 0 y las i + 1, con i < (largo r): ni una más ni una menos.
;;; clasificar
; B. Pertenecer a una concatenación, por inducción sobre s, con la
; hipótesis inductiva
;   (pertenece? y (concatenada r t)) = (or (pertenece? y r) (pertenece? y t)).
; «aritmética» incluye las cuentas con booleanos.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de pertenece?, definición de list-ref, definición de largo, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (concatenada '() t)) = (pertenece? y t)"   ; ⇒ definición de concatenada
; La primera rama de concatenada.
"(pertenece? y t) = (or #f (pertenece? y t))"             ; ⇒ aritmética
; (or #f p) es p.
"(or #f (pertenece? y t)) = (or (pertenece? y '()) (pertenece? y t))" ; ⇒ definición de pertenece?
; La primera cláusula, de derecha a izquierda. Con esto termina el caso base.
"(pertenece? y (concatenada (cons x r) t)) = (pertenece? y (cons x (concatenada r t)))" ; ⇒ definición de concatenada
; El paso: la segunda rama de concatenada.
"(pertenece? y (cons x (concatenada r t))) = (or (equal? x y) (pertenece? y (concatenada r t)))" ; ⇒ definición de pertenece?
; Las dos últimas cláusulas.
"(or (equal? x y) (pertenece? y (concatenada r t))) = (or (equal? x y) (or (pertenece? y r) (pertenece? y t)))" ; ⇒ hipótesis inductiva
; La pregunta sobre (concatenada r t), reemplazada por lo que la hipótesis dice que vale.
"(or (equal? x y) (or (pertenece? y r) (pertenece? y t))) = (or (or (equal? x y) (pertenece? y r)) (pertenece? y t))" ; ⇒ aritmética
; El or es asociativo.
"(or (or (equal? x y) (pertenece? y r)) (pertenece? y t)) = (or (pertenece? y (cons x r)) (pertenece? y t))" ; ⇒ definición de pertenece?
; Las dos últimas cláusulas, de derecha a izquierda.
"(pertenece? y (concatenada s t)) = (and (pertenece? y s) (pertenece? y t))" ; ⇒ no vale
; Basta estar en una de las dos: cafe está en s y no en t, y está en la concatenación.
;;; clasificar
; C. El principio de inducción se lee en la definición del dato: un caso
; por cada forma, y una hipótesis por cada parte que es del mismo tipo.
; ¿Cuántas hipótesis inductivas tiene cada caso?
; opciones: ninguna, una, dos
"Naturales: el caso 0."                                   ; ⇒ ninguna
; El caso base no tiene partes del mismo tipo.
"Naturales: el caso n, sucesor de n − 1."                 ; ⇒ una
; Una, para n − 1.
"Listas: el caso (cons x r)."                             ; ⇒ una
; Una, para r; x no es una lista.
"Árboles binarios de la sección 4.2: un nodo con su raíz y sus dos hijos." ; ⇒ dos
; Una por cada hijo, como las dos llamadas recursivas de la plantilla.
"Términos de la sección 6.4: una variable." ; ⇒ ninguna
; Una variable no tiene subtérminos.
"Términos de la sección 6.4: una abstracción, con su parámetro y su cuerpo." ; ⇒ una
; Una, para el cuerpo; el parámetro es un símbolo, no un término.
"Términos de la sección 6.4: una aplicación, con su operador y su operando." ; ⇒ dos
; Una para el operador y otra para el operando.
;;; escribir
; Con los testigos del contexto: y es cafe, x es te, r es (mate cafe), s
; es (te mate cafe) y t es (cacao).
; ? Una posición i de s, contando desde 0, con (list-ref s i) igual a y.
2
; cafe está en la posición 2. La respuesta 3 cuenta desde 1.
; ? (list-ref (cons x r) 2), escrito con list-ref sobre r.
(list-ref r 1)
; La posición 2 de (cons x r) es la 1 de r: cafe. La respuesta (list-ref r 2) es un error: r tiene dos elementos.
; ? (pertenece? y (concatenada s t)), escrito con or y dos pertenece?.
(or (pertenece? y s) (pertenece? y t))
; #t, porque cafe está en s. Con and daría #f.
;;; predecir
; Las propiedades en 200 listas al azar, con números de 0 a 9 para que se
; repitan, y cada y de 0 a 9.
(define listas (map (lambda (l) (map (lambda (k) (remainder k 10)) l)) (listas-al-azar 200 51)))
(define otras (map (lambda (l) (map (lambda (k) (remainder k 10)) l)) (listas-al-azar 200 52)))
(define datos '(0 1 2 3 4 5 6 7 8 9))
(equal? (map (lambda (l) (map (lambda (y) (pertenece? y l)) datos)) listas)
        (map (lambda (l) (map (lambda (y) (en-alguna-posicion? y l 0)) datos)) listas)) ; ⇒ #t
; A: pertenece? coincide con buscar en cada posición con list-ref.
(equal? (map (lambda (s t) (map (lambda (y) (pertenece? y (concatenada s t))) datos)) listas otras)
        (map (lambda (s t) (map (lambda (y) (or (pertenece? y s) (pertenece? y t))) datos)) listas otras)) ; ⇒ #t
; B, en 200 pares y diez datos. Un #t sobre casos; las tablas valen para todos.
