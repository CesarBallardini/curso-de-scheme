; fuentes: —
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

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Una tabla de términos con nombre: los combinadores de la sección 6.7
; y otros términos de los capítulos 6 y 9. Al copiarla, algunos se
; escribieron con un error.
(define tabla-de-terminos
  '((i (λ x x))
    (k (λ x (λ y x)))
    (ki (λ y (λ x x)))
    (s (λ x (λ y (λ z ((x z) (y z))))))
    (b (λ f (λ g (λ x (f (g x))))))
    (c (λ f (λ x (λ y ((f y) z)))))
    (w (λ f (λ x ((f x) x))))
    (autoaplicacion (λ x (x x)))
    (omega ((λ x (x x)) (λ x (x x))))
    (y (λ f ((λ x (f (x x))) (λ x (f (x y))))))
    (sucesor (λ n (λ f (λ x (f ((n f) x))))))
    (suma (λ m (λ n (λ f (λ x ((m f) ((n g) x)))))))
    (par (λ a (λ b (λ s ((s a) b)))))))

; cerrado?: si t no tiene variables libres.
;    (cerrado? '(λ x (x y)))      ; ⇒ #f
; firma: termino -> booleano
(define (cerrado? t)
  ...)

; nombres-de-cerrados: de una tabla de filas (nombre termino), los
; nombres de los términos cerrados, en el orden de la tabla.
;    (nombres-de-cerrados '((uno (λ x x)) (dos (λ x y))))   ; ⇒ (uno)
; firma: (lista-de (lista simbolo termino)) -> (lista-de simbolo)
(define (nombres-de-cerrados tabla)
  ...)

; clausura: el término con una λ delante por cada variable libre, en
; orden alfabético: la primera en el orden es la λ de más afuera.
;    (clausura '((x z) y))   ; ⇒ (λ x (λ y (λ z ((x z) y))))
; firma: termino -> termino
(define (clausura t)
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

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Una tabla de términos con nombre: los combinadores de la sección 6.7
; y otros términos de los capítulos 6 y 9. Al copiarla, algunos se
; escribieron con un error.
(define tabla-de-terminos
  '((i (λ x x))
    (k (λ x (λ y x)))
    (ki (λ y (λ x x)))
    (s (λ x (λ y (λ z ((x z) (y z))))))
    (b (λ f (λ g (λ x (f (g x))))))
    (c (λ f (λ x (λ y ((f y) z)))))
    (w (λ f (λ x ((f x) x))))
    (autoaplicacion (λ x (x x)))
    (omega ((λ x (x x)) (λ x (x x))))
    (y (λ f ((λ x (f (x x))) (λ x (f (x y))))))
    (sucesor (λ n (λ f (λ x (f ((n f) x))))))
    (suma (λ m (λ n (λ f (λ x ((m f) ((n g) x)))))))
    (par (λ a (λ b (λ s ((s a) b)))))))

; Cerrado es no tener libres.
; firma: termino -> booleano
(define (cerrado? t)
  (null? (libres t)))

; Un filtro sobre las filas, que se queda con el nombre.
; firma: (lista-de (lista simbolo termino)) -> (lista-de simbolo)
(define (nombres-de-cerrados tabla)
  (cond ((null? tabla) '())
        ((cerrado? (cadr (car tabla)))
         (cons (car (car tabla)) (nombres-de-cerrados (cdr tabla))))
        (else (nombres-de-cerrados (cdr tabla)))))

; Las λ se ponen desde la de más adentro: la última en el orden
; alfabético es la primera que envuelve al término.
; firma: (lista-de simbolo) termino -> termino
(define (envuelto nombres t)
  (if (null? nombres)
      t
      (crea-abstraccion (car nombres) (envuelto (cdr nombres) t))))

; firma: termino -> termino
(define (clausura t)
  (envuelto (sort (libres t) nombre-anterior?) t))
;;; alternativa con-plegado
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

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Una tabla de términos con nombre: los combinadores de la sección 6.7
; y otros términos de los capítulos 6 y 9. Al copiarla, algunos se
; escribieron con un error.
(define tabla-de-terminos
  '((i (λ x x))
    (k (λ x (λ y x)))
    (ki (λ y (λ x x)))
    (s (λ x (λ y (λ z ((x z) (y z))))))
    (b (λ f (λ g (λ x (f (g x))))))
    (c (λ f (λ x (λ y ((f y) z)))))
    (w (λ f (λ x ((f x) x))))
    (autoaplicacion (λ x (x x)))
    (omega ((λ x (x x)) (λ x (x x))))
    (y (λ f ((λ x (f (x x))) (λ x (f (x y))))))
    (sucesor (λ n (λ f (λ x (f ((n f) x))))))
    (suma (λ m (λ n (λ f (λ x ((m f) ((n g) x)))))))
    (par (λ a (λ b (λ s ((s a) b)))))))

; firma: termino -> booleano
(define (cerrado? t)
  (null? (libres t)))

; filtrar y mapeo, de las secciones 5.4 y 5.1 (como map), sobre la tabla.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar pred l)
  (cond ((null? l) '())
        ((pred (car l)) (cons (car l) (filtrar pred (cdr l))))
        (else (filtrar pred (cdr l)))))

; firma: (lista-de (lista simbolo termino)) -> (lista-de simbolo)
(define (nombres-de-cerrados tabla)
  (map car (filtrar (lambda (fila) (cerrado? (cadr fila))) tabla)))

; plegar-derecha, de la sección 5.6: cada nombre envuelve lo que ya está
; envuelto, desde el último.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: termino -> termino
(define (clausura t)
  (plegar-derecha crea-abstraccion t (sort (libres t) nombre-anterior?)))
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
(define (prueba-clausura t)
  (let loop ((nombres (reverse (prueba-libres t))) (resultado t))
    (if (null? nombres)
        resultado
        (loop (cdr nombres) (list 'λ (car nombres) resultado)))))
(probar "una variable no es cerrada" (prueba-booleano (cerrado? 'x)) #f)
(probar "λx.x es cerrado" (prueba-booleano (cerrado? '(λ x x))) #t)
(probar "λx.(x y) no es cerrado" (prueba-booleano (cerrado? '(λ x (x y)))) #f)
(probar "Ω es cerrado" (prueba-booleano (cerrado? '((λ x (x x)) (λ x (x x))))) #t)
(probar "λx.λx.x es cerrado" (prueba-booleano (cerrado? '(λ x (λ x x)))) #t)
(probar "cerrado?: terminos-de-catedra"
        (map (lambda (t) (prueba-booleano (cerrado? t))) terminos-de-catedra)
        (map (lambda (t) (null? (prueba-libres t))) terminos-de-catedra))
(probar "cerrado?: terminos-codificados, todos"
        (map (lambda (t) (prueba-booleano (cerrado? t))) terminos-codificados)
        (map (lambda (t) #t) terminos-codificados))
(probar "cerrado?: terminos-ocultos"
        (map (lambda (t) (prueba-booleano (cerrado? t))) terminos-ocultos)
        (map (lambda (t) (null? (prueba-libres t))) terminos-ocultos))
(probar "los cerrados de la tabla del bloque"
        (nombres-de-cerrados tabla-de-terminos)
        '(i k ki s b w autoaplicacion omega sucesor par))
(probar "los cerrados de una tabla vacía" (nombres-de-cerrados '()) '())
(probar "los cerrados de una tabla sin cerrados"
        (nombres-de-cerrados '((uno x) (dos (λ y x)))) '())
(probar "los cerrados, en el orden de la tabla"
        (nombres-de-cerrados '((tres (λ z z)) (dos (λ y x)) (uno (λ x (λ y x)))))
        '(tres uno))
(probar "la clausura de una variable" (clausura 'x) '(λ x x))
(probar "la clausura de un término cerrado es el mismo" (clausura '(λ x x)) '(λ x x))
(probar "la clausura de ((x z) y), en orden alfabético"
        (clausura '((x z) y)) '(λ x (λ y (λ z ((x z) y)))))
(probar "la clausura del término de 6.4"
        (clausura '((λ x (y x)) (λ y (x y))))
        '(λ x (λ y ((λ x (y x)) (λ y (x y))))))
(probar "la clausura de un nombre con cifras" (clausura '(λ x1 (x1 y2))) '(λ y2 (λ x1 (x1 y2))))
(probar "clausura: terminos-de-catedra"
        (map clausura terminos-de-catedra) (map prueba-clausura terminos-de-catedra))
(probar "clausura: terminos-ocultos"
        (map clausura terminos-ocultos) (map prueba-clausura terminos-ocultos))
(probar "la clausura es cerrada: terminos-de-catedra"
        (map (lambda (t) (prueba-libres (clausura t))) terminos-de-catedra)
        (map (lambda (t) '()) terminos-de-catedra))
