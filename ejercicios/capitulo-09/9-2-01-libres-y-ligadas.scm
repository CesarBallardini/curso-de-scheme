; fuentes: C311-a2-9, C311-a2-10, C311-a2-11, C311-a2-12, C311-a2-16, FRSF-guia1-ej2
;;; propuesto
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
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

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; libre-en?: si x aparece libre en t. Una variable es libre en sí misma;
; en λy.M, x aparece libre si es distinta de y y aparece libre en M; en
; (M N), si aparece libre en M o en N.
;    (libre-en? 'y '(λ x (x y)))    ; ⇒ #t
;    (libre-en? 'x '(λ x (x y)))    ; ⇒ #f
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  ...)

; ligada-en?: si x tiene alguna aparición ligada en t, es decir, dentro
; de una abstracción λx.M. El parámetro, el sitio de ligadura, no es una
; aparición.
;    (ligada-en? 'x '(λ x (x y)))   ; ⇒ #t
;    (ligada-en? 'x '(λ x y))       ; ⇒ #f
; firma: simbolo termino -> booleano
(define (ligada-en? x t)
  ...)

; libres: el conjunto de las variables libres de t.
;    (libres '((λ x (y x)) (λ y (x y))))   ; ⇒ (y x)
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  ...)

; ligadas: el conjunto de las variables con alguna aparición ligada.
;    (ligadas '((λ x (y x)) (λ y (x y))))  ; ⇒ (x y)
; firma: termino -> (conjunto-de simbolo)
(define (ligadas t)
  ...)

; libre-y-ligada: la lista de las dos respuestas, (libre ligada).
;    (libre-y-ligada 'x '((λ x x) x))      ; ⇒ (#t #t)
; firma: simbolo termino -> (lista booleano booleano)
(define (libre-y-ligada x t)
  ...)
;;; solucion
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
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

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; libre-en?: la definición de la cátedra, un caso por clase de término.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))

; ligada-en?: una aparición de x está ligada si está dentro de una λx.
; En λx.M, las apariciones libres de x en M quedan ligadas por esa λ; las
; demás ya estaban ligadas en M.
; firma: simbolo termino -> booleano
(define (ligada-en? x t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (or (and (eq? (parametro-de t) x)
                  (libre-en? x (cuerpo-de t)))
             (ligada-en? x (cuerpo-de t))))
        (else (or (ligada-en? x (operador-de t))
                  (ligada-en? x (operando-de t))))))

; libres: la variable sola; las del cuerpo menos el parámetro; la unión
; de las dos partes.
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; ligadas: ninguna en una variable; en λx.M, las de M, y x si aparece
; libre en M; la unión de las dos partes.
; firma: termino -> (conjunto-de simbolo)
(define (ligadas t)
  (cond ((variable? t) '())
        ((abstraccion? t)
         (if (libre-en? (parametro-de t) (cuerpo-de t))
             (agregado (parametro-de t) (ligadas (cuerpo-de t)))
             (ligadas (cuerpo-de t))))
        (else (union (ligadas (operador-de t))
                     (ligadas (operando-de t))))))

; libre-y-ligada: las dos respuestas, en una lista.
; firma: simbolo termino -> (lista booleano booleano)
(define (libre-y-ligada x t)
  (list (libre-en? x t) (ligada-en? x t)))
;;; alternativa desde-los-conjuntos
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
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

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; Primero los dos conjuntos, por casos; las preguntas por una variable
; salen de ellos con pertenece?.
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; El parámetro se agrega si está entre las libres del cuerpo.
; firma: termino -> (conjunto-de simbolo)
(define (ligadas t)
  (cond ((variable? t) '())
        ((abstraccion? t)
         (if (pertenece? (parametro-de t) (libres (cuerpo-de t)))
             (agregado (parametro-de t) (ligadas (cuerpo-de t)))
             (ligadas (cuerpo-de t))))
        (else (union (ligadas (operador-de t))
                     (ligadas (operando-de t))))))

; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (pertenece? x (libres t)))

; firma: simbolo termino -> booleano
(define (ligada-en? x t)
  (pertenece? x (ligadas t)))

; firma: simbolo termino -> (lista booleano booleano)
(define (libre-y-ligada x t)
  (list (libre-en? x t) (ligada-en? x t)))
;;; alternativa con-acumulador
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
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

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; sin-repetidos, del ejercicio 3-8-01, dada.
; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; El recorrido del ejemplo 9-2-no-declaradas, con las declaradas de
; alrededor. ligadas? elige qué apariciones se juntan: con #f, las que
; no están declaradas; con #t, las que sí.
; firma: booleano termino (lista-de simbolo) -> (lista-de simbolo)
(define (apariciones-entre ligadas? t declaradas)
  (cond ((variable? t)
         (if (eq? (pertenece? (nombre-de-variable t) declaradas) ligadas?)
             (list (nombre-de-variable t))
             '()))
        ((abstraccion? t)
         (apariciones-entre ligadas? (cuerpo-de t)
                            (cons (parametro-de t) declaradas)))
        (else (append (apariciones-entre ligadas? (operador-de t) declaradas)
                      (apariciones-entre ligadas? (operando-de t) declaradas)))))

; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (sin-repetidos (apariciones-entre #f t '())))

; firma: termino -> (conjunto-de simbolo)
(define (ligadas t)
  (sin-repetidos (apariciones-entre #t t '())))

; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (pertenece? x (libres t)))

; firma: simbolo termino -> booleano
(define (ligada-en? x t)
  (pertenece? x (ligadas t)))

; Las dos respuestas en una sola pasada: cada aparición de x responde
; (libre ligada) según las declaradas, y las respuestas de las dos
; partes de una aplicación se juntan con or, cada una con la suya.
; firma: simbolo termino (lista-de simbolo) -> (lista booleano booleano)
(define (libre-y-ligada-entre x t declaradas)
  (cond ((variable? t)
         (cond ((not (eq? (nombre-de-variable t) x)) (list #f #f))
               ((pertenece? x declaradas) (list #f #t))
               (else (list #t #f))))
        ((abstraccion? t)
         (libre-y-ligada-entre x (cuerpo-de t)
                               (cons (parametro-de t) declaradas)))
        (else
         (let ((izquierda (libre-y-ligada-entre x (operador-de t) declaradas))
               (derecha (libre-y-ligada-entre x (operando-de t) declaradas)))
           (list (or (car izquierda) (car derecha))
                 (or (cadr izquierda) (cadr derecha)))))))

; firma: simbolo termino -> (lista booleano booleano)
(define (libre-y-ligada x t)
  (libre-y-ligada-entre x t '()))
;;; pruebas
(define terminos-de-catedra
  '(x
    (λ x (x y))
    ((λ x x) (λ y y))
    (λ f (λ x (f (f x))))
    ((λ x (λ y (x y))) y)
    ((λ x ((λ y y) x)) ((λ z z) w))
    (((λ x (λ y x)) a) b)
    ((λ f (f a)) (λ x ((λ y y) x)))
    (λ x ((λ y (y x)) (λ z z)))
    ((λ x (λ y ((x y) z))) (λ w (w y)))))
(define terminos-codificados
  '((λ x (λ y x))
    (λ x (λ y y))
    (λ p ((p (λ x (λ y y))) (λ x (λ y x))))
    (λ p (λ q ((p q) (λ x (λ y y)))))
    (λ a (λ b (λ s ((s a) b))))
    (λ p (p (λ x (λ y x))))
    (λ f (λ x x))
    (λ f (λ x (f x)))
    (λ f (λ x (f (f (f x)))))
    (λ n (λ f (λ x (f ((n f) x)))))
    (λ m (λ n (λ f (λ x ((m f) ((n f) x))))))
    (((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x (f (f x)))))
     (λ f (λ x (f (f (f x))))))
    ((λ x (x x)) (λ x (x x)))
    (λ f ((λ x (f (x x))) (λ x (f (x x)))))))
(define terminos-ocultos
  '(x1
    (λ x1 (x1 y2))
    ((λ y (λ y1 (y y1))) y1)
    (λ abc12 (λ q7 (q7 abc12)))
    ((λ x ((x x) x)) (λ x ((x x) x)))
    (λ a (λ b (λ c (λ d (λ e (λ f (λ g (λ h (h (g (f (e (d (c (b a)))))))))))))))
    (((((f a) b) c) d) e)
    (λ punto (λ abre (abre punto)))
    (λ x (λ x x))
    (x (λ x (λ y ((x y) (λ x (z x))))))))
(define (prueba-pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (prueba-pertenece? x (cdr l)))))
(define (prueba-sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (prueba-sin-todos x (cdr l)))
        (else (cons (car l) (prueba-sin-todos x (cdr l))))))
(define (prueba-sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (prueba-sin-repetidos (prueba-sin-todos (car l) (cdr l))))))
(define (prueba-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))
; Un conjunto se compara sin orden y sin repetidos: ordenado.
(define (prueba-como-conjunto l)
  (sort (prueba-sin-repetidos l) prueba-anterior?))
(define (prueba-booleano v)
  (if v #t #f))
; Las apariciones de t, de izquierda a derecha, cada una como
; (nombre ligada?), con las declaradas de alrededor.
(define (prueba-marcas t declaradas)
  (cond ((symbol? t) (list (list t (prueba-pertenece? t declaradas))))
        ((eq? (car t) 'λ) (prueba-marcas (caddr t) (cons (cadr t) declaradas)))
        (else (append (prueba-marcas (car t) declaradas)
                      (prueba-marcas (cadr t) declaradas)))))
(define (prueba-de-marcas ligada? t)
  (let loop ((ms (prueba-marcas t '())))
    (cond ((null? ms) '())
          ((eq? (cadr (car ms)) ligada?) (cons (car (car ms)) (loop (cdr ms))))
          (else (loop (cdr ms))))))
(define (prueba-libres t)
  (prueba-como-conjunto (prueba-de-marcas #f t)))
(define (prueba-ligadas t)
  (prueba-como-conjunto (prueba-de-marcas #t t)))
(define (prueba-variables t)
  (prueba-como-conjunto (map car (prueba-marcas t '()))))
; Las preguntas de libre-y-ligada para un término: cada variable que
; aparece, y una que no aparece.
(define (prueba-preguntas t)
  (cons 'q (prueba-variables t)))
(define prueba-de-catedra-1 '((λ x (y x)) (λ y (x y))))
(define prueba-de-catedra-2 '((λ x (λ y ((x y) z))) (λ w (w y))))
(probar "x es libre en x" (prueba-booleano (libre-en? 'x 'x)) #t)
(probar "y no es libre en x" (prueba-booleano (libre-en? 'y 'x)) #f)
(probar "en λx.x, x no es libre" (prueba-booleano (libre-en? 'x '(λ x x))) #f)
(probar "en λy.x, x es libre" (prueba-booleano (libre-en? 'x '(λ y x))) #t)
(probar "en λx.(x y), y es libre" (prueba-booleano (libre-en? 'y '(λ x (x y)))) #t)
(probar "en λx.λx.x, x no es libre" (prueba-booleano (libre-en? 'x '(λ x (λ x x)))) #f)
(probar "en ((λx.x) x), x es libre" (prueba-booleano (libre-en? 'x '((λ x x) x))) #t)
(probar "en el término de 6.4, x es libre" (prueba-booleano (libre-en? 'x prueba-de-catedra-1)) #t)
(probar "en λf.(λx.(f x) (x f)), f no es libre"
        (prueba-booleano (libre-en? 'f '(λ f ((λ x (f x)) (x f))))) #f)
(probar "en λf.(λx.(f x) (x f)), x es libre"
        (prueba-booleano (libre-en? 'x '(λ f ((λ x (f x)) (x f))))) #t)
(probar "una variable que no aparece no es libre"
        (prueba-booleano (libre-en? 'q prueba-de-catedra-2)) #f)
(probar "x no es ligada en x" (prueba-booleano (ligada-en? 'x 'x)) #f)
(probar "en λx.x, x es ligada" (prueba-booleano (ligada-en? 'x '(λ x x))) #t)
(probar "en λx.y, x no es ligada: el parámetro no es una aparición"
        (prueba-booleano (ligada-en? 'x '(λ x y))) #f)
(probar "en λx.λx.x, x es ligada" (prueba-booleano (ligada-en? 'x '(λ x (λ x x)))) #t)
(probar "en ((λx.x) x), x es ligada" (prueba-booleano (ligada-en? 'x '((λ x x) x))) #t)
(probar "en λy.(x y), x no es ligada" (prueba-booleano (ligada-en? 'x '(λ y (x y)))) #f)
(probar "en λf.(λx.(f x) (x f)), x es ligada"
        (prueba-booleano (ligada-en? 'x '(λ f ((λ x (f x)) (x f))))) #t)
(probar "en el término de la traza, y es ligada" (prueba-booleano (ligada-en? 'y prueba-de-catedra-2)) #t)
(probar "en el término de la traza, z no es ligada" (prueba-booleano (ligada-en? 'z prueba-de-catedra-2)) #f)
(probar "las libres de una variable" (prueba-como-conjunto (libres 'x)) '(x))
(probar "las libres de λx.x" (prueba-como-conjunto (libres '(λ x x))) '())
(probar "las libres de λx.λx.x" (prueba-como-conjunto (libres '(λ x (λ x x)))) '())
(probar "las libres de (λx.(x y) x), de la tabla de 6-4-02"
        (prueba-como-conjunto (libres '((λ x (x y)) x))) '(x y))
(probar "las libres de λf.(λx.(f x) (x f)), de la tabla de 6-4-02"
        (prueba-como-conjunto (libres '(λ f ((λ x (f x)) (x f))))) '(x))
(probar "las libres de λx.λy.(y x), de la tabla de 6-4-02"
        (prueba-como-conjunto (libres '(λ x (λ y (y x))))) '())
(probar "las libres de ((λx.(x z) λz.(z w)) z), de la tabla de 6-4-02"
        (prueba-como-conjunto (libres '(((λ x (x z)) (λ z (z w))) z))) '(w z))
(probar "las libres de ((x y) (x z))" (prueba-como-conjunto (libres '((x y) (x z)))) '(x y z))
(probar "las libres del término de la traza" (prueba-como-conjunto (libres prueba-de-catedra-2)) '(y z))
(probar "libres: terminos-de-catedra"
        (map (lambda (t) (prueba-como-conjunto (libres t))) terminos-de-catedra)
        (map prueba-libres terminos-de-catedra))
(probar "libres: terminos-codificados, todos cerrados"
        (map (lambda (t) (prueba-como-conjunto (libres t))) terminos-codificados)
        (map prueba-libres terminos-codificados))
(probar "libres: terminos-ocultos"
        (map (lambda (t) (prueba-como-conjunto (libres t))) terminos-ocultos)
        (map prueba-libres terminos-ocultos))
(probar "las ligadas de una variable" (prueba-como-conjunto (ligadas 'x)) '())
(probar "las ligadas de λx.y" (prueba-como-conjunto (ligadas '(λ x y))) '())
(probar "las ligadas de λx.x" (prueba-como-conjunto (ligadas '(λ x x))) '(x))
(probar "las ligadas de λx.λx.x" (prueba-como-conjunto (ligadas '(λ x (λ x x)))) '(x))
(probar "las ligadas del término de 6.4" (prueba-como-conjunto (ligadas prueba-de-catedra-1)) '(x y))
(probar "las ligadas del término de la traza"
        (prueba-como-conjunto (ligadas prueba-de-catedra-2)) '(w x y))
(probar "ligadas: terminos-de-catedra"
        (map (lambda (t) (prueba-como-conjunto (ligadas t))) terminos-de-catedra)
        (map prueba-ligadas terminos-de-catedra))
(probar "ligadas: terminos-codificados"
        (map (lambda (t) (prueba-como-conjunto (ligadas t))) terminos-codificados)
        (map prueba-ligadas terminos-codificados))
(probar "ligadas: terminos-ocultos"
        (map (lambda (t) (prueba-como-conjunto (ligadas t))) terminos-ocultos)
        (map prueba-ligadas terminos-ocultos))
(probar "libre-y-ligada de x en x" (map prueba-booleano (libre-y-ligada 'x 'x)) '(#t #f))
(probar "libre-y-ligada de x en λx.x" (map prueba-booleano (libre-y-ligada 'x '(λ x x))) '(#f #t))
(probar "libre-y-ligada de x en ((λx.x) x)" (map prueba-booleano (libre-y-ligada 'x '((λ x x) x))) '(#t #t))
(probar "libre-y-ligada de x en λx.y" (map prueba-booleano (libre-y-ligada 'x '(λ x y))) '(#f #f))
(probar "libre-y-ligada: terminos-de-catedra, cada variable y una que no está"
        (map (lambda (t)
               (map (lambda (x) (map prueba-booleano (libre-y-ligada x t)))
                    (prueba-preguntas t)))
             terminos-de-catedra)
        (map (lambda (t)
               (map (lambda (x) (list (prueba-pertenece? x (prueba-libres t))
                                      (prueba-pertenece? x (prueba-ligadas t))))
                    (prueba-preguntas t)))
             terminos-de-catedra))
(probar "libre-y-ligada: terminos-codificados, cada variable y una que no está"
        (map (lambda (t)
               (map (lambda (x) (map prueba-booleano (libre-y-ligada x t)))
                    (prueba-preguntas t)))
             terminos-codificados)
        (map (lambda (t)
               (map (lambda (x) (list (prueba-pertenece? x (prueba-libres t))
                                      (prueba-pertenece? x (prueba-ligadas t))))
                    (prueba-preguntas t)))
             terminos-codificados))
(probar "libre-y-ligada: terminos-ocultos, cada variable y una que no está"
        (map (lambda (t)
               (map (lambda (x) (map prueba-booleano (libre-y-ligada x t)))
                    (prueba-preguntas t)))
             terminos-ocultos)
        (map (lambda (t)
               (map (lambda (x) (list (prueba-pertenece? x (prueba-libres t))
                                      (prueba-pertenece? x (prueba-ligadas t))))
                    (prueba-preguntas t)))
             terminos-ocultos))
