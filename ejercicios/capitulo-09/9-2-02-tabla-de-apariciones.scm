; fuentes: HtDP2e-ej-515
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
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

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

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; A. marcado: el término con cada aparición de una variable x cambiada
; por (libre x) o por (ligada x). Las λ y las aplicaciones quedan como
; están, con sus partes marcadas. El resultado no es un término: (libre
; x) se leería como una aplicación.
;    (marcado '(λ x (x y)))          ; ⇒ (λ x ((ligada x) (libre y)))
; firma: termino -> s-expresion
(define (marcado t)
  ...)

; B. tabla-de-apariciones: una fila (x libres ligadas) por cada variable
; que aparece en t, con la cantidad de apariciones libres y ligadas de
; x, y las filas en orden alfabético.
;    (tabla-de-apariciones '((λ x (y x)) (λ y (x y))))
;    ; ⇒ ((x 1 1) (y 1 1))
; firma: termino -> (lista-de (lista simbolo natural natural))
(define (tabla-de-apariciones t)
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
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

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

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; El recorrido con las declaradas de alrededor (ejemplo
; 9-2-no-declaradas): una aparición es ligada si su nombre está entre
; ellas. Las λ y las aplicaciones se vuelven a armar con las partes
; marcadas.
; firma: termino (lista-de simbolo) -> s-expresion
(define (marcado-entre t declaradas)
  (cond ((variable? t)
         (list (if (pertenece? (nombre-de-variable t) declaradas) 'ligada 'libre)
               (nombre-de-variable t)))
        ((abstraccion? t)
         (crea-abstraccion (parametro-de t)
                           (marcado-entre (cuerpo-de t)
                                          (cons (parametro-de t) declaradas))))
        (else
         (crea-aplicacion (marcado-entre (operador-de t) declaradas)
                          (marcado-entre (operando-de t) declaradas)))))

; firma: termino -> s-expresion
(define (marcado t)
  (marcado-entre t '()))

; Las marcas sueltas, de izquierda a derecha: el mismo recorrido, que
; junta las marcas en una lista en lugar de armar el término.
; firma: termino (lista-de simbolo) -> (lista-de (lista simbolo simbolo))
(define (marcas-entre t declaradas)
  (cond ((variable? t)
         (list (list (if (pertenece? (nombre-de-variable t) declaradas) 'ligada 'libre)
                     (nombre-de-variable t))))
        ((abstraccion? t)
         (marcas-entre (cuerpo-de t) (cons (parametro-de t) declaradas)))
        (else (append (marcas-entre (operador-de t) declaradas)
                      (marcas-entre (operando-de t) declaradas)))))

; Cuántas veces está la marca (clase x) en la lista.
; firma: simbolo simbolo (lista-de (lista simbolo simbolo)) -> natural
(define (cantidad-de-marcas clase x marcas)
  (cond ((null? marcas) 0)
        ((equal? (car marcas) (list clase x))
         (+ 1 (cantidad-de-marcas clase x (cdr marcas))))
        (else (cantidad-de-marcas clase x (cdr marcas)))))

; Una fila por cada nombre que aparece, en orden alfabético.
; firma: termino -> (lista-de (lista simbolo natural natural))
(define (tabla-de-apariciones t)
  (let ((marcas (marcas-entre t '())))
    (map (lambda (x)
           (list x
                 (cantidad-de-marcas 'libre x marcas)
                 (cantidad-de-marcas 'ligada x marcas)))
         (sort (sin-repetidos (map cadr marcas)) nombre-anterior?))))
;;; alternativa desde-el-marcado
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
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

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

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: termino (lista-de simbolo) -> s-expresion
(define (marcado-entre t declaradas)
  (cond ((variable? t)
         (list (if (pertenece? (nombre-de-variable t) declaradas) 'ligada 'libre)
               (nombre-de-variable t)))
        ((abstraccion? t)
         (crea-abstraccion (parametro-de t)
                           (marcado-entre (cuerpo-de t)
                                          (cons (parametro-de t) declaradas))))
        (else
         (crea-aplicacion (marcado-entre (operador-de t) declaradas)
                          (marcado-entre (operando-de t) declaradas)))))

; firma: termino -> s-expresion
(define (marcado t)
  (marcado-entre t '()))

; Una marca es una lista que empieza con libre o con ligada. En el
; término marcado no hay otra cosa así: una λ empieza con λ, y las dos
; partes de una aplicación ya están marcadas, así que son listas.
; firma: s-expresion -> booleano
(define (marca? m)
  (or (eq? (car m) 'libre) (eq? (car m) 'ligada)))

; Las marcas del término marcado, de izquierda a derecha.
; firma: s-expresion -> (lista-de (lista simbolo simbolo))
(define (marcas-de m)
  (cond ((marca? m) (list m))
        ((eq? (car m) 'λ) (marcas-de (caddr m)))
        (else (append (marcas-de (car m)) (marcas-de (cadr m))))))

; La fila de x: se filtran sus marcas y se cuentan las de cada clase.
; firma: simbolo (lista-de (lista simbolo simbolo)) -> (lista simbolo natural natural)
(define (fila-de x marcas)
  (let ((de-x (filtrar-marcas (lambda (m) (eq? (cadr m) x)) marcas)))
    (list x
          (length (filtrar-marcas (lambda (m) (eq? (car m) 'libre)) de-x))
          (length (filtrar-marcas (lambda (m) (eq? (car m) 'ligada)) de-x)))))

; filtrar, de la sección 5.4, para las marcas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar-marcas pred l)
  (cond ((null? l) '())
        ((pred (car l)) (cons (car l) (filtrar-marcas pred (cdr l))))
        (else (filtrar-marcas pred (cdr l)))))

; firma: termino -> (lista-de (lista simbolo natural natural))
(define (tabla-de-apariciones t)
  (let ((marcas (marcas-de (marcado t))))
    (map (lambda (x) (fila-de x marcas))
         (sort (sin-repetidos (map cadr marcas)) nombre-anterior?))))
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
(define (prueba-marcado t declaradas)
  (cond ((symbol? t) (list (if (prueba-pertenece? t declaradas) 'ligada 'libre) t))
        ((eq? (car t) 'λ)
         (list 'λ (cadr t) (prueba-marcado (caddr t) (cons (cadr t) declaradas))))
        (else (list (prueba-marcado (car t) declaradas)
                    (prueba-marcado (cadr t) declaradas)))))
(define (prueba-cuantas x ligada? marcas)
  (cond ((null? marcas) 0)
        ((and (eq? (car (car marcas)) x) (eq? (cadr (car marcas)) ligada?))
         (+ 1 (prueba-cuantas x ligada? (cdr marcas))))
        (else (prueba-cuantas x ligada? (cdr marcas)))))
(define (prueba-tabla t)
  (let ((marcas (prueba-marcas t '())))
    (map (lambda (x) (list x (prueba-cuantas x #f marcas) (prueba-cuantas x #t marcas)))
         (prueba-variables t))))
(probar "marcado de una variable" (marcado 'x) '(libre x))
(probar "marcado de λx.x" (marcado '(λ x x)) '(λ x (ligada x)))
(probar "marcado de λx.y" (marcado '(λ x y)) '(λ x (libre y)))
(probar "marcado de λx.(x y)" (marcado '(λ x (x y))) '(λ x ((ligada x) (libre y))))
(probar "marcado de λx.λx.x" (marcado '(λ x (λ x x))) '(λ x (λ x (ligada x))))
(probar "marcado del término de 6.4"
        (marcado '((λ x (y x)) (λ y (x y))))
        '((λ x ((libre y) (ligada x))) (λ y ((libre x) (ligada y)))))
(probar "marcado del término de la traza"
        (marcado '((λ x (λ y ((x y) z))) (λ w (w y))))
        '((λ x (λ y (((ligada x) (ligada y)) (libre z)))) (λ w ((ligada w) (libre y)))))
(probar "marcado: terminos-de-catedra"
        (map marcado terminos-de-catedra)
        (map (lambda (t) (prueba-marcado t '())) terminos-de-catedra))
(probar "marcado: terminos-codificados"
        (map marcado terminos-codificados)
        (map (lambda (t) (prueba-marcado t '())) terminos-codificados))
(probar "marcado: terminos-ocultos"
        (map marcado terminos-ocultos)
        (map (lambda (t) (prueba-marcado t '())) terminos-ocultos))
(probar "la tabla de una variable" (tabla-de-apariciones 'x) '((x 1 0)))
(probar "la tabla de λx.x" (tabla-de-apariciones '(λ x x)) '((x 0 1)))
(probar "la tabla de λx.y: el parámetro no cuenta" (tabla-de-apariciones '(λ x y)) '((y 1 0)))
(probar "la tabla del término de 6.4"
        (tabla-de-apariciones '((λ x (y x)) (λ y (x y)))) '((x 1 1) (y 1 1)))
(probar "la tabla del término de la traza, en orden alfabético"
        (tabla-de-apariciones '((λ x (λ y ((x y) z))) (λ w (w y))))
        '((w 0 1) (x 0 1) (y 1 1) (z 1 0)))
(probar "la tabla de ((x y) (x z)): cada aparición cuenta"
        (tabla-de-apariciones '((x y) (x z))) '((x 2 0) (y 1 0) (z 1 0)))
(probar "la tabla de Ω" (tabla-de-apariciones '((λ x (x x)) (λ x (x x)))) '((x 0 4)))
(probar "la tabla de λf.(λx.(f x) (x f))"
        (tabla-de-apariciones '(λ f ((λ x (f x)) (x f)))) '((f 0 2) (x 1 1)))
(probar "tabla: terminos-de-catedra"
        (map tabla-de-apariciones terminos-de-catedra)
        (map prueba-tabla terminos-de-catedra))
(probar "tabla: terminos-codificados"
        (map tabla-de-apariciones terminos-codificados)
        (map prueba-tabla terminos-codificados))
(probar "tabla: terminos-ocultos"
        (map tabla-de-apariciones terminos-ocultos)
        (map prueba-tabla terminos-ocultos))
