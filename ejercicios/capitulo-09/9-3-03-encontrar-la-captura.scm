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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada), con los índices de De
; Bruijn del ejercicio 6-4-20.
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
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-con-ligadas t1 '()) (en-indices-con-ligadas t2 '())))

; reemplazado, del ejemplo 9-3-captura (dada): las reglas 1 a 5, con la 5
; en toda λ que no liga x. Le falta la regla 6.
; firma: termino simbolo termino -> termino
(define (reemplazado n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (crea-abstraccion (parametro-de m)
                               (reemplazado n x (cuerpo-de m)))))
        (else (crea-aplicacion (reemplazado n x (operador-de m))
                               (reemplazado n x (operando-de m))))))

; renombrado-siempre (dada): renombra el parámetro de toda λ que no liga
; x, haga falta o no, con un nombre que no está libre en n ni en el
; cuerpo y que no es x.
; firma: termino simbolo termino -> termino
(define (renombrado-siempre n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (let ((z (nombre-nuevo (parametro-de m)
                                    (agregado x (union (libres n)
                                                       (libres (cuerpo-de m)))))))
               (crea-abstraccion
                z
                (renombrado-siempre n x (sustituido (crea-variable z)
                                                    (parametro-de m)
                                                    (cuerpo-de m)))))))
        (else (crea-aplicacion (renombrado-siempre n x (operador-de m))
                               (renombrado-siempre n x (operando-de m))))))

; A. Una terna (n x m) en la que reemplazado captura: su resultado no es
; el de sustituido, ni salvo renombre.
; firma: (lista termino simbolo termino)
(define caso-que-captura
  (list ... ... ...))

; B. Una terna (n x m) en la que renombrado-siempre renombra de más: su
; resultado no es letra por letra el de sustituido.
; firma: (lista termino simbolo termino)
(define caso-que-renombra-de-mas
  (list ... ... ...))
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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada), con los índices de De
; Bruijn del ejercicio 6-4-20.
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
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-con-ligadas t1 '()) (en-indices-con-ligadas t2 '())))

; reemplazado, del ejemplo 9-3-captura (dada): las reglas 1 a 5, con la 5
; en toda λ que no liga x. Le falta la regla 6.
; firma: termino simbolo termino -> termino
(define (reemplazado n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (crea-abstraccion (parametro-de m)
                               (reemplazado n x (cuerpo-de m)))))
        (else (crea-aplicacion (reemplazado n x (operador-de m))
                               (reemplazado n x (operando-de m))))))

; renombrado-siempre (dada): renombra el parámetro de toda λ que no liga
; x, haga falta o no, con un nombre que no está libre en n ni en el
; cuerpo y que no es x.
; firma: termino simbolo termino -> termino
(define (renombrado-siempre n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (let ((z (nombre-nuevo (parametro-de m)
                                    (agregado x (union (libres n)
                                                       (libres (cuerpo-de m)))))))
               (crea-abstraccion
                z
                (renombrado-siempre n x (sustituido (crea-variable z)
                                                    (parametro-de m)
                                                    (cuerpo-de m)))))))
        (else (crea-aplicacion (renombrado-siempre n x (operador-de m))
                               (renombrado-siempre n x (operando-de m))))))

; A. La λw captura la w libre que entra: λw.(w w) en lugar de λw1.(w1 w).
(define caso-que-captura
  (list 'w 'x '(λ w (w x))))

; B. λz no choca con nada, pero renombrado-siempre la cambia por λz1.
(define caso-que-renombra-de-mas
  (list 'w 'x '(λ z (z x))))
;;; alternativa otros-casos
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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada), con los índices de De
; Bruijn del ejercicio 6-4-20.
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
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-con-ligadas t1 '()) (en-indices-con-ligadas t2 '())))

; reemplazado, del ejemplo 9-3-captura (dada): las reglas 1 a 5, con la 5
; en toda λ que no liga x. Le falta la regla 6.
; firma: termino simbolo termino -> termino
(define (reemplazado n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (crea-abstraccion (parametro-de m)
                               (reemplazado n x (cuerpo-de m)))))
        (else (crea-aplicacion (reemplazado n x (operador-de m))
                               (reemplazado n x (operando-de m))))))

; renombrado-siempre (dada): renombra el parámetro de toda λ que no liga
; x, haga falta o no, con un nombre que no está libre en n ni en el
; cuerpo y que no es x.
; firma: termino simbolo termino -> termino
(define (renombrado-siempre n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (let ((z (nombre-nuevo (parametro-de m)
                                    (agregado x (union (libres n)
                                                       (libres (cuerpo-de m)))))))
               (crea-abstraccion
                z
                (renombrado-siempre n x (sustituido (crea-variable z)
                                                    (parametro-de m)
                                                    (cuerpo-de m)))))))
        (else (crea-aplicacion (renombrado-siempre n x (operador-de m))
                               (renombrado-siempre n x (operando-de m))))))

; A. La captura del ejemplo: la y de (f y) queda ligada por λy.
(define caso-que-captura
  (list '(f y) 'x '(λ y (x y))))

; B. Una aplicación de dos λ: las dos se renombran, y ninguna hacía falta.
(define caso-que-renombra-de-mas
  (list '(f a) 'x '((λ y (x y)) (λ z z))))
;;; pruebas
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
(define (prueba-termino? t)
  (cond ((symbol? t) (not (eq? t 'λ)))
        ((not (list? t)) #f)
        ((and (= (length t) 3) (eq? (car t) 'λ))
         (and (symbol? (cadr t)) (not (eq? (cadr t) 'λ)) (prueba-termino? (caddr t))))
        ((= (length t) 2)
         (and (not (eq? (car t) 'λ)) (prueba-termino? (car t)) (prueba-termino? (cadr t))))
        (else #f)))
(define (prueba-terna? c)
  (and (list? c)
       (= (length c) 3)
       (prueba-termino? (car c))
       (symbol? (cadr c))
       (not (eq? (cadr c) 'λ))
       (prueba-termino? (caddr c))))
; Las dos sustituciones de referencia, copiadas de las del bloque.
(define (prueba-reemplazado n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((eq? (car m) 'λ)
         (if (eq? (cadr m) x) m (list 'λ (cadr m) (prueba-reemplazado n x (caddr m)))))
        (else (list (prueba-reemplazado n x (car m)) (prueba-reemplazado n x (cadr m))))))
(define (prueba-renombrado-siempre n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((eq? (car m) 'λ)
         (if (eq? (cadr m) x)
             m
             (let ((z (prueba-nombre-nuevo
                       (cadr m) (cons x (append (prueba-libres n) (prueba-libres (caddr m)))))))
               (list 'λ z (prueba-renombrado-siempre
                           n x (prueba-sustituido z (cadr m) (caddr m)))))))
        (else (list (prueba-renombrado-siempre n x (car m))
                    (prueba-renombrado-siempre n x (cadr m))))))
(define (prueba-aplicada f c)
  (f (car c) (cadr c) (caddr c)))
(probar "caso-que-captura es una terna (n x m) de términos y una variable"
        (prueba-terna? caso-que-captura) #t)
(probar "en caso-que-captura, x aparece libre en m"
        (and (prueba-terna? caso-que-captura)
             (prueba-pertenece? (cadr caso-que-captura) (prueba-libres (caddr caso-que-captura))))
        #t)
(probar "en caso-que-captura, reemplazado no da lo de sustituido, ni salvo renombre"
        (and (prueba-terna? caso-que-captura)
             (not (equal? (prueba-sin-nombres (prueba-aplicada prueba-reemplazado caso-que-captura))
                          (prueba-sin-nombres (prueba-aplicada prueba-sustituido caso-que-captura)))))
        #t)
(probar "caso-que-renombra-de-mas es una terna (n x m) de términos y una variable"
        (prueba-terna? caso-que-renombra-de-mas) #t)
(probar "en caso-que-renombra-de-mas, renombrado-siempre no da letra por letra lo de sustituido"
        (and (prueba-terna? caso-que-renombra-de-mas)
             (not (equal? (prueba-aplicada prueba-renombrado-siempre caso-que-renombra-de-mas)
                          (prueba-aplicada prueba-sustituido caso-que-renombra-de-mas))))
        #t)
(probar "en caso-que-renombra-de-mas, salvo renombre da lo mismo"
        (and (prueba-terna? caso-que-renombra-de-mas)
             (equal? (prueba-sin-nombres
                      (prueba-aplicada prueba-renombrado-siempre caso-que-renombra-de-mas))
                     (prueba-sin-nombres
                      (prueba-aplicada prueba-sustituido caso-que-renombra-de-mas))))
        #t)
;;; clasificar
; C. ¿Qué pasa en cada llamada, comparada con la misma llamada a
; sustituido?
; opciones: captura, renombra sin necesidad, lo mismo que sustituido
"(reemplazado 'w 'x '(λ w (w x)))"          ; ⇒ captura
; La w que entra queda ligada por λw: λw.(w w), que aplica su argumento a sí mismo. sustituido da λw1.(w1 w).
"(reemplazado 'w 'x '(λ z (z x)))"          ; ⇒ lo mismo que sustituido
; z no está libre en w: la regla 5 vale, y reemplazado hace lo que haría sustituido, λz.(z w).
"(reemplazado 'w 'x '(λ x (w x)))"          ; ⇒ lo mismo que sustituido
; La λ liga x (regla 4): no entra, y las dos devuelven el término sin cambios.
"(renombrado-siempre 'w 'x '(λ z (z x)))"   ; ⇒ renombra sin necesidad
; Da λz1.(z1 w), α-equivalente a λz.(z w): el mismo término salvo el nombre de la ligada.
"(renombrado-siempre 'w 'x '(λ w (w x)))"   ; ⇒ lo mismo que sustituido
; Aquí el renombre hace falta (regla 6), y el nombre que elige es el de sustituido: λw1.(w1 w).
"(renombrado-siempre '(f a) 'x 'x)"         ; ⇒ lo mismo que sustituido
; Sin ninguna λ, no hay nada que renombrar: (f a).
