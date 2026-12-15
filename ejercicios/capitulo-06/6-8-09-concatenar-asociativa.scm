; fuentes: ML-3.15, ML-3.14
; Demostrar, por inducción sobre la lista s, que para todas las listas s,
; t y u:
; A. (concatenada '() s) = s y (concatenada s '()) = s;
; B. (concatenada (concatenada s t) u) = (concatenada s (concatenada t u));
; C. (concatenada-con-otro-resto s t) = (concatenada s t), con la versión
;    del ejercicio 4-1-43;
; D. (cons-de-concatenada s t) = (largo s): concatenar hace tantos cons
;    como elementos tiene la primera lista (ejercicio 3-10-29).
;;; contexto
; largo, de la sección 3.1, y concatenada, de la sección 3.3.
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

; con-otro-resto y la concatenación del ejercicio 4-1-43, que allí se
; llama concatenada; aquí, concatenada-con-otro-resto, para no confundirla
; con la de la sección 3.3.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (con-otro-resto l r)
  (cons (car l) r))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada-con-otro-resto s t)
  (if (null? s)
      t
      (con-otro-resto s (concatenada-con-otro-resto (cdr s) t))))

; cons-de-concatenada, del ejemplo 3-10-contar-pasos: cuántos cons hace
; (concatenada l1 l2).
; firma: (lista-de a) (lista-de a) -> natural
(define (cons-de-concatenada l1 l2)
  (if (null? l1)
      0
      (+ 1 (cons-de-concatenada (cdr l1) l2))))

; Los testigos de las filas «escribir»: en el paso, s es (cons x r).
(define x 'pan)
(define r '(queso))
(define s (cons x r))
(define t '(vino uva))
(define u '(aceite))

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
; A. El neutro. Por la izquierda, un solo paso; por la derecha, por
; inducción sobre s: el caso base, s = '(), y el paso, s = (cons x r),
; con la hipótesis inductiva (concatenada r '()) = r.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de concatenada, definición de largo, definición de con-otro-resto, definición de concatenada-con-otro-resto, definición de cons-de-concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada '() s) = s"                                 ; ⇒ definición de concatenada
; La primera rama del if, con l1 vacía. No hace falta inducción: concatenada recorre la primera lista, y aquí no hay nada que recorrer.
"(concatenada '() '()) = '()"                             ; ⇒ definición de concatenada
; El caso base por la derecha: la misma primera rama.
"(concatenada (cons x r) '()) = (cons x (concatenada r '()))" ; ⇒ definición de concatenada
; El paso: la segunda rama del if.
"(cons x (concatenada r '())) = (cons x r)"               ; ⇒ hipótesis inductiva
; La llamada sobre r, reemplazada por lo que la hipótesis dice que vale.
"(concatenada (cons x r) '()) = (concatenada r (cons x '()))" ; ⇒ no vale
; Pasa x al final: con los testigos, (pan queso) de un lado y (queso pan) del otro.
;;; clasificar
; B. La asociatividad, por inducción sobre s: el caso base, s = '(), y el
; paso, s = (cons x r), con la hipótesis inductiva
;   (concatenada (concatenada r t) u) = (concatenada r (concatenada t u)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de concatenada, definición de largo, definición de con-otro-resto, definición de concatenada-con-otro-resto, definición de cons-de-concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada (concatenada '() t) u) = (concatenada t u)" ; ⇒ definición de concatenada
; La concatenación de adentro, con la primera vacía.
"(concatenada t u) = (concatenada '() (concatenada t u))" ; ⇒ definición de concatenada
; La misma rama, de derecha a izquierda. Con esto termina el caso base.
"(concatenada (concatenada (cons x r) t) u) = (concatenada (cons x (concatenada r t)) u)" ; ⇒ definición de concatenada
; El paso: la concatenación de adentro, por la segunda rama.
"(concatenada (cons x (concatenada r t)) u) = (cons x (concatenada (concatenada r t) u))" ; ⇒ definición de concatenada
; La de afuera, por la segunda rama: ahora su primera lista empieza con x.
"(cons x (concatenada (concatenada r t) u)) = (cons x (concatenada r (concatenada t u)))" ; ⇒ hipótesis inductiva
; Adentro del cons, la propiedad para r.
"(cons x (concatenada r (concatenada t u))) = (concatenada (cons x r) (concatenada t u))" ; ⇒ definición de concatenada
; La segunda rama, de derecha a izquierda, con l2 igual a (concatenada t u).
"(concatenada s t) = (concatenada t s)"                   ; ⇒ no vale
; Concatenar es asociativa pero no conmutativa: (pan queso vino uva) no es (vino uva pan queso).
;;; clasificar
; C. La concatenación del ejercicio 4-1-43 da lo mismo que la de la
; sección 3.3, por inducción sobre s, con la hipótesis inductiva
;   (concatenada-con-otro-resto r t) = (concatenada r t).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de concatenada, definición de largo, definición de con-otro-resto, definición de concatenada-con-otro-resto, definición de cons-de-concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada-con-otro-resto '() t) = t"                  ; ⇒ definición de concatenada-con-otro-resto
; La primera rama del if.
"t = (concatenada '() t)"                                 ; ⇒ definición de concatenada
; La primera rama de concatenada, de derecha a izquierda. Con esto termina el caso base.
"(concatenada-con-otro-resto (cons x r) t) = (con-otro-resto (cons x r) (concatenada-con-otro-resto r t))" ; ⇒ definición de concatenada-con-otro-resto
; El paso: la segunda rama del if.
"(con-otro-resto (cons x r) (concatenada-con-otro-resto r t)) = (cons x (concatenada-con-otro-resto r t))" ; ⇒ definición de con-otro-resto
; El car de (cons x r) es x, y el resto nuevo es el segundo argumento.
"(con-otro-resto (cons x r) t) = (cons t r)"              ; ⇒ no vale
; Eso sería cambiar el primero: con-otro-resto conserva x y cambia r por t, (pan vino uva).
"(cons x (concatenada-con-otro-resto r t)) = (cons x (concatenada r t))" ; ⇒ hipótesis inductiva
; Adentro del cons, la propiedad para r.
"(cons x (concatenada r t)) = (concatenada (cons x r) t)" ; ⇒ definición de concatenada
; La segunda rama de concatenada, de derecha a izquierda.
;;; clasificar
; D. Los cons de concatenar, por inducción sobre s, con la hipótesis
; inductiva (cons-de-concatenada r t) = (largo r).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de concatenada, definición de largo, definición de con-otro-resto, definición de concatenada-con-otro-resto, definición de cons-de-concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cons-de-concatenada '() t) = 0"                         ; ⇒ definición de cons-de-concatenada
; Con la primera vacía, concatenada devuelve t sin armar nada.
"0 = (largo '())"                                         ; ⇒ definición de largo
; Con esto termina el caso base.
"(cons-de-concatenada (cons x r) t) = (+ 1 (cons-de-concatenada r t))" ; ⇒ definición de cons-de-concatenada
; El paso: un cons por el primero, más los del resto.
"(+ 1 (cons-de-concatenada r t)) = (+ 1 (largo r))"       ; ⇒ hipótesis inductiva
; La cuenta sobre r, reemplazada por lo que la hipótesis dice que vale.
"(+ 1 (largo r)) = (largo (cons x r))"                    ; ⇒ definición de largo
; La segunda rama de largo, de derecha a izquierda.
"(cons-de-concatenada s t) = (+ (largo s) (largo t))"     ; ⇒ no vale
; t no se copia: el resultado comparte sus pares. Con los testigos, 2 cons y no 4.
;;; escribir
; Con los testigos del contexto: x es pan, r es (queso), s es (pan queso),
; t es (vino uva) y u es (aceite).
; ? (concatenada s t), escrito solo con cons, x, el símbolo de r y t
;   (ML-3.14: anteponer uno por uno los elementos de s a t).
(cons x (cons 'queso t))
; (pan queso vino uva). Una respuesta con (cons x (cons r t)) pone la lista (queso) como un elemento: (pan (queso) vino uva).
; ? Lo que queda de (concatenada (concatenada s t) u) después de aplicar
;   dos veces la definición de concatenada, con x y r.
(cons x (concatenada (concatenada r t) u))
; Es el tercer renglón del paso de B: (pan queso vino uva aceite).
; ? (cons-de-concatenada s t), escrito con largo.
(largo s)
; 2: un cons por cada elemento de s. La respuesta (+ (largo s) (largo t)) da 4: cuenta los pares de t, que no se copian.
;;; predecir
; Las propiedades en 200 ternas de listas al azar.
(define ss (listas-al-azar 200 41))
(define ts (listas-al-azar 200 42))
(define us (listas-al-azar 200 43))
(equal? (map (lambda (s) (concatenada s '())) ss) ss)    ; ⇒ #t
; A, por la derecha.
(equal? (map (lambda (s t u) (concatenada (concatenada s t) u)) ss ts us)
        (map (lambda (s t u) (concatenada s (concatenada t u))) ss ts us)) ; ⇒ #t
; B.
(equal? (map concatenada-con-otro-resto ss ts) (map concatenada ss ts)) ; ⇒ #t
; C.
(equal? (map cons-de-concatenada ss ts) (map largo ss))  ; ⇒ #t
; D. Doscientos casos de cada una. Las demostraciones valen para todas las listas; los casos, solo para estos.
