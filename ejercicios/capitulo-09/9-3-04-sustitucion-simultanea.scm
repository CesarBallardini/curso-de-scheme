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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01, dadas).
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01, dadas).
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
; sustituido: [n/x]m, una cláusula por regla de la cátedra. En la regla
; 6, z no está libre ni en n ni en el cuerpo: después de [z/y], la λz no
; captura nada de lo que entra.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; Las tablas de la sección 3.9 (dadas): una lista de pares (clave . valor).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))
; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (map car tabla))

; A. sustituido-a-la-vez: [n1/x1, n2/x2, …]m, con la tabla
; ((x1 . n1) (x2 . n2) …), de claves distintas: cada xi libre en m se
; cambia por su ni, todas a la vez.
;    (sustituido-a-la-vez '((x . y) (y . x)) '(x y))   ; ⇒ (y x)
; firma: (tabla-de simbolo termino) termino -> termino
(define (sustituido-a-la-vez tabla m)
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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01, dadas).
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01, dadas).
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
; sustituido: [n/x]m, una cláusula por regla de la cátedra. En la regla
; 6, z no está libre ni en n ni en el cuerpo: después de [z/y], la λz no
; captura nada de lo que entra.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; Las tablas de la sección 3.9 (dadas): una lista de pares (clave . valor).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))
; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (map car tabla))

; Las libres de los términos que pueden entrar en el cuerpo: los de las
; claves libres en él.
; firma: (tabla-de simbolo termino) termino -> (conjunto-de simbolo)
(define (libres-que-entran tabla cuerpo)
  (cond ((null? tabla) '())
        ((libre-en? (car (car tabla)) cuerpo)
         (union (libres (cdr (car tabla)))
                (libres-que-entran (cdr tabla) cuerpo)))
        (else (libres-que-entran (cdr tabla) cuerpo))))

; Una variable se busca en la tabla; una aplicación, en sus dos partes.
; En λy.M, la clave y sale de la tabla (la regla 4 de cada par); si y
; está libre en algo que entra, se renombra (la regla 6), con un nombre
; que tampoco sea una de las claves que quedan: si lo fuera, la tabla
; lo cambiaría.
; firma: (tabla-de simbolo termino) termino -> termino
(define (sustituido-a-la-vez tabla m)
  (cond ((variable? m)
         (valor-de (nombre-de-variable m) tabla m))
        ((aplicacion? m)
         (crea-aplicacion (sustituido-a-la-vez tabla (operador-de m))
                          (sustituido-a-la-vez tabla (operando-de m))))
        (else
         (let* ((y (parametro-de m))
                (resto (sin-clave y tabla))
                (entran (libres-que-entran resto (cuerpo-de m))))
           (if (pertenece? y entran)
               (let ((z (nombre-nuevo y (union (dominio resto)
                                               (union entran (libres (cuerpo-de m)))))))
                 (crea-abstraccion
                  z
                  (sustituido-a-la-vez resto
                                       (sustituido (crea-variable z) y (cuerpo-de m)))))
               (crea-abstraccion y (sustituido-a-la-vez resto (cuerpo-de m))))))))
;;; alternativa renombre-prudente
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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01, dadas).
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01, dadas).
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
; sustituido: [n/x]m, una cláusula por regla de la cátedra. En la regla
; 6, z no está libre ni en n ni en el cuerpo: después de [z/y], la λz no
; captura nada de lo que entra.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; Las tablas de la sección 3.9 (dadas): una lista de pares (clave . valor).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
; firma: c (tabla-de c v) -> (tabla-de c v)
(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))
; firma: (tabla-de c v) -> (lista-de c)
(define (dominio tabla)
  (map car tabla))

; Las libres de todos los términos de la tabla.
; firma: (tabla-de simbolo termino) -> (conjunto-de simbolo)
(define (libres-de-la-tabla tabla)
  (if (null? tabla)
      '()
      (union (libres (cdr (car tabla))) (libres-de-la-tabla (cdr tabla)))))

; Más prudente: renombra la λ si su parámetro está libre en algún término
; de la tabla, entre o no en el cuerpo. A veces renombra de más, y el
; resultado es el mismo salvo renombre.
; firma: (tabla-de simbolo termino) termino -> termino
(define (sustituido-a-la-vez tabla m)
  (cond ((variable? m)
         (valor-de (nombre-de-variable m) tabla m))
        ((aplicacion? m)
         (crea-aplicacion (sustituido-a-la-vez tabla (operador-de m))
                          (sustituido-a-la-vez tabla (operando-de m))))
        ((pertenece? (parametro-de m) (libres-de-la-tabla (sin-clave (parametro-de m) tabla)))
         (let* ((resto (sin-clave (parametro-de m) tabla))
                (z (nombre-nuevo (parametro-de m)
                                 (union (dominio resto)
                                        (union (libres-de-la-tabla resto)
                                               (libres (cuerpo-de m)))))))
           (crea-abstraccion
            z
            (sustituido-a-la-vez resto
                                 (sustituido (crea-variable z) (parametro-de m) (cuerpo-de m))))))
        (else
         (crea-abstraccion (parametro-de m)
                           (sustituido-a-la-vez (sin-clave (parametro-de m) tabla)
                                                (cuerpo-de m))))))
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
(define (prueba-sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((eq? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (prueba-sin-clave clave (cdr tabla))))))
(define (prueba-a-la-vez tabla m)
  (cond ((symbol? m)
         (let ((par (assq m tabla)))
           (if par (cdr par) m)))
        ((eq? (car m) 'λ)
         (let* ((y (cadr m))
                (cuerpo (caddr m))
                (resto (prueba-sin-clave y tabla))
                (entran (apply append
                               (map (lambda (par)
                                      (if (prueba-pertenece? (car par) (prueba-libres cuerpo))
                                          (prueba-libres (cdr par))
                                          '()))
                                    resto))))
           (if (prueba-pertenece? y entran)
               (let ((z (prueba-nombre-nuevo
                         y (append (map car resto) entran (prueba-libres cuerpo)))))
                 (list 'λ z (prueba-a-la-vez resto (prueba-sustituido z y cuerpo))))
               (list 'λ y (prueba-a-la-vez resto cuerpo)))))
        (else (list (prueba-a-la-vez tabla (car m)) (prueba-a-la-vez tabla (cadr m))))))
; Las libres que tiene que tener la sustitución simultánea.
(define (prueba-libres-a-la-vez tabla m)
  (prueba-como-conjunto
   (apply append
          (map (lambda (v)
                 (let ((par (assq v tabla)))
                   (if par (prueba-libres (cdr par)) (list v))))
               (prueba-libres m)))))
; Una tabla que choca con t: cada nombre de t va a la aplicación del
; siguiente nombre (el último, al primero) y q.
(define (prueba-tabla-de t)
  (let ((nombres (prueba-nombres t)))
    (map (lambda (x y) (cons x (list y 'q)))
         nombres
         (append (cdr nombres) (list (car nombres))))))
(define (prueba-pares coleccion)
  (apply append
         (map (lambda (t)
                (map (lambda (m) (list (prueba-tabla-de t) m))
                     (prueba-subterminos t)))
              coleccion)))
(define (prueba-a-la-vez-sin-nombres tabla m)
  (prueba-sin-nombres (sustituido-a-la-vez tabla m)))
(probar "la tabla vacía no cambia nada"
        (prueba-a-la-vez-sin-nombres '() '(λ x (x y))) (prueba-sin-nombres '(λ x (x y))))
(probar "una variable de la tabla" (sustituido-a-la-vez '((x . (f a))) 'x) '(f a))
(probar "una variable que no está en la tabla" (sustituido-a-la-vez '((x . (f a))) 'y) 'y)
(probar "el intercambio: [y/x, x/y] (x y)" (sustituido-a-la-vez '((x . y) (y . x)) '(x y)) '(y x))
(probar "lo que entra no se vuelve a sustituir: [(w y)/x, a/y] (x y)"
        (sustituido-a-la-vez '((x . (w y)) (y . a)) '(x y)) '((w y) a))
(probar "una λ saca su clave de la tabla: [a/x, b/y] λx.(x y)"
        (prueba-a-la-vez-sin-nombres '((x . a) (y . b)) '(λ x (x y)))
        (prueba-sin-nombres '(λ x (x b))))
(probar "una λ que capturaría: [y/x, b/y] λy.(x y)"
        (prueba-a-la-vez-sin-nombres '((x . y) (y . b)) '(λ y (x y)))
        (prueba-sin-nombres '(λ z (y z))))
(probar "el nombre nuevo no puede ser una clave: [y/x, a/y1] λy.(x y)"
        (prueba-a-la-vez-sin-nombres '((x . y) (y1 . a)) '(λ y (x y)))
        (prueba-sin-nombres '(λ z (y z))))
(probar "las libres del nombre nuevo, con una clave y1"
        (prueba-libres (sustituido-a-la-vez '((x . y) (y1 . a)) '(λ y ((x y) y1))))
        '(a y))
(probar "con un par, es sustituido, salvo renombre: terminos-de-catedra"
        (map (lambda (terna)
               (prueba-a-la-vez-sin-nombres (list (cons (cadr terna) (car terna))) (caddr terna)))
             (prueba-ternas terminos-de-catedra))
        (map (lambda (terna)
               (prueba-sin-nombres (prueba-sustituido (car terna) (cadr terna) (caddr terna))))
             (prueba-ternas terminos-de-catedra)))
(probar "salvo renombre: terminos-de-catedra"
        (map (lambda (par) (prueba-a-la-vez-sin-nombres (car par) (cadr par)))
             (prueba-pares terminos-de-catedra))
        (map (lambda (par) (prueba-sin-nombres (prueba-a-la-vez (car par) (cadr par))))
             (prueba-pares terminos-de-catedra)))
(probar "salvo renombre: terminos-codificados"
        (map (lambda (par) (prueba-a-la-vez-sin-nombres (car par) (cadr par)))
             (prueba-pares terminos-codificados))
        (map (lambda (par) (prueba-sin-nombres (prueba-a-la-vez (car par) (cadr par))))
             (prueba-pares terminos-codificados)))
(probar "salvo renombre: terminos-ocultos"
        (map (lambda (par) (prueba-a-la-vez-sin-nombres (car par) (cadr par)))
             (prueba-pares terminos-ocultos))
        (map (lambda (par) (prueba-sin-nombres (prueba-a-la-vez (car par) (cadr par))))
             (prueba-pares terminos-ocultos)))
(probar "las libres: terminos-ocultos"
        (map (lambda (par) (prueba-libres (sustituido-a-la-vez (car par) (cadr par))))
             (prueba-pares terminos-ocultos))
        (map (lambda (par) (prueba-libres-a-la-vez (car par) (cadr par)))
             (prueba-pares terminos-ocultos)))
;;; clasificar
; B. ¿Sustituir a la vez da lo mismo, salvo renombre, que sustituir de a
; una, primero x1 y después x2?
; opciones: da lo mismo, da otro término
"[y/x, z/w] (x w)"                  ; ⇒ da lo mismo
; A la vez, (y z). De a una: [y/x] da (y w), y [z/w] da (y z). Ningún término que entra tiene libre la otra variable.
"[y/x, x/y] (x y)"                  ; ⇒ da otro término
; A la vez, (y x). De a una: [y/x] da (y y), y [x/y] cambia las dos y, también la que acaba de entrar: (x x).
"[(w y)/x, a/y] x"                  ; ⇒ da otro término
; A la vez, (w y). De a una, la y que entró con (w y) queda a la vista de la segunda sustitución: (w a). Pasa cuando el primero que entra tiene libre la segunda variable.
"[a/x, (w x)/y] y"                  ; ⇒ da lo mismo
; A la vez, (w x). De a una: [a/x] no cambia y, y [(w x)/y] da (w x). El segundo que entra tiene libre la primera variable, pero esa ya se sustituyó antes: no hay nada que la vuelva a cambiar.
"[a/x, b/y] λx.(x y)"               ; ⇒ da lo mismo
; La λx saca a x de las dos maneras: λx.(x b).
"[y/x, b/y] λy.(x y)"               ; ⇒ da otro término
; A la vez, λy1.(y y1): la y que entra es libre y nada la vuelve a tocar. De a una, [y/x] da λy1.(y y1), y después [b/y] cambia esa y: λy1.(b y1).
