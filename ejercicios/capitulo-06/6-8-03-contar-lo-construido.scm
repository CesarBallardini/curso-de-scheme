; fuentes: CA-7.39, CA-7.43, ML-2.27
; A. Demostrar, por inducción sobre n, que para todo dato x y todo natural n
;   (largo (copias x n)) = n.
; B. Demostrar, por inducción sobre n, que copias-de-a-dos arma 2n copias:
;   (copias-de-a-dos x n) = (copias x (* 2 n)).
; C. Decir por qué una cantidad finita de cdr llega a la lista vacía.
;;; contexto
; largo, de la sección 3.1, y copias, del ejemplo 3-6-repetida.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: a natural -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; copias-de-a-dos: la lista de 2n copias de x, armada de a dos por vuelta.
; firma: a natural -> (lista-de a)
(define (copias-de-a-dos x n)
  (if (= n 0)
      '()
      (cons x (cons x (copias-de-a-dos x (- n 1))))))

; Los testigos de las filas «escribir»: el paso, con x = eco y n = 3.
(define x 'eco)
(define n 3)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; A. Las partes de la demostración de (largo (copias x n)) = n. Elegir qué
; es cada afirmación.
; opciones: caso base, hipótesis inductiva, lo que prueba el paso, conclusión
"(largo (copias x 0)) = 0"                                ; ⇒ caso base
; La propiedad para el natural más chico, 0, con x cualquiera.
"(largo (copias x (- n 1))) = (- n 1)"                    ; ⇒ hipótesis inductiva
; La propiedad para n − 1: se supone, para usarla en el paso.
"(largo (copias x n)) = n, con n mayor que 0"             ; ⇒ lo que prueba el paso
; La propiedad para n, a partir de la de n − 1.
"Para todo dato x y todo natural n, (largo (copias x n)) = n" ; ⇒ conclusión
; Con el caso base y el paso, vale para 0, 1, 2 y así para todo natural.
;;; clasificar
; A. El caso base, n = 0, y el paso, n mayor que 0, con la hipótesis
; inductiva (largo (copias x (- n 1))) = (- n 1). Elegir lo que justifica
; cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de copias, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (copias x 0)) = (largo '())"                      ; ⇒ definición de copias
; La primera rama del if de copias: con n = 0, la lista vacía.
"(largo '()) = 0"                                         ; ⇒ definición de largo
; La primera rama del if de largo. Con esto termina el caso base.
"(largo (copias x n)) = (largo (cons x (copias x (- n 1))))" ; ⇒ definición de copias
; El paso: la segunda rama del if de copias, porque n no es 0.
"(largo (cons x (copias x (- n 1)))) = (+ 1 (largo (copias x (- n 1))))" ; ⇒ definición de largo
; La segunda rama del if de largo: el cdr de (cons x …) es la lista de n − 1 copias.
"(+ 1 (largo (copias x (- n 1)))) = (+ 1 (largo (copias x n)))" ; ⇒ no vale
; Cambia n − 1 por n: es otra lista, una copia más larga. La hipótesis habla de n − 1 copias, y no hay que tocar el argumento.
"(+ 1 (largo (copias x (- n 1)))) = (+ 1 (- n 1))"        ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por lo que la hipótesis dice que vale.
"(+ 1 (- n 1)) = n"                                       ; ⇒ aritmética
; 1 + (n − 1) es n.
;;; clasificar
; B. El caso base, n = 0, y el paso, n mayor que 0, con la hipótesis
; inductiva (copias-de-a-dos x (- n 1)) = (copias x (* 2 (- n 1))).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de copias-de-a-dos, definición de copias, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(copias-de-a-dos x 0) = '()"                             ; ⇒ definición de copias-de-a-dos
; La primera rama del if de copias-de-a-dos.
"'() = (copias x 0)"                                      ; ⇒ definición de copias
; La primera rama del if de copias, leída de derecha a izquierda.
"(copias x 0) = (copias x (* 2 0))"                       ; ⇒ aritmética
; 2 · 0 es 0. Con esto termina el caso base.
"(copias-de-a-dos x n) = (cons x (cons x (copias-de-a-dos x (- n 1))))" ; ⇒ definición de copias-de-a-dos
; El paso: la segunda rama del if, porque n no es 0.
"(cons x (cons x (copias-de-a-dos x (- n 1)))) = (cons x (cons x (copias x (* 2 (- n 1)))))" ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por lo que la hipótesis dice que vale.
"(cons x (cons x (copias x (* 2 (- n 1))))) = (cons x (cons x (copias x (- (* 2 n) 2))))" ; ⇒ aritmética
; 2 · (n − 1) es 2n − 2.
"(cons x (cons x (copias x (- (* 2 n) 2)))) = (cons x (copias x (- (* 2 n) 1)))" ; ⇒ definición de copias
; La segunda rama de copias, de derecha a izquierda, con 2n − 1, que no es 0: (copias x (- (* 2 n) 1)) es x delante de 2n − 2 copias.
"(cons x (cons x (copias x (- (* 2 n) 2)))) = (copias x (- (* 2 n) 1))" ; ⇒ no vale
; Se perdió una x: la izquierda tiene 2 + (2n − 2) = 2n elementos, y la derecha 2n − 1.
"(cons x (copias x (- (* 2 n) 1))) = (copias x (* 2 n))"  ; ⇒ definición de copias
; Otra vez la segunda rama de copias, de derecha a izquierda, con 2n, que no es 0.
"(copias-de-a-dos x n) = (copias x (* 2 n))"              ; ⇒ no vale
; Como paso, no vale: es lo que se quiere demostrar para n, y la hipótesis solo lo da para n − 1. Es circular.
;;; clasificar
; C. Una lista finita es la vacía o el cons de un dato y una lista finita.
; ¿Por qué aplicar cdr una cantidad finita de veces llega a '()? Decir si
; cada frase es verdadera o falsa.
; opciones: verdadera, falsa
"Toda lista finita se arma desde '() con una cantidad finita de cons, tantos como su largo." ; ⇒ verdadera
; Es la gramática de las listas de la sección 3.1, y lo que se demostró en A para copias: el largo cuenta los cons.
"Cada cdr deshace el último cons que se hizo: el resto tiene un elemento menos." ; ⇒ verdadera
; El cdr de (cons x r) es r, y el largo de r es uno menos que el de (cons x r).
"Por inducción sobre la lista: '() llega en 0 cdr, y si r llega a '() en k cdr, (cons x r) llega en k + 1." ; ⇒ verdadera
; La demostración de la pregunta, con la forma de las de la sección: el caso base es '() y la hipótesis es sobre el resto.
"Si una lista finita no llegó a '() después de 1000 cdr, puede ser que no llegue nunca." ; ⇒ falsa
; Llega después de exactamente (largo l) cdr, sea cual sea ese natural: no hay un tope fijo, pero tampoco una lista finita que no llegue.
"El flujo de los naturales de la sección 6.3 también llega a la vacía, si se le aplica cola suficientes veces." ; ⇒ falsa
; Un flujo infinito no se arma con una cantidad finita de pasos: cada cola es otro flujo infinito.
"Una lista circular, cuyo último par apunta de nuevo al primero, llega a '() con suficientes cdr." ; ⇒ falsa
; No se puede armar con cons sin mutación (haría falta set-cdr!, fuera de la Parte I), y si existiera, los cdr volverían al principio sin fin.
"Con el par impropio (1 2 . 3), dos cdr llegan a '()." ; ⇒ falsa
; Dos cdr llegan a 3, que no es '(): ese par no es una lista, porque no termina en la vacía.
;;; escribir
; Con los testigos del contexto: x es eco y n es 3.
; ? Lo que queda de (largo (copias x n)) después de aplicar la definición
;   de copias y la de largo, con la llamada recursiva todavía sin
;   reemplazar.
(+ 1 (largo (copias x (- n 1))))
; Es el renglón del paso antes de la hipótesis: con n = 3, 1 + 2 = 3. Una respuesta que deja (largo (copias x n)) también da 3: Verificar no ve la forma, solo el valor.
; ? Lo que la hipótesis inductiva de B dice que vale
;   (copias-de-a-dos x (- n 1)), escrito con copias.
(copias x (* 2 (- n 1)))
; Cuatro ecos. Una respuesta con (copias x (- n 1)) da solo dos: olvida que cada vuelta pone dos copias.
; ? La lista que queda después de aplicar cdr tres veces a
;   (copias-de-a-dos x n), escrita con copias.
(copias x (- (* 2 n) 3))
; Cada cdr saca una copia: de 2n = 6 quedan 3, (eco eco eco). Una respuesta con (copias x (- n 3)) cuenta las vueltas y no las copias: da ().
;;; predecir
; Las dos propiedades, comprobadas en los naturales de 0 a 100.
(vale-hasta? (lambda (k) (= (largo (copias 'eco k)) k)) 100) ; ⇒ #t
; Ciento un casos de A, y ninguno falla. La demostración vale para todos los naturales, también para los que nunca se van a probar.
(vale-hasta? (lambda (k) (equal? (copias-de-a-dos 'eco k) (copias 'eco (* 2 k)))) 100) ; ⇒ #t
; Lo mismo para B: la comprobación dice algo de 101 naturales; la tabla del paso, de todos.
