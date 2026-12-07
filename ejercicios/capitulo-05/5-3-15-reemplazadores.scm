; fuentes: UA06-C2-E3, UA06-C2-E6
;;; propuesto
; Las listas de este ejercicio se comparan con equal?, y solo en el
; primer nivel: los elementos de una sublista no se miran.
; A. reemplazador: recibe viejo y nuevo, y devuelve la función que, dada
;    una lista, la devuelve con cada elemento igual a viejo cambiado por
;    nuevo.
; B. buscador: recibe x y devuelve la función que, dada una lista, da x
;    si x está en la lista, y #f si no.
; C. escondedor: recibe x y devuelve la función que, dada una lista,
;    esconde cada aparición de x dentro de la lista (escondido x). En
;    una línea, con reemplazador.
; D. buscador-en-tabla: recibe una tabla (una lista de pares, sección
;    3.9) y devuelve la función que, dada una clave, da su valor en la
;    tabla, o #f si no está. Sin recursión propia: con
;    busqueda-en-tabla, del ejercicio 5-2-23, que el bloque trae.
; ((reemplazador 'a 'o) '(c a s a)) ; ⇒ (c o s o)
; ((buscador 4) '(1 2 3 4 5)) ; ⇒ 4
; ((escondedor 4) '(1 2 3 4 5)) ; ⇒ (1 2 3 (escondido 4) 5)
; ((buscador 4) ((escondedor 4) '(1 2 3 4 5))) ; ⇒ #f
; ((buscador-en-tabla '((pan . 1200) (yerba . 4300))) 'yerba) ; ⇒ 4300

; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (cond ((null? tabla) (si-no-esta))
        ((equal? (car (car tabla)) clave) (si-esta (cdr (car tabla))))
        (else (busqueda-en-tabla clave (cdr tabla) si-esta si-no-esta))))

; firma: a a -> ((lista-de a) -> (lista-de a))
(define (reemplazador viejo nuevo)
  ...)

; firma: a -> ((lista-de a) -> (o-falso a))
(define (buscador x)
  ...)

; firma: a -> ((lista-de a) -> (lista-de a))
(define (escondedor x)
  ...)

; firma: (tabla-de c v) -> (c -> (o-falso v))
(define (buscador-en-tabla tabla)
  ...)
;;; solucion
; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (cond ((null? tabla) (si-no-esta))
        ((equal? (car (car tabla)) clave) (si-esta (cdr (car tabla))))
        (else (busqueda-en-tabla clave (cdr tabla) si-esta si-no-esta))))

; map recorre la lista, y la lambda de adentro decide qué va en lugar de
; cada elemento. viejo y nuevo quedaron fijos al llamar a reemplazador.
; firma: a a -> ((lista-de a) -> (lista-de a))
(define (reemplazador viejo nuevo)
  (lambda (l)
    (map (lambda (y) (if (equal? y viejo) nuevo y)) l)))

; member compara con equal? y da la cola que empieza en x, o #f.
; firma: a -> ((lista-de a) -> (o-falso a))
(define (buscador x)
  (lambda (l)
    (if (member x l) x #f)))

; Esconder es reemplazar x por (escondido x).
; firma: a -> ((lista-de a) -> (lista-de a))
(define (escondedor x)
  (reemplazador x (list 'escondido x)))

; La tabla queda fija; la clave llega después.
; firma: (tabla-de c v) -> (c -> (o-falso v))
(define (buscador-en-tabla tabla)
  (lambda (clave)
    (busqueda-en-tabla clave tabla
                       (lambda (valor) valor)
                       (lambda () #f))))
;;; alternativa recursiva
; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (cond ((null? tabla) (si-no-esta))
        ((equal? (car (car tabla)) clave) (si-esta (cdr (car tabla))))
        (else (busqueda-en-tabla clave (cdr tabla) si-esta si-no-esta))))

; La función devuelta se llama a sí misma por su nombre, reemplazada: no hace
; falta volver a llamar a la fábrica para cada resto.
; firma: a a -> ((lista-de a) -> (lista-de a))
(define (reemplazador viejo nuevo)
  (define (reemplazada l)
    (cond ((null? l) '())
          ((equal? (car l) viejo) (cons nuevo (reemplazada (cdr l))))
          (else (cons (car l) (reemplazada (cdr l))))))
  reemplazada)

; firma: a -> ((lista-de a) -> (o-falso a))
(define (buscador x)
  (define (encontrado l)
    (cond ((null? l) #f)
          ((equal? (car l) x) x)
          (else (encontrado (cdr l)))))
  encontrado)

; firma: a -> ((lista-de a) -> (lista-de a))
(define (escondedor x)
  (reemplazador x (list 'escondido x)))

; firma: (tabla-de c v) -> (c -> (o-falso v))
(define (buscador-en-tabla tabla)
  (lambda (clave)
    (busqueda-en-tabla clave tabla
                       (lambda (valor) valor)
                       (lambda () #f))))
;;; alternativa de-primer-orden
; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (cond ((null? tabla) (si-no-esta))
        ((equal? (car (car tabla)) clave) (si-esta (cdr (car tabla))))
        (else (busqueda-en-tabla clave (cdr tabla) si-esta si-no-esta))))

; reemplazado, del ejercicio 3-10-36, con todos los argumentos juntos.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado viejo nuevo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo) (cons nuevo (reemplazado viejo nuevo (cdr l))))
        (else (cons (car l) (reemplazado viejo nuevo (cdr l))))))

; La fábrica solo separa los argumentos: los dos primeros ahora, la
; lista después.
; firma: a a -> ((lista-de a) -> (lista-de a))
(define (reemplazador viejo nuevo)
  (lambda (l) (reemplazado viejo nuevo l)))

; firma: a -> ((lista-de a) -> (o-falso a))
(define (buscador x)
  (lambda (l)
    (if (member x l) x #f)))

; firma: a -> ((lista-de a) -> (lista-de a))
(define (escondedor x)
  (lambda (l) (reemplazado x (list 'escondido x) l)))

; firma: (tabla-de c v) -> (c -> (o-falso v))
(define (buscador-en-tabla tabla)
  (lambda (clave)
    (busqueda-en-tabla clave tabla
                       (lambda (valor) valor)
                       (lambda () #f))))
;;; pruebas
(define precios '((pan . 1200) (yerba . 4300) (leche . 1500)))
(define notas '((ana . 9) (beto . 6)))

(probar "A: dos apariciones" ((reemplazador 'a 'o) '(c a s a)) '(c o s o))
(probar "A: números" ((reemplazador 6 7) '(2 4 6 8 2 4 6)) '(2 4 7 8 2 4 7))
(probar "A: sin apariciones" ((reemplazador 'x 'y) '(a b c)) '(a b c))
(probar "A: la lista vacía" ((reemplazador 'a 'b) '()) '())
(probar "A: reemplaza una sublista entera" ((reemplazador '(1 2) 'par) '((1 2) 3 (1 2)))
        '(par 3 par))
(probar "A: solo en el primer nivel" ((reemplazador 'a 'z) '((a) a)) '((a) z))
(probar "A: dos reemplazadores a la vez"
        (let ((a-por-e (reemplazador 'a 'e)) (s-por-l (reemplazador 's 'l)))
          (list (a-por-e '(m a s a)) (s-por-l '(m a s a))))
        '((m e s e) (m a l a)))
(probar "B: está" ((buscador 4) '(1 2 3 4 5)) 4)
(probar "B: no está" ((buscador 4) '(1 2 3)) #f)
(probar "B: una cadena" ((buscador "té") '("mate" "té")) "té")
(probar "B: una lista como elemento" ((buscador '(1 2)) '(0 (1 2))) '(1 2))
(probar "B: dos buscadores a la vez"
        (let ((de-a (buscador 'a)) (de-z (buscador 'z)))
          (list (de-a '(c a s a)) (de-z '(c a s a))))
        '(a #f))
(probar "C: esconde cada aparición" ((escondedor 4) '(4 1 4))
        '((escondido 4) 1 (escondido 4)))
(probar "C: sin apariciones" ((escondedor 4) '(1 2 3)) '(1 2 3))
(probar "C: otro elemento" ((escondedor 'sal) '(pan sal)) '(pan (escondido sal)))
(probar "B y C: el buscador no encuentra lo escondido"
        ((buscador 4) ((escondedor 4) '(1 2 3 4 5))) #f)
(probar "B y C: los demás se siguen encontrando"
        ((buscador 1) ((escondedor 4) '(4 1 4))) 1)
(probar "B y C: lo escondido se encuentra si se busca escondido"
        ((buscador '(escondido 4)) ((escondedor 4) '(4))) '(escondido 4))
(probar "A y C: un reemplazador deshace el escondite"
        ((reemplazador '(escondido 4) 4) ((escondedor 4) '(1 4 2 4))) '(1 4 2 4))
(probar "D: una clave que está" ((buscador-en-tabla precios) 'yerba) 4300)
(probar "D: una clave que no está" ((buscador-en-tabla precios) 'cafe) #f)
(probar "D: con map" (map (buscador-en-tabla precios) '(leche pan te)) '(1500 1200 #f))
(probar "D: la tabla vacía" ((buscador-en-tabla '()) 'pan) #f)
(probar "D: dos tablas a la vez"
        (let ((precio (buscador-en-tabla precios)) (nota (buscador-en-tabla notas)))
          (list (precio 'pan) (nota 'beto) (nota 'pan)))
        '(1200 6 #f))
