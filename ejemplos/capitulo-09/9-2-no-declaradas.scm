; fuentes: HtDP2e-mp-33.1
; Las variables no declaradas de un término: las apariciones que ninguna
; λ de alrededor declara. El recorrido lleva un acumulador, la lista de
; los parámetros de las λ que rodean el lugar por donde pasa.

; La interfaz de los términos, del ejercicio 6-4-06 (la parte que hace
; falta).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; pertenece?, de la sección 3.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; declaradas: los parámetros de las λ que rodean a t, de la más cercana
; a la más lejana. Una variable es una aparición, y no está declarada si
; su nombre no está en la lista. Una abstracción agrega su parámetro
; adelante para recorrer el cuerpo. Una aplicación recorre sus dos
; partes con las mismas declaradas.
; firma: termino (lista-de simbolo) -> (lista-de simbolo)
(define (no-declaradas-entre t declaradas)
  (cond ((variable? t)
         (if (pertenece? (nombre-de-variable t) declaradas)
             '()
             (list (nombre-de-variable t))))
        ((abstraccion? t)
         (no-declaradas-entre (cuerpo-de t)
                              (cons (parametro-de t) declaradas)))
        (else
         (append (no-declaradas-entre (operador-de t) declaradas)
                 (no-declaradas-entre (operando-de t) declaradas)))))

; Al principio no hay ninguna λ alrededor: la lista empieza vacía.
; firma: termino -> (lista-de simbolo)
(define (no-declaradas t)
  (no-declaradas-entre t '()))

(no-declaradas 'x)                             ; ⇒ (x)
(no-declaradas '(λ x x))                       ; ⇒ ()
(no-declaradas '(λ x (x y)))                   ; ⇒ (y)

; El término de la sección 6.4: cada variable, libre en una parte y
; ligada en la otra.
(no-declaradas '((λ x (y x)) (λ y (x y))))     ; ⇒ (y x)

; Una aparición por cada vez que la variable está escrita.
(no-declaradas '((x y) (x z)))                 ; ⇒ (x y x z)

; La y de adentro está declarada; la del operando, no.
(no-declaradas '((λ x (λ y ((x y) z))) (λ w (w y)))) ; ⇒ (z y)

; Un parámetro repetido no cambia nada: las dos λ declaran x.
(no-declaradas '(λ x (λ x x)))                 ; ⇒ ()

; Un término cerrado: Ω.
(no-declaradas '((λ x (x x)) (λ x (x x))))     ; ⇒ ()

; Lo que ve el recorrido en cada aparición: el nombre y la lista de las
; declaradas de ese lugar, de izquierda a derecha. Es el mismo recorrido,
; que en lugar de decidir guarda lo que sabe.
; firma: termino (lista-de simbolo) -> (lista-de (lista simbolo (lista-de simbolo)))
(define (apariciones-entre t declaradas)
  (cond ((variable? t)
         (list (list (nombre-de-variable t) declaradas)))
        ((abstraccion? t)
         (apariciones-entre (cuerpo-de t)
                            (cons (parametro-de t) declaradas)))
        (else
         (append (apariciones-entre (operador-de t) declaradas)
                 (apariciones-entre (operando-de t) declaradas)))))

; firma: termino -> (lista-de (lista simbolo (lista-de simbolo)))
(define (apariciones t)
  (apariciones-entre t '()))

(apariciones '((λ x (λ y ((x y) z))) (λ w (w y))))
; ⇒ ((x (y x)) (y (y x)) (z (y x)) (w (w)) (y (w)))

; Con dos λ del mismo nombre, la lista tiene dos x: la primera es la de
; la λ más cercana, la de adentro, que es la que liga.
(apariciones '(λ x (λ x x)))                   ; ⇒ ((x (x x)))
