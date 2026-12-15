; fuentes: C311-a3-1, HtDP2e-ej-517
;;; propuesto
; en-indices-de-bruijn: el término escrito sin los nombres de sus
; variables ligadas. Cada abstracción (λ x M) pierde su parámetro y queda
; (λ M'); cada aparición ligada se reemplaza por la cantidad de λ que hay
; entre ella y la λ que la liga, contando desde 0 (la más cercana es la
; 0). Las variables libres quedan con su nombre.
;    (en-indices-de-bruijn '(λ x (λ y (x y))))  ; ⇒ (λ (λ (1 0)))
;    (en-indices-de-bruijn '(λ x (x z)))        ; ⇒ (λ (0 z))
; Conviene una función auxiliar con un acumulador: la lista de las
; variables ligadas alrededor del término, de la más cercana a la más
; lejana.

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

; firma: termino -> termino-sin-nombres
(define (en-indices-de-bruijn t)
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

(define (parametro-de abstraccion)
  (cadr abstraccion))

(define (cuerpo-de t)
  (caddr t))

(define (operador-de t)
  (car t))

(define (operando-de t)
  (cadr t))

; La posición de x en la lista de ligadas, desde 0: la cantidad de λ
; entre la aparición y la que la liga. #f si ninguna λ de alrededor la
; liga. La primera vez que aparece es la λ más cercana.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))

; ligadas: las variables que ligan las λ de alrededor de t, de la más
; cercana a la más lejana. Al entrar en una abstracción, su parámetro
; pasa a ser el más cercano.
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
;;; alternativa con-niveles
; La interfaz de los términos, del ejercicio 6-4-06.
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

(define (parametro-de abstraccion)
  (cadr abstraccion))

(define (cuerpo-de t)
  (caddr t))

(define (operador-de t)
  (car t))

(define (operando-de t)
  (cadr t))

; nivel: cuántas λ rodean a t. ligadas: una lista de asociación que da,
; para cada variable ligada, el nivel de la λ que la liga (la más
; cercana primero, así assq encuentra la que manda). Entre una aparición
; y su λ hay nivel - (su nivel) - 1 λ.
; firma: termino (tabla-de simbolo natural) natural -> termino-sin-nombres
(define (en-indices-por-niveles t ligadas nivel)
  (cond ((variable? t)
         (let ((par (assq t ligadas)))
           (if par (- nivel (cdr par) 1) t)))
        ((abstraccion? t)
         (list 'λ (en-indices-por-niveles (cuerpo-de t)
                                          (cons (cons (parametro-de t) nivel) ligadas)
                                          (+ nivel 1))))
        (else
         (list (en-indices-por-niveles (operador-de t) ligadas nivel)
               (en-indices-por-niveles (operando-de t) ligadas nivel)))))

(define (en-indices-de-bruijn t)
  (en-indices-por-niveles t '() 0))
;;; pruebas
(probar "una variable libre queda con su nombre"
        (en-indices-de-bruijn 'x)
        'x)
(probar "la identidad"
        (en-indices-de-bruijn '(λ x x))
        '(λ 0))
(probar "la λ más cercana es la 0"
        (en-indices-de-bruijn '(λ x (λ y (x y))))
        '(λ (λ (1 0))))
(probar "las mismas λ, el cuerpo al revés"
        (en-indices-de-bruijn '(λ x (λ y (y x))))
        '(λ (λ (0 1))))
(probar "una libre dentro de una abstracción"
        (en-indices-de-bruijn '(λ x (x z)))
        '(λ (0 z)))
(probar "la λ de adentro tapa a la de afuera"
        (en-indices-de-bruijn '(λ x (λ x x)))
        '(λ (λ 0)))
(probar "la misma x, ligada por dos λ distintas"
        (en-indices-de-bruijn '(λ x (x (λ x x))))
        '(λ (0 (λ 0))))
(probar "x ligada a la izquierda y libre a la derecha"
        (en-indices-de-bruijn '((λ x x) x))
        '((λ 0) x))
(probar "la misma variable, con otro índice a otra profundidad"
        (en-indices-de-bruijn '(λ x ((λ y (x y)) x)))
        '(λ ((λ (1 0)) 0)))
(probar "el dos de Church"
        (en-indices-de-bruijn '(λ f (λ x (f (f x)))))
        '(λ (λ (1 (1 0)))))
(probar "tres λ anidadas"
        (en-indices-de-bruijn '(λ x (λ y (λ z ((x z) (y z))))))
        '(λ (λ (λ ((2 0) (1 0))))))
(probar "dos términos que difieren en los nombres ligados dan lo mismo"
        (equal? (en-indices-de-bruijn '(λ a (λ b (b a))))
                (en-indices-de-bruijn '(λ u (λ v (v u)))))
        #t)
