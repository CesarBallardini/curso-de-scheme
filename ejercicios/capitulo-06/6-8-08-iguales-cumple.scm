; fuentes: ML-3.75, ML-3.76, ML-3.77, ML-3.78, ML-3.79, ML-3.80, ML-3.81
; iguales?, del ejercicio 3-6-03, compara dos listas planas de átomos.
; Demostrar, por inducción sobre la lista s, que para todas las listas
; planas s y t:
; A. si s y t son la misma lista, (iguales? s t) es #t;
; B. si (iguales? s t) es #t, s y t son la misma lista;
; C. y juntando las dos, que (iguales? s t) = (equal? s t).
;;; contexto
; iguales?, del ejercicio 3-6-03.
; firma: (lista-de atomo) (lista-de atomo) -> booleano
(define (iguales? l1 l2)
  (cond ((and (null? l1) (null? l2)) #t)
        ((or (null? l1) (null? l2)) #f)
        ((eqv? (car l1) (car l2)) (iguales? (cdr l1) (cdr l2)))
        (else #f)))

; Los testigos de las filas «escribir»: s es (cons x r) y t es (cons y q).
(define x 'mate)
(define r '(1 te))
(define y 'mate)
(define q '(1 cafe))
(define s (cons x r))
(define t (cons y q))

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
; A (ML-3.75 y ML-3.76). Si s y t son la misma lista, (iguales? s t) es
; (iguales? s s): basta demostrar (iguales? s s) = #t, por inducción sobre
; s. El caso base, s = '(), y el paso, s = (cons x r), con la hipótesis
; inductiva (iguales? r r) = #t.
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de iguales?, definición de eqv?, definición de equal?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(iguales? '() '()) = #t"                                 ; ⇒ definición de iguales?
; La primera cláusula del cond: las dos vacías. Es el caso base (ML-3.75).
"(eqv? x x) = #t"                                         ; ⇒ definición de eqv?
; eqv? de un átomo consigo mismo es #t (R5RS 6.1).
"(iguales? (cons x r) (cons x r)) = (iguales? r r)"       ; ⇒ definición de iguales?
; Ninguna es vacía, y los primeros son eqv?: la tercera cláusula sigue con los restos.
"(iguales? (cons x r) (cons y q)) = (iguales? r q)"       ; ⇒ no vale
; Saltea la comparación de los primeros: con x = mate e y = te, la izquierda es #f aunque los restos sean iguales.
"(iguales? r r) = #t"                                     ; ⇒ hipótesis inductiva
; La pregunta sobre el resto, que la hipótesis responde. Con esto termina el paso (ML-3.76).
;;; clasificar
; A (ML-3.77). Las partes de la demostración de A. Elegir qué es cada
; afirmación.
; opciones: caso base, hipótesis inductiva, lo que prueba el paso, conclusión
"(iguales? '() '()) = #t"                                 ; ⇒ caso base
; La propiedad para la lista vacía.
"(iguales? r r) = #t"                                     ; ⇒ hipótesis inductiva
; La propiedad para el resto, que se supone.
"(iguales? (cons x r) (cons x r)) = #t"                   ; ⇒ lo que prueba el paso
; La propiedad para la lista armada con un cons.
"Para todas las listas planas s y t, si s y t son la misma lista, (iguales? s t) = #t" ; ⇒ conclusión
; Por inducción, (iguales? s s) es #t para toda s; y si t es la misma lista que s, se puede poner en su lugar.
;;; clasificar
; B (ML-3.78). El caso base de la recíproca, s = '(): si
; (iguales? '() t) es #t, t es '().
; Elegir lo que justifica cada afirmación, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de iguales?, definición de eqv?, definición de equal?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(iguales? '() t) = (null? t)"                            ; ⇒ definición de iguales?
; Las dos primeras cláusulas: con l1 vacía, #t si l2 también lo es, y #f si no.
"(iguales? '() t) = #t"                                   ; ⇒ no vale
; Vale solo si t es vacía: (iguales? '() '(a)) es #f.
"Si (iguales? '() t) es #t, t es '()"                     ; ⇒ propiedad ya probada
; Por la primera fila, (null? t) es #t; y una lista con null? verdadero es la vacía (sección 3.1).
;;; clasificar
; B (ML-3.79). El paso de la recíproca: s = (cons x r) y
; (iguales? s t) es #t. La hipótesis inductiva habla de r y de toda
; lista q: si (iguales? r q) es #t, (equal? r q) es #t.
; Elegir lo que justifica cada afirmación, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de iguales?, definición de eqv?, definición de equal?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"Si t es '(), (iguales? (cons x r) t) = #f"               ; ⇒ definición de iguales?
; La segunda cláusula: una vacía y la otra no. Entonces t no es vacía: es (cons y q).
"(iguales? (cons x r) (cons y q)) = (and (eqv? x y) (iguales? r q))" ; ⇒ definición de iguales?
; Las dos últimas cláusulas: si los primeros son eqv?, la respuesta es la de los restos; si no, #f.
"Si (iguales? r q) es #t, (equal? r q) es #t"             ; ⇒ hipótesis inductiva
; Con q, el resto de t: por eso la hipótesis tiene que valer para toda lista q, no para una fija.
"Si (eqv? x y) es #t, (equal? x y) es #t"                 ; ⇒ definición de equal?
; equal? compara los átomos con eqv? (R5RS 6.1).
"Si (iguales? r q) es #t, (equal? (cons x r) (cons y q)) es #t" ; ⇒ no vale
; Falta que los primeros sean iguales: con x = mate, y = te y r = q, los restos coinciden y las listas no.
"Si (equal? x y) y (equal? r q), (equal? (cons x r) (cons y q)) es #t" ; ⇒ definición de equal?
; equal? compara dos pares por el car y por el cdr.
;;; clasificar
; B (ML-3.80). Las partes de la demostración de la recíproca. Elegir qué
; es cada afirmación.
; opciones: caso base, hipótesis inductiva, lo que prueba el paso, conclusión
"Para toda lista t: si (iguales? '() t) es #t, (equal? '() t) es #t" ; ⇒ caso base
; La propiedad para s = '().
"Para toda lista q: si (iguales? r q) es #t, (equal? r q) es #t" ; ⇒ hipótesis inductiva
; La propiedad para el resto r, con la segunda lista cualquiera.
"Para toda lista t: si (iguales? (cons x r) t) es #t, (equal? (cons x r) t) es #t" ; ⇒ lo que prueba el paso
; La propiedad para s armada con un cons.
"Para todas las listas planas s y t: si (iguales? s t) es #t, s y t son la misma lista" ; ⇒ conclusión
; Por inducción sobre s, con t cualquiera en cada caso.
;;; clasificar
; C (ML-3.81). Juntar las dos direcciones. Decir si cada frase es
; verdadera o falsa.
; opciones: verdadera, falsa
"Con A y B, (iguales? s t) es #t exactamente cuando s y t son la misma lista, y por eso es igual a (equal? s t)." ; ⇒ verdadera
; A da una dirección y B la otra; como iguales? siempre devuelve un booleano, cuando no es #t es #f.
"Para que iguales? sea correcta alcanza con A." ; ⇒ falsa
; Una función que siempre devuelve #t cumple A, y no compara nada.
"Para que iguales? sea correcta alcanza con B." ; ⇒ falsa
; Una función que siempre devuelve #f cumple B: nunca dice #t.
"La demostración vale también para listas de listas, como ((1 2) 3)." ; ⇒ falsa
; Usa que eqv? reconoce átomos iguales. Dos listas (1 2) armadas por separado no son eqv?, y iguales? las declara distintas: por eso la sección 3.6 tiene equal?.
;;; escribir
; Con los testigos del contexto: x e y son mate, r es (1 te), q es
; (1 cafe), s es (cons x r) y t es (cons y q).
; ? (iguales? s t), escrito con and, eqv? e iguales? sobre los restos.
(and (eqv? x y) (iguales? r q))
; Los primeros son eqv?, y la respuesta es la de los restos: #f, porque te no es cafe.
; ? Una lista, escrita citada, con la que (iguales? s ...) daría #t.
'(mate 1 te)
; Por A, la única es la misma lista s. '(mate 1 cafe), que es t, da #f.
;;; predecir
; Las dos direcciones en 200 pares de listas al azar, de ceros y unos para
; que haya pares iguales, y cada lista consigo misma.
(define primeras (map (lambda (l) (map (lambda (k) (remainder k 2)) l)) (listas-al-azar 200 33)))
(define segundas (map (lambda (l) (map (lambda (k) (remainder k 2)) l)) (listas-al-azar 200 34)))
(equal? (map iguales? primeras segundas) (map equal? primeras segundas)) ; ⇒ #t
; C, en 200 pares: iguales? y equal? coinciden.
(equal? (map (lambda (l) (iguales? l l)) primeras) (map (lambda (l) #t) primeras)) ; ⇒ #t
; A, en 200 listas. Son casos: la demostración, en cambio, no depende de cuáles se prueben.
