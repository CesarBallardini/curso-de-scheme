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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada): dos términos son
; α-equivalentes si sus formas con índices de De Bruijn (ejercicio
; 6-4-20) son la misma lista.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> s-expresion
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
; firma: termino -> s-expresion
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-de-bruijn t1) (en-indices-de-bruijn t2)))

; La cola pura del ejemplo 4-7-anchura (dada): el frente es el car, y
; los que llegan se agregan al final.
(define cola-vacia '())
; firma: (lista-de a) -> booleano
(define (cola-vacia? c)
  (null? c))
; firma: (lista-de a) -> a
(define (frente c)
  (car c))
; firma: (lista-de a) -> (lista-de a)
(define (sin-frente c)
  (cdr c))
; encolados: la cola c con los elementos de l al final, en su orden.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (encolados l c)
  (append c l))

; sucesores: los términos que da un paso β desde t, uno por cada redex
; de t, en el orden de redexes: el primero reduce, en su lugar, el
; primer redex de la lista, y así. Si dos redex dan el mismo término,
; el término va dos veces.
;    (sucesores '(((λ x x) (λ y (y b))) ((λ z z) a)))
;    ; ⇒ (((λ y (y b)) ((λ z z) a)) (((λ x x) (λ y (y b))) a))
;    (sucesores '((λ x x) ((λ x x) a)))   ; ⇒ (((λ x x) a) ((λ x x) a))
;    (sucesores '(λ x x))                 ; ⇒ ()
; firma: termino -> (lista-de termino)
(define (sucesores t)
  ...)

; grafo-de-reduccion: la tabla de adyacencia del grafo de reducción de
; t, como en la sección 4.7. Tiene una fila (nodo sucesor ...) por
; nodo, con los sucesores que da sucesores, y la fila de t va primero.
; Los nodos son los términos a los que se llega desde t en cero o más
; pasos, y dos términos α-equivalentes son un solo nodo: ninguna fila
; empieza con un término α-equivalente al de otra. tope es la mayor
; cantidad de nodos: si el grafo tiene más de tope nodos, la respuesta
; es el símbolo demasiados-nodos.
;    (grafo-de-reduccion '((λ x x) ((λ x x) a)) 10)
;    ; ⇒ ((((λ x x) ((λ x x) a)) ((λ x x) a) ((λ x x) a))
;    ;    (((λ x x) a) a)
;    ;    (a))
;    (grafo-de-reduccion '((λ x x) ((λ x x) a)) 2)  ; ⇒ demasiados-nodos
; firma: termino natural -> (grafo o simbolo)
(define (grafo-de-reduccion t tope)
  ...)

; formas-normales-del-grafo: los nodos de la tabla que no tienen
; sucesores, en el orden de las filas.
;    (formas-normales-del-grafo (grafo-de-reduccion '((λ x x) ((λ x x) a)) 10))
;    ; ⇒ (a)
; firma: grafo -> (lista-de termino)
(define (formas-normales-del-grafo grafo)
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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada): dos términos son
; α-equivalentes si sus formas con índices de De Bruijn (ejercicio
; 6-4-20) son la misma lista.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> s-expresion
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
; firma: termino -> s-expresion
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-de-bruijn t1) (en-indices-de-bruijn t2)))

; La cola pura del ejemplo 4-7-anchura (dada): el frente es el car, y
; los que llegan se agregan al final.
(define cola-vacia '())
; firma: (lista-de a) -> booleano
(define (cola-vacia? c)
  (null? c))
; firma: (lista-de a) -> a
(define (frente c)
  (car c))
; firma: (lista-de a) -> (lista-de a)
(define (sin-frente c)
  (cdr c))
; encolados: la cola c con los elementos de l al final, en su orden.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (encolados l c)
  (append c l))

; sucesores: un caso por clase de término, como redexes en la etapa 9.4.
; Cada sucesor de una parte se arma de nuevo con la otra parte sin
; cambios, así que el término va en el lugar del redex que se redujo.
; firma: termino -> (lista-de termino)
(define (sucesores t)
  (cond ((variable? t) '())
        ((abstraccion? t)
         (map (lambda (cuerpo) (crea-abstraccion (parametro-de t) cuerpo))
              (sucesores (cuerpo-de t))))
        (else
         (append (if (redex? t) (list (reducido t)) '())
                 (map (lambda (operador) (crea-aplicacion operador (operando-de t)))
                      (sucesores (operador-de t)))
                 (map (lambda (operando) (crea-aplicacion (operador-de t) operando))
                      (sucesores (operando-de t)))))))

; fila-de: la fila de la tabla cuyo nodo es α-equivalente a t, o #f.
; firma: termino grafo -> (o-falso (lista-de termino))
(define (fila-de t grafo)
  (cond ((null? grafo) #f)
        ((alfa-equivalentes? (car (car grafo)) t) (car grafo))
        (else (fila-de t (cdr grafo)))))

; filas-en-anchura: como en el ejemplo 9-6-grafo, con los sucesores de
; todos los redex, los nodos salvo α y el tope. hechas son las filas ya
; armadas, al revés, y cuantas, cuántas son. Antes de armar una fila
; nueva se mira si ya hay tope.
; firma: (lista-de termino) grafo natural natural -> (grafo o simbolo)
(define (filas-en-anchura pendientes hechas cuantas tope)
  (cond ((cola-vacia? pendientes) (reverse hechas))
        ((fila-de (frente pendientes) hechas)
         (filas-en-anchura (sin-frente pendientes) hechas cuantas tope))
        ((= cuantas tope) 'demasiados-nodos)
        (else
         (let ((siguientes (sucesores (frente pendientes))))
           (filas-en-anchura (encolados siguientes (sin-frente pendientes))
                             (cons (cons (frente pendientes) siguientes) hechas)
                             (+ cuantas 1)
                             tope)))))
; firma: termino natural -> (grafo o simbolo)
(define (grafo-de-reduccion t tope)
  (filas-en-anchura (list t) '() 0 tope))

; formas-normales-del-grafo: los nodos de las filas que no tienen nada
; después del nodo.
; firma: grafo -> (lista-de termino)
(define (formas-normales-del-grafo grafo)
  (cond ((null? grafo) '())
        ((null? (cdr (car grafo)))
         (cons (car (car grafo)) (formas-normales-del-grafo (cdr grafo))))
        (else (formas-normales-del-grafo (cdr grafo)))))
;;; alternativa el-redex-numero-k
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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada): dos términos son
; α-equivalentes si sus formas con índices de De Bruijn (ejercicio
; 6-4-20) son la misma lista.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> s-expresion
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
; firma: termino -> s-expresion
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-de-bruijn t1) (en-indices-de-bruijn t2)))

; La cola pura del ejemplo 4-7-anchura (dada): el frente es el car, y
; los que llegan se agregan al final.
(define cola-vacia '())
; firma: (lista-de a) -> booleano
(define (cola-vacia? c)
  (null? c))
; firma: (lista-de a) -> a
(define (frente c)
  (car c))
; firma: (lista-de a) -> (lista-de a)
(define (sin-frente c)
  (cdr c))
; encolados: la cola c con los elementos de l al final, en su orden.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (encolados l c)
  (append c l))

; reducido-el: t con su redex número k reducido en su lugar, contando
; desde 0 en el orden de redexes. Si t es un redex, es el número 0; los
; siguientes son los del operador, y después los del operando.
; firma: natural termino -> termino
(define (reducido-el k t)
  (cond ((abstraccion? t)
         (crea-abstraccion (parametro-de t) (reducido-el k (cuerpo-de t))))
        ((and (redex? t) (= k 0)) (reducido t))
        (else
         (let ((en-las-partes (if (redex? t) (- k 1) k))
               (del-operador (cantidad-de-redex (operador-de t))))
           (if (< en-las-partes del-operador)
               (crea-aplicacion (reducido-el en-las-partes (operador-de t))
                                (operando-de t))
               (crea-aplicacion (operador-de t)
                                (reducido-el (- en-las-partes del-operador)
                                             (operando-de t))))))))
; Los números de 0 a n - 1.
; firma: natural -> (lista-de natural)
(define (numeros-hasta n)
  (if (= n 0)
      '()
      (append (numeros-hasta (- n 1)) (list (- n 1)))))
; firma: termino -> (lista-de termino)
(define (sucesores t)
  (map (lambda (k) (reducido-el k t))
       (numeros-hasta (cantidad-de-redex t))))

; fila-de: la fila de la tabla cuyo nodo es α-equivalente a t, o #f.
; firma: termino grafo -> (o-falso (lista-de termino))
(define (fila-de t grafo)
  (cond ((null? grafo) #f)
        ((alfa-equivalentes? (car (car grafo)) t) (car grafo))
        (else (fila-de t (cdr grafo)))))

; filas-en-anchura: como en el ejemplo 9-6-grafo, con los sucesores de
; todos los redex, los nodos salvo α y el tope. hechas son las filas ya
; armadas, al revés, y cuantas, cuántas son. Antes de armar una fila
; nueva se mira si ya hay tope.
; firma: (lista-de termino) grafo natural natural -> (grafo o simbolo)
(define (filas-en-anchura pendientes hechas cuantas tope)
  (cond ((cola-vacia? pendientes) (reverse hechas))
        ((fila-de (frente pendientes) hechas)
         (filas-en-anchura (sin-frente pendientes) hechas cuantas tope))
        ((= cuantas tope) 'demasiados-nodos)
        (else
         (let ((siguientes (sucesores (frente pendientes))))
           (filas-en-anchura (encolados siguientes (sin-frente pendientes))
                             (cons (cons (frente pendientes) siguientes) hechas)
                             (+ cuantas 1)
                             tope)))))
; firma: termino natural -> (grafo o simbolo)
(define (grafo-de-reduccion t tope)
  (filas-en-anchura (list t) '() 0 tope))

; formas-normales-del-grafo: los nodos de las filas que no tienen nada
; después del nodo.
; firma: grafo -> (lista-de termino)
(define (formas-normales-del-grafo grafo)
  (cond ((null? grafo) '())
        ((null? (cdr (car grafo)))
         (cons (car (car grafo)) (formas-normales-del-grafo (cdr grafo))))
        (else (formas-normales-del-grafo (cdr grafo)))))
;;; alternativa en-profundidad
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

; alfa-equivalentes?, del ejercicio 6-4-21 (dada): dos términos son
; α-equivalentes si sus formas con índices de De Bruijn (ejercicio
; 6-4-20) son la misma lista.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> s-expresion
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
; firma: termino -> s-expresion
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-de-bruijn t1) (en-indices-de-bruijn t2)))

; La cola pura del ejemplo 4-7-anchura (dada): el frente es el car, y
; los que llegan se agregan al final.
(define cola-vacia '())
; firma: (lista-de a) -> booleano
(define (cola-vacia? c)
  (null? c))
; firma: (lista-de a) -> a
(define (frente c)
  (car c))
; firma: (lista-de a) -> (lista-de a)
(define (sin-frente c)
  (cdr c))
; encolados: la cola c con los elementos de l al final, en su orden.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (encolados l c)
  (append c l))

; sucesores: un caso por clase de término, como redexes en la etapa 9.4.
; Cada sucesor de una parte se arma de nuevo con la otra parte sin
; cambios, así que el término va en el lugar del redex que se redujo.
; firma: termino -> (lista-de termino)
(define (sucesores t)
  (cond ((variable? t) '())
        ((abstraccion? t)
         (map (lambda (cuerpo) (crea-abstraccion (parametro-de t) cuerpo))
              (sucesores (cuerpo-de t))))
        (else
         (append (if (redex? t) (list (reducido t)) '())
                 (map (lambda (operador) (crea-aplicacion operador (operando-de t)))
                      (sucesores (operador-de t)))
                 (map (lambda (operando) (crea-aplicacion (operador-de t) operando))
                      (sucesores (operando-de t)))))))

; fila-de: la fila de la tabla cuyo nodo es α-equivalente a t, o #f.
; firma: termino grafo -> (o-falso (lista-de termino))
(define (fila-de t grafo)
  (cond ((null? grafo) #f)
        ((alfa-equivalentes? (car (car grafo)) t) (car grafo))
        (else (fila-de t (cdr grafo)))))

; Un recorrido en profundidad, como el de 4-7-profundidad: visitar un
; nodo es armar su fila y después visitar sus sucesores, uno por uno.
; hechas tiene las filas ya armadas, al revés, o es el símbolo
; demasiados-nodos, que se pasa sin cambios hasta el final.
; firma: termino (grafo o simbolo) natural -> (grafo o simbolo)
(define (con-nodo t hechas tope)
  (cond ((symbol? hechas) hechas)
        ((fila-de t hechas) hechas)
        ((= (length hechas) tope) 'demasiados-nodos)
        (else
         (let ((siguientes (sucesores t)))
           (con-nodos siguientes (cons (cons t siguientes) hechas) tope)))))
; firma: (lista-de termino) (grafo o simbolo) natural -> (grafo o simbolo)
(define (con-nodos ts hechas tope)
  (if (null? ts)
      hechas
      (con-nodos (cdr ts) (con-nodo (car ts) hechas tope) tope)))
; La fila de t es la primera que se arma: al dar vuelta la lista, queda
; primera.
; firma: termino natural -> (grafo o simbolo)
(define (grafo-de-reduccion t tope)
  (let ((hechas (con-nodo t '() tope)))
    (if (symbol? hechas)
        hechas
        (reverse hechas))))
; firma: grafo -> (lista-de termino)
(define (formas-normales-del-grafo grafo)
  (if (null? grafo)
      '()
      (append (if (null? (cdr (car grafo))) (list (car (car grafo))) '())
              (formas-normales-del-grafo (cdr grafo)))))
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
(define (prueba-forma-normal t paso tope)
  (let ((s (paso t)))
    (cond ((not s) t)
          ((= tope 0) 'sin-forma-normal)
          (else (prueba-forma-normal s paso (- tope 1))))))
; Un término salvo α, o el símbolo sin-forma-normal tal cual.
(define (prueba-alfa x)
  (prueba-sin-nombres x))
; Una reducción salvo α: la lista, término por término.
(define (prueba-reduccion-alfa r)
  (if (list? r) (map prueba-alfa r) r))
; Cada término de l sale del anterior por un paso de paso, salvo α, y el
; último no tiene paso.
(define (prueba-sigue-por? paso l)
  (let ((s (paso (car l))))
    (if (null? (cdr l))
        (not s)
        (and s
             (equal? (prueba-alfa s) (prueba-alfa (cadr l)))
             (prueba-sigue-por? paso (cdr l))))))
; La propiedad de la reducción: si t no llega en tope pasos, el símbolo;
; si llega, una lista que empieza en t, sigue por paso, termina en una
; forma normal y no tiene más de tope + 1 términos.
(define (prueba-reduccion-bien? r t paso tope)
  (if (eq? (prueba-forma-normal t paso tope) 'sin-forma-normal)
      (eq? r 'sin-forma-normal)
      (and (pair? r)
           (list? r)
           (equal? (prueba-alfa (car r)) (prueba-alfa t))
           (<= (length r) (+ tope 1))
           (prueba-sigue-por? paso r))))
(define (prueba-todos-verdaderos l)
  (map (lambda (x) #t) l))
(define (prueba-sucesores t)
  (cond ((symbol? t) '())
        ((eq? (car t) 'λ)
         (map (lambda (c) (list 'λ (cadr t) c)) (prueba-sucesores (caddr t))))
        (else
         (append (if (prueba-redex? t) (list (prueba-reducido t)) '())
                 (map (lambda (o) (list o (cadr t))) (prueba-sucesores (car t)))
                 (map (lambda (a) (list (car t) a)) (prueba-sucesores (cadr t)))))))
(define (prueba-alfa? a b)
  (equal? (prueba-sin-nombres a) (prueba-sin-nombres b)))
(define (prueba-fila-de t g)
  (cond ((null? g) #f)
        ((prueba-alfa? (car (car g)) t) (car g))
        (else (prueba-fila-de t (cdr g)))))
(define (prueba-grafo-desde pendientes hechas cuantas tope)
  (cond ((null? pendientes) (reverse hechas))
        ((prueba-fila-de (car pendientes) hechas)
         (prueba-grafo-desde (cdr pendientes) hechas cuantas tope))
        ((= cuantas tope) 'demasiados-nodos)
        (else
         (let ((s (prueba-sucesores (car pendientes))))
           (prueba-grafo-desde (append (cdr pendientes) s)
                               (cons (cons (car pendientes) s) hechas)
                               (+ cuantas 1)
                               tope)))))
(define (prueba-grafo t tope)
  (prueba-grafo-desde (list t) '() 0 tope))
; Un orden total entre datos: números, símbolos y listas.
(define (prueba-antes? a b)
  (cond ((and (number? a) (number? b)) (< a b))
        ((number? a) #t)
        ((number? b) #f)
        ((and (symbol? a) (symbol? b))
         (string<? (symbol->string a) (symbol->string b)))
        ((symbol? a) #t)
        ((symbol? b) #f)
        ((null? a) (not (null? b)))
        ((null? b) #f)
        ((equal? (car a) (car b)) (prueba-antes? (cdr a) (cdr b)))
        (else (prueba-antes? (car a) (car b)))))
; Una lista de términos como conjunto salvo α: sin nombres, sin
; repetidos y ordenada.
(define (prueba-conjunto-alfa l)
  (sort (prueba-sin-repetidos (map prueba-sin-nombres l)) prueba-antes?))
; Una tabla salvo α y salvo el orden de las filas y de cada lista de
; sucesores; un símbolo, tal cual.
(define (prueba-tabla-alfa g)
  (if (list? g)
      (sort (map (lambda (fila)
                   (cons (prueba-sin-nombres (car fila)) (prueba-conjunto-alfa (cdr fila))))
                 g)
            prueba-antes?)
      g))
(define (prueba-primero-alfa g)
  (if (and (pair? g) (pair? (car g)))
      (prueba-sin-nombres (car (car g)))
      g))
(define (prueba-formas-normales g)
  (cond ((null? g) '())
        ((null? (cdr (car g))) (cons (car (car g)) (prueba-formas-normales (cdr g))))
        (else (prueba-formas-normales (cdr g)))))
(define prueba-omega '((λ x (x x)) (λ x (x x))))
(define prueba-omega-3 '((λ x ((x x) x)) (λ x ((x x) x))))
(define prueba-t0 '(((λ x x) (λ y (y b))) ((λ z z) a)))
(define prueba-terminos-del-grafo
  (list prueba-t0
        '((λ x (λ y (x y))) ((λ z w) y))
        '((λ x x) ((λ x x) a))
        '((λ x (x x)) ((λ y y) a))
        '((λ x (x (x x))) ((λ y y) z))
        '((λ u (u u)) ((λ v w) ((λ y y) b)))
        (list '(λ x a) prueba-omega)
        (list '(λ x (λ y y)) prueba-omega)
        '(((λ x (λ y ((y x) x))) (λ x (λ y ((y x) x)))) (λ x (λ y ((y x) x))))
        '(((λ p (λ q (q p))) ((λ r r) c)) ((λ s s) d))
        prueba-omega-3))
(probar "sucesores: una variable no tiene" (sucesores 'x) '())
(probar "sucesores: una forma normal no tiene" (sucesores '(λ f (λ x (f (f x))))) '())
(probar "sucesores: un redex"
        (map prueba-alfa (sucesores '((λ x x) (λ y y)))) (list (prueba-alfa '(λ y y))))
(probar "sucesores: el término del ejercicio 6-5-06, en el orden de sus redex"
        (map prueba-alfa (sucesores prueba-t0))
        (map prueba-alfa '(((λ y (y b)) ((λ z z) a)) (((λ x x) (λ y (y b))) a))))
(probar "sucesores: tres redex, en el orden de redexes"
        (map prueba-alfa (sucesores '((λ x ((λ y y) x)) ((λ z z) w))))
        (map prueba-alfa '(((λ y y) ((λ z z) w)) ((λ x x) ((λ z z) w)) ((λ x ((λ y y) x)) w))))
(probar "sucesores: un redex adentro de una λ"
        (map prueba-alfa (sucesores '(λ x ((λ y (y x)) (λ z z)))))
        (map prueba-alfa '((λ x ((λ z z) x)))))
(probar "sucesores: dos redex iguales en dos lugares"
        (map prueba-alfa (sucesores '(((λ y y) a) ((λ y y) a))))
        (map prueba-alfa '((a ((λ y y) a)) (((λ y y) a) a))))
(probar "sucesores: dos redex que dan el mismo término, que va dos veces"
        (map prueba-alfa (sucesores '((λ x x) ((λ x x) a))))
        (map prueba-alfa '(((λ x x) a) ((λ x x) a))))
(probar "sucesores: con un renombre"
        (map prueba-alfa (sucesores '((λ x (λ y (x y))) y)))
        (map prueba-alfa '((λ y1 (y y1)))))
(probar "sucesores: Ω da Ω" (map prueba-alfa (sucesores prueba-omega))
        (list (prueba-alfa prueba-omega)))
(probar "sucesores: las tres colecciones y los términos del grafo"
        (map (lambda (t) (map prueba-alfa (sucesores t)))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo))
        (map (lambda (t) (map prueba-alfa (prueba-sucesores t)))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo)))
(probar "grafo-de-reduccion: el de 6-5-06, con seis nodos"
        (prueba-tabla-alfa (grafo-de-reduccion prueba-t0 10))
        (prueba-tabla-alfa
         '(((((λ x x) (λ y (y b))) ((λ z z) a)) ((λ y (y b)) ((λ z z) a))
            (((λ x x) (λ y (y b))) a))
           (((λ y (y b)) ((λ z z) a)) (((λ z z) a) b) ((λ y (y b)) a))
           ((((λ x x) (λ y (y b))) a) ((λ y (y b)) a))
           ((((λ z z) a) b) (a b))
           (((λ y (y b)) a) (a b))
           ((a b)))))
(probar "grafo-de-reduccion: la fila del término va primero"
        (prueba-primero-alfa (grafo-de-reduccion prueba-t0 10)) (prueba-alfa prueba-t0))
(probar "grafo-de-reduccion: con tope 6, el de 6-5-06 entra justo"
        (length (grafo-de-reduccion prueba-t0 6)) 6)
(probar "grafo-de-reduccion: con tope 5, el de 6-5-06 no entra"
        (grafo-de-reduccion prueba-t0 5) 'demasiados-nodos)
(probar "grafo-de-reduccion: dos términos α-equivalentes son un nodo"
        (prueba-tabla-alfa (grafo-de-reduccion '((λ f (f a)) (λ x ((λ y y) x))) 10))
        (prueba-tabla-alfa
         '((((λ f (f a)) (λ x ((λ y y) x))) ((λ x ((λ y y) x)) a) ((λ f (f a)) (λ x x)))
           (((λ x ((λ y y) x)) a) ((λ y y) a) ((λ x x) a))
           (((λ f (f a)) (λ x x)) ((λ x x) a))
           (((λ y y) a) a)
           (a))))
(probar "grafo-de-reduccion: un renombre en un camino, y una sola forma normal"
        (prueba-tabla-alfa (grafo-de-reduccion '((λ x (λ y (x y))) ((λ z w) y)) 10))
        (prueba-tabla-alfa
         '((((λ x (λ y (x y))) ((λ z w) y)) (λ y1 (((λ z w) y) y1)) ((λ x (λ y (x y))) w))
           ((λ y1 (((λ z w) y) y1)) (λ y1 (w y1)))
           (((λ x (λ y (x y))) w) (λ y (w y)))
           ((λ y (w y))))))
(probar "grafo-de-reduccion: Ω es un nodo con un lazo"
        (prueba-tabla-alfa (grafo-de-reduccion prueba-omega 10))
        (prueba-tabla-alfa (list (list prueba-omega prueba-omega))))
(probar "grafo-de-reduccion: Ω con tope 1" (length (grafo-de-reduccion prueba-omega 1)) 1)
(probar "grafo-de-reduccion: la función constante aplicada a Ω"
        (prueba-tabla-alfa (grafo-de-reduccion (list '(λ x a) prueba-omega) 10))
        (prueba-tabla-alfa (list (list (list '(λ x a) prueba-omega) 'a (list '(λ x a) prueba-omega))
                                 (list 'a))))
(probar "grafo-de-reduccion: una forma normal es un nodo sin sucesores"
        (prueba-tabla-alfa (grafo-de-reduccion '(λ x (x y)) 1))
        (prueba-tabla-alfa '(((λ x (x y))))))
(probar "grafo-de-reduccion: con tope 10, un grafo de diez nodos entra justo"
        (length (grafo-de-reduccion '((λ x (x (x x))) ((λ y y) z)) 10)) 10)
(probar "grafo-de-reduccion: con tope 9, el mismo no entra"
        (grafo-de-reduccion '((λ x (x (x x))) ((λ y y) z)) 9) 'demasiados-nodos)
(probar "grafo-de-reduccion: un término que crece en cada paso"
        (grafo-de-reduccion prueba-omega-3 15) 'demasiados-nodos)
(probar "grafo-de-reduccion: Y"
        (grafo-de-reduccion '(λ f ((λ x (f (x x))) (λ x (f (x x))))) 15) 'demasiados-nodos)
(probar "grafo-de-reduccion: las tres colecciones y los términos del grafo, con tope 15"
        (map (lambda (t) (prueba-tabla-alfa (grafo-de-reduccion t 15)))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo))
        (map (lambda (t) (prueba-tabla-alfa (prueba-grafo t 15)))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo)))
(probar "formas-normales-del-grafo: una tabla con dos nodos sin sucesores"
        (prueba-conjunto-alfa (formas-normales-del-grafo '((a b c) (b) (c))))
        (prueba-conjunto-alfa '(b c)))
(probar "formas-normales-del-grafo: una tabla sin ninguna"
        (formas-normales-del-grafo (list (list prueba-omega prueba-omega))) '())
(probar "formas-normales-del-grafo: la del grafo de 6-5-06"
        (map prueba-alfa (formas-normales-del-grafo (grafo-de-reduccion prueba-t0 10)))
        (list (prueba-alfa '(a b))))
(probar "Church-Rosser: en cada grafo completo, a lo sumo una forma normal, la del orden normal"
        (map (lambda (t)
               (if (symbol? (prueba-grafo t 20))
                   #t
                   (let ((normales (formas-normales-del-grafo (grafo-de-reduccion t 20))))
                     (or (null? normales)
                         (and (null? (cdr normales))
                              (prueba-alfa? (car normales)
                                            (prueba-forma-normal t prueba-paso-normal 1000)))))))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo))
        (prueba-todos-verdaderos (append terminos-de-catedra terminos-codificados terminos-ocultos
                                         prueba-terminos-del-grafo)))
