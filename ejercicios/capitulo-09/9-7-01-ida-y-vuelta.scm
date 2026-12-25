; fuentes: TAPL-6.1.1, TAPL-6.1.5
;;; propuesto
; con-nombres: la vuelta de en-indices-de-bruijn. Recibe un término sin
; nombres, escrito como en el ejercicio 6-4-20: cada abstracción es
; (λ m), cada variable ligada es un natural que cuenta, desde 0, las λ
; que hay entre ella y la suya, y cada libre es un símbolo. Cada índice
; apunta a una λ del término. Da un término con nombres que tiene esos
; índices: (en-indices-de-bruijn (con-nombres t)) es t. Los nombres de
; las λ los elige con-nombres; las libres quedan con el suyo.
;    (con-nombres '(λ (λ (1 0))))  ; ⇒ (λ x1 (λ x2 (x1 x2))), u otros nombres
;    (con-nombres '(λ (0 x1)))     ; ⇒ (λ x2 (x2 x1)), pero no (λ x1 (x1 x1))
; El nombre de cada λ no puede ser el de otra λ de alrededor ni el de
; una libre del término. Conviene una función auxiliar con la lista de
; los nombres elegidos para las λ de alrededor, de la más cercana a la
; más lejana: el índice k es el nombre de la posición k.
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

; nombre-nuevo, de la etapa 9.3 (ejercicio 9-3-01, dada), con cifra?
; de la 9.1: el primero de x1, x2, … que no está tomado, con la raíz
; del nombre x.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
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

; indice?, abstraccion-sin-nombres?, cuerpo-sin-nombres y
; crea-abstraccion-sin-nombres, del ejemplo 9-7-de-bruijn (dadas).
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; firma: termino-sin-nombres -> termino
(define (con-nombres t)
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

; nombre-nuevo, de la etapa 9.3 (ejercicio 9-3-01, dada), con cifra?
; de la 9.1: el primero de x1, x2, … que no está tomado, con la raíz
; del nombre x.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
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

; indice?, abstraccion-sin-nombres?, cuerpo-sin-nombres y
; crea-abstraccion-sin-nombres, del ejemplo 9-7-de-bruijn (dadas).
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; Las libres de un término sin nombres son sus símbolos.
; firma: termino-sin-nombres -> (conjunto-de simbolo)
(define (libres-sin-nombres t)
  (cond ((indice? t) '())
        ((variable? t) (list t))
        ((abstraccion-sin-nombres? t) (libres-sin-nombres (cuerpo-sin-nombres t)))
        (else (union (libres-sin-nombres (operador-de t))
                     (libres-sin-nombres (operando-de t))))))
; nombres: los elegidos para las λ de alrededor, de la más cercana a la
; más lejana; el índice k es el de la posición k. tomados: las libres
; del término entero. Cada λ recibe un nombre que no está en ninguna de
; las dos listas.
; firma: termino-sin-nombres (lista-de simbolo) (conjunto-de simbolo) -> termino
(define (con-nombres-entre t nombres tomados)
  (cond ((indice? t) (crea-variable (list-ref nombres t)))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (let ((x (nombre-nuevo 'x (append nombres tomados))))
           (crea-abstraccion x (con-nombres-entre (cuerpo-sin-nombres t)
                                                  (cons x nombres)
                                                  tomados))))
        (else (crea-aplicacion (con-nombres-entre (operador-de t) nombres tomados)
                               (con-nombres-entre (operando-de t) nombres tomados)))))
; firma: termino-sin-nombres -> termino
(define (con-nombres t)
  (con-nombres-entre t '() (libres-sin-nombres t)))
;;; alternativa por-niveles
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

; nombre-nuevo, de la etapa 9.3 (ejercicio 9-3-01, dada), con cifra?
; de la 9.1: el primero de x1, x2, … que no está tomado, con la raíz
; del nombre x.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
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

; indice?, abstraccion-sin-nombres?, cuerpo-sin-nombres y
; crea-abstraccion-sin-nombres, del ejemplo 9-7-de-bruijn (dadas).
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; firma: termino-sin-nombres -> (conjunto-de simbolo)
(define (libres-sin-nombres t)
  (cond ((indice? t) '())
        ((variable? t) (list t))
        ((abstraccion-sin-nombres? t) (libres-sin-nombres (cuerpo-sin-nombres t)))
        (else (union (libres-sin-nombres (operador-de t))
                     (libres-sin-nombres (operando-de t))))))
; nivel: cuántas λ rodean a t. elegidos: una lista de asociación del
; nivel de cada λ de alrededor a su nombre. A nivel n, el índice k es
; de la λ de nivel n - k - 1, como en la otra solución del ejercicio
; 6-4-20, pero al revés.
; firma: termino-sin-nombres (tabla-de natural simbolo) natural (conjunto-de simbolo) -> termino
(define (con-nombres-por-niveles t elegidos nivel tomados)
  (cond ((indice? t) (crea-variable (cdr (assv (- nivel t 1) elegidos))))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (let ((x (nombre-nuevo 'v (append (map cdr elegidos) tomados))))
           (crea-abstraccion x (con-nombres-por-niveles (cuerpo-sin-nombres t)
                                                        (cons (cons nivel x) elegidos)
                                                        (+ nivel 1)
                                                        tomados))))
        (else (crea-aplicacion
               (con-nombres-por-niveles (operador-de t) elegidos nivel tomados)
               (con-nombres-por-niveles (operando-de t) elegidos nivel tomados)))))
; firma: termino-sin-nombres -> termino
(define (con-nombres t)
  (con-nombres-por-niveles t '() 0 (libres-sin-nombres t)))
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
; Las libres de t, con las declaradas de alrededor.
(define (prueba-libres-entre t declaradas)
  (cond ((symbol? t) (if (prueba-pertenece? t declaradas) '() (list t)))
        ((eq? (car t) 'λ) (prueba-libres-entre (caddr t) (cons (cadr t) declaradas)))
        (else (append (prueba-libres-entre (car t) declaradas)
                      (prueba-libres-entre (cadr t) declaradas)))))
(define (prueba-libres t)
  (prueba-como-conjunto (prueba-libres-entre t '())))
; Todos los nombres de t: parámetros y apariciones.
(define (prueba-nombres-en t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (cons (cadr t) (prueba-nombres-en (caddr t))))
        (else (append (prueba-nombres-en (car t)) (prueba-nombres-en (cadr t))))))
(define (prueba-nombres t)
  (prueba-como-conjunto (prueba-nombres-en t)))
; t y todos sus subtérminos, en preorden.
(define (prueba-subterminos t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (cons t (prueba-subterminos (caddr t))))
        (else (cons t (append (prueba-subterminos (car t)) (prueba-subterminos (cadr t)))))))
; La aplicación de todos los nombres de t, a izquierda: un n que choca
; con cada λ de t.
(define (prueba-provocador t)
  (let loop ((acumulado (car (prueba-nombres t)))
             (resto (cdr (prueba-nombres t))))
    (if (null? resto)
        acumulado
        (loop (list acumulado (car resto)) (cdr resto)))))
; Los índices de De Bruijn de 6-4-20: dos términos son α-equivalentes si
; sus formas sin nombres son iguales (6-4-21).
(define (prueba-indice x ligadas k)
  (cond ((null? ligadas) x)
        ((eq? x (car ligadas)) k)
        (else (prueba-indice x (cdr ligadas) (+ k 1)))))
(define (prueba-en-indices t ligadas)
  (cond ((symbol? t) (prueba-indice t ligadas 0))
        ((eq? (car t) 'λ) (list 'λ (prueba-en-indices (caddr t) (cons (cadr t) ligadas))))
        (else (list (prueba-en-indices (car t) ligadas)
                    (prueba-en-indices (cadr t) ligadas)))))
(define (prueba-sin-nombres t)
  (prueba-en-indices t '()))
; La sustitución de referencia, la de beta.ts.
(define (prueba-cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
(define (prueba-sin-cifras cs)
  (cond ((null? cs) '())
        ((prueba-cifra? (car cs)) (prueba-sin-cifras (cdr cs)))
        (else cs)))
(define (prueba-nombre-nuevo x tomados)
  (let ((raiz (list->string
               (reverse (prueba-sin-cifras (reverse (string->list (symbol->string x))))))))
    (let loop ((k 1))
      (let ((candidato (string->symbol (string-append raiz (number->string k)))))
        (if (prueba-pertenece? candidato tomados)
            (loop (+ k 1))
            candidato)))))
(define (prueba-sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((eq? (car m) 'λ)
         (let ((y (cadr m))
               (cuerpo (caddr m)))
           (cond ((eq? y x) m)
                 ((or (not (prueba-pertenece? y (prueba-libres n)))
                      (not (prueba-pertenece? x (prueba-libres cuerpo))))
                  (list 'λ y (prueba-sustituido n x cuerpo)))
                 (else
                  (let ((z (prueba-nombre-nuevo
                            y (append (prueba-libres n) (prueba-libres cuerpo)))))
                    (list 'λ z (prueba-sustituido n x (prueba-sustituido z y cuerpo))))))))
        (else (list (prueba-sustituido n x (car m))
                    (prueba-sustituido n x (cadr m))))))
; Las libres que tiene que tener [n/x]m.
(define (prueba-libres-esperadas n x m)
  (if (prueba-pertenece? x (prueba-libres m))
      (prueba-como-conjunto (append (prueba-sin-todos x (prueba-libres m)) (prueba-libres n)))
      (prueba-libres m)))
; Las ternas (n x m) de una colección: cada subtérmino de cada término,
; cada nombre del término y uno que no está, con el n que choca.
(define (prueba-ternas coleccion)
  (apply append
         (map (lambda (t)
                (apply append
                       (map (lambda (m)
                              (map (lambda (x) (list (prueba-provocador t) x m))
                                   (cons 'q (prueba-nombres t))))
                            (prueba-subterminos t))))
              coleccion)))
(define (prueba-todos-verdaderos l)
  (map (lambda (x) #t) l))
(define prueba-todos-los-terminos
  (append terminos-de-catedra terminos-codificados terminos-ocultos))
(define (prueba-desplazado d c t)
  (cond ((number? t) (if (< t c) t (+ t d)))
        ((symbol? t) t)
        ((eq? (car t) 'λ) (list 'λ (prueba-desplazado d (+ c 1) (cadr t))))
        (else (list (prueba-desplazado d c (car t)) (prueba-desplazado d c (cadr t))))))
; Un término con nombres bien escrito: sin números, cada λ con un símbolo.
(define (prueba-con-nombres? t)
  (cond ((symbol? t) (not (eq? t 'λ)))
        ((not (list? t)) #f)
        ((and (= (length t) 3) (eq? (car t) 'λ))
         (and (symbol? (cadr t)) (not (eq? (cadr t) 'λ)) (prueba-con-nombres? (caddr t))))
        ((= (length t) 2)
         (and (not (eq? (car t) 'λ)) (prueba-con-nombres? (car t)) (prueba-con-nombres? (cadr t))))
        (else #f)))
; Los parámetros de un término con nombres.
(define (prueba-parametros t)
  (cond ((symbol? t) '())
        ((eq? (car t) 'λ) (cons (cadr t) (prueba-parametros (caddr t))))
        (else (append (prueba-parametros (car t)) (prueba-parametros (cadr t))))))
; La aplicación de los símbolos de l, a izquierda.
(define (prueba-aplicados l)
  (let loop ((acumulado (car l)) (resto (cdr l)))
    (if (null? resto)
        acumulado
        (loop (list acumulado (car resto)) (cdr resto)))))
; s con cada hoja h cambiada por (h p): p, la aplicación de los nombres,
; queda libre debajo de todas las λ de s.
(define (prueba-provocado s nombres)
  (let ((p (prueba-aplicados nombres)))
    (let cambiado ((t s))
      (cond ((or (number? t) (symbol? t)) (list t p))
            ((eq? (car t) 'λ) (list 'λ (cambiado (cadr t))))
            (else (list (cambiado (car t)) (cambiado (cadr t))))))))
(define (prueba-primeros l k)
  (if (or (= k 0) (null? l)) '() (cons (car l) (prueba-primeros (cdr l) (- k 1)))))
(define (prueba-sin-primeros l k)
  (if (or (= k 0) (null? l)) l (prueba-sin-primeros (cdr l) (- k 1))))
(define (prueba-tiene-lambda? s)
  (and (pair? s)
       (or (eq? (car s) 'λ)
           (prueba-tiene-lambda? (car s))
           (prueba-tiene-lambda? (cadr s)))))
; La vuelta está bien si da un término con nombres cuyos índices son s.
(define (prueba-vuelta-bien? s)
  (let ((t (con-nombres s)))
    (and (prueba-con-nombres? t)
         (equal? (prueba-sin-nombres t) s))))
(define (prueba-vueltas-de coleccion)
  (map (lambda (t) (prueba-vuelta-bien? (prueba-sin-nombres t))) coleccion))
; s con los nombres que con-nombres eligió para s puestos como libres
; debajo de todas sus λ: con-nombres tiene que elegir otros.
(define (prueba-provocado-de s)
  (let ((elegidos (prueba-parametros (con-nombres s))))
    (if (null? elegidos) s (prueba-provocado s elegidos))))
(define prueba-con-lambda
  (let loop ((ts prueba-todos-los-terminos))
    (cond ((null? ts) '())
          ((prueba-tiene-lambda? (car ts))
           (cons (prueba-sin-nombres (car ts)) (loop (cdr ts))))
          (else (loop (cdr ts))))))
(probar "una libre sola queda con su nombre" (con-nombres 'a) 'a)
(probar "una aplicación de libres queda como está" (con-nombres '(a b)) '(a b))
(probar "la identidad" (prueba-vuelta-bien? '(λ 0)) #t)
(probar "dos λ" (prueba-sin-nombres (con-nombres '(λ (λ (1 0))))) '(λ (λ (1 0))))
(probar "dos λ, el cuerpo al revés"
        (prueba-sin-nombres (con-nombres '(λ (λ (0 1))))) '(λ (λ (0 1))))
(probar "da un término con nombres, sin índices"
        (prueba-con-nombres? (con-nombres '(λ (λ (0 (1 0)))))) #t)
(probar "una libre que se llama como un nombre nuevo"
        (prueba-sin-nombres (con-nombres '(λ (0 x1)))) '(λ (0 x1)))
(probar "muchas libres con nombres de uso común"
        (prueba-vuelta-bien?
         '(λ (λ (λ (((2 1) 0) (x (y (z (a (b (c (f (g (n (m (u (v (w (p (q (r (s (t (x0 (x1 (x2 (x3 (v1 (v2 (y1 (z1 (n1 (r1 (a1 (f1 g1)))))))))))))))))))))))))))))))))))
        #t)
(probar "dos λ hermanas pueden llamarse igual o distinto"
        (prueba-vuelta-bien? '((λ 0) (λ (λ (0 1))))) #t)
(probar "la λ de adentro ve la de afuera"
        (prueba-vuelta-bien? '(λ ((λ (1 0)) 0))) #t)
(probar "la λ de adentro tapa a la de afuera"
        (prueba-vuelta-bien? '(λ (0 (λ (0 0))))) #t)
(probar "cuatro λ, con una libre en el medio"
        (prueba-vuelta-bien? '(λ (λ (λ (λ ((3 1) ((2 z) 0))))))) #t)
(probar "ida y vuelta en la colección de la cátedra"
        (prueba-vueltas-de terminos-de-catedra)
        (prueba-todos-verdaderos terminos-de-catedra))
(probar "ida y vuelta en los términos codificados"
        (prueba-vueltas-de terminos-codificados)
        (prueba-todos-verdaderos terminos-codificados))
(probar "ida y vuelta en los términos ocultos"
        (prueba-vueltas-de terminos-ocultos)
        (prueba-todos-verdaderos terminos-ocultos))
(probar "con libres que se llaman como los nombres que eligió"
        (map (lambda (s) (prueba-vuelta-bien? (prueba-provocado-de s))) prueba-con-lambda)
        (prueba-todos-verdaderos prueba-con-lambda))
;;; escribir
; comparar: alfa
; A. El término sin nombres, como lista.
; ? λf.λx.x, el cero de Church
'(λ (λ 0))
; La x la liga la λ que la rodea: índice 0. La f no aparece, y su λ queda igual: (λ …).
; ? λf.λx.(f (f (f x))), el tres
'(λ (λ (1 (1 (1 0)))))
; Entre cada f y su λ está λx: índice 1. La x, 0.
; ? λm.λn.λf.λx.((m f) ((n f) x)), la suma
'(λ (λ (λ (λ ((3 1) ((2 1) 0))))))
; Desde el cuerpo, la λ más cercana es λx (0), después λf (1), λn (2) y λm (3).
; ? λf.(λx.(f (x x)) λx.(f (x x))), el combinador Y
'(λ ((λ (1 (0 0))) (λ (1 (0 0)))))
; Las dos mitades son iguales: en cada una, x es 0 y f, que está una λ más afuera, es 1.
; ? λx.(x λx.(x x))
'(λ (0 (λ (0 0))))
; La primera x es de la λ de afuera; las dos de adentro, de la λx de adentro, que tapa a la otra: las tres son 0.
; ? (λx.λy.(y x) λz.(z w))
'((λ (λ (0 1))) (λ (0 w)))
; w es libre y queda con su nombre. Cada mitad de la aplicación cuenta sus propias λ.
;;; escribir
; comparar: alfa
; B. Un término con nombres que tenga estos índices.
; ? (λ (λ (0 1)))
'(λ x (λ y (y x)))
; Cualquier par de nombres distintos sirve: λu.λv.(v u) también. Con el mismo nombre en las dos, (λ x (λ x (x x))), los dos índices serían 0.
; ? ((λ (0 0)) (λ (0 0)))
'((λ x (x x)) (λ x (x x)))
; Ω. Las dos λ no se rodean, así que pueden tener el mismo nombre o no.
; ? (λ (0 x))
'(λ y (y x))
; x es libre: la λ no puede llamarse x, porque la capturaría y daría (λ (0 0)).
; ? (λ ((λ (1 0)) 0))
'(λ x ((λ y (x y)) x))
; El 1 de adentro y el 0 de afuera son la misma variable: la de la primera λ.
