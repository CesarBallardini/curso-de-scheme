; fuentes: ML-4.9
; Demostrar que la unión y la intersección de la sección 3.8 son
; idempotentes, conmutativas, asociativas, absorbentes y distributivas
; una sobre la otra, comparando como conjuntos. Primero, por inducción, lo
; que dice pertenecer a una unión; después, cada ley se reduce a una ley
; de los booleanos.
;;; contexto
; pertenece?, subconjunto?, conjuntos-iguales?, interseccion y union, de
; la sección 3.8.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; Los testigos: en la parte A, la primera lista es (cons x r); en las
; leyes, tres conjuntos s, t y u, y un elemento y.
(define x 3)
(define r '(6 1))
(define b '(6 2))
(define s '(4 1 2 3))
(define t '(3 4 5))
(define u '(4 6 1))
(define y 6)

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
; A. Pertenecer a una unión es pertenecer a uno o al otro:
; (pertenece? y (union a b)) = (or (pertenece? y a) (pertenece? y b)), por
; inducción sobre la lista a, para todo b. En el paso, a es (cons x r), y
; la hipótesis inductiva es
; (pertenece? y (union r b)) = (or (pertenece? y r) (pertenece? y b)).
; La union tiene dos casos con un cons: si x pertenece a b o no.
; «Aritmética» incluye aquí las leyes de los booleanos.
; opciones: definición de pertenece?, definición de union, definición de interseccion, definición de subconjunto?, definición de conjuntos-iguales?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (union '() b)) = (pertenece? y b)"                          ; ⇒ definición de union
; El caso base: la unión con la vacía es b.
"(pertenece? y b) = (or (pertenece? y '()) (pertenece? y b))"              ; ⇒ definición de pertenece?
; Nada pertenece a la vacía: (pertenece? y '()) es #f, y (or #f p) es p.
"Si x pertenece a b: (pertenece? y (union (cons x r) b)) = (pertenece? y (union r b))" ; ⇒ definición de union
; La segunda cláusula: x ya lo pone b.
"Si x pertenece a b: (pertenece? y (union r b)) = (or (pertenece? y r) (pertenece? y b))" ; ⇒ hipótesis inductiva
; La unión del resto.
"Si x pertenece a b: (or (pertenece? y r) (pertenece? y b)) = (or (equal? x y) (pertenece? y r) (pertenece? y b))" ; ⇒ aritmética
; Agregar (equal? x y) no cambia nada: si y es x, y ya pertenece a b, porque x pertenece.
"Si x no pertenece a b: (pertenece? y (union (cons x r) b)) = (pertenece? y (union r b))" ; ⇒ no vale
; Si x no está en b, la unión lo pone adelante, y no se puede olvidar: con y = x = 3, el lado izquierdo da #t y el derecho #f.
"Si x no pertenece a b: (pertenece? y (union (cons x r) b)) = (or (equal? x y) (pertenece? y (union r b)))" ; ⇒ definición de union
; La tercera cláusula pone x delante de la unión del resto, y pertenecer a un cons es ser su car o pertenecer a su cdr (la definición de pertenece?, en el mismo renglón).
"Si x no pertenece a b: (or (equal? x y) (pertenece? y (union r b))) = (or (equal? x y) (pertenece? y r) (pertenece? y b))" ; ⇒ hipótesis inductiva
; Adentro del or.
"(or (equal? x y) (pertenece? y r) (pertenece? y b)) = (or (pertenece? y (cons x r)) (pertenece? y b))" ; ⇒ definición de pertenece?
; De derecha a izquierda: pertenecer a (cons x r) es ser x o pertenecer a r. Los dos casos llegan aquí.
;;; clasificar
; B. Idempotencia y conmutatividad. Se usan como propiedades ya probadas la
; parte A, la pertenencia a una intersección del ejercicio 6-8-26,
;   (pertenece? y (interseccion a b)) = (and (pertenece? y a) (pertenece? y b)),
; y la del ejercicio 6-8-38: dos conjuntos con los mismos elementos son
; conjuntos-iguales?.
; opciones: definición de pertenece?, definición de union, definición de interseccion, definición de subconjunto?, definición de conjuntos-iguales?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (union s s)) = (or (pertenece? y s) (pertenece? y s))"      ; ⇒ propiedad ya probada
; La parte A, con s y s.
"(or (pertenece? y s) (pertenece? y s)) = (pertenece? y s)"                ; ⇒ aritmética
; p o p es p. Así, (union s s) tiene los elementos de s; con la intersección, igual con and.
"(pertenece? y (interseccion s t)) = (and (pertenece? y s) (pertenece? y t))" ; ⇒ propiedad ya probada
; La pertenencia a una intersección, del ejercicio 6-8-26.
"(and (pertenece? y s) (pertenece? y t)) = (and (pertenece? y t) (pertenece? y s))" ; ⇒ aritmética
; and es conmutativo con booleanos.
"(and (pertenece? y t) (pertenece? y s)) = (pertenece? y (interseccion t s))" ; ⇒ propiedad ya probada
; De derecha a izquierda.
"(equal? (interseccion s t) (interseccion t s)) = #t"                      ; ⇒ no vale
; Como listas no son iguales: el orden sigue a la primera. Con los testigos, (4 3) y (3 4).
"(conjuntos-iguales? (interseccion s t) (interseccion t s)) = #t"          ; ⇒ propiedad ya probada
; Tienen los mismos elementos, por las filas de arriba, y el ejercicio 6-8-38 dice que entonces son iguales como conjuntos.
;;; clasificar
; C. Asociatividad y absorción, con las mismas propiedades ya probadas.
; opciones: definición de pertenece?, definición de union, definición de interseccion, definición de subconjunto?, definición de conjuntos-iguales?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (union s (union t u))) = (or (pertenece? y s) (or (pertenece? y t) (pertenece? y u)))" ; ⇒ propiedad ya probada
; La parte A, dos veces.
"(or (pertenece? y s) (or (pertenece? y t) (pertenece? y u))) = (or (or (pertenece? y s) (pertenece? y t)) (pertenece? y u))" ; ⇒ aritmética
; or es asociativo.
"(or (or (pertenece? y s) (pertenece? y t)) (pertenece? y u)) = (pertenece? y (union (union s t) u))" ; ⇒ propiedad ya probada
; La parte A, dos veces, de derecha a izquierda.
"(pertenece? y (union s (interseccion s t))) = (or (pertenece? y s) (and (pertenece? y s) (pertenece? y t)))" ; ⇒ propiedad ya probada
; La parte A y la pertenencia a una intersección.
"(or (pertenece? y s) (and (pertenece? y s) (pertenece? y t))) = (pertenece? y t)" ; ⇒ no vale
; La absorción deja s, no t: con y = 5, que está en t y no en s, el lado izquierdo da #f y el derecho #t.
"(or (pertenece? y s) (and (pertenece? y s) (pertenece? y t))) = (pertenece? y s)" ; ⇒ aritmética
; La absorción de los booleanos: si p es #t, el or da #t; si es #f, el and da #f, y el or también.
;;; clasificar
; D. Distributividad, en los dos sentidos, con las mismas propiedades ya
; probadas.
; opciones: definición de pertenece?, definición de union, definición de interseccion, definición de subconjunto?, definición de conjuntos-iguales?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (interseccion s (union t u))) = (and (pertenece? y s) (or (pertenece? y t) (pertenece? y u)))" ; ⇒ propiedad ya probada
; La intersección por afuera y la unión por adentro.
"(and (pertenece? y s) (or (pertenece? y t) (pertenece? y u))) = (or (and (pertenece? y s) (pertenece? y t)) (pertenece? y u))" ; ⇒ no vale
; Se perdió s en el segundo término: con y = 6, que está en u y no en s, el lado izquierdo da #f y el derecho #t.
"(and (pertenece? y s) (or (pertenece? y t) (pertenece? y u))) = (or (and (pertenece? y s) (pertenece? y t)) (and (pertenece? y s) (pertenece? y u)))" ; ⇒ aritmética
; and distribuye sobre or.
"(or (and (pertenece? y s) (pertenece? y t)) (and (pertenece? y s) (pertenece? y u))) = (pertenece? y (union (interseccion s t) (interseccion s u)))" ; ⇒ propiedad ya probada
; De derecha a izquierda: la parte A afuera, la intersección adentro.
"(or (pertenece? y s) (and (pertenece? y t) (pertenece? y u))) = (and (or (pertenece? y s) (pertenece? y t)) (or (pertenece? y s) (pertenece? y u)))" ; ⇒ aritmética
; El otro sentido: or también distribuye sobre and. Con la parte A y la intersección, (union s (interseccion t u)) tiene los mismos elementos que (interseccion (union s t) (union s u)).
;;; escribir
; Con los testigos del contexto: s es (4 1 2 3), t es (3 4 5) y u es
; (4 6 1).
; ? Lo que la parte A dice que vale (pertenece? 6 (union s u)), escrito
;   con or y sin union.
(or (pertenece? 6 s) (pertenece? 6 u))
; 6 está en u: #t. Con and en lugar de or, #f.
; ? La absorción en el elemento 5: (pertenece? 5 (union s (interseccion s t))),
;   escrito con una sola llamada a pertenece?.
(pertenece? 5 s)
; La absorción deja s: 5 no está en s, #f. (pertenece? 5 t) da #t.
; ? Para ver que la igualdad es de conjuntos: la lista (interseccion t s),
;   que como conjunto es (interseccion s t), (4 3).
(interseccion t s)
; (3 4): los mismos elementos, en el orden de t. Comparar con equal? diría que no son iguales.
;;; predecir
; Las leyes, con conjuntos-iguales?, en 100 ternas de conjuntos al azar
; con elementos de 0 a 5, para que se corten a menudo. conjunto-de quita
; los repetidos.
(define (conjunto-de l)
  (if (null? l)
      '()
      (let ((resto (conjunto-de (cdr l))))
        (if (pertenece? (car l) resto)
            resto
            (cons (car l) resto)))))
(define (chicos listas)
  (map (lambda (l) (conjunto-de (map (lambda (k) (remainder k 6)) l))) listas))
(define ss (chicos (listas-al-azar 100 371)))
(define ts (chicos (listas-al-azar 100 372)))
(define us (chicos (listas-al-azar 100 373)))
(define (leyes? s t u)
  (and (conjuntos-iguales? (union s s) s)
       (conjuntos-iguales? (interseccion s s) s)
       (conjuntos-iguales? (union s t) (union t s))
       (conjuntos-iguales? (interseccion s t) (interseccion t s))
       (conjuntos-iguales? (union s (union t u)) (union (union s t) u))
       (conjuntos-iguales? (interseccion s (interseccion t u)) (interseccion (interseccion s t) u))
       (conjuntos-iguales? (union s (interseccion s t)) s)
       (conjuntos-iguales? (interseccion s (union s t)) s)
       (conjuntos-iguales? (interseccion s (union t u)) (union (interseccion s t) (interseccion s u)))
       (conjuntos-iguales? (union s (interseccion t u)) (interseccion (union s t) (union s u)))))
(equal? (map leyes? ss ts us) (map (lambda (s) #t) ss))                    ; ⇒ #t
; Las diez leyes valen en las 100 ternas; las tablas las demuestran para todas.
