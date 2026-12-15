; fuentes: ML-4.2, ML-4.10, ML-4.11, ML-4.12, ML-4.13
; Demostrar leyes de los conjuntos de la sección 3.8 por razonamiento
; ecuacional, sin inducción nueva: agregar nunca da el vacío, y leyes de
; la diferencia, de agregar con la unión y de agregar con la intersección.
; Las igualdades entre conjuntos son como conjuntos: con los mismos
; elementos, en cualquier orden.
;;; contexto
; El prototipo de los conjuntos como listas sin repetidos, de la sección
; 3.8 (ejercicio 3-8-16).
(define conjunto-vacio '())

; firma: a (conjunto-de a) -> booleano
(define (pertenece? x s)
  (cond ((null? s) #f)
        ((equal? (car s) x) #t)
        (else (pertenece? x (cdr s)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (if (null? a)
      b
      (agregado (car a) (union (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (or (null? a)
      (and (pertenece? (car a) b)
           (subconjunto? (cdr a) b))))

; Sin repetidos, el cardinal es el largo.
; firma: (conjunto-de a) -> natural
(define (cardinal s)
  (length s))

; conjuntos-iguales?, de la sección 3.8: cada uno incluido en el otro.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; Los testigos de las filas «escribir».
(define s '(2 5 8))
(define t '(5 9))
(define u '(8 9 4))
(define x 7)
(define y 8)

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
; Agregar nunca da el vacío (ML-4.2): (null? (agregado x s)) = #f, para
; todo x y todo conjunto s. Sin inducción: un caso por cada rama del if
; de agregado.
; opciones: definición de agregado, definición de pertenece?, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"Si x pertenece a s: (null? (agregado x s)) = (null? s)"                     ; ⇒ definición de agregado
; La primera rama del if: si x ya está, el conjunto queda igual.
"Si x pertenece a s: (null? s) = #f"                                         ; ⇒ definición de pertenece?
; Si s fuera '(), la primera cláusula de pertenece? daría #f; pero x pertenece a s, así que s no es vacía.
"Si x no pertenece a s: (null? (agregado x s)) = (null? s)"                  ; ⇒ no vale
; Si x no está, agregado no devuelve s sino (cons x s). Con s = '(), el lado derecho daría #t.
"Si x no pertenece a s: (null? (agregado x s)) = (null? (cons x s))"         ; ⇒ definición de agregado
; La segunda rama del if.
"(null? (cons x s)) = #f"                                                     ; ⇒ definición de null?
; null? es #t solo con la lista vacía, y un par nunca lo es (R5RS 6.3.2).
;;; clasificar
; Las ocho leyes de la diferencia de ML-4.10, mezcladas con otras que
; parecen leyes. Para cada igualdad, entre conjuntos, decir si vale para
; todos los conjuntos s, t y u.
; opciones: vale, no vale
"(diferencia s s) = '()"                                                      ; ⇒ vale
; Un elemento de s∖s tendría que estar en s y no estar en s.
"(interseccion '() s) = (diferencia '() s) = '()"                             ; ⇒ vale
; Las dos, por la primera cláusula de su cond.
"(union '() s) = (diferencia s '()) = s"                                      ; ⇒ vale
; La unión, por la primera rama de su if; la diferencia, porque nada pertenece a '().
"(diferencia s (interseccion t u)) = (union (diferencia s t) (diferencia s u))" ; ⇒ vale
; Una ley de De Morgan para conjuntos: la tercera tabla la demuestra.
"(diferencia s (interseccion t u)) = (interseccion (diferencia s t) (diferencia s u))" ; ⇒ no vale
; Con los testigos, el lado izquierdo es (2 5 8) y el derecho (2): falta lo que está en t o en u, pero no en los dos.
"(diferencia s (union t u)) = (diferencia (diferencia s t) u)"                ; ⇒ vale
; Quitar lo de t y lo de u, de una vez o de a uno.
"(diferencia s (union t u)) = (union (diferencia s t) (diferencia s u))"      ; ⇒ no vale
; Con los testigos, el lado izquierdo es (2) y el derecho tiene 2, 5 y 8: quitar la unión saca más.
"(interseccion s (diferencia t u)) = (diferencia (interseccion s t) u)"       ; ⇒ vale
; Los dos lados son lo que está en s y en t pero no en u.
"(diferencia (union s t) u) = (union (diferencia s u) (diferencia t u))"      ; ⇒ vale
; La diferencia distribuye por la izquierda sobre la unión.
"(diferencia (interseccion s t) u) = (interseccion (diferencia s u) (diferencia t u))" ; ⇒ vale
; Y sobre la intersección.
"(diferencia s t) = (diferencia t s)"                                         ; ⇒ no vale
; La diferencia no conmuta: con los testigos, (2 8) contra (9).
;;; clasificar
; La ley de De Morgan de ML-4.10:
;   (diferencia s (interseccion t u)) = (union (diferencia s t) (diferencia s u)).
; Dos conjuntos son iguales si tienen los mismos elementos: alcanza con
; ver que, para todo y, y pertenece a un lado si y solo si pertenece al
; otro. «Propiedad ya probada» son las leyes de la pertenencia de cada
; operación, que demuestran los ejercicios 6-8-05 (la de agregado) y 6-8-26
; (las demás):
;   (pertenece? y (union a b)) = (or (pertenece? y a) (pertenece? y b))
;   (pertenece? y (interseccion a b)) = (and (pertenece? y a) (pertenece? y b))
;   (pertenece? y (diferencia a b)) = (and (pertenece? y a) (not (pertenece? y b)))
;   (pertenece? y (agregado x a)) = (or (equal? x y) (pertenece? y a))
; «Aritmética» incluye las leyes de los booleanos: asociativa,
; distributiva y De Morgan para and, or y not.
; opciones: definición de agregado, definición de pertenece?, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (diferencia s (interseccion t u))) = (and (pertenece? y s) (not (pertenece? y (interseccion t u))))" ; ⇒ propiedad ya probada
; La ley de la pertenencia a una diferencia.
"(and (pertenece? y s) (not (pertenece? y (interseccion t u)))) = (and (pertenece? y s) (not (and (pertenece? y t) (pertenece? y u))))" ; ⇒ propiedad ya probada
; La ley de la pertenencia a una intersección, adentro del not.
"(not (and (pertenece? y t) (pertenece? y u))) = (and (not (pertenece? y t)) (not (pertenece? y u)))" ; ⇒ no vale
; De Morgan cambia el and por un or: no estar en los dos es no estar en alguno. Con y = 5, que está en t y no en u, el lado izquierdo es #t y el derecho #f.
"(and (pertenece? y s) (not (and (pertenece? y t) (pertenece? y u)))) = (and (pertenece? y s) (or (not (pertenece? y t)) (not (pertenece? y u))))" ; ⇒ aritmética
; La ley de De Morgan de los booleanos.
"(and (pertenece? y s) (or (not (pertenece? y t)) (not (pertenece? y u)))) = (or (and (pertenece? y s) (not (pertenece? y t))) (and (pertenece? y s) (not (pertenece? y u))))" ; ⇒ aritmética
; La distributiva del and sobre el or.
"(or (and (pertenece? y s) (not (pertenece? y t))) (and (pertenece? y s) (not (pertenece? y u)))) = (or (pertenece? y (diferencia s t)) (pertenece? y (diferencia s u)))" ; ⇒ propiedad ya probada
; La ley de la diferencia, dos veces, de derecha a izquierda.
"(or (pertenece? y (diferencia s t)) (pertenece? y (diferencia s u))) = (pertenece? y (union (diferencia s t) (diferencia s u)))" ; ⇒ propiedad ya probada
; La ley de la unión, de derecha a izquierda.
;;; clasificar
; Agregar y unir conmutan (ML-4.11):
;   (union (agregado x s) t) = (agregado x (union s t)), como conjuntos.
; Las mismas leyes de la pertenencia y las mismas reglas que en la tabla
; anterior, para un y cualquiera.
; opciones: definición de agregado, definición de pertenece?, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (union (agregado x s) t)) = (or (pertenece? y (agregado x s)) (pertenece? y t))" ; ⇒ propiedad ya probada
; La ley de la unión.
"(or (pertenece? y (agregado x s)) (pertenece? y t)) = (or (or (equal? x y) (pertenece? y s)) (pertenece? y t))" ; ⇒ propiedad ya probada
; La ley de agregado.
"(pertenece? y (union (agregado x s) t)) = (or (equal? x y) (pertenece? y s))" ; ⇒ no vale
; Se perdió t: y puede estar solo en t. Con y = 9, el lado izquierdo es #t y el derecho #f.
"(or (or (equal? x y) (pertenece? y s)) (pertenece? y t)) = (or (equal? x y) (or (pertenece? y s) (pertenece? y t)))" ; ⇒ aritmética
; La asociativa del or.
"(or (equal? x y) (or (pertenece? y s) (pertenece? y t))) = (or (equal? x y) (pertenece? y (union s t)))" ; ⇒ propiedad ya probada
; La ley de la unión, de derecha a izquierda.
"(or (equal? x y) (pertenece? y (union s t))) = (pertenece? y (agregado x (union s t)))" ; ⇒ propiedad ya probada
; La ley de agregado, de derecha a izquierda.
;;; clasificar
; Agregar y cortar (ML-4.12): si x no pertenece a t,
;   (interseccion (agregado x s) t) = (interseccion s t),
; y si x pertenece a t,
;   (interseccion (agregado x s) t) = (agregado x (interseccion s t)).
; Las cuatro primeras filas valen para los dos casos; después, cada fila
; dice en qué caso está.
; opciones: definición de agregado, definición de pertenece?, definición de null?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(pertenece? y (interseccion (agregado x s) t)) = (and (pertenece? y (agregado x s)) (pertenece? y t))" ; ⇒ propiedad ya probada
; La ley de la intersección.
"(and (pertenece? y (agregado x s)) (pertenece? y t)) = (and (or (equal? x y) (pertenece? y s)) (pertenece? y t))" ; ⇒ propiedad ya probada
; La ley de agregado.
"(and (or (equal? x y) (pertenece? y s)) (pertenece? y t)) = (or (and (equal? x y) (pertenece? y t)) (and (pertenece? y s) (pertenece? y t)))" ; ⇒ aritmética
; La distributiva del and sobre el or.
"(and (pertenece? y s) (pertenece? y t)) = (pertenece? y (interseccion s t))"   ; ⇒ propiedad ya probada
; La ley de la intersección, de derecha a izquierda.
"Si x no pertenece a t: (and (equal? x y) (pertenece? y t)) = #f"              ; ⇒ aritmética
; Si y es x, la segunda condición es (pertenece? x t), que es #f; si no, la primera es #f. Queda (or #f (pertenece? y (interseccion s t))), que es la pertenencia a (interseccion s t).
"Si x pertenece a t: (and (equal? x y) (pertenece? y t)) = (equal? x y)"       ; ⇒ aritmética
; Si y es x, la segunda condición es (pertenece? x t), que es #t. Queda (or (equal? x y) (pertenece? y (interseccion s t))), la pertenencia a (agregado x (interseccion s t)).
"Si x pertenece a t: (interseccion (agregado x s) t) = (interseccion s t)"     ; ⇒ no vale
; Si x está en t y no en s, el lado izquierdo lo tiene y el derecho no: con s = (2 5 8), t = (5 9) y 9 en lugar de x, (9 5) contra (5).
;;; escribir
; Con los testigos del contexto: s es (2 5 8), t es (5 9), u es (8 9 4),
; x es 7 e y es 8.
; ? El lado derecho de la ley de la pertenencia para
;   (pertenece? y (diferencia s (interseccion t u))), con pertenece?, and y
;   not, sin diferencia.
(and (pertenece? y s) (not (pertenece? y (interseccion t u))))
; 8 está en s y no en la intersección de t y u, que es (9): vale #t. Una respuesta que cambia la intersección por (and (not (pertenece? y t)) (not (pertenece? y u))) da #f, porque 8 está en u: es la fila «no vale» de De Morgan.
; ? La cantidad de elementos de s que no están en la intersección de t y u,
;   con cardinal.
(cardinal (diferencia s (interseccion t u)))
; 3: ninguno de s está en (9). Con la ley falsa, (interseccion (diferencia s t) (diferencia s u)), da 1.
; ? Como 7 no pertenece a t, la intersección de (agregado x s) y t según
;   ML-4.12, sin agregado.
(interseccion s t)
; (5): agregar 7 no cambia nada de lo que comparte con t.
;;; predecir
; Las leyes en 100 ternas de conjuntos al azar, con elementos de 0 a 9.
; conjunto-chico usa union con '() para quitar los repetidos.
(define (conjunto-chico l) (union (map (lambda (k) (remainder k 10)) l) '()))
(define ss (map conjunto-chico (listas-al-azar 100 25)))
(define ts (map conjunto-chico (listas-al-azar 100 26)))
(define us (map conjunto-chico (listas-al-azar 100 27)))
(define (en-todas? ley) (equal? (map ley ss ts us) (map (lambda (s) #t) ss)))
(en-todas? (lambda (s t u)
             (conjuntos-iguales? (diferencia s (interseccion t u))
                                 (union (diferencia s t) (diferencia s u))))) ; ⇒ #t
; La ley de De Morgan, en las 100 ternas.
(en-todas? (lambda (s t u)
             (let ((x (if (null? u) 0 (car u))))
               (and (not (null? (agregado x s)))
                    (conjuntos-iguales? (union (agregado x s) t)
                                        (agregado x (union s t))))))) ; ⇒ #t
; ML-4.2 y ML-4.11, con el primero de u como x (o 0, si u es vacío).
(en-todas? (lambda (s t u)
             (let ((x (if (null? u) 0 (car u))))
               (and (conjuntos-iguales? (interseccion (agregado x s) t)
                                        (if (pertenece? x t)
                                            (agregado x (interseccion s t))
                                            (interseccion s t)))
                    (conjuntos-iguales? (agregado x s)
                                        (agregado x (diferencia s (agregado x '())))))))) ; ⇒ #t
; ML-4.12, con sus dos casos, y ML-4.13. Ninguna falla en 100 ternas; las demuestran las tablas, que valen para todos los conjuntos.
