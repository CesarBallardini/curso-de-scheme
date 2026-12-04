; fuentes: TLS-rel, TLS-fun?, TLS-revrel, TLS-fullfun?, DP-ej-funciones-como-tablas, DP-ej-talles
; Una relación es un conjunto de pares. Una función finita es una
; relación en la que ningún primer elemento se repite: a cada uno le
; corresponde un solo segundo.

; pertenece? (sección 3.2) y conjunto? (sección 3.8).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de a) -> booleano
(define (conjunto? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (conjunto? (cdr l)))))

; todos-pares?: si cada elemento de l es un par.
; firma: (lista-de a) -> booleano
(define (todos-pares? l)
  (or (null? l)
      (and (pair? (car l))
           (todos-pares? (cdr l)))))

; relacion?: si l es un conjunto de pares.
; firma: (lista-de a) -> booleano
(define (relacion? l)
  (and (todos-pares? l) (conjunto? l)))

(relacion? '((ana . rosario) (bruno . parana)))  ; ⇒ #t
(relacion? '(ana bruno))                         ; ⇒ #f
(relacion? '((ana . rosario) (ana . rosario)))   ; ⇒ #f
(relacion? '())                                  ; ⇒ #t

(define vive-en '((ana . rosario) (bruno . parana) (carla . rosario)))
(define hermano-de '((ana . bruno) (bruno . ana) (ana . dario)))

; primeros-de-cada-una, de la sección 3.5: el car de cada par es su
; primer elemento.
; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; funcion?: si ningún primer elemento se repite.
; firma: (relacion-de a b) -> booleano
(define (funcion? rel)
  (conjunto? (primeros-de-cada-una rel)))

(primeros-de-cada-una vive-en)                   ; ⇒ (ana bruno carla)
(funcion? vive-en)                               ; ⇒ #t
(primeros-de-cada-una hermano-de)                ; ⇒ (ana bruno ana)
(funcion? hermano-de)                            ; ⇒ #f

; inversa: cada par dado vuelta. Primero, directa.
; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

(inversa vive-en)                                ; ⇒ ((rosario . ana) (parana . bruno) (rosario . carla))
(funcion? (inversa vive-en))                     ; ⇒ #f

; La misma, con un auxiliar que invierte un par: la recursión queda
; libre de detalles.
; firma: (par-de a b) -> (par-de b a)
(define (par-invertido par)
  (cons (cdr par) (car par)))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa-con-auxiliar rel)
  (if (null? rel)
      '()
      (cons (par-invertido (car rel))
            (inversa-con-auxiliar (cdr rel)))))

(inversa-con-auxiliar vive-en)                   ; ⇒ ((rosario . ana) (parana . bruno) (rosario . carla))
(inversa (inversa hermano-de))                   ; ⇒ ((ana . bruno) (bruno . ana) (ana . dario))

; segundos-de-cada-par: el cdr de cada par.
; firma: (lista-de (par-de a b)) -> (lista-de b)
(define (segundos-de-cada-par l)
  (if (null? l)
      '()
      (cons (cdr (car l))
            (segundos-de-cada-par (cdr l)))))

; inyectiva?: una función en la que tampoco se repite ningún segundo:
; dos elementos distintos nunca tienen la misma imagen.
; firma: (relacion-de a b) -> booleano
(define (inyectiva? rel)
  (and (funcion? rel)
       (conjunto? (segundos-de-cada-par rel))))

(define legajo-de '((ana . 1203) (bruno . 1187) (carla . 1240)))

(inyectiva? legajo-de)                           ; ⇒ #t
(inyectiva? vive-en)                             ; ⇒ #f
(inyectiva? hermano-de)                          ; ⇒ #f

; La misma pregunta de otra manera: una función es inyectiva cuando su
; inversa también es una función.
; firma: (relacion-de a b) -> booleano
(define (inyectiva-por-inversa? rel)
  (and (funcion? rel)
       (funcion? (inversa rel))))

(inyectiva-por-inversa? legajo-de)               ; ⇒ #t
(inyectiva-por-inversa? vive-en)                 ; ⇒ #f
(inversa legajo-de)                              ; ⇒ ((1203 . ana) (1187 . bruno) (1240 . carla))
