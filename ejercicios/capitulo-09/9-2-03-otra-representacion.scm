; fuentes: HtDP2e-ej-516
;;; propuesto
; La interfaz de las listas etiquetadas (ejercicio 6-4-07): una variable
; es (var x), una abstracción (abs x m) y una aplicación (apl m n). El
; parámetro de una abstracción es un símbolo suelto, sin etiqueta.
; Escribir las once funciones de la interfaz para esta representación.
; firma: valor -> booleano
(define (variable? t)
  ...)
; firma: valor -> booleano
(define (abstraccion? t)
  ...)
; firma: valor -> booleano
(define (aplicacion? t)
  ...)
; firma: termino -> simbolo
(define (nombre-de-variable t)
  ...)
; firma: termino -> simbolo
(define (parametro-de t)
  ...)
; firma: termino -> termino
(define (cuerpo-de t)
  ...)
; firma: termino -> termino
(define (operador-de t)
  ...)
; firma: termino -> termino
(define (operando-de t)
  ...)
; firma: simbolo -> termino
(define (crea-variable x)
  ...)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  ...)
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  ...)

; etiquetado: de un término de 6.4, como (λ x (x y)), el mismo término
; etiquetado. sin-etiquetas: el camino inverso.
;    (etiquetado '(λ x (x y)))
;    ; ⇒ (abs x (apl (var x) (var y)))
;    (sin-etiquetas '(abs x (apl (var x) (var y))))
;    ; ⇒ (λ x (x y))
; firma: s-expresion -> termino
(define (etiquetado t)
  ...)
; firma: termino -> s-expresion
(define (sin-etiquetas t)
  ...)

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

; libres, ligadas, libre-en?, ligada-en? y libre-y-ligada, de la etapa
; 9.2 (ejercicio 9-2-01, dadas).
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
;;; solucion
; La interfaz de las listas etiquetadas del ejercicio 6-4-07: (var x),
; (abs x m) y (apl m n).
; firma: valor -> booleano
(define (variable? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'var)
       (symbol? (cadr t))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'abs)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'apl)))
; firma: termino -> simbolo
(define (nombre-de-variable t)
  (cadr t))
; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))
; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))
; firma: termino -> termino
(define (operador-de t)
  (cadr t))
; firma: termino -> termino
(define (operando-de t)
  (caddr t))
; firma: simbolo -> termino
(define (crea-variable x)
  (list 'var x))
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'abs x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list 'apl m n))

; etiquetado: lee la lista de 6.4 sin su interfaz, que ya no está (como
; texto-del-termino), y arma con los constructores nuevos.
; firma: s-expresion -> termino
(define (etiquetado t)
  (cond ((symbol? t) (crea-variable t))
        ((eq? (car t) 'λ)
         (crea-abstraccion (cadr t) (etiquetado (caddr t))))
        (else
         (crea-aplicacion (etiquetado (car t)) (etiquetado (cadr t))))))

; sin-etiquetas: lee con la interfaz nueva y arma la lista de 6.4 con
; list.
; firma: termino -> s-expresion
(define (sin-etiquetas t)
  (cond ((variable? t) (nombre-de-variable t))
        ((abstraccion? t)
         (list 'λ (parametro-de t) (sin-etiquetas (cuerpo-de t))))
        (else
         (list (sin-etiquetas (operador-de t))
               (sin-etiquetas (operando-de t))))))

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

; libres, ligadas, libre-en?, ligada-en? y libre-y-ligada, de la etapa
; 9.2 (ejercicio 9-2-01, dadas).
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
;;; alternativa con-if-y-case
; La interfaz de las listas etiquetadas del ejercicio 6-4-07: (var x),
; (abs x m) y (apl m n).
; firma: valor -> booleano
(define (variable? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'var)
       (symbol? (cadr t))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'abs)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'apl)))
; firma: termino -> simbolo
(define (nombre-de-variable t)
  (cadr t))
; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))
; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))
; firma: termino -> termino
(define (operador-de t)
  (cadr t))
; firma: termino -> termino
(define (operando-de t)
  (caddr t))
; firma: simbolo -> termino
(define (crea-variable x)
  (list 'var x))
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'abs x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list 'apl m n))

; etiquetado, por los mismos casos que termino? de 6-4-06, pero con
; preguntas propias sobre la lista de 6.4: un símbolo, una lista que
; empieza con λ, u otra lista.
; firma: s-expresion -> termino
(define (etiquetado t)
  (if (symbol? t)
      (crea-variable t)
      (if (eq? (car t) 'λ)
          (crea-abstraccion (cadr t) (etiquetado (caddr t)))
          (crea-aplicacion (etiquetado (car t)) (etiquetado (cadr t))))))

; sin-etiquetas con case sobre la etiqueta (sección 1.6).
; firma: termino -> s-expresion
(define (sin-etiquetas t)
  (case (car t)
    ((var) (nombre-de-variable t))
    ((abs) (list 'λ (parametro-de t) (sin-etiquetas (cuerpo-de t))))
    (else (list (sin-etiquetas (operador-de t))
                (sin-etiquetas (operando-de t))))))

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

; libres, ligadas, libre-en?, ligada-en? y libre-y-ligada, de la etapa
; 9.2 (ejercicio 9-2-01, dadas).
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
(define (prueba-etiquetado t)
  (cond ((symbol? t) (list 'var t))
        ((eq? (car t) 'λ) (list 'abs (cadr t) (prueba-etiquetado (caddr t))))
        (else (list 'apl (prueba-etiquetado (car t)) (prueba-etiquetado (cadr t))))))
(define prueba-de-catedra-1 '((λ x (y x)) (λ y (x y))))
(define prueba-de-catedra-2 '((λ x (λ y ((x y) z))) (λ w (w y))))
(probar "variable? de (var x)" (prueba-booleano (variable? '(var x))) #t)
(probar "variable? de un símbolo suelto" (prueba-booleano (variable? 'x)) #f)
(probar "abstraccion? de (abs x (var x))" (prueba-booleano (abstraccion? '(abs x (var x)))) #t)
(probar "abstraccion? de (λ x x)" (prueba-booleano (abstraccion? '(λ x x))) #f)
(probar "aplicacion? de (apl (var f) (var x))" (prueba-booleano (aplicacion? '(apl (var f) (var x)))) #t)
(probar "los selectores de una abstracción"
        (list (parametro-de '(abs x (var y))) (cuerpo-de '(abs x (var y))))
        '(x (var y)))
(probar "los selectores de una aplicación"
        (list (operador-de '(apl (var f) (var x))) (operando-de '(apl (var f) (var x))))
        '((var f) (var x)))
(probar "nombre-de-variable" (nombre-de-variable '(var x1)) 'x1)
(probar "los constructores"
        (crea-abstraccion 'x (crea-aplicacion (crea-variable 'x) (crea-variable 'y)))
        '(abs x (apl (var x) (var y))))
(probar "etiquetado de una variable" (etiquetado 'x) '(var x))
(probar "etiquetado de λx.(x y)" (etiquetado '(λ x (x y))) '(abs x (apl (var x) (var y))))
(probar "etiquetado del término de 6.4"
        (etiquetado prueba-de-catedra-1)
        '(apl (abs x (apl (var y) (var x))) (abs y (apl (var x) (var y)))))
(probar "sin-etiquetas de (var x)" (sin-etiquetas '(var x)) 'x)
(probar "sin-etiquetas de una abstracción"
        (sin-etiquetas '(abs f (abs x (apl (var f) (var x))))) '(λ f (λ x (f x))))
(probar "etiquetado: terminos-de-catedra"
        (map etiquetado terminos-de-catedra) (map prueba-etiquetado terminos-de-catedra))
(probar "ida y vuelta: terminos-codificados"
        (map (lambda (t) (sin-etiquetas (etiquetado t))) terminos-codificados) terminos-codificados)
(probar "ida y vuelta: terminos-ocultos"
        (map (lambda (t) (sin-etiquetas (etiquetado t))) terminos-ocultos) terminos-ocultos)
(probar "las pruebas de 9-2-01 con etiquetas: libre-en?"
        (map prueba-booleano
             (list (libre-en? 'x (etiquetado 'x))
                   (libre-en? 'x (etiquetado '(λ x x)))
                   (libre-en? 'x (etiquetado '(λ y x)))
                   (libre-en? 'x (etiquetado '(λ x (λ x x))))
                   (libre-en? 'x (etiquetado '((λ x x) x)))))
        '(#t #f #t #f #t))
(probar "las pruebas de 9-2-01 con etiquetas: ligada-en?"
        (map prueba-booleano
             (list (ligada-en? 'x (etiquetado 'x))
                   (ligada-en? 'x (etiquetado '(λ x x)))
                   (ligada-en? 'x (etiquetado '(λ x y)))
                   (ligada-en? 'x (etiquetado '(λ x (λ x x))))
                   (ligada-en? 'z (etiquetado prueba-de-catedra-2))))
        '(#f #t #f #t #f))
(probar "las libres del término de la traza, con etiquetas"
        (prueba-como-conjunto (libres (etiquetado prueba-de-catedra-2))) '(y z))
(probar "las ligadas del término de la traza, con etiquetas"
        (prueba-como-conjunto (ligadas (etiquetado prueba-de-catedra-2))) '(w x y))
(probar "libres con etiquetas: terminos-de-catedra"
        (map (lambda (t) (prueba-como-conjunto (libres (etiquetado t)))) terminos-de-catedra)
        (map prueba-libres terminos-de-catedra))
(probar "libres con etiquetas: terminos-ocultos"
        (map (lambda (t) (prueba-como-conjunto (libres (etiquetado t)))) terminos-ocultos)
        (map prueba-libres terminos-ocultos))
(probar "ligadas con etiquetas: terminos-codificados"
        (map (lambda (t) (prueba-como-conjunto (ligadas (etiquetado t)))) terminos-codificados)
        (map prueba-ligadas terminos-codificados))
(probar "ligadas con etiquetas: terminos-ocultos"
        (map (lambda (t) (prueba-como-conjunto (ligadas (etiquetado t)))) terminos-ocultos)
        (map prueba-ligadas terminos-ocultos))
(probar "libre-y-ligada con etiquetas: terminos-de-catedra"
        (map (lambda (t)
               (map (lambda (x) (map prueba-booleano (libre-y-ligada x (etiquetado t))))
                    (prueba-preguntas t)))
             terminos-de-catedra)
        (map (lambda (t)
               (map (lambda (x) (list (prueba-pertenece? x (prueba-libres t))
                                      (prueba-pertenece? x (prueba-ligadas t))))
                    (prueba-preguntas t)))
             terminos-de-catedra))
