; fuentes: ML-4.75, ML-4.86
; Demostrar, para las tablas de la sección 3.9: que el recorrido de una
; tabla escrita con sus pares es el conjunto de sus valores; que dar vuelta
; los pares dos veces devuelve la tabla; y que un par está dado vuelta en
; (invertidos t) si y solo si está derecho en t, la ley que da la inversa
; de una composición.
;;; contexto
; valor-de y dominio, de la sección 3.9; pertenece?, de la sección 3.2;
; sin-todos (3.5), sin-repetidos (3-8-01), valores y recorrido, del
; ejercicio 3-9-28; compuesta e invertidos, del ejercicio 3-9-29.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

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

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; valores: el cdr de cada par, con repetidos.
; firma: (tabla-de c v) -> (lista-de v)
(define (valores tabla)
  (if (null? tabla)
      '()
      (cons (cdr (car tabla)) (valores (cdr tabla)))))

; firma: (tabla-de c v) -> (conjunto-de v)
(define (recorrido tabla)
  (sin-repetidos (valores tabla)))

; firma: (tabla-de b c) (tabla-de a b) -> (tabla-de a c)
(define (compuesta f g)
  (cond ((null? g) '())
        ((pertenece? (cdr (car g)) (dominio f))
         (cons (cons (car (car g)) (valor-de (cdr (car g)) f #f))
               (compuesta f (cdr g))))
        (else (compuesta f (cdr g)))))

; invertidos: cada par dado vuelta, como inversa en 3-9-relaciones.
; firma: (tabla-de a b) -> (relacion-de b a)
(define (invertidos tabla)
  (if (null? tabla)
      '()
      (cons (cons (cdr (car tabla)) (car (car tabla)))
            (invertidos (cdr tabla)))))

; Los testigos de las filas «escribir».
(define f '((ana . 31) (beto . 47) (ceci . 52)))
(define t '((a . 1) (b . 2) (c . 1)))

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
; El recorrido de una tabla escrita con sus pares (ML-4.75). Primero, por
; inducción sobre n,
;   (valores (list (cons x1 y1) … (cons xn yn))) = (list y1 … yn);
; después, el recorrido. La definición de una función, aplicada a
; (cons (cons k v) r), incluye las leyes de los pares de la sección 2.7:
; el car de (cons k v) es k, y su cdr es v.
; opciones: definición de valores, definición de recorrido, definición de invertidos, definición de pertenece?, definición de equal?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(valores (list)) = '()"                                                    ; ⇒ definición de valores
; (list) es '(), y la primera rama del if da '(). Es (list) otra vez: el caso base.
"(valores (cons (cons x1 y1) (list (cons x2 y2) … (cons xn yn)))) = (cons y1 (valores (list (cons x2 y2) … (cons xn yn))))" ; ⇒ definición de valores
; La segunda rama del if: el cdr del primer par, delante de los valores del resto.
"(valores (cons (cons x1 y1) r)) = (cons x1 (valores r))"                   ; ⇒ no vale
; El car del par es la clave: eso es dominio, no valores.
"(cons y1 (valores (list (cons x2 y2) … (cons xn yn)))) = (cons y1 (list y2 … yn))" ; ⇒ hipótesis inductiva
; Los valores de una tabla de n - 1 pares.
"(cons y1 (list y2 … yn)) = (list y1 y2 … yn)"                              ; ⇒ propiedad ya probada
; La notación de listas de la sección 3.1: (list y1 y2 … yn) es el cons de y1 y de (list y2 … yn).
"(recorrido (list (cons x1 y1) … (cons xn yn))) = (sin-repetidos (valores (list (cons x1 y1) … (cons xn yn))))" ; ⇒ definición de recorrido
; El cuerpo de recorrido.
"(sin-repetidos (valores (list (cons x1 y1) … (cons xn yn)))) = (sin-repetidos (list y1 … yn))" ; ⇒ propiedad ya probada
; La propiedad de las primeras filas de esta tabla. sin-repetidos (ejercicio 3-8-01) da el conjunto de los elementos de su lista: el conjunto {y1, …, yn}.
"(recorrido (list (cons x1 y1) … (cons xn yn))) = (list y1 … yn)"          ; ⇒ no vale
; Solo si los valores no se repiten. Con la tabla t, cuyos valores son 1, 2 y 1, el recorrido tiene dos elementos.
;;; clasificar
; Dar vuelta dos veces (ML-4.86, primera ley): para toda tabla f,
;   (invertidos (invertidos f)) = f,
; como listas. Por inducción sobre f; en el paso, f es (cons (cons k v) r).
; opciones: definición de valores, definición de recorrido, definición de invertidos, definición de pertenece?, definición de equal?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(invertidos (invertidos '())) = (invertidos '())"                          ; ⇒ definición de invertidos
; La primera rama del if, adentro.
"(invertidos '()) = '()"                                                    ; ⇒ definición de invertidos
; Otra vez la primera rama.
"(invertidos (invertidos (cons (cons k v) r))) = (cons (cons k v) r)"       ; ⇒ no vale
; Como primer paso es circular: es lo que se quiere demostrar, y la hipótesis solo lo da para r.
"(invertidos (cons (cons k v) r)) = (cons (cons v k) (invertidos r))"       ; ⇒ definición de invertidos
; La segunda rama del if: el primer par dado vuelta, delante de los demás dados vuelta.
"(invertidos (cons (cons k v) r)) = (cons (cons v k) r)"                    ; ⇒ no vale
; Solo da vuelta el primero: el resto también se da vuelta.
"(invertidos (cons (cons v k) (invertidos r))) = (cons (cons k v) (invertidos (invertidos r)))" ; ⇒ definición de invertidos
; La segunda rama, afuera: (v . k) vuelve a ser (k . v).
"(cons (cons k v) (invertidos (invertidos r))) = (cons (cons k v) r)"      ; ⇒ hipótesis inductiva
; Dar vuelta dos veces el resto.
;;; clasificar
; Un par en la tabla dada vuelta: para todos los valores a y c y toda
; tabla t,
;   (pertenece? (cons c a) (invertidos t)) = (pertenece? (cons a c) t).
; Por inducción sobre t; en el paso, t es (cons (cons k v) r). La
; definición de pertenece?, sobre un cons, se escribe con or.
; opciones: definición de valores, definición de recorrido, definición de invertidos, definición de pertenece?, definición de equal?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? (cons c a) (invertidos '())) = (pertenece? (cons c a) '())"   ; ⇒ definición de invertidos
; La primera rama del if.
"(pertenece? (cons c a) '()) = (pertenece? (cons a c) '())"                 ; ⇒ definición de pertenece?
; Los dos son #f: nada pertenece a la lista vacía.
"(pertenece? (cons c a) (invertidos (cons (cons k v) r))) = (pertenece? (cons c a) (cons (cons v k) (invertidos r)))" ; ⇒ definición de invertidos
; La segunda rama del if.
"(pertenece? (cons c a) (cons (cons v k) (invertidos r))) = (or (equal? (cons v k) (cons c a)) (pertenece? (cons c a) (invertidos r)))" ; ⇒ definición de pertenece?
; Primero se compara con el primer elemento, y si no, se busca en el resto.
"(or (equal? (cons v k) (cons c a)) (pertenece? (cons c a) (invertidos r))) = (or (equal? (cons v k) (cons c a)) (pertenece? (cons a c) r))" ; ⇒ hipótesis inductiva
; La pertenencia al resto dado vuelta.
"(equal? (cons v k) (cons c a)) = (equal? (cons k v) (cons a c))"           ; ⇒ definición de equal?
; Dos pares son equal? si lo son sus car y sus cdr (R5RS 6.1): los dos lados dicen que v es c y k es a.
"(equal? (cons v k) (cons c a)) = (equal? (cons k v) (cons c a))"           ; ⇒ no vale
; Dar vuelta un solo par no conserva la igualdad: con k = a, v = c y a distinto de c, el lado izquierdo es #t y el derecho #f.
"(or (equal? (cons k v) (cons a c)) (pertenece? (cons a c) r)) = (pertenece? (cons a c) (cons (cons k v) r))" ; ⇒ definición de pertenece?
; De derecha a izquierda.
;;; clasificar
; La inversa de una composición (ML-4.86, segunda ley). Con la propiedad
; de la tabla anterior, la solución demuestra que
;   (invertidos (compuesta f g)) y (compuesta (invertidos g) (invertidos f))
; tienen los mismos pares, si f y g son inyectivas. Decir si cada
; afirmación es verdadera o falsa.
; opciones: verdadera, falsa
"(invertidos (compuesta f g)) y (compuesta (invertidos g) (invertidos f)) tienen los mismos pares, si f y g son inyectivas." ; ⇒ verdadera
; Un par (c . a) está en los dos si y solo si hay un b con (a . b) en g y (b . c) en f.
"(invertidos (compuesta f g)) y (compuesta (invertidos g) (invertidos f)) son la misma lista." ; ⇒ falsa
; compuesta recorre su segunda tabla: la de la izquierda sigue el orden de g, y la de la derecha el de f.
"Si f no es inyectiva, (invertidos f) puede tener una clave repetida, y no es una tabla sin pares tapados." ; ⇒ verdadera
; Con ((a . 1) (b . 1)), la clave 1 aparece dos veces. Por eso tabla-inversa, del ejercicio 3-9-29, pide una tabla inyectiva.
"(invertidos (invertidos f)) = f solo vale si f es inyectiva."             ; ⇒ falsa
; La segunda tabla no usó la inyectividad: vale para toda lista de pares.
"Si el recorrido de g no está incluido en el dominio de f, la ley de la composición deja de valer." ; ⇒ falsa
; compuesta descarta las claves de g cuyo valor no está en el dominio de f, y la del otro lado descarta los mismos pares: la ley sigue valiendo. Es la pregunta de MacLennan.
;;; escribir
; Con los testigos del contexto: f es ((ana . 31) (beto . 47) (ceci . 52))
; y t es ((a . 1) (b . 2) (c . 1)).
; ? Lo que queda de (invertidos (invertidos f)) después de aplicar dos veces
;   la definición de invertidos al primer par, con car y cdr de f.
(cons (car f) (invertidos (invertidos (cdr f))))
; Vale f: el primer par vuelve a su lugar, y el resto queda dado vuelta dos veces.
; ? (pertenece? (cons 47 'beto) (invertidos f)), escrito con pertenece? y f,
;   sin invertidos.
(pertenece? (cons 'beto 47) f)
; #t. Con (cons 47 'beto) sin dar vuelta, da #f.
; ? La cantidad de elementos del recorrido de t.
(length (recorrido t))
; 2: los valores son 1, 2 y 1. Con (length (valores t)) da 3.
;;; predecir
; Las dos leyes de ML-4.86 en 100 pares de tablas inyectivas al azar: g
; lleva cada clave k de 0 a 9 a 7k módulo 10, y f lleva cada b a
; 10 + 3b módulo 10. Las claves presentes son al azar.
(define (tabla-con regla l)
  (map (lambda (k) (cons k (regla k)))
       (sin-repetidos (map (lambda (k) (remainder k 10)) l))))
(define gs (map (lambda (l) (tabla-con (lambda (k) (remainder (* 7 k) 10)) l))
                (listas-al-azar 100 28)))
(define fs (map (lambda (l) (tabla-con (lambda (b) (+ 10 (remainder (* 3 b) 10))) l))
                (listas-al-azar 100 82)))
(define (mismos-pares? p q)
  (and (= (length p) (length q))
       (equal? (map (lambda (par) (pertenece? par q)) p) (map (lambda (par) #t) p))))
(equal? (map (lambda (f g)
               (and (equal? (invertidos (invertidos f)) f)
                    (mismos-pares? (invertidos (compuesta f g))
                                   (compuesta (invertidos g) (invertidos f)))))
             fs gs)
        (map (lambda (f) #t) fs)) ; ⇒ #t
; Las dos leyes valen en los 100 pares; las demostraciones, en todos.
