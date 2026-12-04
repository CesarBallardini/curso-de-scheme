; fuentes: TLS-intersect, TLS-union, TLS-subset?, TLS-eqset?, TLS-intersect?, TEC-EX-22, HtDP2e-ej-393
; Las operaciones entre dos conjuntos representados como listas sin
; repetidos. Todas recorren el primero y preguntan, para cada elemento,
; si pertenece al segundo.

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define ajedrez '(ana bruno carla dario))
(define teatro '(carla elena ana))

; subconjunto?: si todo elemento de a pertenece a b. El primero que no
; pertenece da la respuesta, #f; si no hay ninguno, #t.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

(subconjunto? '(ana carla) ajedrez)            ; ⇒ #t
(subconjunto? teatro ajedrez)                  ; ⇒ #f
(subconjunto? '() teatro)                      ; ⇒ #t
(subconjunto? ajedrez ajedrez)                 ; ⇒ #t

; La misma pregunta con and: el primero pertenece, y el resto es
; subconjunto.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-con-and? a b)
  (or (null? a)
      (and (pertenece? (car a) b)
           (subconjunto-con-and? (cdr a) b))))

(subconjunto-con-and? '(ana carla) ajedrez)    ; ⇒ #t
(subconjunto-con-and? teatro ajedrez)          ; ⇒ #f

; conjuntos-iguales?: cada uno incluido en el otro. El orden de las
; listas no importa.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

(conjuntos-iguales? '(1 3 5) '(5 1 3))         ; ⇒ #t
(equal? '(1 3 5) '(5 1 3))                     ; ⇒ #f
(conjuntos-iguales? '(1 3) '(1 3 5))           ; ⇒ #f

; se-cortan?: si tienen algún elemento en común. El esqueleto de
; subconjunto?, con las respuestas cambiadas: el primero que pertenece
; da la respuesta, #t; si no hay ninguno, #f.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (se-cortan? a b)
  (cond ((null? a) #f)
        ((pertenece? (car a) b) #t)
        (else (se-cortan? (cdr a) b))))

(se-cortan? ajedrez teatro)                    ; ⇒ #t
(se-cortan? '(bruno dario) teatro)             ; ⇒ #f
(se-cortan? '() teatro)                        ; ⇒ #f

; La misma pregunta con or: el primero pertenece, o el resto corta a b.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (se-cortan-con-or? a b)
  (and (not (null? a))
       (or (pertenece? (car a) b)
           (se-cortan-con-or? (cdr a) b))))

(se-cortan-con-or? ajedrez teatro)             ; ⇒ #t
(se-cortan-con-or? '(bruno dario) teatro)      ; ⇒ #f

; interseccion: los elementos de a que pertenecen a b. Es el molde
; «filtrar» de la sección 3.5, con la pertenencia como pregunta.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

(interseccion ajedrez teatro)                  ; ⇒ (ana carla)
(interseccion teatro ajedrez)                  ; ⇒ (carla ana)
(interseccion '(bruno dario) teatro)           ; ⇒ ()

; union: los elementos de a que no están en b, delante de b. Los que
; están en los dos se ponen una sola vez: los pone b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

(union ajedrez teatro)                         ; ⇒ (bruno dario carla elena ana)
(union teatro ajedrez)                         ; ⇒ (elena ana bruno carla dario)
(union '() teatro)                             ; ⇒ (carla elena ana)

; Las dos uniones son listas distintas y el mismo conjunto.
(equal? (union ajedrez teatro) (union teatro ajedrez)) ; ⇒ #f
(conjuntos-iguales? (union ajedrez teatro) (union teatro ajedrez)) ; ⇒ #t
(conjuntos-iguales? (interseccion ajedrez teatro)
                    (interseccion teatro ajedrez)) ; ⇒ #t
