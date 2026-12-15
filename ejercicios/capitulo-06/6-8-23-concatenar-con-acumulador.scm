; fuentes: ML-3.101, ML-3.102, ML-3.103
; Demostrar dos leyes de concatenada-iterativa, la concatenación hecha con
; dos acumuladores, directamente sobre su definición:
;   (concatenada-iterativa (cons x s) t) = (cons x (concatenada-iterativa s t))
;   (largo (concatenada-iterativa s t)) = (+ (largo s) (largo t)).
; Después, la otra estrategia: demostrar que da lo mismo que concatenada,
; y heredar sus propiedades.
;;; contexto
; invertida-sobre e invertida, de la sección 3.7 (ejercicio 3-7-01).
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; concatenada-iterativa, del ejercicio 3-10-29: l1 dada vuelta, y después
; cada elemento pasa adelante de l2. Las dos llamadas recursivas están en
; cola.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada-iterativa l1 l2)
  (invertida-sobre (invertida l1) l2))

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

; Los testigos de las filas «escribir»: en los pasos, la lista es (cons y r).
(define x 'kiwi)
(define y 'mora)
(define r '(pera uva))
(define s '(lima))
(define a '(coco nuez))
(define t '(higo pomelo mango))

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
; El lema de las dos fases: para todas las listas s, a y t,
;   (invertida-sobre (invertida-sobre s a) t) = (invertida-sobre a (concatenada s t)).
; Por inducción sobre s, para todo a y todo t: la hipótesis inductiva vale
; para r con cualquier a. Las dos primeras filas son el caso base, s = '();
; las demás, el paso, s = (cons y r). Elegir lo que justifica cada igualdad,
; o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de invertida-sobre, definición de invertida, definición de concatenada-iterativa, definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(invertida-sobre (invertida-sobre '() a) t) = (invertida-sobre a t)"                       ; ⇒ definición de invertida-sobre
; La primera rama del if de la invertida-sobre de adentro: con la lista vacía, el resultado es el acumulador, a.
"(invertida-sobre a t) = (invertida-sobre a (concatenada '() t))"                          ; ⇒ definición de concatenada
; La primera rama del if de concatenada, leída de derecha a izquierda: (concatenada '() t) es t.
"(invertida-sobre (invertida-sobre '() a) t) = (concatenada a t)"                          ; ⇒ no vale
; La segunda fase da vuelta a antes de ponerlo delante de t: con a = (coco nuez), el lado izquierdo empieza con nuez, y (concatenada a t) con coco.
"(invertida-sobre (invertida-sobre (cons y r) a) t) = (invertida-sobre (invertida-sobre r (cons y a)) t)" ; ⇒ definición de invertida-sobre
; La segunda rama del if de la invertida-sobre de adentro: el primero de la lista pasa al acumulador.
"(invertida-sobre (invertida-sobre r (cons y a)) t) = (invertida-sobre a (concatenada r t))" ; ⇒ no vale
; La hipótesis se usó con a, y la llamada tiene (cons y a): se perdió y. Por eso la hipótesis tiene que valer para todo acumulador.
"(invertida-sobre (invertida-sobre r (cons y a)) t) = (invertida-sobre (cons y a) (concatenada r t))" ; ⇒ hipótesis inductiva
; La hipótesis inductiva sobre r, con (cons y a) en el lugar de a: vale porque se supuso para cualquier acumulador.
"(invertida-sobre (cons y a) (concatenada r t)) = (invertida-sobre a (cons y (concatenada r t)))" ; ⇒ definición de invertida-sobre
; La segunda rama del if: y pasa del primer argumento al acumulador.
"(invertida-sobre a (cons y (concatenada r t))) = (invertida-sobre a (concatenada (cons y r) t))" ; ⇒ definición de concatenada
; La segunda rama del if de concatenada, leída de derecha a izquierda.
;;; clasificar
; La ley con cons (ML-3.101), directamente:
;   (concatenada-iterativa (cons x s) t) = (cons x (concatenada-iterativa s t)).
; Sin inducción: los dos lados llegan a (cons x (concatenada s t)) con las
; definiciones y el lema de la tabla anterior. Las seis primeras filas
; parten del lado izquierdo; las cuatro siguientes, del derecho.
; opciones: definición de invertida-sobre, definición de invertida, definición de concatenada-iterativa, definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada-iterativa (cons x s) t) = (invertida-sobre (invertida (cons x s)) t)"           ; ⇒ definición de concatenada-iterativa
; El cuerpo de concatenada-iterativa, con (cons x s) en lugar de l1.
"(invertida-sobre (invertida (cons x s)) t) = (invertida-sobre (invertida-sobre (cons x s) '()) t)" ; ⇒ definición de invertida
; invertida es invertida-sobre con el acumulador vacío.
"(invertida-sobre (invertida-sobre (cons x s) '()) t) = (invertida-sobre (invertida-sobre s (cons x '())) t)" ; ⇒ definición de invertida-sobre
; La segunda rama del if de adentro: x pasa al acumulador.
"(invertida-sobre (invertida-sobre s (cons x '())) t) = (invertida-sobre (invertida-sobre s '()) (cons x t))" ; ⇒ no vale
; x no salta al segundo acumulador: queda al fondo del primero, y la segunda fase lo pone adelante de todo. Con s = (lima), el lado izquierdo es (kiwi lima higo pomelo mango), y el derecho, (lima kiwi higo pomelo mango).
"(invertida-sobre (invertida-sobre s (cons x '())) t) = (invertida-sobre (cons x '()) (concatenada s t))" ; ⇒ propiedad ya probada
; El lema de la tabla anterior, con (cons x '()) en el lugar de a.
"(invertida-sobre (cons x '()) (concatenada s t)) = (invertida-sobre '() (cons x (concatenada s t)))" ; ⇒ definición de invertida-sobre
; La segunda rama del if: x pasa al acumulador.
"(invertida-sobre '() (cons x (concatenada s t))) = (cons x (concatenada s t))"             ; ⇒ definición de invertida-sobre
; La primera rama del if: con la lista vacía, el resultado es el acumulador.
"(cons x (concatenada-iterativa s t)) = (cons x (invertida-sobre (invertida s) t))"          ; ⇒ definición de concatenada-iterativa
; Ahora desde el lado derecho: el cuerpo de concatenada-iterativa, dentro del cons.
"(cons x (invertida-sobre (invertida s) t)) = (cons x (invertida-sobre (invertida-sobre s '()) t))" ; ⇒ definición de invertida
; invertida es invertida-sobre con el acumulador vacío.
"(cons x (invertida-sobre (invertida-sobre s '()) t)) = (cons x (invertida-sobre '() (concatenada s t)))" ; ⇒ propiedad ya probada
; El lema de la tabla anterior, con '() en el lugar de a.
"(cons x (invertida-sobre '() (concatenada s t))) = (cons x (concatenada s t))"             ; ⇒ definición de invertida-sobre
; La primera rama del if: los dos lados llegaron a la misma expresión.
;;; clasificar
; El lema del largo: para todas las listas p y t,
;   (largo (invertida-sobre p t)) = (+ (largo p) (largo t)).
; Por inducción sobre p, para todo t. Las tres primeras filas son el caso
; base, p = '(); las demás, el paso, p = (cons y r), con la hipótesis para r
; y cualquier t.
; opciones: definición de invertida-sobre, definición de invertida, definición de concatenada-iterativa, definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (invertida-sobre '() t)) = (largo t)"                                              ; ⇒ definición de invertida-sobre
; La primera rama del if: el resultado es el acumulador, t.
"(largo t) = (+ 0 (largo t))"                                                               ; ⇒ aritmética
; Sumar 0 no cambia un número.
"(+ 0 (largo t)) = (+ (largo '()) (largo t))"                                               ; ⇒ definición de largo
; La primera rama del if de largo, leída de derecha a izquierda.
"(largo (invertida-sobre (cons y r) t)) = (largo (invertida-sobre r (cons y t)))"          ; ⇒ definición de invertida-sobre
; La segunda rama del if: y pasa al acumulador.
"(largo (invertida-sobre r (cons y t))) = (+ (largo r) (largo t))"                          ; ⇒ no vale
; La hipótesis se aplicó con t, y el acumulador ahora es (cons y t): se perdió el 1 de y. Con los testigos, 5 contra 6.
"(largo (invertida-sobre r (cons y t))) = (+ (largo r) (largo (cons y t)))"                 ; ⇒ hipótesis inductiva
; La hipótesis sobre r, con (cons y t) en el lugar de t.
"(+ (largo r) (largo (cons y t))) = (+ (largo r) (+ 1 (largo t)))"                          ; ⇒ definición de largo
; La segunda rama del if de largo.
"(+ (largo r) (+ 1 (largo t))) = (+ (+ 1 (largo r)) (largo t))"                             ; ⇒ aritmética
; Asociatividad y conmutatividad de la suma.
"(+ (+ 1 (largo r)) (largo t)) = (+ (largo (cons y r)) (largo t))"                          ; ⇒ definición de largo
; La segunda rama del if de largo, leída de derecha a izquierda.
;;; clasificar
; La ley del largo (ML-3.102), directamente, con el lema de la tabla
; anterior:
;   (largo (concatenada-iterativa s t)) = (+ (largo s) (largo t)).
; opciones: definición de invertida-sobre, definición de invertida, definición de concatenada-iterativa, definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (concatenada-iterativa s t)) = (largo (invertida-sobre (invertida s) t))"          ; ⇒ definición de concatenada-iterativa
; El cuerpo de concatenada-iterativa.
"(largo (invertida-sobre (invertida s) t)) = (largo (invertida s))"                         ; ⇒ no vale
; Se perdió t: la segunda fase pone los elementos de (invertida s) delante de t, no en su lugar.
"(largo (invertida-sobre (invertida s) t)) = (+ (largo (invertida s)) (largo t))"           ; ⇒ propiedad ya probada
; El lema del largo, con (invertida s) en el lugar de p.
"(+ (largo (invertida s)) (largo t)) = (+ (largo (invertida-sobre s '())) (largo t))"       ; ⇒ definición de invertida
; invertida es invertida-sobre con el acumulador vacío.
"(+ (largo (invertida-sobre s '())) (largo t)) = (+ (+ (largo s) (largo '())) (largo t))"   ; ⇒ propiedad ya probada
; El lema del largo otra vez, con '() en el lugar de t.
"(+ (+ (largo s) (largo '())) (largo t)) = (+ (+ (largo s) 0) (largo t))"                   ; ⇒ definición de largo
; La primera rama del if de largo.
"(+ (+ (largo s) 0) (largo t)) = (+ (largo s) (largo t))"                                   ; ⇒ aritmética
; Sumar 0 no cambia un número.
;;; clasificar
; La otra estrategia (ML-3.103): para todas las listas s y t,
;   (concatenada-iterativa s t) = (concatenada s t).
; Sin inducción nueva: es el lema de las dos fases con a = '().
; opciones: definición de invertida-sobre, definición de invertida, definición de concatenada-iterativa, definición de concatenada, definición de largo, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(concatenada-iterativa s t) = (invertida-sobre (invertida s) t)"                           ; ⇒ definición de concatenada-iterativa
; El cuerpo de concatenada-iterativa.
"(invertida-sobre (invertida s) t) = (concatenada (invertida s) t)"                         ; ⇒ no vale
; invertida-sobre da vuelta su primer argumento al pasarlo al acumulador; concatenada lo deja en su orden. Con s = (lima) coinciden, pero con r = (pera uva) no.
"(invertida-sobre (invertida s) t) = (invertida-sobre (invertida-sobre s '()) t)"           ; ⇒ definición de invertida
; invertida es invertida-sobre con el acumulador vacío.
"(invertida-sobre (invertida-sobre s '()) t) = (invertida-sobre '() (concatenada s t))"     ; ⇒ propiedad ya probada
; El lema de las dos fases, con '() en el lugar de a.
"(invertida-sobre '() (concatenada s t)) = (concatenada s t)"                               ; ⇒ definición de invertida-sobre
; La primera rama del if.
;;; clasificar
; Con concatenada-iterativa igual a concatenada, ¿qué propiedades de
; concatenada pasan a la iterativa sin otra demostración?
; opciones: se hereda, no se hereda
"(cons x (concatenada-iterativa s t)) = (concatenada-iterativa (cons x s) t)"               ; ⇒ se hereda
; La ley de ML-3.101: para concatenada es su definición, un solo paso. Se cambia concatenada por concatenada-iterativa en los dos lados.
"(largo (concatenada-iterativa s t)) = (+ (largo s) (largo t))"                             ; ⇒ se hereda
; Es el ★ 6-8-01: habla del valor que se devuelve.
"(concatenada-iterativa (concatenada-iterativa s t) a) = (concatenada-iterativa s (concatenada-iterativa t a))" ; ⇒ se hereda
; La asociatividad de concatenada, del ejercicio 6-8-09.
"(concatenada-iterativa s '()) = s"                                                         ; ⇒ se hereda
; La lista vacía es neutra por la derecha para concatenada (ejercicio 6-8-09).
"concatenada-iterativa hace sus dos recorridos con llamadas en posición de cola."           ; ⇒ no se hereda
; Habla del proceso, no del valor: concatenada deja un cons pendiente por elemento, y es justamente lo que la iterativa quiso cambiar.
"concatenada-iterativa hace tantos cons como el largo de s."                                 ; ⇒ no se hereda
; Es verdad para concatenada (ejercicio 3-10-29), pero la iterativa hace el doble: un cons por elemento en cada fase. La cantidad de pasos no es parte del valor.
"Con una s de un millón de elementos, concatenada-iterativa no agota la memoria de la pila." ; ⇒ no se hereda
; Otra vez el proceso: concatenada no lo cumple, y la igualdad de valores no dice nada sobre cuánta memoria usa cada una.
;;; escribir
; Con los testigos del contexto: x es kiwi, y es mora, r es (pera uva),
; s es (lima), a es (coco nuez) y t es (higo pomelo mango).
; ? Lo que queda de (invertida-sobre (invertida-sobre (cons y r) a) t)
;   después de aplicar la definición de invertida-sobre a la llamada de
;   adentro.
(invertida-sobre (invertida-sobre r (cons y a)) t)
; mora pasa al acumulador de la primera fase. El valor es (nuez coco mora pera uva higo pomelo mango). Una respuesta que deja el acumulador en a pierde la mora.
; ? El lado derecho del lema de las dos fases para la lista (cons y r).
(invertida-sobre a (concatenada (cons y r) t))
; El mismo valor que la fila anterior: a dado vuelta, y después (mora pera uva) y t.
; ? Lo que el lema del largo dice que vale
;   (largo (invertida-sobre r (cons y t))), escrito con largo.
(+ (largo r) (largo (cons y t)))
; 2 + 4 = 6. Una respuesta con (largo t) en lugar de (largo (cons y t)) da 5: es la fila «no vale» de la tercera tabla.
;;; predecir
; concatenada-iterativa y concatenada, en 200 pares de listas al azar.
(define primeras (listas-al-azar 200 23))
(define segundas (listas-al-azar 200 32))
(equal? (map concatenada-iterativa primeras segundas)
        (map concatenada primeras segundas)) ; ⇒ #t
; Dan lo mismo en los 200 pares, pero eso no demuestra que den lo mismo en el par 201: lo demuestra la quinta tabla, con el lema de la primera.
