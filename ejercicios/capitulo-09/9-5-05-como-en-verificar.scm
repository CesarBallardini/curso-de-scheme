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

; A. constante?: si t es una constante, un número. Después, completar el
; caso de una constante en libre-en?, libres, sustituido y paso-normal:
; una constante no tiene variables, no cambia al sustituir y no tiene
; ningún paso.
;    (constante? 5)                        ; ⇒ #t
;    (libres '((f 3) x))                   ; ⇒ (f x), en cualquier orden
;    (sustituido 7 'x '((+ x) 1))          ; ⇒ ((+ 7) 1)
; firma: valor -> booleano
(define (constante? t)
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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01), con el caso de
; una constante.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((constante? t) ...)
        ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((constante? t) ...)
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01), con el
; caso de una constante.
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
  (cond ((constante? m) ...)                                     ; una constante
        ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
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

; redex? (9-4-01), reducido y paso-normal (9-4-02), con el caso de una
; constante en paso-normal.
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))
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
  (cond ((constante? t) ...)
        ((variable? t) #f)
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

; forma-normal, de la etapa 9.5 (ejercicio 9-5-01, dada).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))

; B. binario: el término con cada aplicación (m n1 n2 …) escrita como
; ((m n1) n2) …, a la izquierda, en todo el término. Las variables, las
; constantes y las aplicaciones de dos quedan como estaban.
;    (binario '(f a b c))                  ; ⇒ (((f a) b) c)
;    (binario '(λ x (+ x 5)))              ; ⇒ (λ x ((+ x) 5))
; firma: s-expresion -> termino
(define (binario t)
  ...)

; C. cantidad-de-nodos: cuántos nodos tiene t: una variable o una
; constante es un nodo, una abstracción es uno más que su cuerpo, y una
; aplicación, uno más que sus dos partes.
;    (cantidad-de-nodos '((λ x x) 3))      ; ⇒ 4
; firma: termino -> natural-positivo
(define (cantidad-de-nodos t)
  ...)

; D. forma-normal-con-topes: como forma-normal, con un segundo tope: si
; algún término de la reducción, el primero y el último incluidos, tiene
; más de tope-de-nodos nodos, la respuesta también es sin-forma-normal.
;    (forma-normal-con-topes '((λ x (x x)) (((a a) a) a)) paso-normal 10 15)
;    ; ⇒ ((((a a) a) a) (((a a) a) a))
;    (forma-normal-con-topes '((λ x (x x)) (((a a) a) a)) paso-normal 10 14)
;    ; ⇒ sin-forma-normal
; firma: termino (termino -> (o-falso termino)) natural natural -> (termino o simbolo)
(define (forma-normal-con-topes t paso tope-de-pasos tope-de-nodos)
  ...)

; E. forma-normal-como-verificar: la forma normal que buscan las tablas
; `; comparar: beta`: la del término binario, en orden normal, con a lo
; sumo 1000 pasos y 2000 nodos.
;    (forma-normal-como-verificar '((λ x (+ x 5)) 3))   ; ⇒ ((+ 3) 5)
; firma: s-expresion -> (termino o simbolo)
(define (forma-normal-como-verificar t)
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

; firma: valor -> booleano
(define (constante? t)
  (number? t))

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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01), con el caso de
; una constante.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((constante? t) #f)
        ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((constante? t) '())
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01), con el
; caso de una constante.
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
  (cond ((constante? m) m)                                       ; una constante
        ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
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

; redex? (9-4-01), reducido y paso-normal (9-4-02), con el caso de una
; constante en paso-normal.
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))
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
  (cond ((constante? t) #f)
        ((variable? t) #f)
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

; forma-normal, de la etapa 9.5 (ejercicio 9-5-01, dada).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))

; Las partes ya pasadas a binario se aplican de a una, a la izquierda:
; el operador acumulado recibe el siguiente operando.
; firma: termino (lista-de s-expresion) -> termino
(define (aplicado-a-izquierda operador operandos)
  (if (null? operandos)
      operador
      (aplicado-a-izquierda (crea-aplicacion operador (binario (car operandos)))
                            (cdr operandos))))
; firma: s-expresion -> termino
(define (binario t)
  (cond ((or (variable? t) (constante? t)) t)
        ((abstraccion? t)
         (crea-abstraccion (parametro-de t) (binario (cuerpo-de t))))
        (else (aplicado-a-izquierda (binario (car t)) (cdr t)))))

; firma: termino -> natural-positivo
(define (cantidad-de-nodos t)
  (cond ((or (variable? t) (constante? t)) 1)
        ((abstraccion? t) (+ 1 (cantidad-de-nodos (cuerpo-de t))))
        (else (+ 1
                 (cantidad-de-nodos (operador-de t))
                 (cantidad-de-nodos (operando-de t))))))

; El tamaño se mira antes de cada paso, y también en la forma normal.
; firma: termino (termino -> (o-falso termino)) natural natural -> (termino o simbolo)
(define (forma-normal-con-topes t paso tope-de-pasos tope-de-nodos)
  (if (> (cantidad-de-nodos t) tope-de-nodos)
      'sin-forma-normal
      (let ((siguiente (paso t)))
        (cond ((not siguiente) t)
              ((= tope-de-pasos 0) 'sin-forma-normal)
              (else (forma-normal-con-topes siguiente paso
                                            (- tope-de-pasos 1) tope-de-nodos))))))

; firma: s-expresion -> (termino o simbolo)
(define (forma-normal-como-verificar t)
  (forma-normal-con-topes (binario t) paso-normal 1000 2000))
;;; alternativa con-un-plegado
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

; firma: valor -> booleano
(define (constante? t)
  (number? t))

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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01), con el caso de
; una constante.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((constante? t) #f)
        ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((constante? t) '())
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01), con el
; caso de una constante.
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
  (cond ((constante? m) m)                                       ; una constante
        ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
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

; redex? (9-4-01), reducido y paso-normal (9-4-02), con el caso de una
; constante en paso-normal.
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))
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
  (cond ((constante? t) #f)
        ((variable? t) #f)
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

; forma-normal, de la etapa 9.5 (ejercicio 9-5-01, dada).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))

; plegar-izquierda de la sección 5.6, dada: combina el acumulado con
; cada elemento, de izquierda a derecha.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; Una aplicación currificada es un plegado por la izquierda de sus
; operandos, empezando por el operador.
; firma: s-expresion -> termino
(define (binario t)
  (cond ((or (variable? t) (constante? t)) t)
        ((abstraccion? t)
         (crea-abstraccion (parametro-de t) (binario (cuerpo-de t))))
        (else (plegar-izquierda (lambda (operador operando)
                                  (crea-aplicacion operador (binario operando)))
                                (binario (car t))
                                (cdr t)))))

; firma: termino -> natural-positivo
(define (cantidad-de-nodos t)
  (cond ((or (variable? t) (constante? t)) 1)
        ((abstraccion? t) (+ 1 (cantidad-de-nodos (cuerpo-de t))))
        (else (+ 1
                 (cantidad-de-nodos (operador-de t))
                 (cantidad-de-nodos (operando-de t))))))


; El tamaño se mira antes de cada paso, y también en la forma normal.
; firma: termino (termino -> (o-falso termino)) natural natural -> (termino o simbolo)
(define (forma-normal-con-topes t paso tope-de-pasos tope-de-nodos)
  (if (> (cantidad-de-nodos t) tope-de-nodos)
      'sin-forma-normal
      (let ((siguiente (paso t)))
        (cond ((not siguiente) t)
              ((= tope-de-pasos 0) 'sin-forma-normal)
              (else (forma-normal-con-topes siguiente paso
                                            (- tope-de-pasos 1) tope-de-nodos))))))

; firma: s-expresion -> (termino o simbolo)
(define (forma-normal-como-verificar t)
  (forma-normal-con-topes (binario t) paso-normal 1000 2000))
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
; Los índices de De Bruijn, con las constantes escritas como cadenas
; para que no se confundan con un índice.
(define (prueba-en-indices t ligadas)
  (cond ((number? t) (number->string t))
        ((symbol? t) (prueba-indice t ligadas 0))
        ((eq? (car t) 'λ) (list 'λ (prueba-en-indices (caddr t) (cons (cadr t) ligadas))))
        (else (list (prueba-en-indices (car t) ligadas)
                    (prueba-en-indices (cadr t) ligadas)))))
(define prueba-tablas-beta
  '((((λ n (λ f (λ x (f ((n f) x))))) (λ f (λ x (f x)))) (λ f (λ x (f (f x)))))
    ((((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x (f x)))) (λ f (λ x (f (f x))))) (λ f (λ x (f (f (f x))))))
    ((((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x x))) (λ f (λ x x))) (λ f (λ x x)))
    ((((λ x (λ y (λ z ((x z) (y z))))) (λ x (λ y x))) (λ x (λ y x))) (λ z z))
    ((((λ x (λ y (λ z ((x z) (y z))))) (λ x x)) (λ x x)) (λ z (z z)))
    ((((λ x (λ y (λ z ((x z) (y z))))) ((λ x (λ y x)) (λ x (λ y (λ z ((x z) (y z))))))) (λ x (λ y x))) (λ z (λ y (λ z1 (z (y z1))))))
    (((λ f (λ x (λ y ((f y) x)))) (λ x (λ y x))) (λ x (λ y y)))
    ((((λ x (λ y (λ z ((x z) (y z))))) (λ x (λ y (λ z ((x z) (y z)))))) ((λ x (λ y x)) (λ x x))) (λ z (λ z1 ((z z1) z1))))
    ((((λ m (λ n (λ f (m (n f))))) (λ f (λ x (f (f x))))) (λ f (λ x (f (f (f x)))))) (λ f (λ x (f (f (f (f (f (f x)))))))))
    (((λ f (λ x (f (f x)))) (λ f (λ x (f (f (f x)))))) (λ x (λ x1 (x (x (x (x (x (x (x (x (x x1))))))))))))
    (((λ n (λ f (λ x (((n (λ g (λ h (h (g f))))) (λ u x)) (λ u u))))) (λ f (λ x (f (f (f x)))))) (λ f (λ x (f (f x)))))
    (((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (((λ p (λ q ((p q) (λ x (λ y y))))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y y)))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y x))))) (λ x (λ y x)))
    ((((λ p (λ q ((p (λ x (λ y x))) q))) (((λ p (λ q ((p q) (λ x (λ y y))))) (λ x (λ y x))) (λ x (λ y x)))) (((λ p (λ q ((p q) (λ x (λ y y))))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y x)))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y x))))) (λ x (λ y x)))
    ((λ x (λ y (y x))) (λ x (λ y (y x))))
    ((λ x (λ y ((x y) y))) (λ x (λ y ((x y) y))))
    ((λ x (λ y (λ z ((x z) y)))) (λ x (λ y (λ z ((x z) y)))))
    ((λ x (x x)) (λ x (x x)))
    ((λ x (x (λ y y))) (λ x (x (λ y y))))
    ((λ x (λ y (y (λ z z)))) (λ x (λ y (y (λ z z)))))
    ((λ x (+ x 5)) (λ x ((+ x) 5)))
    (((λ x (+ x 5)) 3) ((+ 3) 5))
    (((λ f (f 1 2)) (λ a (λ b b))) 2)
    (((λ x (λ y (x y 7))) f g) ((f g) 7))
    (((λ x (λ y (λ z ((x z) (y z))))) (λ x (λ y x)) (λ x (λ y x)) 42) 42)
    (((λ x (x x x)) (λ y y)) (λ y y))))
(define (prueba-si x)
  (if x #t #f))
; (((a a) a) … a), con n aplicaciones: 2n + 1 nodos, en forma normal.
(define (prueba-aplicaciones n)
  (if (= n 0)
      'a
      (list (prueba-aplicaciones (- n 1)) 'a)))
(probar "constante?: un número" (prueba-si (constante? 5)) #t)
(probar "constante?: un número con decimales" (prueba-si (constante? 2.5)) #t)
(probar "constante?: una variable" (prueba-si (constante? 'x)) #f)
(probar "constante?: una abstracción" (prueba-si (constante? '(λ x x))) #f)
(probar "libre-en?: una constante" (prueba-si (libre-en? 'x 3)) #f)
(probar "libre-en?: una variable al lado de una constante" (prueba-si (libre-en? 'x '(x 3))) #t)
(probar "libres: una constante" (libres 4) '())
(probar "libres: las variables, sin las constantes"
        (prueba-como-conjunto (libres '((f 3) (λ y ((+ y) x))))) '(+ f x))
(probar "sustituido: una constante queda igual" (sustituido 'a 'x 9) 9)
(probar "sustituido: en una aplicación con constantes"
        (sustituido 7 'x '((+ x) 1)) '((+ 7) 1))
(probar "sustituido: con renombre, al lado de una constante"
        (prueba-sin-nombres (sustituido 'y 'x '(λ y ((x y) 0))))
        (prueba-sin-nombres '(λ y1 ((y y1) 0))))
(probar "paso-normal: una constante" (paso-normal 5) #f)
(probar "paso-normal: una constante aplicada no es un redex" (paso-normal '(3 x)) #f)
(probar "paso-normal: un redex con una constante"
        (paso-normal '((λ x ((+ x) 5)) 3)) '((+ 3) 5))
(probar "binario: una variable" (binario 'x) 'x)
(probar "binario: una constante" (binario 7) 7)
(probar "binario: una aplicación de dos queda igual" (binario '(f a)) '(f a))
(probar "binario: cuatro términos" (binario '(f a b c)) '(((f a) b) c))
(probar "binario: adentro de una λ" (binario '(λ x (+ x 5))) '(λ x ((+ x) 5)))
(probar "binario: adentro de los operandos"
        (binario '(f (g a b) c)) '((f ((g a) b)) c))
(probar "binario: el operador también"
        (binario '((h a b) c)) '(((h a) b) c))
(probar "binario: S K K 42"
        (binario '((λ x (λ y (λ z (x z (y z))))) (λ x (λ y x)) (λ x (λ y x)) 42))
        '((((λ x (λ y (λ z ((x z) (y z))))) (λ x (λ y x))) (λ x (λ y x))) 42))
(probar "cantidad-de-nodos: una variable" (cantidad-de-nodos 'x) 1)
(probar "cantidad-de-nodos: una constante" (cantidad-de-nodos 12) 1)
(probar "cantidad-de-nodos: la identidad" (cantidad-de-nodos '(λ x x)) 2)
(probar "cantidad-de-nodos: la identidad aplicada" (cantidad-de-nodos '((λ x x) 3)) 4)
(probar "cantidad-de-nodos: Ω" (cantidad-de-nodos '((λ x (x x)) (λ x (x x)))) 9)
(probar "forma-normal-con-topes: el último término tiene 15 nodos, y el tope es 15"
        (forma-normal-con-topes '((λ x (x x)) (((a a) a) a)) paso-normal 10 15)
        '((((a a) a) a) (((a a) a) a)))
(probar "forma-normal-con-topes: con tope 14, el último término es grande"
        (forma-normal-con-topes '((λ x (x x)) (((a a) a) a)) paso-normal 10 14)
        'sin-forma-normal)
(probar "forma-normal-con-topes: el primer término es grande"
        (forma-normal-con-topes '((λ x y) (λ f (λ x (f (f (f x)))))) paso-normal 10 11)
        'sin-forma-normal)
(probar "forma-normal-con-topes: el primer término entra justo"
        (forma-normal-con-topes '((λ x y) (λ f (λ x (f (f (f x)))))) paso-normal 10 12)
        'y)
(probar "forma-normal-con-topes: un término del medio es grande"
        (forma-normal-con-topes '((λ x ((λ z y) (x (x x)))) (((((a a) a) a) a) a))
                                paso-normal 10 30)
        'sin-forma-normal)
(probar "forma-normal-con-topes: con tope 38, el del medio entra"
        (forma-normal-con-topes '((λ x ((λ z y) (x (x x)))) (((((a a) a) a) a) a))
                                paso-normal 10 38)
        'y)
(probar "forma-normal-con-topes: el tope de pasos sigue contando"
        (forma-normal-con-topes '((λ x (x x)) ((λ y y) a)) paso-normal 2 100)
        'sin-forma-normal)
(probar "forma-normal-con-topes: tres pasos con tope 3"
        (forma-normal-con-topes '((λ x (x x)) ((λ y y) a)) paso-normal 3 100) '(a a))
(probar "forma-normal-como-verificar: las tablas beta del capítulo 6 y términos con constantes"
        (map (lambda (fila) (prueba-sin-nombres (forma-normal-como-verificar (car fila))))
             prueba-tablas-beta)
        (map (lambda (fila) (prueba-sin-nombres (cadr fila))) prueba-tablas-beta))
(probar "forma-normal-como-verificar: Ω" (forma-normal-como-verificar '((λ x (x x)) (λ x (x x))))
        'sin-forma-normal)
(probar "forma-normal-como-verificar: una forma normal de 1999 nodos"
        (prueba-si (equal? (forma-normal-como-verificar (list '(λ x (x x)) (prueba-aplicaciones 499)))
                           (list (prueba-aplicaciones 499) (prueba-aplicaciones 499))))
        #t)
(probar "forma-normal-como-verificar: una forma normal de 2003 nodos pasa el tope"
        (forma-normal-como-verificar (list '(λ x (x x)) (prueba-aplicaciones 500)))
        'sin-forma-normal)
(probar "forma-normal-como-verificar: K aplicada a Ω, currificada"
        (forma-normal-como-verificar '((λ x (λ y x)) 1 ((λ x (x x)) (λ x (x x))))) 1)
