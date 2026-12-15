; fuentes: ML-3.26, ML-3.27, ML-3.30
; reemplazado-en, del ejercicio 3-2-12, cambia el elemento de la posición
; n de l, contando desde 0, por x. Demostrar, por inducción sobre n, que
; para toda lista l y toda posición n de l (0 ≤ n < (largo l)):
; A. (list-ref (reemplazado-en l n x) n) = x, y
;    (list-ref (reemplazado-en l n x) j) = (list-ref l j) para toda otra
;    posición j de l;
; B. (largo (reemplazado-en l n x)) = (largo l), y
;    (reemplazado-en (reemplazado-en l n x) n y) = (reemplazado-en l n y).
; C. Enunciar propiedades de reemplazados, del ejercicio 3-5-05.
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

; reemplazado-en, del ejercicio 3-2-12. Precondición: 0 <= n < (length l).
; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (cons x (cdr l))
      (cons (car l) (reemplazado-en (cdr l) (- n 1) x))))

; reemplazados, del ejercicio 3-5-05: cada aparición de viejo, cambiada
; por nuevo.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (cons nuevo (reemplazados nuevo viejo (cdr l))))
        (else (cons (car l) (reemplazados nuevo viejo (cdr l))))))

; posiciones: las posiciones de l, de 0 a (largo l) menos 1, para la
; última tabla.
; firma: (lista-de a) -> (lista-de natural)
(define (posiciones l)
  (let desde ((i 0))
    (if (= i (largo l))
        '()
        (cons i (desde (+ i 1))))))

; Los testigos de las filas «escribir».
(define l '(rojo verde azul gris))
(define n 2)
(define x 'blanco)
(define y 'negro)
(define nuevo 'sol)
(define viejo 'nube)
(define s '(nube luna nube))
(define t '(estrella nube))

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
; A. La posición n cambia. Por inducción sobre n, para toda lista l de
; más de n elementos: el caso base, n = 0, y el paso, n mayor que 0, con
; la hipótesis inductiva: para toda lista m de más de n − 1 elementos,
;   (list-ref (reemplazado-en m (- n 1) x) (- n 1)) = x.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reemplazado-en, definición de list-ref, definición de largo, definición de reemplazados, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(list-ref (reemplazado-en l 0 x) 0) = (list-ref (cons x (cdr l)) 0)" ; ⇒ definición de reemplazado-en
; La primera rama del if.
"(list-ref (cons x (cdr l)) 0) = x"                       ; ⇒ definición de list-ref
; La posición 0 es el car. Con esto termina el caso base.
"(list-ref (reemplazado-en l n x) n) = (list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n)" ; ⇒ definición de reemplazado-en
; El paso: la segunda rama del if, porque n no es 0.
"(list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n) = (list-ref (reemplazado-en (cdr l) (- n 1) x) (- n 1))" ; ⇒ definición de list-ref
; La posición n de una lista armada con cons es la n − 1 de su cdr.
"(list-ref (reemplazado-en (cdr l) (- n 1) x) (- n 1)) = x" ; ⇒ hipótesis inductiva
; Con m igual a (cdr l), que tiene más de n − 1 elementos porque l tiene más de n. Por eso la hipótesis se enuncia para toda lista, no para l.
"(list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n) = (list-ref (reemplazado-en (cdr l) (- n 1) x) n)" ; ⇒ no vale
; Pasa al cdr sin bajar la posición: con los testigos, el lado derecho es la posición 2 de (verde blanco gris), gris, y el izquierdo es blanco.
;;; clasificar
; A. Las otras posiciones quedan igual. Por inducción sobre n, para toda
; lista l y toda posición j de l distinta de n, con la hipótesis
; inductiva: para toda lista m y toda posición k de m distinta de n − 1,
;   (list-ref (reemplazado-en m (- n 1) x) k) = (list-ref m k).
; Cada fila dice en qué caso está.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reemplazado-en, definición de list-ref, definición de largo, definición de reemplazados, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"Con n = 0: (list-ref (reemplazado-en l 0 x) j) = (list-ref (cons x (cdr l)) j)" ; ⇒ definición de reemplazado-en
; La primera rama del if.
"Con j > 0: (list-ref (cons x (cdr l)) j) = (list-ref (cdr l) (- j 1))" ; ⇒ definición de list-ref
; La posición j de una lista armada con cons es la j − 1 de su cdr; j no es 0 porque es distinta de n.
"Con j > 0: (list-ref (cdr l) (- j 1)) = (list-ref l j)"  ; ⇒ definición de list-ref
; Al revés: la posición j de l es la j − 1 de su cdr. Con esto termina el caso base.
"Con n > 0: (list-ref (reemplazado-en l n x) j) = (list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) j)" ; ⇒ definición de reemplazado-en
; El paso: la segunda rama del if.
"Con j = 0: (list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) 0) = (list-ref l 0)" ; ⇒ definición de list-ref
; Los dos lados son (car l): la posición 0 no se tocó. Con j = 0 el paso termina aquí.
"Con j > 0: (list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) j) = (list-ref (reemplazado-en (cdr l) (- n 1) x) (- j 1))" ; ⇒ definición de list-ref
; La posición j es la j − 1 del cdr.
"Con n > 0 y j > 0: (list-ref (reemplazado-en (cdr l) (- n 1) x) (- j 1)) = (list-ref (cdr l) (- j 1))" ; ⇒ hipótesis inductiva
; Con m = (cdr l) y k = j − 1, que es distinta de n − 1 porque j no es n.
"Con n > 0 y j > 0: (list-ref (reemplazado-en (cdr l) (- n 1) x) (- j 1)) = x" ; ⇒ no vale
; Eso valdría solo si j − 1 fuera n − 1, y j no es n.
;;; clasificar
; B. El largo no cambia, por inducción sobre n, para toda lista l de más
; de n elementos, con la hipótesis inductiva: para toda lista m de más de
; n − 1 elementos, (largo (reemplazado-en m (- n 1) x)) = (largo m).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reemplazado-en, definición de list-ref, definición de largo, definición de reemplazados, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (reemplazado-en l 0 x)) = (largo (cons x (cdr l)))" ; ⇒ definición de reemplazado-en
; La primera rama del if.
"(largo (cons x (cdr l))) = (+ 1 (largo (cdr l)))"        ; ⇒ definición de largo
; Uno más que el largo del cdr.
"(+ 1 (largo (cdr l))) = (largo l)"                       ; ⇒ definición de largo
; Al revés, porque l no es vacía. Con esto termina el caso base.
"(largo (reemplazado-en l n x)) = (largo (cons (car l) (reemplazado-en (cdr l) (- n 1) x)))" ; ⇒ definición de reemplazado-en
; El paso: la segunda rama.
"(largo (cons (car l) (reemplazado-en (cdr l) (- n 1) x))) = (+ 1 (largo (reemplazado-en (cdr l) (- n 1) x)))" ; ⇒ definición de largo
; Uno más que el largo del cdr.
"(+ 1 (largo (reemplazado-en (cdr l) (- n 1) x))) = (+ 1 (largo (cdr l)))" ; ⇒ hipótesis inductiva
; Con m = (cdr l). La última igualdad, (+ 1 (largo (cdr l))) = (largo l), es la del caso base.
"(largo (reemplazado-en l n x)) = (+ (largo l) 1)"        ; ⇒ no vale
; Reemplazar no agrega: con los testigos, 4 y no 5.
;;; clasificar
; B. Reemplazar dos veces en la misma posición deja el último. Por
; inducción sobre n, con la hipótesis inductiva: para toda lista m de más
; de n − 1 elementos,
;   (reemplazado-en (reemplazado-en m (- n 1) x) (- n 1) y) = (reemplazado-en m (- n 1) y).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de reemplazado-en, definición de list-ref, definición de largo, definición de reemplazados, definición de cdr, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(reemplazado-en (reemplazado-en l 0 x) 0 y) = (cons y (cdr (cons x (cdr l))))" ; ⇒ definición de reemplazado-en
; La primera rama, dos veces: la de adentro da (cons x (cdr l)), y la de afuera cambia su car por y.
"(cons y (cdr (cons x (cdr l)))) = (cons y (cdr l))"     ; ⇒ definición de cdr
; El cdr de un cons es su segundo argumento: la ley del cdr de la sección 2.7.
"(cons y (cdr l)) = (reemplazado-en l 0 y)"              ; ⇒ definición de reemplazado-en
; La primera rama, al revés. Con esto termina el caso base.
"(reemplazado-en (reemplazado-en l n x) n y) = (reemplazado-en (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n y)" ; ⇒ definición de reemplazado-en
; El paso: la de adentro, por la segunda rama.
"(reemplazado-en (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n y) = (cons (car l) (reemplazado-en (reemplazado-en (cdr l) (- n 1) x) (- n 1) y))" ; ⇒ definición de reemplazado-en
; La de afuera, por la segunda rama: su car es (car l) y su cdr, el reemplazo de adentro.
"(cons (car l) (reemplazado-en (reemplazado-en (cdr l) (- n 1) x) (- n 1) y)) = (cons (car l) (reemplazado-en (cdr l) (- n 1) y))" ; ⇒ hipótesis inductiva
; Con m = (cdr l).
"(cons (car l) (reemplazado-en (cdr l) (- n 1) y)) = (reemplazado-en l n y)" ; ⇒ definición de reemplazado-en
; La segunda rama, al revés.
"(reemplazado-en (reemplazado-en l n x) n y) = (reemplazado-en (reemplazado-en l n y) n x)" ; ⇒ no vale
; En la misma posición, el orden importa: queda el último. Con los testigos, (rojo verde negro gris) de un lado y (rojo verde blanco gris) del otro.
;;; escribir
; Con los testigos del contexto: l es (rojo verde azul gris), n es 2, x es
; blanco, y es negro; nuevo es sol, viejo es nube, s es (nube luna nube) y
; t es (estrella nube).
; ? (list-ref (reemplazado-en l n x) 3), escrito con list-ref sobre l.
(list-ref l 3)
; La posición 3 no es la 2: queda gris. La respuesta x, blanco, es la de la posición 2.
; ? (reemplazado-en (concatenada s t) 1 x), escrito como una
;   concatenación (ML-3.27: la posición está en s).
(concatenada (reemplazado-en s 1 x) t)
; (nube blanco nube estrella nube). Si la posición estuviera en t, habría que restarle el largo de s: (concatenada s (reemplazado-en t (- i (largo s)) x)).
; ? C (ML-3.30). El lado derecho de la propiedad del largo:
;   (largo (reemplazados nuevo viejo s)) = …
(largo s)
; 3: reemplazados cambia elementos, no agrega ni quita.
; ? C. El lado derecho de la propiedad de la concatenación:
;   (reemplazados nuevo viejo (concatenada s t)) = …, escrito con
;   concatenada y dos reemplazados.
(concatenada (reemplazados nuevo viejo s) (reemplazados nuevo viejo t))
; (sol luna sol estrella sol): reemplazar en cada parte y después concatenar. La respuesta (reemplazados nuevo viejo s) sola pierde la segunda parte.
; ? C. El lado derecho de la propiedad de reemplazar dos veces:
;   (reemplazados nuevo viejo (reemplazados nuevo viejo s)) = …
(reemplazados nuevo viejo s)
; (sol luna sol): después de la primera vez no queda ninguna nube, y la segunda no cambia nada. Vale también si nuevo es igual a viejo.
;;; predecir
; Las propiedades en 100 listas al azar no vacías, en cada posición.
(define listas (map (lambda (m) (cons 7 m)) (listas-al-azar 100 71)))
(equal? (map (lambda (m) (map (lambda (k) (map (lambda (j) (list-ref (reemplazado-en m k 'z) j)) (posiciones m))) (posiciones m))) listas)
        (map (lambda (m) (map (lambda (k) (map (lambda (j) (if (= j k) 'z (list-ref m j))) (posiciones m))) (posiciones m))) listas)) ; ⇒ #t
; A: en cada posición k de cada lista, el reemplazo cambia la k y deja las demás.
(equal? (map (lambda (m) (map (lambda (k) (reemplazado-en (reemplazado-en m k 'z) k 'w)) (posiciones m))) listas)
        (map (lambda (m) (map (lambda (k) (reemplazado-en m k 'w)) (posiciones m))) listas)) ; ⇒ #t
; B, la sobrescritura.
(equal? (map (lambda (m) (reemplazados 0 7 (concatenada m m))) listas)
        (map (lambda (m) (concatenada (reemplazados 0 7 m) (reemplazados 0 7 m))) listas)) ; ⇒ #t
; C, la concatenación, con cada lista consigo misma. Casos, no una demostración.
