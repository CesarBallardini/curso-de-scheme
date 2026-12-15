; fuentes: ML-3.104, ML-3.87
; invertida, con acumulador (sección 3.7), y reversa, la ingenua de la
; sección 3.3, dan lo mismo en toda lista. La demostración directa se
; traba; se generaliza primero el enunciado con el acumulador:
;   (invertida-sobre l a) = (concatenada (reversa l) a).
; Después, una propiedad de 6-8-22 demostrada directamente para la
; versión con acumulador.
;;; contexto
; largo, de la sección 3.1; concatenada, con-ultimo y reversa, de la
; sección 3.3; invertida-sobre e invertida, del ejercicio 3-7-01.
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

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; Los testigos de las filas «escribir»: en el paso, l es (cons x r), y a
; es el acumulador.
(define x 'sol)
(define r '(luna mar))
(define a '(rio cielo))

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
; A. El intento directo: (invertida l) = (reversa l), por inducción sobre
; l, con la hipótesis (invertida r) = (reversa r). Elegir lo que justifica
; cada igualdad, o «no vale».
; opciones: definición de largo, definición de concatenada, definición de con-ultimo, definición de reversa, definición de invertida-sobre, definición de invertida, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(invertida (cons x r)) = (invertida-sobre (cons x r) '())"                ; ⇒ definición de invertida
; invertida empieza con el acumulador vacío.
"(invertida-sobre (cons x r) '()) = (invertida-sobre r (list x))"          ; ⇒ definición de invertida-sobre
; x pasa al acumulador.
"(invertida-sobre r (list x)) = (invertida r)"                             ; ⇒ no vale
; Aquí se traba: la hipótesis habla de (invertida-sobre r '()), con el acumulador vacío, y la llamada tiene (list x). Con los testigos, (mar luna sol) y (mar luna).
;;; clasificar
; B. Un lema: agregar al final es concatenar una lista de un elemento,
; (con-ultimo m x) = (concatenada m (list x)), por inducción sobre m. En el
; paso, m es (cons y q), con la hipótesis
; (con-ultimo q x) = (concatenada q (list x)).
; opciones: definición de largo, definición de concatenada, definición de con-ultimo, definición de reversa, definición de invertida-sobre, definición de invertida, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(con-ultimo '() x) = (list x)"                                            ; ⇒ definición de con-ultimo
; El caso base.
"(list x) = (concatenada '() (list x))"                                    ; ⇒ definición de concatenada
; De derecha a izquierda: concatenar la vacía con una lista da la lista.
"(con-ultimo (cons y q) x) = (cons y (con-ultimo q x))"                    ; ⇒ definición de con-ultimo
; El paso: y queda adelante.
"(cons y (con-ultimo q x)) = (cons y (concatenada q (list x)))"            ; ⇒ hipótesis inductiva
; Adentro del cons.
"(cons y (concatenada q (list x))) = (concatenada (cons y q) (list x))"    ; ⇒ definición de concatenada
; De derecha a izquierda.
;;; clasificar
; C. La generalización: para toda lista l y todo acumulador a,
; (invertida-sobre l a) = (concatenada (reversa l) a), por inducción sobre
; l, para todo a. En el paso, l es (cons x r), y la hipótesis inductiva
; vale para todo acumulador: para todo b,
; (invertida-sobre r b) = (concatenada (reversa r) b).
; Propiedades ya probadas: el lema B y, del ejercicio 6-8-09,
; (concatenada (concatenada s t) u) = (concatenada s (concatenada t u)) y
; (concatenada s '()) = s.
; opciones: definición de largo, definición de concatenada, definición de con-ultimo, definición de reversa, definición de invertida-sobre, definición de invertida, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(invertida-sobre '() a) = a"                                              ; ⇒ definición de invertida-sobre
; El caso base: no queda nada que dar vuelta.
"a = (concatenada (reversa '()) a)"                                        ; ⇒ definición de reversa
; La reversa de la vacía es la vacía, y concatenar la vacía da a (las dos definiciones en el mismo renglón).
"(invertida-sobre (cons x r) a) = (invertida-sobre r (cons x a))"          ; ⇒ definición de invertida-sobre
; El paso: x pasa al acumulador.
"(invertida-sobre r (cons x a)) = (concatenada (reversa r) a)"             ; ⇒ no vale
; La hipótesis se usa con el acumulador (cons x a), no con a: se perdió x. Con los testigos, (mar luna sol rio cielo) y (mar luna rio cielo).
"(invertida-sobre r (cons x a)) = (concatenada (reversa r) (cons x a))"    ; ⇒ hipótesis inductiva
; Con b = (cons x a): por eso la hipótesis tiene que valer para todo acumulador.
"(concatenada (reversa r) (cons x a)) = (concatenada (reversa r) (concatenada (list x) a))" ; ⇒ definición de concatenada
; De derecha a izquierda: concatenar (list x) con a es poner x delante de a.
"(concatenada (reversa r) (concatenada (list x) a)) = (concatenada (concatenada (reversa r) (list x)) a)" ; ⇒ propiedad ya probada
; La asociatividad de concatenada, del ejercicio 6-8-09, de derecha a izquierda.
"(concatenada (reversa r) (cons x a)) = (cons x (concatenada (reversa r) a))" ; ⇒ no vale
; Concatenar no conmuta: x va después de los elementos de r, no antes. Con los testigos, (mar luna sol rio cielo) y (sol mar luna rio cielo).
"(concatenada (concatenada (reversa r) (list x)) a) = (concatenada (con-ultimo (reversa r) x) a)" ; ⇒ propiedad ya probada
; El lema B, de derecha a izquierda.
"(concatenada (con-ultimo (reversa r) x) a) = (concatenada (reversa (cons x r)) a)" ; ⇒ definición de reversa
; De derecha a izquierda: la reversa de (cons x r) es la del resto con x al final.
"(invertida l) = (concatenada (reversa l) '())"                            ; ⇒ propiedad ya probada
; La conclusión: invertida es invertida-sobre con a = '(), y la generalización vale para ese acumulador.
"(concatenada (reversa l) '()) = (reversa l)"                              ; ⇒ propiedad ya probada
; La vacía es neutra por la derecha (ejercicio 6-8-09). Con eso, (invertida l) = (reversa l) para toda lista.
;;; clasificar
; D. Una propiedad de reversa del ejercicio 6-8-22, el largo, demostrada
; directamente para la versión con acumulador, como pide MacLennan. Se
; generaliza igual: (largo (invertida-sobre l a)) = (+ (largo l) (largo a)),
; por inducción sobre l, para todo a.
; opciones: definición de largo, definición de concatenada, definición de con-ultimo, definición de reversa, definición de invertida-sobre, definición de invertida, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (invertida-sobre '() a)) = (+ (largo '()) (largo a))"              ; ⇒ definición de invertida-sobre
; El caso base: el lado izquierdo es (largo a), y (largo '()) es 0 (con la definición de largo).
"(largo (invertida-sobre (cons x r) a)) = (largo (invertida-sobre r (cons x a)))" ; ⇒ definición de invertida-sobre
; El paso.
"(largo (invertida-sobre r (cons x a))) = (+ (largo r) (largo (cons x a)))" ; ⇒ hipótesis inductiva
; Con el acumulador (cons x a).
"(+ (largo r) (largo (cons x a))) = (+ (largo r) (+ 1 (largo a)))"         ; ⇒ definición de largo
; El acumulador ganó un elemento.
"(+ (largo r) (+ 1 (largo a))) = (+ (largo r) (largo a))"                  ; ⇒ no vale
; Se perdió el 1 de x: con los testigos, 5 y 4.
"(+ (largo r) (+ 1 (largo a))) = (+ (largo (cons x r)) (largo a))"         ; ⇒ aritmética
; El 1 pasa de un sumando al otro, y (+ 1 (largo r)) es (largo (cons x r)) por la definición de largo.
;;; escribir
; Con los testigos del contexto: x es sol, r es (luna mar) y a es
; (rio cielo).
; ? Lo que queda de (invertida-sobre (cons x r) a) después de aplicar la
;   definición una vez.
(invertida-sobre r (cons x a))
; x pasa al acumulador: el resultado final es (mar luna sol rio cielo). Con a en lugar de (cons x a) da (mar luna rio cielo).
; ? Lo que la hipótesis inductiva da para (invertida-sobre r (cons x a)),
;   escrito con concatenada y reversa.
(concatenada (reversa r) (cons x a))
; La reversa de r delante del acumulador entero: (mar luna sol rio cielo).
; ? El enunciado generalizado con los testigos: (invertida-sobre (cons x r) a),
;   escrito con concatenada y reversa, sin invertida-sobre.
(concatenada (reversa (cons x r)) a)
; La reversa de (sol luna mar) delante de a: (mar luna sol rio cielo). (reversa (concatenada (cons x r) a)) da vuelta también al acumulador: (cielo rio mar luna sol).
;;; predecir
; La generalización y su consecuencia, en 200 pares de listas al azar.
(define ls (listas-al-azar 200 411))
(define as (listas-al-azar 200 412))
(equal? (map invertida-sobre ls as)
        (map (lambda (l b) (concatenada (reversa l) b)) ls as))           ; ⇒ #t
; La tabla C en 200 pares.
(equal? (map invertida ls) (map reversa ls))                               ; ⇒ #t
; Las dos dan lo mismo en 200 listas; la demostración, en todas.
