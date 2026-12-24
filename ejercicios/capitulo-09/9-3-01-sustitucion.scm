; fuentes: ML-10.17, P5-CE9, FRSF-guia1-ej5, FRSF-lambda-sust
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

; nombre-nuevo: el primero de los nombres raiz1, raiz2, raiz3, … que no
; está en tomados, donde raiz es el nombre de x sin sus cifras finales.
;    (nombre-nuevo 'y '(x y))        ; ⇒ y1
;    (nombre-nuevo 'y1 '(y1 f))      ; ⇒ y2
;    (nombre-nuevo 'x2 '(x2))        ; ⇒ x1
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  ...)

; sustituido: [n/x]m, con las seis reglas de la cátedra. Solo la regla 6
; renombra: el parámetro y pasa a ser (nombre-nuevo y tomados), donde
; tomados son las libres de n y las del cuerpo.
;    (sustituido '(f a) 'x '(λ z (x z)))   ; ⇒ (λ z ((f a) z))
;    (sustituido 'y 'x '(λ y (x y)))       ; ⇒ (λ y1 (y y1))
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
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
;;; alternativa con-subcadenas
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

; El largo de la raíz: desde el final de la cadena, mientras el carácter
; anterior sea una cifra, la raíz es un carácter más corta.
; firma: cadena natural -> natural
(define (largo-de-la-raiz s k)
  (if (and (> k 0) (cifra? (string-ref s (- k 1))))
      (largo-de-la-raiz s (- k 1))
      k))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (let ((s (symbol->string x)))
    (substring s 0 (largo-de-la-raiz s (string-length s)))))
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (let ((candidato (string->symbol (string-append raiz (number->string k)))))
    (if (pertenece? candidato tomados)
        (primer-nombre-libre raiz (+ k 1) tomados)
        candidato)))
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
;;; alternativa con-renombre-aparte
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

; renombrada: la abstracción λy.M con el parámetro z, λz.[z/y]M. Es un
; renombre α si z no está libre en M.
; firma: termino simbolo -> termino
(define (renombrada m z)
  (crea-abstraccion z (sustituido (crea-variable z)
                                  (parametro-de m)
                                  (cuerpo-de m))))

; La regla 6 es un renombre y después la regla 5: en la abstracción
; renombrada, z ya no está libre en n.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((aplicacion? m)
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x) m)
        ((and (libre-en? (parametro-de m) n)
              (libre-en? x (cuerpo-de m)))
         (sustituido n x
                     (renombrada m (nombre-nuevo (parametro-de m)
                                                 (union (libres n)
                                                        (libres (cuerpo-de m)))))))
        (else (crea-abstraccion (parametro-de m)
                                (sustituido n x (cuerpo-de m))))))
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
(define (prueba-sustituciones coleccion)
  (map (lambda (terna)
         (prueba-sin-nombres (sustituido (car terna) (cadr terna) (caddr terna))))
       (prueba-ternas coleccion)))
(define (prueba-sustituciones-de-referencia coleccion)
  (map (lambda (terna)
         (prueba-sin-nombres (prueba-sustituido (car terna) (cadr terna) (caddr terna))))
       (prueba-ternas coleccion)))
(define (prueba-libres-de-sustituciones coleccion)
  (map (lambda (terna)
         (prueba-libres (sustituido (car terna) (cadr terna) (caddr terna))))
       (prueba-ternas coleccion)))
(define (prueba-libres-esperadas-de coleccion)
  (map (lambda (terna)
         (prueba-libres-esperadas (car terna) (cadr terna) (caddr terna)))
       (prueba-ternas coleccion)))
(probar "nombre-nuevo de y, sin nada tomado" (nombre-nuevo 'y '()) 'y1)
(probar "nombre-nuevo de y, con y tomado" (nombre-nuevo 'y '(x y)) 'y1)
(probar "nombre-nuevo de y, con y1 tomado" (nombre-nuevo 'y '(y y1)) 'y2)
(probar "nombre-nuevo de y1, con y1 tomado" (nombre-nuevo 'y1 '(y1 f)) 'y2)
(probar "nombre-nuevo de x2: la raíz es x, y x1 está libre" (nombre-nuevo 'x2 '(x2)) 'x1)
(probar "nombre-nuevo de x2, con x1, x2 y x3 tomados" (nombre-nuevo 'x2 '(x3 x1 x2)) 'x4)
(probar "nombre-nuevo de x10: se quitan las dos cifras" (nombre-nuevo 'x10 '(x1 x10)) 'x2)
(probar "nombre-nuevo de abc12" (nombre-nuevo 'abc12 '(abc12 q7)) 'abc1)
(probar "nombre-nuevo de q7, con q1 a q9 tomados"
        (nombre-nuevo 'q7 '(q1 q2 q3 q4 q5 q6 q7 q8 q9)) 'q10)
(probar "nombre-nuevo de a1b2: solo las cifras del final" (nombre-nuevo 'a1b2 '(a1b2)) 'a1b1)
(probar "nombre-nuevo de punto" (nombre-nuevo 'punto '(punto abre)) 'punto1)
(probar "nombre-nuevo no mira los nombres de otra raíz" (nombre-nuevo 'w '(x1 y1 z1)) 'w1)
(probar "nombre-nuevo nunca da uno tomado"
        (map (lambda (x) (prueba-pertenece? (nombre-nuevo x '(y y1 y2 x1 x3 abc1)) '(y y1 y2 x1 x3 abc1)))
             '(y y1 y7 x x1 x2 abc abc1 abc22))
        '(#f #f #f #f #f #f #f #f #f))
(probar "regla 1: [(f a)/x] x" (sustituido '(f a) 'x 'x) '(f a))
(probar "regla 2: [(f a)/x] y" (sustituido '(f a) 'x 'y) 'y)
(probar "regla 3: [(f a)/x] (x y)" (sustituido '(f a) 'x '(x y)) '((f a) y))
(probar "regla 3, en las dos partes: [λu.u/x] (x x)"
        (sustituido '(λ u u) 'x '(x x)) '((λ u u) (λ u u)))
(probar "regla 4, salvo renombre: [(f a)/x] λx.(x y)"
        (prueba-sin-nombres (sustituido '(f a) 'x '(λ x (x y))))
        (prueba-sin-nombres '(λ x (x y))))
(probar "regla 5, salvo renombre: [(f a)/x] λz.(x z)"
        (prueba-sin-nombres (sustituido '(f a) 'x '(λ z (x z))))
        (prueba-sin-nombres '(λ z ((f a) z))))
(probar "regla 5, x no libre en el cuerpo, salvo renombre: [(f a)/x] λf.(f a)"
        (prueba-sin-nombres (sustituido '(f a) 'x '(λ f (f a))))
        (prueba-sin-nombres '(λ f (f a))))
(probar "regla 5, el ejemplo de 6.4, salvo renombre: [(g z)/x] λw.(w x)"
        (prueba-sin-nombres (sustituido '(g z) 'x '(λ w (w x))))
        (prueba-sin-nombres '(λ w (w (g z)))))
(probar "regla 6, el nombre nuevo: [(f a)/x] λf.(x f)"
        (sustituido '(f a) 'x '(λ f (x f))) '(λ f1 ((f a) f1)))
(probar "regla 6, el nombre nuevo: [y/x] λy.(x y)"
        (sustituido 'y 'x '(λ y (x y))) '(λ y1 (y y1)))
(probar "regla 6, el nombre nuevo: [w/x] λw.(w x), la captura de 6.4"
        (sustituido 'w 'x '(λ w (w x))) '(λ w1 (w1 w)))
(probar "regla 6, el nombre nuevo: [(y y1)/x] λy.(x y), y1 está tomado"
        (sustituido '(y y1) 'x '(λ y (x y))) '(λ y2 ((y y1) y2)))
(probar "regla 6, el nombre nuevo: [x2/z] λx2.(z x2), de x2 sale x1"
        (sustituido 'x2 'z '(λ x2 (z x2))) '(λ x1 (x2 x1)))
(probar "regla 6, el nombre nuevo, dos veces: [(y w)/x] λy.λw.(x y)"
        (sustituido '(y w) 'x '(λ y (λ w (x y)))) '(λ y1 (λ w1 ((y w) y1))))
(probar "6-4-03, salvo renombre: [y/x] λz.(z x)"
        (prueba-sin-nombres (sustituido 'y 'x '(λ z (z x))))
        (prueba-sin-nombres '(λ z (z y))))
(probar "6-4-03, salvo renombre: [w/y] λy.(x y)"
        (prueba-sin-nombres (sustituido 'w 'y '(λ y (x y))))
        (prueba-sin-nombres '(λ y (x y))))
(probar "6-4-03, salvo renombre: [(f a)/x] λy.(x (y x))"
        (prueba-sin-nombres (sustituido '(f a) 'x '(λ y (x (y x)))))
        (prueba-sin-nombres '(λ y ((f a) (y (f a))))))
(probar "6-4-03, salvo renombre: [y/x] λy.(x y), con z en lugar de y"
        (prueba-sin-nombres (sustituido 'y 'x '(λ y (x y))))
        (prueba-sin-nombres '(λ z (y z))))
(probar "6-4-03, salvo renombre: [(y w)/x] λy.λw.(x y)"
        (prueba-sin-nombres (sustituido '(y w) 'x '(λ y (λ w (x y)))))
        (prueba-sin-nombres '(λ z (λ v ((y w) z)))))
(probar "el renombre que choca adentro, salvo renombre: [y/x] λy.λy1.(x y)"
        (prueba-sin-nombres (sustituido 'y 'x '(λ y (λ y1 (x y)))))
        (prueba-sin-nombres '(λ y1 (λ y2 (y y1)))))
(probar "x no aparece: el término no cambia, salvo renombre"
        (prueba-sin-nombres (sustituido '(f y) 'x '(λ y (λ z (z y)))))
        (prueba-sin-nombres '(λ y (λ z (z y)))))
(probar "las libres de [w/x] λw.(w x): no se pierde w"
        (prueba-libres (sustituido 'w 'x '(λ w (w x)))) '(w))
(probar "sustituido, salvo renombre: terminos-de-catedra"
        (prueba-sustituciones terminos-de-catedra)
        (prueba-sustituciones-de-referencia terminos-de-catedra))
(probar "sustituido, salvo renombre: terminos-codificados"
        (prueba-sustituciones terminos-codificados)
        (prueba-sustituciones-de-referencia terminos-codificados))
(probar "sustituido, salvo renombre: terminos-ocultos"
        (prueba-sustituciones terminos-ocultos)
        (prueba-sustituciones-de-referencia terminos-ocultos))
(probar "las libres de [n/x]m: terminos-de-catedra"
        (prueba-libres-de-sustituciones terminos-de-catedra)
        (prueba-libres-esperadas-de terminos-de-catedra))
(probar "las libres de [n/x]m: terminos-codificados"
        (prueba-libres-de-sustituciones terminos-codificados)
        (prueba-libres-esperadas-de terminos-codificados))
(probar "las libres de [n/x]m: terminos-ocultos"
        (prueba-libres-de-sustituciones terminos-ocultos)
        (prueba-libres-esperadas-de terminos-ocultos))
