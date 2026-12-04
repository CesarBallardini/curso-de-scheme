; fuentes: ML-4.17, ML-4.18, ML-4.45
;;; propuesto
; Tres preguntas sobre conjuntos sin repetidos, escritas sin recursión
; nueva:
; subconjunto-por-interseccion?: a está incluido en b si la intersección
; de a y b es a misma. Como la intersección siempre está incluida en a,
; alcanza con comparar los cardinales.
; subconjunto-por-union?: a está incluido en b si la unión de a y b es b
; misma, comparando cardinales.
; subconjunto-propio?: a está incluido en b y b tiene algún elemento que
; no está en a, con una sola llamada a subconjunto?.
; pertenece?, subconjunto?, interseccion y union ya están escritas.
; (subconjunto-por-interseccion? '(3 1) '(1 2 3)) ; ⇒ #t
; (subconjunto-propio? '(1 2 3) '(3 2 1)) ; ⇒ #f

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-por-interseccion? a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-por-union? a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-propio? a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; La intersección está incluida en a: es a misma si tiene tantos
; elementos como a.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-por-interseccion? a b)
  (= (length (interseccion a b)) (length a)))

; b está incluido en la unión: es b misma si tiene tantos elementos
; como b.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-por-union? a b)
  (= (length (union a b)) (length b)))

; Si a está incluido en b, son distintos cuando b tiene más elementos.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto-propio? a b)
  (and (subconjunto? a b)
       (< (length a) (length b))))
;;; pruebas
(probar "intersección: incluido" (subconjunto-por-interseccion? '(3 1) '(1 2 3)) #t)
(probar "intersección: no incluido" (subconjunto-por-interseccion? '(3 4) '(1 2 3)) #f)
(probar "intersección: el vacío" (subconjunto-por-interseccion? '() '(1)) #t)
(probar "intersección: como subconjunto?"
        (subconjunto-por-interseccion? '(a b) '(b c))
        (subconjunto? '(a b) '(b c)))
(probar "unión: incluido" (subconjunto-por-union? '(3 1) '(1 2 3)) #t)
(probar "unión: no incluido" (subconjunto-por-union? '(3 4) '(1 2 3)) #f)
(probar "unión: iguales" (subconjunto-por-union? '(2 1) '(1 2)) #t)
(probar "unión: en el vacío" (subconjunto-por-union? '(5) '()) #f)
(probar "propio" (subconjunto-propio? '(3 1) '(1 2 3)) #t)
(probar "iguales no es propio" (subconjunto-propio? '(1 2 3) '(3 2 1)) #f)
(probar "no incluido" (subconjunto-propio? '(4) '(1 2 3)) #f)
(probar "el vacío en uno no vacío" (subconjunto-propio? '() '(7)) #t)
(probar "el vacío en el vacío" (subconjunto-propio? '() '()) #f)
;;; clasificar
; opciones: una, dos, tres
"La versión ingenua del subconjunto propio es (and (subconjunto? a b) (not (conjuntos-iguales? a b))), con conjuntos-iguales? de la sección. Cuando a sí está incluido en b, ¿cuántas veces se llama a subconjunto? desde ella?" ; ⇒ tres
; Una en el and, y dos dentro de conjuntos-iguales?, que pregunta la inclusión en los dos sentidos. La primera de esas dos repite la del and.
"¿Cuántas veces se llama a subconjunto? desde (and (subconjunto? a b) (not (subconjunto? b a)))?" ; ⇒ dos
; Ya se sabe que a está incluido en b: falta ver que b no esté incluido en a.
"¿Y desde la solución con los largos?" ; ⇒ una
; Comparar dos largos no busca nada en ningún conjunto: alcanza una sola inclusión.
