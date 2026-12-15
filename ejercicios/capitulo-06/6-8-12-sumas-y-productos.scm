; fuentes: ML-3.35
; Con suma y producto de la sección 3.4, demostrar, para todas las listas
; de números l, s y t y todo número x:
; A. (suma (cons x s)) = (+ x (suma s)) y, si l no es vacía,
;    (suma (cdr l)) = (- (suma l) (car l));
; B. (suma (concatenada s t)) = (+ (suma s) (suma t)) y
;    (producto (concatenada s t)) = (* (producto s) (producto t)), por
;    inducción sobre s;
; C. (suma (reemplazado-en l n x)) = (+ (- (suma l) (list-ref l n)) x),
;    para toda posición n de l, por inducción sobre n;
; D. y decir cuáles de las análogas para producto tienen excepciones.
;;; contexto
; suma, largo y producto, del ejemplo 3-4-producto; concatenada, de la
; sección 3.3; reemplazado-en, del ejercicio 3-2-12.
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de numero) -> numero
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))

; posiciones, del ejercicio 6-8-11, para la última tabla.
; firma: (lista-de a) -> (lista-de natural)
(define (posiciones l)
  (let desde ((i 0))
    (if (= i (largo l))
        '()
        (cons i (desde (+ i 1))))))

; Los testigos de las filas «escribir»: en B, s es (cons x r).
(define x 4)
(define r '(3 5))
(define s (cons x r))
(define t '(2 6))
(define l '(7 2 9))
(define n 1)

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
; A. Sin inducción: la suma con un cons y la suma del resto.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma, definición de producto, definición de concatenada, definición de reemplazado-en, definición de list-ref, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma (cons x s)) = (+ x (suma s))"                      ; ⇒ definición de suma
; La segunda rama del if, con car x y cdr s.
"(producto (cons x s)) = (* x (producto s))"              ; ⇒ definición de producto
; La análoga, con * en lugar de +.
"(producto (cons x s)) = (+ x (producto s))"              ; ⇒ no vale
; Mezcla las dos: con los testigos, 4 · 60 = 240 de un lado, y 4 + 60 = 64 del otro.
"Si l no es vacía: (suma l) = (+ (car l) (suma (cdr l)))" ; ⇒ definición de suma
; La segunda rama.
"Si l no es vacía: (suma (cdr l)) = (- (suma l) (car l))" ; ⇒ aritmética
; Restar (car l) de los dos lados de la fila anterior.
;;; clasificar
; B. La suma y el producto de una concatenación, por inducción sobre s:
; el caso base, s = '(), y el paso, s = (cons x r), con las hipótesis
; inductivas (suma (concatenada r t)) = (+ (suma r) (suma t)) y
; (producto (concatenada r t)) = (* (producto r) (producto t)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma, definición de producto, definición de concatenada, definición de reemplazado-en, definición de list-ref, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma (concatenada '() t)) = (suma t)"                   ; ⇒ definición de concatenada
; La primera rama de concatenada.
"(suma t) = (+ 0 (suma t))"                               ; ⇒ aritmética
; Sumar 0 no cambia un número.
"(+ 0 (suma t)) = (+ (suma '()) (suma t))"                ; ⇒ definición de suma
; La suma de la vacía es 0. Con esto termina el caso base de la suma.
"(producto (concatenada '() t)) = (* 0 (producto t))"     ; ⇒ no vale
; El producto de la vacía es 1, no 0: si fuera 0, todo producto daría 0. El caso base es (* 1 (producto t)).
"(suma (concatenada (cons x r) t)) = (suma (cons x (concatenada r t)))" ; ⇒ definición de concatenada
; El paso: la segunda rama de concatenada.
"(suma (cons x (concatenada r t))) = (+ x (suma (concatenada r t)))" ; ⇒ definición de suma
; La segunda rama de suma.
"(+ x (suma (concatenada r t))) = (+ x (+ (suma r) (suma t)))" ; ⇒ hipótesis inductiva
; La suma de (concatenada r t), reemplazada por lo que la hipótesis dice que vale.
"(+ x (+ (suma r) (suma t))) = (+ (+ x (suma r)) (suma t))" ; ⇒ aritmética
; La suma es asociativa.
"(+ (+ x (suma r)) (suma t)) = (+ (suma (cons x r)) (suma t))" ; ⇒ definición de suma
; La segunda rama, de derecha a izquierda.
"(* x (* (producto r) (producto t))) = (* (* x (producto r)) (producto t))" ; ⇒ aritmética
; El mismo paso para el producto: la multiplicación también es asociativa.
"(suma (concatenada s t)) = (* (suma s) (suma t))"        ; ⇒ no vale
; Concatenar junta los sumandos, no multiplica las sumas: con los testigos, 20 y no 96.
;;; clasificar
; C. La suma después de un reemplazo, por inducción sobre n, para toda
; lista l de más de n elementos. La hipótesis inductiva vale para toda
; lista m de más de n − 1 elementos:
;   (suma (reemplazado-en m (- n 1) x)) = (+ (- (suma m) (list-ref m (- n 1))) x).
; La propiedad ya probada es la de A: (suma (cdr l)) = (- (suma l) (car l)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma, definición de producto, definición de concatenada, definición de reemplazado-en, definición de list-ref, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma (reemplazado-en l 0 x)) = (suma (cons x (cdr l)))" ; ⇒ definición de reemplazado-en
; La primera rama del if.
"(suma (cons x (cdr l))) = (+ x (suma (cdr l)))"          ; ⇒ definición de suma
; La segunda rama de suma.
"(+ x (suma (cdr l))) = (+ x (- (suma l) (car l)))"       ; ⇒ propiedad ya probada
; La suma del resto, de A.
"(+ x (- (suma l) (car l))) = (+ (- (suma l) (car l)) x)" ; ⇒ aritmética
; La suma es conmutativa.
"(car l) = (list-ref l 0)"                                ; ⇒ definición de list-ref
; La posición 0 es el car. Con esto termina el caso base.
"(suma (reemplazado-en l n x)) = (suma (cons (car l) (reemplazado-en (cdr l) (- n 1) x)))" ; ⇒ definición de reemplazado-en
; El paso: la segunda rama deja (car l) adelante.
"(suma (cons (car l) (reemplazado-en (cdr l) (- n 1) x))) = (+ (car l) (suma (reemplazado-en (cdr l) (- n 1) x)))" ; ⇒ definición de suma
; La segunda rama de suma.
"(+ (car l) (suma (reemplazado-en (cdr l) (- n 1) x))) = (+ (car l) (+ (- (suma (cdr l)) (list-ref (cdr l) (- n 1))) x))" ; ⇒ hipótesis inductiva
; Con m = (cdr l).
"(+ (car l) (+ (- (suma (cdr l)) (list-ref (cdr l) (- n 1))) x)) = (+ (- (+ (car l) (suma (cdr l))) (list-ref (cdr l) (- n 1))) x)" ; ⇒ aritmética
; Reagrupar la suma: (car l) se junta con (suma (cdr l)).
"(+ (car l) (suma (cdr l))) = (suma l)"                   ; ⇒ definición de suma
; La segunda rama, de derecha a izquierda.
"(list-ref (cdr l) (- n 1)) = (list-ref l n)"             ; ⇒ definición de list-ref
; La posición n de l es la n − 1 de su cdr.
"(suma (reemplazado-en l n x)) = (+ (suma l) x)"          ; ⇒ no vale
; Olvida restar el elemento que sale: con los testigos y x = 4, 18 + 4 = 22 de un lado y 20 del otro.
;;; clasificar
; D. ¿Para qué listas vale cada igualdad? n es siempre una posición de l.
; opciones: sin condición, si la lista no es vacía, si el elemento que sale no es 0
"(suma (cons x s)) = (+ x (suma s))"                      ; ⇒ sin condición
; Es la definición.
"(suma (cdr l)) = (- (suma l) (car l))"                   ; ⇒ si la lista no es vacía
; (cdr '()) y (car '()) son errores.
"(producto (cdr l)) = (/ (producto l) (car l))"           ; ⇒ si el elemento que sale no es 0
; Con (car l) = 0, el producto de l es 0, y dividir por 0 es un error: el producto del resto no se puede recuperar. La lista tampoco puede ser vacía.
"(producto (concatenada s t)) = (* (producto s) (producto t))" ; ⇒ sin condición
; También con listas vacías: el producto de la vacía es 1.
"(producto (reemplazado-en l n x)) = (* (/ (producto l) (list-ref l n)) x)" ; ⇒ si el elemento que sale no es 0
; Como en la tercera fila: un 0 en la posición n borra la información de los demás.
"(suma (reemplazado-en l n x)) = (+ (- (suma l) (list-ref l n)) x)" ; ⇒ sin condición
; La resta siempre se puede hacer.
;;; escribir
; Con los testigos del contexto: x es 4, r es (3 5), s es (4 3 5), t es
; (2 6), l es (7 2 9) y n es 1.
; ? Lo que queda de (suma (concatenada (cons x r) t)) después de aplicar
;   las definiciones y la hipótesis inductiva.
(+ x (+ (suma r) (suma t)))
; 4 + 8 + 8 = 20. Una respuesta que olvida x da 16.
; ? (producto (concatenada s t)), escrito con dos producto.
(* (producto s) (producto t))
; 60 · 12 = 720. Con + daría 72.
; ? (suma (reemplazado-en l n 10)), escrito con (suma l), list-ref y 10.
(+ (- (suma l) (list-ref l n)) 10)
; 18 − 2 + 10 = 26. La respuesta (+ (suma l) 10) da 28: cuenta el 2 que salió.
;;; predecir
; Las propiedades en 200 pares de listas al azar; para C, en cada
; posición de cada lista.
(define ss (listas-al-azar 200 81))
(define ts (listas-al-azar 200 82))
(equal? (map (lambda (s t) (suma (concatenada s t))) ss ts)
        (map (lambda (s t) (+ (suma s) (suma t))) ss ts)) ; ⇒ #t
; B, la suma.
(equal? (map (lambda (s t) (producto (concatenada s t))) ss ts)
        (map (lambda (s t) (* (producto s) (producto t))) ss ts)) ; ⇒ #t
; B, el producto: números exactos, aunque tengan muchas cifras.
(equal? (map (lambda (m) (map (lambda (k) (suma (reemplazado-en m k 10))) (posiciones m))) ss)
        (map (lambda (m) (map (lambda (k) (+ (- (suma m) (list-ref m k)) 10)) (posiciones m))) ss)) ; ⇒ #t
; C, en cada posición. Casos, no una demostración: las tablas valen para toda lista.
