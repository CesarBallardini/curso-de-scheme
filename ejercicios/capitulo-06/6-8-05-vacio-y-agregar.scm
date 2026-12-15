; fuentes: ML-4.30, ML-4.31, ML-4.32, ML-4.21
; Con los conjuntos como listas sin repetidos de la sección 3.8, demostrar
; que para todos los datos x e y, todo conjunto s y toda lista l:
; A. (pertenece? y conjunto-vacio) = #f, y (null? (agregado x s)) = #f;
; B. (pertenece? y (agregado x s)) = (or (equal? x y) (pertenece? y s));
; C. (pertenece? y (conjunto-de-elementos l)) = (pertenece? y l), por
;    inducción sobre l.
;;; contexto
; pertenece?, conjunto-vacio y agregado, del ejemplo 3-8-conjuntos.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define conjunto-vacio '())

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; conjunto-de-elementos: el conjunto de los elementos de una lista,
; agregándolos de a uno desde el último.
; firma: (lista-de a) -> (conjunto-de a)
(define (conjunto-de-elementos l)
  (if (null? l)
      conjunto-vacio
      (agregado (car l) (conjunto-de-elementos (cdr l)))))

; Los testigos de las filas «escribir»: en C, l es (cons x r).
(define x 'luna)
(define y 'nube)
(define s '(sol luna))
(define r '(nube sol nube))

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
; A. Nada pertenece al vacío, y agregar nunca da el vacío. Sin inducción:
; dos casos, según el if de agregado. La propiedad ya probada es la de la
; primera fila: nada pertenece a '().
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de pertenece?, definición de conjunto-vacio, definición de agregado, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y '()) = #f"                                 ; ⇒ definición de pertenece?
; La primera cláusula del cond: en la lista vacía no hay nada que comparar.
"(pertenece? y conjunto-vacio) = (pertenece? y '())"      ; ⇒ definición de conjunto-vacio
; El conjunto vacío es la lista vacía.
"Si (pertenece? x s) es #f: (null? (agregado x s)) = (null? (cons x s))" ; ⇒ definición de agregado
; La rama falsa del if de agregado: x se pone adelante.
"(null? (cons x s)) = #f"                                 ; ⇒ definición de null?
; null? responde #t solo con la lista vacía, y un par no lo es.
"Si (pertenece? x s) es #t: (agregado x s) = (cons x s)"  ; ⇒ no vale
; En ese caso agregado devuelve s tal cual, sin repetir x: con x = luna y s = (sol luna), (sol luna), no (luna sol luna).
"Si (pertenece? x s) es #t: (null? (agregado x s)) = (null? s)" ; ⇒ definición de agregado
; La rama verdadera del if de agregado.
"Si (pertenece? x s) es #t: (null? s) = #f"               ; ⇒ propiedad ya probada
; Si s fuera '(), x no pertenecería, por la primera fila. Entonces s no es la vacía.
;;; clasificar
; B. La pertenencia a un conjunto agrandado. Sin inducción: dos casos,
; según el if de agregado, y en uno de ellos dos más, según si x es y.
; La propiedad ya probada es la sustitución de iguales de la sección 2.7:
; si x es igual a y, (pertenece? y s) es (pertenece? x s). «aritmética»
; incluye las cuentas con booleanos, como (or #t p) = #t.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de pertenece?, definición de agregado, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (cons x s)) = (or (equal? x y) (pertenece? y s))" ; ⇒ definición de pertenece?
; Las dos últimas cláusulas del cond, con car igual a x y cdr igual a s: #t si x es igual a y, y si no, la pregunta sobre s.
"Si (pertenece? x s) es #f: (pertenece? y (agregado x s)) = (pertenece? y (cons x s))" ; ⇒ definición de agregado
; La rama falsa del if. Con la fila anterior, este caso termina.
"Si (pertenece? x s) es #t: (pertenece? y (agregado x s)) = (pertenece? y s)" ; ⇒ definición de agregado
; La rama verdadera del if: agregado devuelve s.
"Si (pertenece? x s) es #t y (equal? x y) es #t: (pertenece? y s) = #t" ; ⇒ propiedad ya probada
; y es igual a x, y x pertenece a s.
"Si (equal? x y) es #t: #t = (or (equal? x y) (pertenece? y s))" ; ⇒ aritmética
; (or #t p) es #t.
"Si (equal? x y) es #f: (pertenece? y s) = (or (equal? x y) (pertenece? y s))" ; ⇒ aritmética
; (or #f p) es p.
"(pertenece? y (agregado x s)) = (pertenece? y s)"        ; ⇒ no vale
; Sin la condición del caso, falla cuando y es x y x no estaba: (pertenece? 'luna (agregado 'luna '(sol))) es #t, y (pertenece? 'luna '(sol)), #f.
;;; clasificar
; C. La conversión conserva la pertenencia, por inducción sobre l: el caso
; base, l = '(), y el paso, l = (cons x r), con la hipótesis inductiva
;   (pertenece? y (conjunto-de-elementos r)) = (pertenece? y r).
; La propiedad ya probada es la de B.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de conjunto-de-elementos, definición de pertenece?, definición de agregado, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (conjunto-de-elementos '())) = (pertenece? y conjunto-vacio)" ; ⇒ definición de conjunto-de-elementos
; La primera rama del if; conjunto-vacio es '(), y con A el caso base termina: los dos lados son #f.
"(pertenece? y (conjunto-de-elementos (cons x r))) = (pertenece? y (agregado x (conjunto-de-elementos r)))" ; ⇒ definición de conjunto-de-elementos
; El paso: la segunda rama del if, con car x y cdr r.
"(conjunto-de-elementos (cons x r)) = (cons x (conjunto-de-elementos r))" ; ⇒ no vale
; Si x ya está en r, agregado no lo repite: con x = nube, (conjunto-de-elementos (cons 'nube r)) es (sol nube), y (cons 'nube (conjunto-de-elementos r)) es (nube sol nube).
"(pertenece? y (agregado x (conjunto-de-elementos r))) = (or (equal? x y) (pertenece? y (conjunto-de-elementos r)))" ; ⇒ propiedad ya probada
; La ley de B, con s igual a (conjunto-de-elementos r), que es un conjunto.
"(or (equal? x y) (pertenece? y (conjunto-de-elementos r))) = (or (equal? x y) (pertenece? y r))" ; ⇒ hipótesis inductiva
; La pregunta sobre el resto, reemplazada por lo que la hipótesis dice que vale.
"(or (equal? x y) (pertenece? y r)) = (pertenece? y (cons x r))" ; ⇒ definición de pertenece?
; Las dos últimas cláusulas del cond, leídas de derecha a izquierda: es la primera fila de B.
"(pertenece? y (conjunto-de-elementos (cons x r))) = (pertenece? y (cons x r))" ; ⇒ no vale
; Como paso no vale: es lo que se quiere demostrar para (cons x r), y la hipótesis solo lo da para r. Es circular.
;;; escribir
; Con los testigos del contexto: x es luna, y es nube, s es (sol luna) y r
; es (nube sol nube).
; ? (agregado x s), como lista citada.
'(sol luna)
; luna ya está en s, y agregado devuelve s sin cambios. La respuesta (luna sol luna) repite luna: así agrega la primera representación de la sección 3.8, la que admite repetidos.
; ? (conjunto-de-elementos r), como lista citada.
'(sol nube)
; Se agrega desde el último: nube a la vacía, (nube); sol, (sol nube); nube otra vez, que ya está. La respuesta (nube sol) tiene los mismos elementos en otro orden: es el mismo conjunto, pero no la misma lista.
; ? (conjunto-de-elementos (cons x r)), escrito con agregado y
;   (conjunto-de-elementos r).
(agregado x (conjunto-de-elementos r))
; La definición, con car x y cdr r: (luna sol nube). (cons x (conjunto-de-elementos r)) da lo mismo aquí, porque luna no está en r; con x = nube no.
;;; predecir
; Las propiedades en 200 listas al azar con números de 0 a 4, para que
; haya repetidos, y con y y x entre 0 y 5.
(define listas (map (lambda (l) (map (lambda (k) (remainder k 5)) l))
                    (listas-al-azar 200 61)))
(define conjuntos (map conjunto-de-elementos listas))
(define datos '(0 1 2 3 4 5))
(equal? (map (lambda (s) (null? (agregado 3 s))) conjuntos)
        (map (lambda (s) #f) conjuntos))                 ; ⇒ #t
; A: agregar 3 a cada conjunto nunca dio el vacío.
(equal? (map (lambda (s) (map (lambda (x) (map (lambda (y) (pertenece? y (agregado x s))) datos)) datos)) conjuntos)
        (map (lambda (s) (map (lambda (x) (map (lambda (y) (or (equal? x y) (pertenece? y s))) datos)) datos)) conjuntos)) ; ⇒ #t
; B: los dos lados coinciden para cada conjunto, cada x y cada y.
(equal? (map (lambda (l) (map (lambda (y) (pertenece? y (conjunto-de-elementos l))) datos)) listas)
        (map (lambda (l) (map (lambda (y) (pertenece? y l)) datos)) listas)) ; ⇒ #t
; C: coinciden para cada lista y cada y. Son 200 listas, no todas: la demostración, en cambio, no depende de qué listas se prueben.
