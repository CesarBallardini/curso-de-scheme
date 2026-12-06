; fuentes: HtDP2e-ej-127, HtDP2e-ej-126, HtDP2e-ej-71, HtDP2e-ej-63
;;; contexto
(define (crea-punto x y)
  (list 'punto x y))
(define (punto-x p) (cadr p))
(define (punto-y p) (caddr p))

(define (crea-segmento inicio fin)
  (list 'segmento inicio fin))
(define (segmento-inicio s) (cadr s))
(define (segmento-fin s) (caddr s))

(define (crea-alumno legajo nombre nota)
  (list 'alumno legajo nombre nota))
(define (alumno-nombre a) (caddr a))
(define (alumno-nota a) (cadddr a))

(define (distancia-al-origen p)
  (sqrt (+ (* (punto-x p) (punto-x p))
           (* (punto-y p) (punto-y p)))))

(define a (crea-punto 2 -1))
(define s (crea-segmento (crea-punto 0 0) (crea-punto 6 3)))
(define ana (crea-alumno 1043 "Ana" 9))
;;; predecir
; Selectores sobre registros simples y anidados.
(punto-y a)                                    ; ⇒ -1
; El tercer elemento de (punto 2 -1).
(alumno-nombre ana)                            ; ⇒ "Ana"
; El REPL escribe las cadenas con sus comillas.
(segmento-fin s)                               ; ⇒ (punto 6 3)
; El campo de un segmento es un punto entero, y se escribe como la lista que es.
(punto-x (segmento-fin s))                     ; ⇒ 6
; Dos selectores: primero el punto final del segmento, después su abscisa.
(punto-y (segmento-inicio s))                  ; ⇒ 0
; La ordenada del punto inicial, (punto 0 0).
(punto-x 5)                                    ; ⇒ error
; cadr de un número: 5 no es un par.
(alumno-nota a)                                ; ⇒ error
; cadddr pide un cuarto elemento, y (punto 2 -1) tiene tres: el cdr del tercer par es la lista vacía, y su car es un error.
(segmento-fin a)                               ; ⇒ -1
; Sin error: segmento-fin es caddr, y el punto tiene un tercer elemento, su ordenada. El selector equivocado da un valor equivocado sin avisar.
(punto-x s)                                    ; ⇒ (punto 0 0)
; Lo mismo: el cadr del segmento es su punto inicial. Con listas, un selector no sabe qué registro recibe; solo cuenta lugares.
(alumno-nombre s)                              ; ⇒ (punto 6 3)
; El caddr del segmento es el punto final, aunque se lo haya pedido como el nombre de un alumno.
;;; predecir
; La traza de (distancia-al-origen (crea-punto 1 2)), paso a paso.
(crea-punto 1 2)                               ; ⇒ (punto 1 2)
; Primero se evalúa el argumento: el constructor da la lista.
(+ (* (punto-x '(punto 1 2)) (punto-x '(punto 1 2))) (* (punto-y '(punto 1 2)) (punto-y '(punto 1 2)))) ; ⇒ 5
; El cuerpo de distancia-al-origen con p reemplazado por el punto, sin la raíz: cada selector da su coordenada.
(+ (* 1 1) (* 2 2))                            ; ⇒ 5
; Después de evaluar los cuatro selectores.
(= (distancia-al-origen (crea-punto 1 2)) (sqrt 5))   ; ⇒ #t
; El último paso es (sqrt 5): la distancia es la raíz de 5, un número inexacto.
(= (distancia-al-origen (crea-punto 3 4)) 5)   ; ⇒ #t
; La raíz de 25 es 5. Racket la da exacta, 5, y el sitio la da inexacta, 5.0; = compara el número y responde #t con las dos.
;;; clasificar
; ¿Cada expresión ya es un valor, se evalúa a un valor o da un error?
; opciones: ya es un valor, se evalúa a un valor, da un error
-1                                             ; ⇒ ya es un valor
; Un número se evalúa a sí mismo.
"Ana"                                          ; ⇒ ya es un valor
; Una cadena también.
#t                                             ; ⇒ ya es un valor
; Y un booleano.
(crea-punto 1 2)                               ; ⇒ se evalúa a un valor
; Es una aplicación del constructor; su valor es la lista (punto 1 2).
(crea-punto (+ 1 1) 2)                         ; ⇒ se evalúa a un valor
; Primero se evalúa (+ 1 1), y después el constructor arma (punto 2 2).
(punto 1 2)                                    ; ⇒ da un error
; Es lo que escribe el REPL, pero como expresión es la aplicación de punto, que no está definido. El valor de un registro no siempre se puede volver a escribir tal como se imprime.
'(punto 1 2)                                   ; ⇒ se evalúa a un valor
; La comilla da la lista sin evaluarla: la misma lista que construye (crea-punto 1 2). Escribirla así salta el constructor.
(punto-x (crea-punto 1 2))                     ; ⇒ se evalúa a un valor
; El selector da 1.
