; fuentes: ML-4-ej8, L11-ej5, CS017-F17-HW4-4
; Las operaciones de una tabla: la vacía, extender, aplicar, quitar una
; clave, sobrescribir y el dominio. Ninguna cambia la tabla que recibe:
; cada una devuelve una tabla nueva, y la vieja sigue igual.

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define tabla-vacia '())

; extendida: la tabla con el par (clave . valor) adelante.
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

(define apodos
  (extendida 'ana 'anita
             (extendida 'bruno 'beto
                        (extendida 'carla 'caro tabla-vacia))))

apodos                                         ; ⇒ ((ana . anita) (bruno . beto) (carla . caro))
(valor-de 'bruno apodos 'sin-apodo)            ; ⇒ beto

; Extender con una clave que ya está: el par nuevo tapa al viejo, porque
; la búsqueda se detiene en el primero.
(define apodos-nuevos (extendida 'bruno 'bruni apodos))

apodos-nuevos                                  ; ⇒ ((bruno . bruni) (ana . anita) (bruno . beto) (carla . caro))
(valor-de 'bruno apodos-nuevos 'sin-apodo)     ; ⇒ bruni

; La tabla vieja no cambió, y la nueva la usa entera como su cola.
(valor-de 'bruno apodos 'sin-apodo)            ; ⇒ beto
(eq? (cdr apodos-nuevos) apodos)               ; ⇒ #t

; sin-clave: la tabla sin el primer par de la clave; si la clave no
; está, una tabla igual a la que recibe.
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

(sin-clave 'bruno apodos)                      ; ⇒ ((ana . anita) (carla . caro))
(sin-clave 'dario apodos)                      ; ⇒ ((ana . anita) (bruno . beto) (carla . caro))

; Quitar la clave que se acaba de extender devuelve la tabla de antes:
; el par tapado vuelve a la vista.
(sin-clave 'bruno apodos-nuevos)               ; ⇒ ((ana . anita) (bruno . beto) (carla . caro))
(valor-de 'bruno (sin-clave 'bruno apodos-nuevos) 'sin-apodo) ; ⇒ beto

; sobrescrita: la tabla con el valor de la clave reemplazado en su
; lugar; si la clave no está, con el par nuevo al final. No deja pares
; tapados.
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(sobrescrita 'bruno 'bruni apodos)             ; ⇒ ((ana . anita) (bruno . bruni) (carla . caro))
(sobrescrita 'dario 'dari apodos)              ; ⇒ ((ana . anita) (bruno . beto) (carla . caro) (dario . dari))
apodos                                         ; ⇒ ((ana . anita) (bruno . beto) (carla . caro))

; Otra manera: quitar el par viejo y extender. La lista es otra; la
; función es la misma, porque cada clave tiene el mismo valor.
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita-adelante clave valor tabla)
  (extendida clave valor (sin-clave clave tabla)))

(sobrescrita-adelante 'bruno 'bruni apodos)    ; ⇒ ((bruno . bruni) (ana . anita) (carla . caro))
(valor-de 'bruno (sobrescrita-adelante 'bruno 'bruni apodos) 'sin-apodo) ; ⇒ bruni
(valor-de 'bruno (sobrescrita 'bruno 'bruni apodos) 'sin-apodo) ; ⇒ bruni

; dominio: las claves de la tabla, el car de cada par. Es
; primeros-de-cada-una, de la sección 3.5, con otro nombre.
; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (if (null? tabla)
      '()
      (cons (car (car tabla)) (dominio (cdr tabla)))))

(dominio apodos)                               ; ⇒ (ana bruno carla)
(dominio (sobrescrita 'dario 'dari apodos))    ; ⇒ (ana bruno carla dario)

; Con un par tapado, una clave aparece dos veces.
(dominio apodos-nuevos)                        ; ⇒ (bruno ana bruno carla)
