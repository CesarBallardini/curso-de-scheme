; fuentes: C311-F15-a2-D2
;;; propuesto
; alfa-equivalentes?: si dos términos difieren solo en los nombres de
; sus variables ligadas.
;    (alfa-equivalentes? '(λ x (x z)) '(λ y (y z)))      ; ⇒ #t
;    (alfa-equivalentes? '(λ x (λ y x)) '(λ y (λ y y)))  ; ⇒ #f
; A. Con en-indices-de-bruijn, del ejercicio 6-4-20.
; B. Sin índices: recorriendo los dos términos a la vez, con una lista
;    de pares de variables ligadas. Verificar prueba la versión que
;    quede escrita en el bloque.

; La interfaz de los términos, del ejercicio 6-4-06.
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))

; firma: termino -> simbolo
(define (parametro-de abstraccion)
  (cadr abstraccion))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; en-indices-de-bruijn, del ejercicio 6-4-20.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))

; firma: termino (lista-de simbolo) -> termino-sin-nombres
(define (en-indices-con-ligadas t ligadas)
  (cond ((variable? t)
         (let ((indice (indice-de-ligadura t ligadas)))
           (if indice indice t)))
        ((abstraccion? t)
         (list 'λ (en-indices-con-ligadas (cuerpo-de t)
                                          (cons (parametro-de t) ligadas))))
        (else
         (list (en-indices-con-ligadas (operador-de t) ligadas)
               (en-indices-con-ligadas (operando-de t) ligadas)))))

; firma: termino -> termino-sin-nombres
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))

; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  ...)
;;; solucion
; La interfaz de los términos, del ejercicio 6-4-06.
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))

(define (parametro-de abstraccion)
  (cadr abstraccion))

(define (cuerpo-de t)
  (caddr t))

(define (operador-de t)
  (car t))

(define (operando-de t)
  (cadr t))

; en-indices-de-bruijn, del ejercicio 6-4-20.
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))

(define (en-indices-con-ligadas t ligadas)
  (cond ((variable? t)
         (let ((indice (indice-de-ligadura t ligadas)))
           (if indice indice t)))
        ((abstraccion? t)
         (list 'λ (en-indices-con-ligadas (cuerpo-de t)
                                          (cons (parametro-de t) ligadas))))
        (else
         (list (en-indices-con-ligadas (operador-de t) ligadas)
               (en-indices-con-ligadas (operando-de t) ligadas)))))

(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))

; Sin los nombres ligados, dos términos α-equivalentes son la misma
; lista.
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-de-bruijn t1) (en-indices-de-bruijn t2)))
;;; alternativa con-pares
; La interfaz de los términos, del ejercicio 6-4-06.
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))

(define (parametro-de abstraccion)
  (cadr abstraccion))

(define (cuerpo-de t)
  (caddr t))

(define (operador-de t)
  (car t))

(define (operando-de t)
  (cadr t))

; pares: un par (x1 . x2) por cada par de λ que se atravesaron a la vez,
; el más cercano primero. x1 y x2 son la misma variable si las ligan λ
; del mismo par, o si las dos son libres y tienen el mismo nombre.
; firma: simbolo simbolo (lista-de (par-de simbolo simbolo)) -> booleano
(define (misma-variable? x1 x2 pares)
  (cond ((null? pares) (eq? x1 x2))
        ((eq? x1 (car (car pares))) (eq? x2 (cdr (car pares))))
        ((eq? x2 (cdr (car pares))) #f)
        (else (misma-variable? x1 x2 (cdr pares)))))

; Los dos términos se recorren a la vez: tienen que tener la misma forma
; en cada lugar.
; firma: termino termino (lista-de (par-de simbolo simbolo)) -> booleano
(define (equivalentes-con-pares? t1 t2 pares)
  (cond ((and (variable? t1) (variable? t2))
         (misma-variable? t1 t2 pares))
        ((and (abstraccion? t1) (abstraccion? t2))
         (equivalentes-con-pares? (cuerpo-de t1)
                                  (cuerpo-de t2)
                                  (cons (cons (parametro-de t1) (parametro-de t2))
                                        pares)))
        ((and (aplicacion? t1) (aplicacion? t2))
         (and (equivalentes-con-pares? (operador-de t1) (operador-de t2) pares)
              (equivalentes-con-pares? (operando-de t1) (operando-de t2) pares)))
        (else #f)))

(define (alfa-equivalentes? t1 t2)
  (equivalentes-con-pares? t1 t2 '()))
;;; pruebas
(probar "dos identidades"
        (alfa-equivalentes? '(λ x x) '(λ y y))
        #t)
(probar "la misma variable libre"
        (alfa-equivalentes? '(λ x (x z)) '(λ y (y z)))
        #t)
(probar "variables libres distintas"
        (alfa-equivalentes? '(λ x (x z)) '(λ x (x w)))
        #f)
(probar "los nombres cambiados de lugar"
        (alfa-equivalentes? '(λ x (λ y (x y))) '(λ y (λ x (y x))))
        #t)
(probar "los mismos nombres, el cuerpo al revés"
        (alfa-equivalentes? '(λ x (λ y (x y))) '(λ x (λ y (y x))))
        #f)
(probar "un renombre que captura"
        (alfa-equivalentes? '(λ x (λ y x)) '(λ y (λ y y)))
        #f)
(probar "una libre frente a una ligada del mismo nombre"
        (alfa-equivalentes? '(λ x y) '(λ y y))
        #f)
(probar "una ligada frente a una libre del mismo nombre"
        (alfa-equivalentes? '(λ y y) '(λ x y))
        #f)
(probar "dos variables iguales"
        (alfa-equivalentes? 'x 'x)
        #t)
(probar "dos variables distintas"
        (alfa-equivalentes? 'x 'y)
        #f)
(probar "una abstracción y una aplicación"
        (alfa-equivalentes? '(λ x x) '(x x))
        #f)
(probar "ligada a la izquierda, libre a la derecha"
        (alfa-equivalentes? '((λ x x) x) '((λ z z) x))
        #t)
(probar "la libre de la derecha no se renombra"
        (alfa-equivalentes? '((λ x x) x) '((λ z z) z))
        #f)
(probar "la λ de adentro tapa a la de afuera"
        (alfa-equivalentes? '(λ x (λ x x)) '(λ a (λ b b)))
        #t)
(probar "la x de adentro no es la de afuera"
        (alfa-equivalentes? '(λ x (λ x x)) '(λ a (λ b a)))
        #f)
(probar "el dos de Church con otros nombres"
        (alfa-equivalentes? '(λ f (λ x (f (f x)))) '(λ g (λ y (g (g y)))))
        #t)
