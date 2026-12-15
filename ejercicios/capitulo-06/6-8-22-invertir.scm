; fuentes: ML-3.84
; Demostrar, por inducción sobre la lista, que para todo valor x y todas
; las listas l, s y t:
;   A. (reversa (con-ultimo l x)) = (cons x (reversa l));
;   B. (reversa (reversa l)) = l;
;   C. (con-ultimo l x) = (concatenada l (list x));
;   D. (reversa (concatenada s t)) = (concatenada (reversa t) (reversa s)).
;;; contexto
; con-ultimo y reversa, del ejemplo 3-3-reversa-ingenua; concatenada, de
; la sección 3.3; largo, de la sección 3.1; ultimo y sin-ultimo, del
; ejercicio 3-2-10.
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
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; Los testigos de las filas «escribir»: en los pasos, la lista es
; (cons y r).
(define x 'sol)
(define y 'luna)
(define r '(mar rio lago arroyo))
(define t '(monte valle))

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
; A, paso: l = (cons y r), y la hipótesis inductiva para el resto r,
;   (reversa (con-ultimo r x)) = (cons x (reversa r)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reversa, definición de con-ultimo, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(reversa (con-ultimo (cons y r) x)) = (reversa (cons y (con-ultimo r x)))" ; ⇒ definición de con-ultimo
; La segunda rama del if de con-ultimo: el primero se queda adelante y x va al final del resto.
"(reversa (cons y (con-ultimo r x))) = (con-ultimo (reversa (con-ultimo r x)) y)" ; ⇒ definición de reversa
; La segunda rama del if de reversa: la reversa del resto, con el primero al final.
"(reversa (con-ultimo r x)) = (con-ultimo (reversa r) x)"                 ; ⇒ no vale
; Dar vuelta una lista que termina en x deja x adelante, no al final. Con los testigos, (sol arroyo lago rio mar) frente a (arroyo lago rio mar sol).
"(con-ultimo (reversa (con-ultimo r x)) y) = (con-ultimo (cons x (reversa r)) y)" ; ⇒ hipótesis inductiva
; La reversa de (con-ultimo r x), reemplazada por lo que la hipótesis dice que vale.
"(con-ultimo (cons x (reversa r)) y) = (cons x (con-ultimo (reversa r) y))" ; ⇒ definición de con-ultimo
; La segunda rama del if de con-ultimo, con car x.
"(cons x (con-ultimo (reversa r) y)) = (cons x (reversa (cons y r)))"     ; ⇒ definición de reversa
; La segunda rama del if de reversa, leída de derecha a izquierda.
;;; clasificar
; B, paso: l = (cons y r), y la hipótesis inductiva
;   (reversa (reversa r)) = r.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reversa, definición de con-ultimo, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(reversa (reversa (cons y r))) = (reversa (con-ultimo (reversa r) y))"   ; ⇒ definición de reversa
; La segunda rama del if, en la reversa de adentro.
"(reversa (con-ultimo (reversa r) y)) = (con-ultimo (reversa (reversa r)) y)" ; ⇒ no vale
; La reversa no se mete adentro de con-ultimo: y terminaría al final, y tiene que quedar adelante. Con los testigos, (mar rio lago arroyo luna) en lugar de (luna mar rio lago arroyo).
"(reversa (con-ultimo (reversa r) y)) = (cons y (reversa (reversa r)))"   ; ⇒ propiedad ya probada
; A, la primera tabla, con la lista (reversa r) en el lugar de l y y en el lugar de x.
"(cons y (reversa (reversa r))) = (cons y r)"                             ; ⇒ hipótesis inductiva
; La hipótesis, sobre el resto.
;;; clasificar
; C, paso: l = (cons y r), y la hipótesis inductiva
;   (con-ultimo r x) = (concatenada r (list x)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reversa, definición de con-ultimo, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(con-ultimo (cons y r) x) = (cons x (cons y r))"                         ; ⇒ no vale
; con-ultimo agrega al final, no adelante: con los testigos, (luna mar rio lago arroyo sol).
"(con-ultimo (cons y r) x) = (cons y (con-ultimo r x))"                   ; ⇒ definición de con-ultimo
; La segunda rama del if.
"(cons y (con-ultimo r x)) = (cons y (concatenada r (list x)))"           ; ⇒ hipótesis inductiva
; La hipótesis, sobre el resto.
"(cons y (concatenada r (list x))) = (concatenada (cons y r) (list x))"   ; ⇒ definición de concatenada
; La segunda rama del if de concatenada, leída de derecha a izquierda.
;;; clasificar
; D, paso: s = (cons y r), y la hipótesis inductiva
;   (reversa (concatenada r t)) = (concatenada (reversa t) (reversa r)).
; La asociatividad de concatenada, del ejercicio 6-8-09,
;   (concatenada (concatenada u v) w) = (concatenada u (concatenada v w)),
; y C, la tabla anterior, son propiedades ya probadas.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reversa, definición de con-ultimo, definición de concatenada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(reversa (concatenada (cons y r) t)) = (reversa (cons y (concatenada r t)))" ; ⇒ definición de concatenada
; La segunda rama del if de concatenada.
"(reversa (cons y (concatenada r t))) = (con-ultimo (reversa (concatenada r t)) y)" ; ⇒ definición de reversa
; La segunda rama del if de reversa.
"(con-ultimo (reversa (concatenada r t)) y) = (con-ultimo (concatenada (reversa t) (reversa r)) y)" ; ⇒ hipótesis inductiva
; La hipótesis, sobre el resto.
"(con-ultimo (concatenada (reversa t) (reversa r)) y) = (concatenada (con-ultimo (reversa t) y) (reversa r))" ; ⇒ no vale
; y va al final de toda la lista, no al final de la primera parte: con los testigos, (valle monte luna arroyo lago rio mar) frente a (valle monte arroyo lago rio mar luna).
"(con-ultimo (concatenada (reversa t) (reversa r)) y) = (concatenada (concatenada (reversa t) (reversa r)) (list y))" ; ⇒ propiedad ya probada
; C, con la lista (concatenada (reversa t) (reversa r)).
"(concatenada (concatenada (reversa t) (reversa r)) (list y)) = (concatenada (reversa t) (concatenada (reversa r) (list y)))" ; ⇒ propiedad ya probada
; La asociatividad de concatenada (ejercicio 6-8-09).
"(concatenada (reversa t) (concatenada (reversa r) (list y))) = (concatenada (reversa t) (con-ultimo (reversa r) y))" ; ⇒ propiedad ya probada
; C otra vez, leída de derecha a izquierda.
"(concatenada (reversa t) (con-ultimo (reversa r) y)) = (concatenada (reversa t) (reversa (cons y r)))" ; ⇒ definición de reversa
; La segunda rama del if de reversa, de derecha a izquierda.
;;; escribir
; Con los testigos del contexto: x es sol, y es luna, r es
; (mar rio lago arroyo) y t es (monte valle).
; ? (reversa (con-ultimo r x)), escrita sin con-ultimo.
(cons x (reversa r))
; La propiedad A: (sol arroyo lago rio mar). El que entró último sale primero.
; ? Lo que queda de (con-ultimo (reversa (concatenada r t)) y) después de
;   aplicar la hipótesis inductiva de D.
(con-ultimo (concatenada (reversa t) (reversa r)) y)
; (valle monte arroyo lago rio mar luna). Una respuesta con (concatenada (reversa r) (reversa t)) da (arroyo lago rio mar valle monte luna): la concatenación no conmuta.
; ? El primero de (reversa r), escrito con ultimo.
(ultimo r)
; arroyo: el primero de la reversa es el último de la lista, para toda lista no vacía.
; ? El resto de (reversa r), escrito como la reversa de otra lista.
(reversa (sin-ultimo r))
; (lago rio mar): sacar el primero de la reversa es dar vuelta la lista sin su último.
; ? El elemento de la posición 1 de (reversa r), escrito con list-ref
;   sobre r y largo.
(list-ref r (- (largo r) 2))
; La posición i de la reversa es la posición (largo − 1 − i) de la lista: con i = 1 y largo 4, la 2, lago. Una respuesta con (- (largo r) 1) da arroyo, que es la posición 0 de la reversa.
;;; predecir
; B y D, en listas al azar.
(define listas (listas-al-azar 200 22))
(define otras (listas-al-azar 200 23))
(equal? (map (lambda (u) (reversa (reversa u))) listas) listas) ; ⇒ #t
; Doscientas listas vuelven a ser ellas mismas.
(equal? (map (lambda (u v) (reversa (concatenada u v))) listas otras)
        (map (lambda (u v) (concatenada (reversa v) (reversa u))) listas otras)) ; ⇒ #t
; Doscientos pares, con las partes en el orden contrario: muchos casos, no todos.
