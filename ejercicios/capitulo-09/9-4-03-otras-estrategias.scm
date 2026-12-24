; fuentes: TAPL-5.3.6, CBN-3-estandar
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

; redex?, redexes, cantidad-de-redex y forma-normal?, de la etapa 9.4
; (ejercicio 9-4-01, dadas).
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))
; Un caso por clase de término, como libres en la etapa 9.2: una
; variable no tiene redex; una abstracción tiene los de su cuerpo; una
; aplicación, ella misma si es un redex, y después los de su operador y
; los de su operando.
; firma: termino -> (lista-de termino)
(define (redexes t)
  (cond ((variable? t) '())
        ((abstraccion? t) (redexes (cuerpo-de t)))
        ((redex? t)
         (cons t (append (redexes (operador-de t))
                         (redexes (operando-de t)))))
        (else (append (redexes (operador-de t))
                      (redexes (operando-de t))))))
; firma: termino -> natural
(define (cantidad-de-redex t)
  (length (redexes t)))
; firma: termino -> booleano
(define (forma-normal? t)
  (null? (redexes t)))

; reducido, paso-normal y paso-aplicativo, de la etapa 9.4 (ejercicio
; 9-4-02, dadas).
; reducido: la regla β sobre un redex, (λx.M N) da [N/x]M.
; firma: termino -> termino
(define (reducido r)
  (sustituido (operando-de r)
              (parametro-de (operador-de r))
              (cuerpo-de (operador-de r))))
; En una abstracción, el paso está en el cuerpo. En una aplicación, la
; aplicación misma si es un redex; si no, un paso en el operador, y si
; el operador no tiene, uno en el operando.
; firma: termino -> (o-falso termino)
(define (paso-normal t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (let ((cuerpo (paso-normal (cuerpo-de t))))
           (if cuerpo
               (crea-abstraccion (parametro-de t) cuerpo)
               #f)))
        ((redex? t) (reducido t))
        (else
         (let ((operador (paso-normal (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-normal (operando-de t))))
                 (if operando
                     (crea-aplicacion (operador-de t) operando)
                     #f)))))))
; Lo mismo, pero en una aplicación la aplicación misma va al final:
; primero un paso en el operador, después uno en el operando, y solo si
; ninguno tiene, el redex.
; firma: termino -> (o-falso termino)
(define (paso-aplicativo t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (let ((cuerpo (paso-aplicativo (cuerpo-de t))))
           (if cuerpo
               (crea-abstraccion (parametro-de t) cuerpo)
               #f)))
        (else
         (let ((operador (paso-aplicativo (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-aplicativo (operando-de t))))
                 (cond (operando (crea-aplicacion (operador-de t) operando))
                       ((redex? t) (reducido t))
                       (else #f))))))))

; cualquiera: un listo? que acepta cualquier argumento (dada).
; firma: termino -> booleano
(define (cualquiera n)
  #t)

; A. paso-segun: el paso de la estrategia que dicen lugares y listo?.
; lugares es una lista de los símbolos redex, operador, operando y
; cuerpo, y listo? dice si un argumento puede entrar:
; - en una variable no hay paso;
; - en una abstracción, se busca un paso en el cuerpo solo si cuerpo
;   está en lugares;
; - en una aplicación se prueban los otros lugares en el orden de la
;   lista, y gana el primero que da un paso: redex reduce la aplicación
;   misma, si es un redex y su operando cumple listo?; operador busca un
;   paso en el operador, y operando, en el operando.
;    ((paso-segun '(redex operador operando cuerpo) cualquiera) t)
;                                 es (paso-normal t)
;    ((paso-segun '(operador operando redex cuerpo) cualquiera) t)
;                                 es (paso-aplicativo t)
; firma: (lista-de simbolo) (termino -> booleano) -> (termino -> (o-falso termino))
(define (paso-segun lugares listo?)
  ...)

; B. valor?: si t es una abstracción o una variable.
; firma: termino -> booleano
(define (valor? t)
  ...)

; La llamada por nombre no entra en las λ ni en el operando, y reduce
; el redex de afuera sin mirar el argumento.
; firma: termino -> (o-falso termino)
(define paso-por-nombre
  (paso-segun ... ...))

; La llamada por valor no entra en las λ, busca antes un paso en el
; operador y en el operando, y reduce un redex solo si su argumento es
; un valor.
; firma: termino -> (o-falso termino)
(define paso-por-valor
  (paso-segun ... ...))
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

; redex?, redexes, cantidad-de-redex y forma-normal?, de la etapa 9.4
; (ejercicio 9-4-01, dadas).
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))
; Un caso por clase de término, como libres en la etapa 9.2: una
; variable no tiene redex; una abstracción tiene los de su cuerpo; una
; aplicación, ella misma si es un redex, y después los de su operador y
; los de su operando.
; firma: termino -> (lista-de termino)
(define (redexes t)
  (cond ((variable? t) '())
        ((abstraccion? t) (redexes (cuerpo-de t)))
        ((redex? t)
         (cons t (append (redexes (operador-de t))
                         (redexes (operando-de t)))))
        (else (append (redexes (operador-de t))
                      (redexes (operando-de t))))))
; firma: termino -> natural
(define (cantidad-de-redex t)
  (length (redexes t)))
; firma: termino -> booleano
(define (forma-normal? t)
  (null? (redexes t)))

; reducido, paso-normal y paso-aplicativo, de la etapa 9.4 (ejercicio
; 9-4-02, dadas).
; reducido: la regla β sobre un redex, (λx.M N) da [N/x]M.
; firma: termino -> termino
(define (reducido r)
  (sustituido (operando-de r)
              (parametro-de (operador-de r))
              (cuerpo-de (operador-de r))))
; En una abstracción, el paso está en el cuerpo. En una aplicación, la
; aplicación misma si es un redex; si no, un paso en el operador, y si
; el operador no tiene, uno en el operando.
; firma: termino -> (o-falso termino)
(define (paso-normal t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (let ((cuerpo (paso-normal (cuerpo-de t))))
           (if cuerpo
               (crea-abstraccion (parametro-de t) cuerpo)
               #f)))
        ((redex? t) (reducido t))
        (else
         (let ((operador (paso-normal (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-normal (operando-de t))))
                 (if operando
                     (crea-aplicacion (operador-de t) operando)
                     #f)))))))
; Lo mismo, pero en una aplicación la aplicación misma va al final:
; primero un paso en el operador, después uno en el operando, y solo si
; ninguno tiene, el redex.
; firma: termino -> (o-falso termino)
(define (paso-aplicativo t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (let ((cuerpo (paso-aplicativo (cuerpo-de t))))
           (if cuerpo
               (crea-abstraccion (parametro-de t) cuerpo)
               #f)))
        (else
         (let ((operador (paso-aplicativo (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-aplicativo (operando-de t))))
                 (cond (operando (crea-aplicacion (operador-de t) operando))
                       ((redex? t) (reducido t))
                       (else #f))))))))

; firma: termino -> booleano
(define (cualquiera n)
  #t)

; paso es la función que se devuelve; primer-paso prueba los lugares en
; orden, y paso-en da el paso de un lugar, o #f.
; firma: (lista-de simbolo) (termino -> booleano) -> (termino -> (o-falso termino))
(define (paso-segun lugares listo?)
  (define (paso t)
    (cond ((variable? t) #f)
          ((abstraccion? t)
           (if (pertenece? 'cuerpo lugares)
               (let ((cuerpo (paso (cuerpo-de t))))
                 (if cuerpo
                     (crea-abstraccion (parametro-de t) cuerpo)
                     #f))
               #f))
          (else (primer-paso lugares t))))
  (define (primer-paso quedan t)
    (if (null? quedan)
        #f
        (let ((intento (paso-en (car quedan) t)))
          (if intento
              intento
              (primer-paso (cdr quedan) t)))))
  (define (paso-en lugar t)
    (cond ((eq? lugar 'redex)
           (if (and (redex? t) (listo? (operando-de t)))
               (reducido t)
               #f))
          ((eq? lugar 'operador)
           (let ((operador (paso (operador-de t))))
             (if operador
                 (crea-aplicacion operador (operando-de t))
                 #f)))
          ((eq? lugar 'operando)
           (let ((operando (paso (operando-de t))))
             (if operando
                 (crea-aplicacion (operador-de t) operando)
                 #f)))
          (else #f)))
  paso)

; firma: termino -> booleano
(define (valor? t)
  (or (variable? t) (abstraccion? t)))

; firma: termino -> (o-falso termino)
(define paso-por-nombre
  (paso-segun '(redex operador) cualquiera))

; firma: termino -> (o-falso termino)
(define paso-por-valor
  (paso-segun '(operador operando redex) valor?))
;;; alternativa otra-vez-paso-segun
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

; redex?, redexes, cantidad-de-redex y forma-normal?, de la etapa 9.4
; (ejercicio 9-4-01, dadas).
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))
; Un caso por clase de término, como libres en la etapa 9.2: una
; variable no tiene redex; una abstracción tiene los de su cuerpo; una
; aplicación, ella misma si es un redex, y después los de su operador y
; los de su operando.
; firma: termino -> (lista-de termino)
(define (redexes t)
  (cond ((variable? t) '())
        ((abstraccion? t) (redexes (cuerpo-de t)))
        ((redex? t)
         (cons t (append (redexes (operador-de t))
                         (redexes (operando-de t)))))
        (else (append (redexes (operador-de t))
                      (redexes (operando-de t))))))
; firma: termino -> natural
(define (cantidad-de-redex t)
  (length (redexes t)))
; firma: termino -> booleano
(define (forma-normal? t)
  (null? (redexes t)))

; reducido, paso-normal y paso-aplicativo, de la etapa 9.4 (ejercicio
; 9-4-02, dadas).
; reducido: la regla β sobre un redex, (λx.M N) da [N/x]M.
; firma: termino -> termino
(define (reducido r)
  (sustituido (operando-de r)
              (parametro-de (operador-de r))
              (cuerpo-de (operador-de r))))
; En una abstracción, el paso está en el cuerpo. En una aplicación, la
; aplicación misma si es un redex; si no, un paso en el operador, y si
; el operador no tiene, uno en el operando.
; firma: termino -> (o-falso termino)
(define (paso-normal t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (let ((cuerpo (paso-normal (cuerpo-de t))))
           (if cuerpo
               (crea-abstraccion (parametro-de t) cuerpo)
               #f)))
        ((redex? t) (reducido t))
        (else
         (let ((operador (paso-normal (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-normal (operando-de t))))
                 (if operando
                     (crea-aplicacion (operador-de t) operando)
                     #f)))))))
; Lo mismo, pero en una aplicación la aplicación misma va al final:
; primero un paso en el operador, después uno en el operando, y solo si
; ninguno tiene, el redex.
; firma: termino -> (o-falso termino)
(define (paso-aplicativo t)
  (cond ((variable? t) #f)
        ((abstraccion? t)
         (let ((cuerpo (paso-aplicativo (cuerpo-de t))))
           (if cuerpo
               (crea-abstraccion (parametro-de t) cuerpo)
               #f)))
        (else
         (let ((operador (paso-aplicativo (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-aplicativo (operando-de t))))
                 (cond (operando (crea-aplicacion (operador-de t) operando))
                       ((redex? t) (reducido t))
                       (else #f))))))))

; firma: termino -> booleano
(define (cualquiera n)
  #t)

; La función que se devuelve es una lambda; para buscar en una parte, se
; pide otra vez (paso-segun lugares listo?), que es la misma estrategia.
; firma: (lista-de simbolo) (termino -> booleano) -> (termino -> (o-falso termino))
(define (paso-segun lugares listo?)
  (lambda (t)
    (let ((paso (paso-segun lugares listo?)))
      (cond ((variable? t) #f)
            ((abstraccion? t)
             (let ((cuerpo (and (pertenece? 'cuerpo lugares)
                                (paso (cuerpo-de t)))))
               (if cuerpo
                   (crea-abstraccion (parametro-de t) cuerpo)
                   #f)))
            (else (primer-paso-en lugares t paso listo?))))))

; El paso de un lugar, o #f; paso es la estrategia entera.
; firma: simbolo termino (termino -> (o-falso termino)) (termino -> booleano) -> (o-falso termino)
(define (paso-en-lugar lugar t paso listo?)
  (cond ((eq? lugar 'redex)
         (and (redex? t) (listo? (operando-de t)) (reducido t)))
        ((eq? lugar 'operador)
         (let ((operador (paso (operador-de t))))
           (and operador (crea-aplicacion operador (operando-de t)))))
        ((eq? lugar 'operando)
         (let ((operando (paso (operando-de t))))
           (and operando (crea-aplicacion (operador-de t) operando))))
        (else #f)))

; or da el primer intento que no es #f.
; firma: (lista-de simbolo) termino (termino -> (o-falso termino)) (termino -> booleano) -> (o-falso termino)
(define (primer-paso-en quedan t paso listo?)
  (if (null? quedan)
      #f
      (or (paso-en-lugar (car quedan) t paso listo?)
          (primer-paso-en (cdr quedan) t paso listo?))))

; firma: termino -> booleano
(define (valor? t)
  (or (variable? t) (abstraccion? t)))

; firma: termino -> (o-falso termino)
(define paso-por-nombre
  (paso-segun '(redex operador) cualquiera))

; firma: termino -> (o-falso termino)
(define paso-por-valor
  (paso-segun '(operador operando redex) valor?))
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
(define (prueba-redex? t)
  (and (pair? t)
       (not (eq? (car t) 'λ))
       (pair? (car t))
       (eq? (car (car t)) 'λ)))
(define (prueba-redexes t)
  (cond ((symbol? t) '())
        ((eq? (car t) 'λ) (prueba-redexes (caddr t)))
        (else
         (let ((resto (append (prueba-redexes (car t)) (prueba-redexes (cadr t)))))
           (if (prueba-redex? t) (cons t resto) resto)))))
(define (prueba-reducido r)
  (prueba-sustituido (cadr r) (cadr (car r)) (caddr (car r))))
(define (prueba-valor? t)
  (or (symbol? t) (and (pair? t) (eq? (car t) 'λ))))
(define (prueba-cualquiera t)
  #t)
; El paso según una lista de lugares, como en el ejercicio 9-4-03.
(define (prueba-paso-segun lugares listo?)
  (letrec ((paso
            (lambda (t)
              (cond ((symbol? t) #f)
                    ((eq? (car t) 'λ)
                     (if (memq 'cuerpo lugares)
                         (let ((c (paso (caddr t))))
                           (if c (list 'λ (cadr t) c) #f))
                         #f))
                    (else
                     (let probar-lugares ((quedan lugares))
                       (cond ((null? quedan) #f)
                             ((and (eq? (car quedan) 'redex)
                                   (prueba-redex? t)
                                   (listo? (cadr t)))
                              (prueba-reducido t))
                             ((eq? (car quedan) 'operador)
                              (let ((o (paso (car t))))
                                (if o (list o (cadr t)) (probar-lugares (cdr quedan)))))
                             ((eq? (car quedan) 'operando)
                              (let ((a (paso (cadr t))))
                                (if a (list (car t) a) (probar-lugares (cdr quedan)))))
                             (else (probar-lugares (cdr quedan))))))))))
    paso))
(define prueba-paso-normal
  (prueba-paso-segun '(redex operador operando cuerpo) prueba-cualquiera))
(define prueba-paso-aplicativo
  (prueba-paso-segun '(operador operando redex cuerpo) prueba-cualquiera))
; Los primeros pasos de t, hasta k, con un paso dado: la lista de los
; términos, desde t, que se corta cuando el paso da #f.
(define (prueba-pasos paso t k)
  (if (= k 0)
      (list t)
      (let ((siguiente (paso t)))
        (if siguiente
            (cons t (prueba-pasos paso siguiente (- k 1)))
            (list t)))))
(define (prueba-pasos-de paso coleccion)
  (map (lambda (t) (prueba-pasos paso t 6)) coleccion))
(define (prueba-si x)
  (if x #t #f))
(define prueba-por-nombre (prueba-paso-segun '(redex operador) prueba-cualquiera))
(define prueba-por-valor (prueba-paso-segun '(operador operando redex) prueba-valor?))
(define prueba-de-derecha-a-izquierda
  (prueba-paso-segun '(operando operador redex cuerpo) prueba-cualquiera))
(define prueba-omega '((λ x (x x)) (λ x (x x))))
(define prueba-todas
  (append terminos-de-catedra terminos-codificados terminos-ocultos))
(probar "paso-segun da una función" (procedure? (paso-segun '(redex) cualquiera)) #t)
(probar "paso-segun sin lugares no da ningún paso"
        ((paso-segun '() cualquiera) '((λ x x) a)) #f)
(probar "paso-segun con redex solo mira la aplicación misma"
        (map (paso-segun '(redex) cualquiera)
             '(((λ x x) a) (λ x ((λ y y) x)) (f ((λ y y) a))))
        '(a #f #f))
(probar "paso-segun respeta listo?"
        ((paso-segun '(redex) valor?) '((λ x x) ((λ y y) a))) #f)
(probar "paso-segun con cuerpo entra en las λ"
        ((paso-segun '(redex cuerpo) cualquiera) '(λ x ((λ y y) x))) '(λ x x))
(probar "paso-segun: orden normal, seis pasos en las tres colecciones"
        (prueba-pasos-de (paso-segun '(redex operador operando cuerpo) cualquiera)
                         prueba-todas)
        (prueba-pasos-de prueba-paso-normal prueba-todas))
(probar "paso-segun: orden aplicativo, seis pasos en las tres colecciones"
        (prueba-pasos-de (paso-segun '(operador operando redex cuerpo) cualquiera)
                         prueba-todas)
        (prueba-pasos-de prueba-paso-aplicativo prueba-todas))
(probar "paso-segun: de derecha a izquierda, seis pasos en las tres colecciones"
        (prueba-pasos-de (paso-segun '(operando operador redex cuerpo) cualquiera)
                         prueba-todas)
        (prueba-pasos-de prueba-de-derecha-a-izquierda prueba-todas))
(probar "valor?: una variable, una abstracción, una aplicación"
        (map (lambda (t) (prueba-si (valor? t))) '(x (λ x (x x)) ((λ x x) y) (f a)))
        '(#t #t #f #f))
(probar "paso-por-nombre: la función constante no mira su argumento"
        (paso-por-nombre (list '(λ x a) prueba-omega)) 'a)
(probar "paso-por-nombre: copia el argumento sin reducirlo"
        (paso-por-nombre '((λ x (x x)) ((λ y y) a))) '(((λ y y) a) ((λ y y) a)))
(probar "paso-por-nombre: en el operador"
        (paso-por-nombre '(((λ x x) (λ y y)) z)) '((λ y y) z))
(probar "paso-por-nombre: no entra en las λ" (paso-por-nombre '(λ x ((λ y y) x))) #f)
(probar "paso-por-nombre: no entra en el operando" (paso-por-nombre '(x ((λ y y) z))) #f)
(probar "paso-por-valor: el argumento antes"
        (paso-por-valor '((λ x (x x)) ((λ y y) a))) '((λ x (x x)) a))
(probar "paso-por-valor: la función constante reduce antes Ω"
        (paso-por-valor (list '(λ x a) prueba-omega)) (list '(λ x a) prueba-omega))
(probar "paso-por-valor: un argumento que es un valor"
        (paso-por-valor '((λ x x) (λ y y))) '(λ y y))
(probar "paso-por-valor: no entra en las λ" (paso-por-valor '(λ x ((λ y y) x))) #f)
(probar "paso-por-valor: un argumento que no es un valor ni da un paso"
        (paso-por-valor '((λ x x) (f a))) #f)
(probar "paso-por-nombre, seis pasos en las tres colecciones"
        (prueba-pasos-de paso-por-nombre prueba-todas)
        (prueba-pasos-de prueba-por-nombre prueba-todas))
(probar "paso-por-valor, seis pasos en las tres colecciones"
        (prueba-pasos-de paso-por-valor prueba-todas)
        (prueba-pasos-de prueba-por-valor prueba-todas))
;;; clasificar
; B. Si se repite el paso de cada estrategia hasta que da #f, ¿a dónde
; llega?
; opciones: a la forma normal, a un término con redex, no termina
"por nombre: (λx.a Ω)"                        ; ⇒ a la forma normal
; Un paso: el redex de afuera no mira su argumento, y da a. Ω no se reduce nunca.
"por valor: (λx.a Ω)"                         ; ⇒ no termina
; Antes de reducir el de afuera, busca un paso en el operando: Ω da Ω, y vuelve a empezar.
"en orden aplicativo: (λx.a Ω)"               ; ⇒ no termina
; Como la llamada por valor: el operando va antes que el redex, y el paso de Ω es Ω.
"en orden normal: λx.(λy.y x)"                ; ⇒ a la forma normal
; Entra en la λ y reduce (λy.y x): λx.x, sin redex.
"por nombre: λx.(λy.y x)"                     ; ⇒ a un término con redex
; No entra en las λ: el primer paso ya da #f, y el término queda con su redex.
"por nombre: (x (λy.y z))"                    ; ⇒ a un término con redex
; El operador x no se puede reducir, y por nombre no entra en el operando: (x z), la forma normal, no llega.
"por valor: (λx.(x x) (λy.y λz.z))"           ; ⇒ a la forma normal
; Tres pasos: el argumento da λz.z, después (λz.z λz.z), y después λz.z.
"por valor: (λx.x (f a))"                     ; ⇒ a un término con redex
; (f a) no es un valor ni da un paso: el redex de afuera no se reduce nunca. En orden normal daría (f a).
"por nombre: (λx.(x x) λx.(x x))"             ; ⇒ no termina
; Ω es un redex de afuera, y su paso es Ω: ninguna estrategia lo termina.
;;; clasificar
; C. La llamada por necesidad reduce como la llamada por nombre, pero el
; argumento se comparte: se reduce la primera vez que hace falta, y
; todas sus copias ven el resultado; si no hace falta, no se reduce.
; ¿Cuántas veces se reduce el argumento (λy.y λz.z) hasta que el paso da
; #f?
; opciones: ninguna, una, dos
"por nombre: (λx.(x x) (λy.y λz.z))"          ; ⇒ dos
; El argumento se copia sin reducir, y cada copia se reduce cuando llega a operador: dos veces, y cuatro pasos en total.
"por valor: (λx.(x x) (λy.y λz.z))"           ; ⇒ una
; Se reduce antes de entrar, y lo que se copia es λz.z.
"por necesidad: (λx.(x x) (λy.y λz.z))"       ; ⇒ una
; Las dos copias son el mismo argumento: la primera vez que hace falta se reduce, y la segunda copia ya es λz.z. Tres pasos, como por valor.
"por nombre: (λx.a (λy.y λz.z))"              ; ⇒ ninguna
; El cuerpo no usa x: el argumento desaparece sin reducirse.
"por valor: (λx.a (λy.y λz.z))"               ; ⇒ una
; Se reduce antes de saber que no hacía falta.
"por necesidad: (λx.a (λy.y λz.z))"           ; ⇒ ninguna
; No hace falta nunca: como por nombre. Por necesidad reduce el argumento como mucho una vez, y solo si hace falta.
"por necesidad: (λx.λw.(w x) (λy.y λz.z))"    ; ⇒ ninguna
; El resultado, λw.(w (λy.y λz.z)), es una abstracción, y la llamada por necesidad no entra en las λ: el argumento queda sin reducir adentro.
