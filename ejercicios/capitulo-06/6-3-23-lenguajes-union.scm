; fuentes: ML-7.42, ML-7.44, ML-7.45, ML-7.48
;;; propuesto
; Una cadena es una lista de símbolos: (s i) es la cadena «si», y () es
; la cadena vacía. Un lenguaje es un flujo de cadenas. Un lenguaje finito
; termina en '(), como el flujo de éxitos del ejemplo 6-3-primera-solucion,
; y el lenguaje vacío, sin ninguna cadena, es '().
; C. lenguaje-de-una-cadena: el lenguaje que tiene solo la cadena c.
;    (primeros 1 (lenguaje-de-una-cadena '(s i)))   ; ⇒ ((s i))
; D. lenguaje-opcional: la cadena vacía, y después las cadenas de s.
; E. union-de-lenguajes: las cadenas de a y las de b, una de cada uno
;    por turno, empezando por a. Cuando uno se acaba, siguen las del
;    otro; cuando se acaban los dos, la unión termina.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (lista-de simbolo) -> (flujo-de (lista-de simbolo))
(define (lenguaje-de-una-cadena c)
  ...)

; firma: (flujo-de (lista-de simbolo)) -> (flujo-de (lista-de simbolo))
(define (lenguaje-opcional s)
  ...)

; firma: (flujo-de (lista-de simbolo)) (flujo-de (lista-de simbolo))
;        -> (flujo-de (lista-de simbolo))
(define (union-de-lenguajes a b)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; La cadena c, y la promesa del lenguaje vacío.
; firma: (lista-de simbolo) -> (flujo-de (lista-de simbolo))
(define (lenguaje-de-una-cadena c)
  (cons c (delay '())))

; La cadena vacía, y la promesa de s, que ya está calculado.
; firma: (flujo-de (lista-de simbolo)) -> (flujo-de (lista-de simbolo))
(define (lenguaje-opcional s)
  (cons '() (delay s)))

; Si a se acabó, quedan las de b. Si no, la primera de a, y la promesa
; de la unión con los papeles cambiados: b primero, y el resto de a.
; firma: (flujo-de (lista-de simbolo)) (flujo-de (lista-de simbolo))
;        -> (flujo-de (lista-de simbolo))
(define (union-de-lenguajes a b)
  (if (null? a)
      b
      (cons (cabeza a) (delay (union-de-lenguajes b (cola a))))))
;;; alternativa opcional-con-union
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (lenguaje-de-una-cadena c)
  (cons c (delay '())))

(define (union-de-lenguajes a b)
  (if (null? a)
      b
      (cons (cabeza a) (delay (union-de-lenguajes b (cola a))))))

; El opcional es la unión con el lenguaje de la cadena vacía: la unión
; empieza por la cadena vacía, y como ese lenguaje se acaba enseguida,
; siguen las de s, en su orden.
(define (lenguaje-opcional s)
  (union-de-lenguajes (lenguaje-de-una-cadena '()) s))
;;; pruebas
(probar "el lenguaje de una cadena tiene esa cadena"
        (primeros 1 (lenguaje-de-una-cadena '(h o l a)))
        '((h o l a)))
(probar "y termina después de ella"
        (cola (lenguaje-de-una-cadena '(h o l a)))
        '())
(probar "el lenguaje de la cadena vacía no es el lenguaje vacío"
        (cabeza (lenguaje-de-una-cadena '()))
        '())
(probar "el opcional de un lenguaje finito"
        (primeros 3 (lenguaje-opcional (union-de-lenguajes (lenguaje-de-una-cadena '(s i))
                                                           (lenguaje-de-una-cadena '(n o)))))
        '(() (s i) (n o)))
(probar "el opcional del lenguaje vacío tiene una sola cadena"
        (cola (lenguaje-opcional '()))
        '())
(probar "el opcional de un lenguaje infinito"
        (primeros 4 (lenguaje-opcional (let siguientes ((c '(a)))
                                         (cons c (delay (siguientes (cons 'a c)))))))
        '(() (a) (a a) (a a a)))
(probar "la unión de dos finitos, por turno"
        (primeros 3 (union-de-lenguajes (union-de-lenguajes (lenguaje-de-una-cadena '(u n o))
                                                            (lenguaje-de-una-cadena '(d o s)))
                                        (lenguaje-de-una-cadena '(t r e s))))
        '((u n o) (t r e s) (d o s)))
(probar "la unión de dos finitos termina"
        (let ((u (union-de-lenguajes (lenguaje-de-una-cadena '(x))
                                     (lenguaje-de-una-cadena '(y)))))
          (cola (cola u)))
        '())
(probar "con el lenguaje vacío, la unión es el otro"
        (primeros 2 (union-de-lenguajes '() (union-de-lenguajes (lenguaje-de-una-cadena '(b))
                                                               (lenguaje-de-una-cadena '(a)))))
        '((b) (a)))
(probar "un finito y uno infinito: cuando el finito se acaba, siguen las del otro"
        (primeros 6 (union-de-lenguajes (lenguaje-de-una-cadena '(f i n))
                                        (let siguientes ((c '(b)))
                                          (cons c (delay (siguientes (cons 'b c)))))))
        '((f i n) (b) (b b) (b b b) (b b b b) (b b b b b)))
(probar "dos infinitos, por turno"
        (primeros 6 (union-de-lenguajes (let siguientes ((c '(a)))
                                          (cons c (delay (siguientes (cons 'a c)))))
                                        (let siguientes ((c '(b)))
                                          (cons c (delay (siguientes (cons 'b c)))))))
        '((a) (b) (a a) (b b) (a a a) (b b b)))
(probar "la unión no calcula el resto de a para dar la primera cadena"
        (cabeza (union-de-lenguajes (cons '(p) (delay (car '()))) '()))
        '(p))
;;; contexto
; intercalar-flujos, del ejercicio 6-3-17: el primero de a, y la
; promesa de intercalar b con el resto de a.
(define (cabeza s)
  (car s))
(define (cola s)
  (force (cdr s)))
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))
(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))
(define (intercalar-flujos a b)
  (cons (cabeza a) (delay (intercalar-flujos b (cola a)))))
; Un lenguaje finito, de dos cadenas, y uno infinito: (a), (a a), ...
(define respuestas
  (cons '(s i) (delay (cons '(n o) (delay '())))))
(define de-aes
  (let siguientes ((c '(a)))
    (cons c (delay (siguientes (cons 'a c))))))
;;; predecir
(define mezcla (intercalar-flujos respuestas de-aes))
(primeros 3 mezcla)                     ; ⇒ ((s i) (a) (n o))
; La primera de respuestas, la primera de de-aes, la segunda de respuestas. Para dar el par 2, intercalar-flujos pide la cola de de-aes; primeros 3 arma además el par 3, que sale de de-aes, y no hay problema.
(elemento mezcla 3)                     ; ⇒ (a a)
; El par 3 es (intercalar-flujos (cola de-aes) (cola (cola respuestas))): la cabeza sale de de-aes, y el segundo argumento ya es '(), aunque nadie lo mire todavía.
(elemento mezcla 4)                     ; ⇒ error
; El par 4 es (intercalar-flujos '() ...): pide la cabeza de '(), y (car '()) es un error. intercalar-flujos supone que los dos flujos son infinitos.
(primeros 4 mezcla)                     ; ⇒ error
; Las primeras cuatro cadenas existen, pero primeros arma un par de más: el 4, que da error.
(cdr mezcla)                            ; ⇒ promesa
; El cdr de un par de un flujo es la promesa del resto.
(cabeza (intercalar-flujos '() de-aes)) ; ⇒ error
; Con el lenguaje vacío primero, ni la primera cadena se puede dar.
;;; clasificar
; Se quiere la diferencia de dos lenguajes: las cadenas de S que no
; están en T. Para saber si una cadena está en un lenguaje, se lo
; recorre hasta encontrarla o hasta que termina. ¿El cálculo de cada
; cosa termina siempre, o hay casos en que no termina?
; opciones: termina, no-termina
"Saber si la cadena (a b) está en T, cuando T es finito."                             ; ⇒ termina
; El recorrido se detiene al encontrarla o al llegar a '(), y un lenguaje finito llega.
"Saber si una cadena está en T, cuando T es infinito y la cadena está."               ; ⇒ termina
; Está en alguna posición, y el recorrido llega a ella después de una cantidad finita de pasos.
"Saber si una cadena está en T, cuando T es infinito y la cadena no está."            ; ⇒ no-termina
; Ninguna posición la tiene, y el flujo nunca llega a '(): el recorrido no tiene dónde detenerse. Que no aparezca entre las primeras mil no dice nada de la siguiente.
"La primera cadena de S menos T, con S infinito sin repetidas y T finito."            ; ⇒ termina
; Cada pregunta «¿está en T?» termina, y como T tiene una cantidad finita de cadenas, entre las primeras de S que siguen hay una que no está.
"La primera cadena de S menos T, con S y T infinitos."                                ; ⇒ no-termina
; La primera cadena de S que no está en T es justamente la que hace que el recorrido de T no termine. Si todas las de S están en T, el filtro tampoco termina.
"La primera cadena de S menos T, con T infinito ordenado por largo, y alguna cadena de S que no está en T." ; ⇒ termina
; Si T da sus cadenas de menor a mayor largo, la búsqueda de una cadena se puede detener cuando aparece una más larga que ella: la pregunta termina siempre, y el filtro llega a la cadena que falta.
"Saber que S menos T es el lenguaje vacío, con S infinito."                           ; ⇒ no-termina
; Habría que revisar todas las cadenas de S, y no se acaban: un filtro que no encuentra ninguna no termina.
