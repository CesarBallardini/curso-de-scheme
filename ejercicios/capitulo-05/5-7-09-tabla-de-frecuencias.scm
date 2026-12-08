; fuentes: ML-6.107
;;; propuesto
; El escrutinio de una elección: cuántos votos sacó cada candidato. Los
; candidatos vienen en una lista, sin repetidos, y las boletas en otra:
; cada boleta es el nombre de un candidato, o algo que no lo es (un voto
; en blanco o anulado). El conteo es una lista de pares
; (candidato . votos), en el orden de la lista de candidatos.
; Completar cada hueco ... con una sola expresión. Ninguna función se
; llama a sí misma.
; (conteo-con-voto 'ruiz '((ruiz . 2) (paz . 1)))  ; ⇒ ((ruiz . 3) (paz . 1))
; (conteo-de-votos '(ruiz paz sosa) '(paz ruiz paz blanco paz))
; ; ⇒ ((ruiz . 1) (paz . 3) (sosa . 0))

; Las piezas de la sección 5.7 y el plegado por la izquierda de la 5.6.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; El conteo antes de abrir la urna: cada candidato con 0 votos.
; firma: (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-en-cero candidatos)
  (map (lambda (c) (cons c 0)) candidatos))

; El conteo después de una boleta más: el par del candidato de la
; boleta suma uno; los demás quedan como están.
; firma: a (lista-de (par-de a natural)) -> (lista-de (par-de a natural))
(define (conteo-con-voto boleta conteo)
  (map (condicional ...
                    ...
                    ...)
       conteo))

; firma: (lista-de a) (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-de-votos candidatos boletas)
  (... (lambda (conteo boleta) (conteo-con-voto boleta conteo))
       ...
       boletas))
;;; solucion
; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-en-cero candidatos)
  (map (lambda (c) (cons c 0)) candidatos))

; La pregunta: ¿es el par de esta boleta? Si lo es, un voto más; si no,
; el par queda igual: la identidad.
; firma: a (lista-de (par-de a natural)) -> (lista-de (par-de a natural))
(define (conteo-con-voto boleta conteo)
  (map (condicional (lambda (par) (equal? (car par) boleta))
                    (lambda (par) (cons (car par) (+ (cdr par) 1)))
                    identidad)
       conteo))

; Las boletas se leen de izquierda a derecha, desde el conteo en cero:
; la lambda recibe lo acumulado primero, como pide plegar-izquierda.
; firma: (lista-de a) (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-de-votos candidatos boletas)
  (plegar-izquierda (lambda (conteo boleta) (conteo-con-voto boleta conteo))
                    (conteo-en-cero candidatos)
                    boletas))
;;; alternativa con-if
; La versión de primer orden del paso: el if dentro de la lambda del map.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-en-cero candidatos)
  (map (lambda (c) (cons c 0)) candidatos))

; firma: a (lista-de (par-de a natural)) -> (lista-de (par-de a natural))
(define (conteo-con-voto boleta conteo)
  (map (lambda (par)
         (if (equal? (car par) boleta)
             (cons (car par) (+ (cdr par) 1))
             par))
       conteo))

; firma: (lista-de a) (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-de-votos candidatos boletas)
  (plegar-izquierda (lambda (conteo boleta) (conteo-con-voto boleta conteo))
                    (conteo-en-cero candidatos)
                    boletas))
;;; alternativa por-la-derecha
; Contar no depende del orden de las boletas: por la derecha se cuentan
; de la última a la primera y se llega al mismo conteo. La lambda
; recibe la boleta primero, como pide plegar-derecha.
; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-en-cero candidatos)
  (map (lambda (c) (cons c 0)) candidatos))

; firma: a (lista-de (par-de a natural)) -> (lista-de (par-de a natural))
(define (conteo-con-voto boleta conteo)
  (map (condicional (lambda (par) (equal? (car par) boleta))
                    (lambda (par) (cons (car par) (+ (cdr par) 1)))
                    identidad)
       conteo))

; firma: (lista-de a) (lista-de a) -> (lista-de (par-de a natural))
(define (conteo-de-votos candidatos boletas)
  (plegar-derecha conteo-con-voto
                  (conteo-en-cero candidatos)
                  boletas))
;;; pruebas
(probar "un voto más para ruiz"
        (conteo-con-voto 'ruiz '((ruiz . 2) (paz . 1)))
        '((ruiz . 3) (paz . 1)))
(probar "un voto para el último de la lista"
        (conteo-con-voto 'paz '((ruiz . 2) (paz . 1)))
        '((ruiz . 2) (paz . 2)))
(probar "una boleta en blanco no cambia el conteo"
        (conteo-con-voto 'blanco '((ruiz . 2) (paz . 1)))
        '((ruiz . 2) (paz . 1)))
(probar "el ejemplo del enunciado"
        (conteo-de-votos '(ruiz paz sosa) '(paz ruiz paz blanco paz))
        '((ruiz . 1) (paz . 3) (sosa . 0)))
(probar "sin boletas, el conteo en cero"
        (conteo-de-votos '(ruiz paz) '())
        '((ruiz . 0) (paz . 0)))
(probar "sin candidatos, el conteo vacío"
        (conteo-de-votos '() '(ruiz paz))
        '())
(probar "solo votos anulados"
        (conteo-de-votos '(ruiz paz) '(nulo blanco nulo))
        '((ruiz . 0) (paz . 0)))
(probar "el orden de las boletas no cambia el conteo"
        (conteo-de-votos '(ruiz paz sosa) '(sosa paz sosa ruiz sosa))
        (conteo-de-votos '(ruiz paz sosa) '(ruiz sosa sosa paz sosa)))
(probar "las letras de una palabra, con caracteres"
        (conteo-de-votos (string->list "aeiou") (string->list "murcielago"))
        '((#\a . 1) (#\e . 1) (#\i . 1) (#\o . 1) (#\u . 1)))
(probar "números como candidatos"
        (conteo-de-votos '(1 2 3) '(3 3 1 3 7))
        '((1 . 1) (2 . 0) (3 . 3)))
(probar-error "las boletas tienen que venir en una lista"
              (conteo-de-votos '(ruiz paz) 'ruiz))
