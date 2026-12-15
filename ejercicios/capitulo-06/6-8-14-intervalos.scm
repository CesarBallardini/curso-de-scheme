; fuentes: ML-3.57
; Demostrar por inducción:
;   A. para todos los enteros m y n con m <= n + 1,
;      (largo (intervalo m n)) = (+ (- n m) 1);
;   B. para todos los enteros k, m y n con k <= m + 1 y m <= n,
;      (concatenada (intervalo k m) (intervalo (+ m 1) n)) = (intervalo k n);
;   C. para todas las listas de números a y b,
;      (largo (mezcla a b)) = (+ (largo a) (largo b)).
;;; contexto
; intervalo y mezcla, de la sección 3.6; largo, de la sección 3.1;
; concatenada, de la sección 3.3.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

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

; Los testigos de las filas «escribir». Para A y B: k = 2, m = 4, n = 7.
(define k 2)
(define m 4)
(define n 7)
; Para C, en el paso: a es (cons x r), b es (cons y s), y x <= y.
(define x 1)
(define r '(4 6))
(define y 3)
(define s '(5 8 9))

; vale-hasta?, del ejemplo 6-8-naturales, y listas-al-azar, del ejemplo
; 6-8-listas, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))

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
; A, caso base: el intervalo vacío, m = n + 1. La inducción va sobre el
; natural n - m + 1, la cantidad de enteros de m a n. Elegir lo que
; justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de intervalo, definición de largo, definición de concatenada, definición de mezcla, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (intervalo m n)) = (largo '())"                                  ; ⇒ definición de intervalo
; La primera rama del if de intervalo, porque m = n + 1 es mayor que n.
"(largo '()) = 0"                                                        ; ⇒ definición de largo
; La primera rama del if de largo.
"0 = (+ (- n m) 1)"                                                      ; ⇒ aritmética
; Con m = n + 1, n - m es -1, y -1 + 1 es 0.
"(largo (intervalo m n)) = (- n m)"                                      ; ⇒ no vale
; Con m = n + 1, n - m es -1, y un largo nunca es negativo. Es la fórmula de MacLennan, cuyo intervalo de m a n no incluye a n; el de la sección 3.6 sí lo incluye, y tiene uno más.
;;; clasificar
; A, paso: m <= n, y la hipótesis inductiva para el intervalo que empieza
; en m + 1, que tiene un entero menos:
;   (largo (intervalo (+ m 1) n)) = (+ (- n (+ m 1)) 1).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de intervalo, definición de largo, definición de concatenada, definición de mezcla, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (intervalo m n)) = (largo (cons m (intervalo (+ m 1) n)))"      ; ⇒ definición de intervalo
; La segunda rama del if de intervalo, porque m no es mayor que n.
"(largo (cons m (intervalo (+ m 1) n))) = (+ 1 (largo (intervalo (+ m 1) n)))" ; ⇒ definición de largo
; La segunda rama del if de largo: uno más que el largo del cdr.
"(+ 1 (largo (intervalo (+ m 1) n))) = (+ 1 (+ (- n m) 1))"             ; ⇒ no vale
; Usa la propiedad para el intervalo que empieza en m, que es lo que se quiere demostrar; la hipótesis habla del que empieza en m + 1. Con m = 4 y n = 7 da 5, uno de más.
"(+ 1 (largo (intervalo (+ m 1) n))) = (+ 1 (+ (- n (+ m 1)) 1))"       ; ⇒ hipótesis inductiva
; La llamada que empieza en m + 1, reemplazada por lo que la hipótesis dice que vale.
"(+ 1 (+ (- n (+ m 1)) 1)) = (+ (- n m) 1)"                              ; ⇒ aritmética
; 1 + (n - m - 1) + 1 es n - m + 1.
;;; clasificar
; B, paso: k <= m, y la hipótesis inductiva para el primer tramo que
; empieza en k + 1, que tiene un entero menos:
;   (concatenada (intervalo (+ k 1) m) (intervalo (+ m 1) n)) = (intervalo (+ k 1) n).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de intervalo, definición de largo, definición de concatenada, definición de mezcla, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada (intervalo k m) (intervalo (+ m 1) n)) = (concatenada (cons k (intervalo (+ k 1) m)) (intervalo (+ m 1) n))" ; ⇒ definición de intervalo
; La segunda rama del if de intervalo, porque k no es mayor que m.
"(concatenada (cons k (intervalo (+ k 1) m)) (intervalo (+ m 1) n)) = (cons k (concatenada (intervalo (+ k 1) m) (intervalo (+ m 1) n)))" ; ⇒ definición de concatenada
; La segunda rama del if de concatenada: el car del primer tramo es k.
"(cons k (concatenada (intervalo (+ k 1) m) (intervalo (+ m 1) n))) = (cons k (intervalo (+ k 1) n))" ; ⇒ hipótesis inductiva
; El primer tramo que empieza en k + 1, pegado al segundo, da el intervalo de k + 1 a n.
"(cons k (intervalo (+ k 1) n)) = (intervalo k n)"                       ; ⇒ definición de intervalo
; La segunda rama del if de intervalo, leída de derecha a izquierda: vale porque k <= m <= n, así que k no es mayor que n.
"(concatenada (intervalo k m) (intervalo (+ m 1) n)) = (concatenada (intervalo k m) (intervalo m n))" ; ⇒ no vale
; El segundo tramo empieza en m + 1, no en m: con m, el entero m aparecería dos veces. Con los testigos, (2 3 4 4 5 6 7) frente a (2 3 4 5 6 7).
;;; clasificar
; C, paso: las dos listas no vacías, a = (cons x r) y b = (cons y s), con
; x <= y. La inducción va sobre el natural (+ (largo a) (largo b)), y la
; hipótesis inductiva vale para cualquier par de listas cuyos largos suman
; uno menos; en particular, para r y (cons y s):
;   (largo (mezcla r (cons y s))) = (+ (largo r) (largo (cons y s))).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de intervalo, definición de largo, definición de concatenada, definición de mezcla, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (mezcla (cons x r) (cons y s))) = (largo (cons x (mezcla r (cons y s))))" ; ⇒ definición de mezcla
; La tercera cláusula del cond: ninguna lista es vacía, y x <= y.
"(largo (cons x (mezcla r (cons y s)))) = (+ 1 (largo (mezcla r (cons y s))))" ; ⇒ definición de largo
; La segunda rama del if de largo.
"(+ 1 (largo (mezcla r (cons y s)))) = (+ 1 (+ (largo r) (largo s)))"  ; ⇒ no vale
; Se perdió y: la mezcla sigue con la segunda lista entera, (cons y s), no con s. Con los testigos, 6 en lugar de 7.
"(+ 1 (largo (mezcla r (cons y s)))) = (+ 1 (+ (largo r) (largo (cons y s))))" ; ⇒ hipótesis inductiva
; Los largos de r y de (cons y s) suman uno menos que los de a y b: la hipótesis los cubre.
"(+ 1 (+ (largo r) (largo (cons y s)))) = (+ (+ 1 (largo r)) (largo (cons y s)))" ; ⇒ aritmética
; La asociatividad de la suma.
"(+ (+ 1 (largo r)) (largo (cons y s))) = (+ (largo (cons x r)) (largo (cons y s)))" ; ⇒ definición de largo
; La segunda rama del if de largo, de derecha a izquierda.
;;; escribir
; Con los testigos del contexto: k = 2, m = 4, n = 7; x = 1, r = (4 6),
; y = 3 y s = (5 8 9).
; ? El largo de (intervalo m n), escrito solo con m, n y aritmética.
(+ (- n m) 1)
; Los enteros 4, 5, 6 y 7: son 4. Una respuesta con (- n m) da 3, que cuenta los saltos entre uno y el siguiente, no los enteros.
; ? Lo que queda de (+ 1 (largo (intervalo (+ m 1) n))) después de aplicar
;   la hipótesis inductiva de A.
(+ 1 (+ (- n (+ m 1)) 1))
; 1 + (7 - 5 + 1) = 4. Una respuesta con m en lugar de m + 1 da 5.
; ? El elemento de la posición 2 de (intervalo m n), escrito con m.
(+ m 2)
; El intervalo empieza en m y sube de a uno: la posición 2, contando desde 0, es m + 2 = 6. Una respuesta que cuenta desde 1, (+ m 1), da 5.
; ? El intervalo que se concatena a (intervalo k m) para obtener
;   (intervalo k n).
(intervalo (+ m 1) n)
; (5 6 7): empieza justo después de m. Con (intervalo m n), el 4 queda repetido.
; ? Lo que queda de (+ 1 (largo (mezcla r (cons y s)))) después de aplicar
;   la hipótesis inductiva de C.
(+ 1 (+ (largo r) (largo (cons y s))))
; 1 + 2 + 4 = 7, la suma de los largos de a y b. Una respuesta que olvida y da 6.
;;; predecir
; A, en todos los pares de enteros m y n de -10 a 10, con la fórmula que
; vale también cuando el intervalo es vacío.
(vale-hasta? (lambda (i) (vale-hasta? (lambda (j) (= (largo (intervalo (- i 10) (- j 10))) (max 0 (+ (- j i) 1)))) 20)) 20) ; ⇒ #t
; 441 pares, y ninguno falla; la demostración de A cubre los infinitos pares con m <= n + 1, y la fórmula con max agrega los demás, donde el intervalo es vacío.
; B, en todos los tramos de 0 a i y de i + 1 a i + j, con i y j de 0 a 12.
(vale-hasta? (lambda (i) (vale-hasta? (lambda (j) (equal? (concatenada (intervalo 0 i) (intervalo (+ i 1) (+ i j))) (intervalo 0 (+ i j)))) 12)) 12) ; ⇒ #t
; 169 casos, todos con k = 0: la demostración vale para cualquier k.
; C, en 200 pares de listas al azar, ordenadas antes de mezclarlas.
(define primeras (map (lambda (l) (sort l <)) (listas-al-azar 200 15)))
(define segundas (map (lambda (l) (sort l <)) (listas-al-azar 200 16)))
(equal? (map (lambda (u v) (largo (mezcla u v))) primeras segundas)
        (map (lambda (u v) (+ (largo u) (largo v))) primeras segundas)) ; ⇒ #t
; Coinciden en los 200 pares; eso no demuestra nada sobre el par 201, y la demostración de C sí.
