; fuentes: ML-4.70, ML-4.72, ML-4.73, ML-4.78
; Demostrar leyes de las tablas de la sección 3.9, sin pares tapados: qué
; vale una clave después de sobrescribir, sobrescribir dos veces la misma
; clave, extender con dos claves distintas en cualquier orden, y otras
; leyes de sobrescribir, quitar, restringir y de las tablas escritas con
; sus pares. Dos tablas son la misma función si tienen el mismo dominio y
; dan el mismo valor en cada clave.
;;; contexto
; valor-de, extendida, sin-clave, sobrescrita y dominio, de la sección
; 3.9; pertenece?, de la sección 3.2, y restringida-a, del ejercicio
; 3-9-28.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (tabla-de c v) (conjunto-de c) -> (tabla-de c v)
(define (restringida-a tabla claves)
  (cond ((null? tabla) '())
        ((pertenece? (car (car tabla)) claves)
         (cons (car tabla) (restringida-a (cdr tabla) claves)))
        (else (restringida-a (cdr tabla) claves))))

; Los testigos de las filas «escribir».
(define f '((ana . 3) (beto . 7) (ceci . 5)))
(define x 'beto)
(define y 9)
(define z 'ceci)
(define d 0)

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
; El valor después de sobrescribir (ML-4.70 a y b): para todas las claves
; x y z, todo valor y, todo valor por omisión d y toda tabla f,
;   (valor-de z (sobrescrita x y f) d) = (if (equal? x z) y (valor-de z f d)).
; Por inducción sobre f. En el paso, f es (cons (cons k v) r), con la
; hipótesis para r, y hay dos casos: k es x, o no.
; opciones: definición de valor-de, definición de extendida, definición de sobrescrita, definición de sin-clave, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(valor-de z (sobrescrita x y '()) d) = (valor-de z (list (cons x y)) d)"  ; ⇒ definición de sobrescrita
; La primera cláusula: en la tabla vacía, el par nuevo queda solo.
"(valor-de z (list (cons x y)) d) = (if (equal? x z) y (valor-de z '() d))" ; ⇒ definición de valor-de
; Las dos últimas cláusulas, con un if: si la clave del primer par es z, su valor; si no, la búsqueda en el resto, que es '(). Es el lado derecho con f = '().
"Si k es x: (sobrescrita x y (cons (cons k v) r)) = (cons (cons x y) r)"   ; ⇒ definición de sobrescrita
; La segunda cláusula: el par de x se reemplaza en su lugar.
"Si k es x: (valor-de z (cons (cons x y) r) d) = (if (equal? x z) y (valor-de z r d))" ; ⇒ definición de valor-de
; Primero se mira el par nuevo.
"Si k es x: (if (equal? x z) y (valor-de z (cons (cons x v) r) d)) = (if (equal? x z) y (if (equal? x z) v (valor-de z r d)))" ; ⇒ definición de valor-de
; Ahora el lado derecho de la propiedad: la búsqueda en f mira primero (x . v).
"Si k es x: (if (equal? x z) y (if (equal? x z) v (valor-de z r d))) = (if (equal? x z) y (valor-de z r d))" ; ⇒ aritmética
; El if de adentro está en la rama en que (equal? x z) es #f: elige su rama falsa. Los dos lados llegan a lo mismo, sin usar la hipótesis.
"Si k no es x: (sobrescrita x y (cons (cons k v) r)) = (cons (cons x y) r)" ; ⇒ no vale
; Esa es la cláusula de cuando k es x. Si no, el par (k . v) se queda y la sobrescritura sigue en el resto.
"Si k no es x: (sobrescrita x y (cons (cons k v) r)) = (cons (cons k v) (sobrescrita x y r))" ; ⇒ definición de sobrescrita
; La tercera cláusula.
"Si k no es x: (valor-de z (cons (cons k v) (sobrescrita x y r)) d) = (if (equal? k z) v (valor-de z (sobrescrita x y r) d))" ; ⇒ definición de valor-de
; Primero se mira (k . v).
"Si k no es x: (if (equal? k z) v (valor-de z (sobrescrita x y r) d)) = (if (equal? k z) v (if (equal? x z) y (valor-de z r d)))" ; ⇒ hipótesis inductiva
; La búsqueda en la sobrescritura del resto.
"Si k no es x: (if (equal? k z) v (if (equal? x z) y (valor-de z r d))) = (if (equal? x z) y (if (equal? k z) v (valor-de z r d)))" ; ⇒ aritmética
; Como k no es x, z no puede ser las dos: el orden de las preguntas no cambia la respuesta.
"Si k no es x: (if (equal? x z) y (if (equal? k z) v (valor-de z r d))) = (if (equal? x z) y (valor-de z (cons (cons k v) r) d))" ; ⇒ definición de valor-de
; De derecha a izquierda: es el lado derecho de la propiedad.
;;; clasificar
; Sobrescribir dos veces (ML-4.72 b): para toda tabla f,
;   (sobrescrita x u (sobrescrita x y f)) = (sobrescrita x u f),
; como listas, no solo como funciones. Por inducción sobre f; en el paso,
; f es (cons (cons k v) r).
; opciones: definición de valor-de, definición de extendida, definición de sobrescrita, definición de sin-clave, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(sobrescrita x u (sobrescrita x y '())) = (sobrescrita x u (list (cons x y)))" ; ⇒ definición de sobrescrita
; La primera cláusula, adentro.
"(sobrescrita x u (list (cons x y))) = (list (cons x u))"                  ; ⇒ definición de sobrescrita
; La segunda cláusula: el par de x se reemplaza.
"(list (cons x u)) = (sobrescrita x u '())"                                 ; ⇒ definición de sobrescrita
; La primera cláusula, de derecha a izquierda.
"Si k es x: (sobrescrita x u (sobrescrita x y (cons (cons x v) r))) = (sobrescrita x u (cons (cons x y) r))" ; ⇒ definición de sobrescrita
; La segunda cláusula, adentro.
"Si k es x: (sobrescrita x u (cons (cons x y) r)) = (cons (cons x u) r)"   ; ⇒ definición de sobrescrita
; Otra vez la segunda; y (cons (cons x u) r) es también (sobrescrita x u (cons (cons x v) r)).
"Si k no es x: (sobrescrita x u (sobrescrita x y (cons (cons k v) r))) = (sobrescrita x u (cons (cons k v) (sobrescrita x y r)))" ; ⇒ definición de sobrescrita
; La tercera cláusula, adentro.
"Si k no es x: (sobrescrita x u (cons (cons k v) (sobrescrita x y r))) = (cons (cons k v) (sobrescrita x u (sobrescrita x y r)))" ; ⇒ definición de sobrescrita
; La tercera cláusula, afuera.
"Si k no es x: (cons (cons k v) (sobrescrita x u (sobrescrita x y r))) = (cons (cons k v) (sobrescrita x y r))" ; ⇒ no vale
; La hipótesis dice que queda la última sobrescritura, la de u, no la primera. Con los testigos, el valor de x sería 9 en lugar de u.
"Si k no es x: (cons (cons k v) (sobrescrita x u (sobrescrita x y r))) = (cons (cons k v) (sobrescrita x u r))" ; ⇒ hipótesis inductiva
; Dos sobrescrituras en el resto, una sola.
"Si k no es x: (cons (cons k v) (sobrescrita x u r)) = (sobrescrita x u (cons (cons k v) r))" ; ⇒ definición de sobrescrita
; La tercera cláusula, de derecha a izquierda.
;;; clasificar
; Extender con dos claves distintas, en cualquier orden (ML-4.72 a): si x
; no es w, para toda clave z,
;   (valor-de z (extendida x y (extendida w u f)) d)
;   = (valor-de z (extendida w u (extendida x y f)) d).
; Sin inducción. Las dos primeras filas valen para cualquier tabla g.
; opciones: definición de valor-de, definición de extendida, definición de sobrescrita, definición de sin-clave, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(valor-de z (extendida x y g) d) = (valor-de z (cons (cons x y) g) d)"     ; ⇒ definición de extendida
; El cuerpo de extendida.
"(valor-de z (cons (cons x y) g) d) = (if (equal? x z) y (valor-de z g d))" ; ⇒ definición de valor-de
; El primer par, con un if.
"(valor-de z (extendida x y (extendida w u f)) d) = (if (equal? x z) y (if (equal? w z) u (valor-de z f d)))" ; ⇒ propiedad ya probada
; Las dos primeras filas, juntas, dos veces: con g = (extendida w u f), y después con w, u y f.
"(if (equal? x z) y (if (equal? w z) u (valor-de z f d))) = (if (equal? w z) u (if (equal? x z) y (valor-de z f d)))" ; ⇒ aritmética
; Como x no es w, z no puede ser las dos: el orden de las preguntas no importa. Es la de la otra tabla, del otro lado.
"Si x es w: (if (equal? x z) y (if (equal? w z) u (valor-de z f d))) = (if (equal? w z) u (if (equal? x z) y (valor-de z f d)))" ; ⇒ no vale
; Con la misma clave, gana el par de adelante: con z = x, el lado izquierdo da y y el derecho u.
;;; clasificar
; Otras leyes de las tablas (ML-4.70 c a h, ML-4.73, ML-4.78), para tablas
; sin pares tapados. Decir si cada una vale; «como funciones» quiere
; decir el mismo dominio y el mismo valor en cada clave.
; opciones: vale, no vale
"(sin-clave x (sobrescrita x y f)) = f, si x no está en (dominio f)"      ; ⇒ vale
; sobrescrita pone (x . y) al final, y sin-clave lo saca. Vale como listas.
"(sin-clave x (sobrescrita x y f)) = f, si x está en (dominio f)"         ; ⇒ no vale
; El par viejo de x ya no está: sobrescrita lo reemplazó, y sin-clave saca el nuevo. Con los testigos, sin-clave da ((ana . 3) (ceci . 5)), que no es f.
"(sin-clave z (sobrescrita x y f)) = (sobrescrita x y (sin-clave z f)), si z no es x" ; ⇒ vale
; Quitar una clave y sobrescribir otra no se estorban; vale como listas.
"(dominio (sobrescrita x y f)) y (union (dominio f) (list x)) son el mismo conjunto" ; ⇒ vale
; El dominio gana x si no lo tenía.
"(extendida x (valor-de x f d) (sin-clave x f)) = f como funciones, si x está en (dominio f)" ; ⇒ vale
; Se quita el par de x y se vuelve a poner adelante, con el mismo valor.
"(valor-de x (sin-clave x f) d) = d"                                        ; ⇒ vale
; Sin pares tapados, x aparece una sola vez, y sin-clave lo saca.
"(valor-de x (sin-clave x f) d) = d, aunque f tenga pares tapados"         ; ⇒ no vale
; Con ((beto . 1) (beto . 2)), sin-clave saca el primero y aparece el tapado: da 2.
"(valor-de z (sin-clave x f) d) = (valor-de z f d), si z no es x"          ; ⇒ vale
; Las demás claves no cambian.
"(valor-de x2 (list (cons x1 y1) (cons x2 y2) (cons x3 y3)) d) = y2, si las tres claves son distintas" ; ⇒ vale
; Una tabla escrita con sus pares da el valor de cada clave (ML-4.73).
"(valor-de x2 (list (cons x1 y1) (cons x2 y2) (cons x3 y3)) d) = y2, aunque x1 sea x2" ; ⇒ no vale
; Si se repite la clave, gana el primer par: da y1.
"(list (cons x1 y1) (cons x2 y2)) y (list (cons x2 y2) (cons x1 y1)) son la misma función, si x1 no es x2" ; ⇒ vale
; El orden de los pares no importa (ML-4.73 f), como en ML-4.72 a.
"(restringida-a (list (cons x1 y1) (cons x2 y2) (cons x3 y3)) (list x1 x2)) = (list (cons x1 y1) (cons x2 y2)), si las tres claves son distintas" ; ⇒ vale
; Restringir a las primeras claves deja sus pares (ML-4.78).
;;; escribir
; Con los testigos del contexto: f es ((ana . 3) (beto . 7) (ceci . 5)),
; x es beto, y es 9, z es ceci y d es 0.
; ? (valor-de z (sobrescrita x y f) d), según la primera tabla, con if,
;   equal? y valor-de, sin sobrescrita.
(if (equal? x z) y (valor-de z f d))
; 5: ceci no es beto, y su valor no cambia. Una respuesta que da y sin preguntar da 9.
; ? La tabla (sobrescrita x 4 (sobrescrita x y f)), con una sola
;   sobrescrita.
(sobrescrita x 4 f)
; ((ana . 3) (beto . 4) (ceci . 5)): queda la última. Con y en lugar de 4, beto valdría 9.
; ? (restringida-a f '(ana beto)), escrita como una tabla citada.
'((ana . 3) (beto . 7))
; Los dos primeros pares, en su orden.
;;; predecir
; Las leyes de las tres primeras tablas, en 100 tablas al azar, con claves
; de 0 a 9, para cada clave z de 0 a 9; x es 3 y w es 5. tabla-chica arma
; una tabla sin pares tapados, sobrescribiendo.
(define (tabla-chica l)
  (if (null? l)
      '()
      (sobrescrita (remainder (car l) 10) (car l) (tabla-chica (cdr l)))))
(define tablas (map tabla-chica (listas-al-azar 100 27)))
(define claves '(0 1 2 3 4 5 6 7 8 9))
(define (cumple? t)
  (equal? (map (lambda (k)
                 (and (equal? (valor-de k (sobrescrita 3 'nuevo t) 'no)
                              (if (equal? 3 k) 'nuevo (valor-de k t 'no)))
                      (equal? (valor-de k (extendida 3 'tres (extendida 5 'cinco t)) 'no)
                              (valor-de k (extendida 5 'cinco (extendida 3 'tres t)) 'no))))
               claves)
          (map (lambda (k) #t) claves)))
(equal? (map (lambda (t)
               (and (cumple? t)
                    (equal? (sobrescrita 3 'otro (sobrescrita 3 'nuevo t))
                            (sobrescrita 3 'otro t))))
             tablas)
        (map (lambda (t) #t) tablas)) ; ⇒ #t
; Las tres leyes valen en 100 tablas y 10 claves; las demostraciones, en todas.
