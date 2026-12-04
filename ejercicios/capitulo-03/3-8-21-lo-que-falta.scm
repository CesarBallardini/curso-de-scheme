; fuentes: ML-4.22
;;; propuesto
; Una receta es una lista (nombre ingrediente ...); sus ingredientes y la
; despensa son conjuntos de símbolos.
; faltantes: los ingredientes de la receta que no están en la despensa.
; se-puede-hacer?: si no falta ningún ingrediente.
; recetas-posibles: los nombres de las recetas que se pueden hacer con la
; despensa, en el mismo orden.
; pertenece?, diferencia (3-8-05) y subconjunto? ya están escritas.
; (faltantes tortilla '(huevo sal papa)) ; ⇒ (cebolla)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

(define tortilla '(tortilla huevo papa cebolla))
(define ensalada '(ensalada lechuga tomate cebolla))
(define panqueques '(panqueques harina huevo leche))
(define recetario (list tortilla ensalada panqueques))

; firma: receta (conjunto-de simbolo) -> (conjunto-de simbolo)
(define (faltantes receta despensa)
  ...)

; firma: receta (conjunto-de simbolo) -> booleano
(define (se-puede-hacer? receta despensa)
  ...)

; firma: (lista-de receta) (conjunto-de simbolo) -> (lista-de simbolo)
(define (recetas-posibles recetas despensa)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

(define tortilla '(tortilla huevo papa cebolla))
(define ensalada '(ensalada lechuga tomate cebolla))
(define panqueques '(panqueques harina huevo leche))
(define recetario (list tortilla ensalada panqueques))

; Los ingredientes son el resto de la receta, sin el nombre.
; firma: receta (conjunto-de simbolo) -> (conjunto-de simbolo)
(define (faltantes receta despensa)
  (diferencia (cdr receta) despensa))

; firma: receta (conjunto-de simbolo) -> booleano
(define (se-puede-hacer? receta despensa)
  (subconjunto? (cdr receta) despensa))

; El molde «filtrar», que guarda el nombre de cada receta que se puede
; hacer.
; firma: (lista-de receta) (conjunto-de simbolo) -> (lista-de simbolo)
(define (recetas-posibles recetas despensa)
  (cond ((null? recetas) '())
        ((se-puede-hacer? (car recetas) despensa)
         (cons (car (car recetas)) (recetas-posibles (cdr recetas) despensa)))
        (else (recetas-posibles (cdr recetas) despensa))))
;;; pruebas
(probar "falta la cebolla" (faltantes tortilla '(huevo sal papa)) '(cebolla))
(probar "no falta nada" (faltantes ensalada '(cebolla tomate lechuga aceite)) '())
(probar "falta todo" (faltantes panqueques '()) '(harina huevo leche))
(probar "se puede" (se-puede-hacer? panqueques '(leche huevo harina sal)) #t)
(probar "no se puede" (se-puede-hacer? tortilla '(huevo papa)) #f)
(probar "dos posibles"
        (recetas-posibles recetario '(huevo papa cebolla lechuga tomate))
        '(tortilla ensalada))
(probar "ninguna" (recetas-posibles recetario '(sal)) '())
(probar "todas"
        (recetas-posibles recetario '(huevo papa cebolla lechuga tomate harina leche))
        '(tortilla ensalada panqueques))
