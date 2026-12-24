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

; sucesores, grafo-de-reduccion y formas-normales-del-grafo, de la etapa
; 9.6 (ejercicio 9-6-01, dadas).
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

; pertenece-salvo-alfa?: si algún término de l es α-equivalente a t.
; firma: termino (lista-de termino) -> booleano
(define (pertenece-salvo-alfa? t l)
  (cond ((null? l) #f)
        ((alfa-equivalentes? (car l) t) #t)
        (else (pertenece-salvo-alfa? t (cdr l)))))

; A. reduccion-mas-corta: en la tabla completa de un grafo de reducción,
; la de grafo-de-reduccion, una reducción con la menor cantidad de pasos
; desde el nodo de la primera fila hasta una forma normal: la lista de
; los términos, del primero a la forma normal, cada uno sucesor del
; anterior, salvo α. Si el grafo no tiene forma normal, el símbolo
; sin-forma-normal.
;    (reduccion-mas-corta (grafo-de-reduccion '((λ x (x x)) ((λ y y) a)) 20))
;    ; ⇒ (((λ x (x x)) ((λ y y) a)) ((λ x (x x)) a) (a a))
; firma: grafo -> ((lista-de termino) o simbolo)
(define (reduccion-mas-corta grafo)
  ...)

; B. menor-cantidad-de-pasos: la cantidad de pasos de esa reducción, o
; sin-forma-normal.
;    (menor-cantidad-de-pasos (grafo-de-reduccion '((λ x (x x)) ((λ y y) a)) 20))
;    ; ⇒ 2
; firma: grafo -> (natural o simbolo)
(define (menor-cantidad-de-pasos grafo)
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

; sucesores, grafo-de-reduccion y formas-normales-del-grafo, de la etapa
; 9.6 (ejercicio 9-6-01, dadas).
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

; pertenece-salvo-alfa?: si algún término de l es α-equivalente a t.
; firma: termino (lista-de termino) -> booleano
(define (pertenece-salvo-alfa? t l)
  (cond ((null? l) #f)
        ((alfa-equivalentes? (car l) t) #t)
        (else (pertenece-salvo-alfa? t (cdr l)))))

; Los sucesores de t en la tabla: los de la fila de su nodo.
; firma: grafo termino -> (lista-de termino)
(define (sucesores-en grafo t)
  (cdr (fila-de t grafo)))

; Como en camino-mas-corto de 4-7-anchura: una cola de caminos, cada
; uno al revés, de menos pasos a más. Un camino no vuelve a un término
; que ya tiene, salvo α.
; firma: (lista-de termino) (lista-de termino) -> (lista-de (lista-de termino))
(define (extendidos ts camino)
  (cond ((null? ts) '())
        ((pertenece-salvo-alfa? (car ts) camino) (extendidos (cdr ts) camino))
        (else (cons (cons (car ts) camino) (extendidos (cdr ts) camino)))))
; El primer camino de la cola que termina en un nodo sin sucesores es
; el más corto.
; firma: (lista-de (lista-de termino)) grafo -> ((lista-de termino) o simbolo)
(define (mas-corta-desde pendientes grafo)
  (cond ((cola-vacia? pendientes) 'sin-forma-normal)
        ((null? (sucesores-en grafo (car (frente pendientes))))
         (reverse (frente pendientes)))
        (else
         (mas-corta-desde
          (encolados (extendidos (sucesores-en grafo (car (frente pendientes)))
                                 (frente pendientes))
                     (sin-frente pendientes))
          grafo))))
; firma: grafo -> ((lista-de termino) o simbolo)
(define (reduccion-mas-corta grafo)
  (mas-corta-desde (list (list (car (car grafo)))) grafo))

; La cantidad de pasos es uno menos que la cantidad de términos.
; firma: grafo -> (natural o simbolo)
(define (menor-cantidad-de-pasos grafo)
  (let ((r (reduccion-mas-corta grafo)))
    (if (symbol? r)
        r
        (- (length r) 1))))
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

; sucesores, grafo-de-reduccion y formas-normales-del-grafo, de la etapa
; 9.6 (ejercicio 9-6-01, dadas).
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

; pertenece-salvo-alfa?: si algún término de l es α-equivalente a t.
; firma: termino (lista-de termino) -> booleano
(define (pertenece-salvo-alfa? t l)
  (cond ((null? l) #f)
        ((alfa-equivalentes? (car l) t) #t)
        (else (pertenece-salvo-alfa? t (cdr l)))))

; Los sucesores de t en la tabla: los de la fila de su nodo.
; firma: grafo termino -> (lista-de termino)
(define (sucesores-en grafo t)
  (cdr (fila-de t grafo)))

; Como en camino-mas-corto de 4-7-anchura: una cola de caminos, cada
; uno al revés, de menos pasos a más. Un camino no vuelve a un término
; que ya tiene, salvo α.
; firma: (lista-de termino) (lista-de termino) -> (lista-de (lista-de termino))
(define (extendidos ts camino)
  (cond ((null? ts) '())
        ((pertenece-salvo-alfa? (car ts) camino) (extendidos (cdr ts) camino))
        (else (cons (cons (car ts) camino) (extendidos (cdr ts) camino)))))
; El primer camino de la cola que termina en un nodo sin sucesores es
; el más corto.
; firma: (lista-de (lista-de termino)) grafo -> ((lista-de termino) o simbolo)
(define (mas-corta-desde pendientes grafo)
  (cond ((cola-vacia? pendientes) 'sin-forma-normal)
        ((null? (sucesores-en grafo (car (frente pendientes))))
         (reverse (frente pendientes)))
        (else
         (mas-corta-desde
          (encolados (extendidos (sucesores-en grafo (car (frente pendientes)))
                                 (frente pendientes))
                     (sin-frente pendientes))
          grafo))))
; firma: grafo -> ((lista-de termino) o simbolo)
(define (reduccion-mas-corta grafo)
  (mas-corta-desde (list (list (car (car grafo)))) grafo))

; Por niveles, como recorrido-en-anchura de 4-7-anchura: nivel tiene los
; nodos a k pasos que no estaban más cerca, y vistos, todos los ya
; encontrados. Si alguno del nivel no tiene sucesores, la respuesta es k.
; firma: (lista-de termino) (lista-de termino) -> (lista-de termino)
(define (nuevos ts vistos)
  (cond ((null? ts) '())
        ((pertenece-salvo-alfa? (car ts) vistos) (nuevos (cdr ts) vistos))
        (else (cons (car ts) (nuevos (cdr ts) (cons (car ts) vistos))))))
; firma: grafo (lista-de termino) -> booleano
(define (alguno-sin-sucesores? grafo nivel)
  (cond ((null? nivel) #f)
        ((null? (sucesores-en grafo (car nivel))) #t)
        (else (alguno-sin-sucesores? grafo (cdr nivel)))))
; firma: grafo (lista-de termino) (lista-de termino) natural -> (natural o simbolo)
(define (desde-el-nivel grafo nivel vistos k)
  (cond ((null? nivel) 'sin-forma-normal)
        ((alguno-sin-sucesores? grafo nivel) k)
        (else
         (let ((siguiente
                (nuevos (apply append (map (lambda (t) (sucesores-en grafo t)) nivel))
                        vistos)))
           (desde-el-nivel grafo siguiente (append siguiente vistos) (+ k 1))))))
; firma: grafo -> (natural o simbolo)
(define (menor-cantidad-de-pasos grafo)
  (desde-el-nivel grafo (list (car (car grafo))) (list (car (car grafo))) 0))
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
(define (prueba-distancia g)
  (let loop ((nivel (list (car (car g)))) (vistos (list (car (car g)))) (k 0))
    (cond ((null? nivel) 'sin-forma-normal)
          ((memq #t (map (lambda (t) (null? (cdr (prueba-fila-de t g)))) nivel)) k)
          (else
           (let ((siguiente
                  (let sacar ((l (apply append (map (lambda (t) (cdr (prueba-fila-de t g))) nivel)))
                              (vistos vistos)
                              (hechos '()))
                    (cond ((null? l) (reverse hechos))
                          ((prueba-fila-de (car l) (map list vistos)) (sacar (cdr l) vistos hechos))
                          (else (sacar (cdr l) (cons (car l) vistos) (cons (car l) hechos)))))))
             (loop siguiente (append siguiente vistos) (+ k 1)))))))
; Una reducción en la tabla: empieza en el primer nodo, cada término es,
; salvo α, un sucesor del anterior en la tabla, y el último no tiene.
(define (prueba-camino-bien? r g)
  (and (pair? r)
       (list? r)
       (prueba-alfa? (car r) (car (car g)))
       (let seguir ((r r))
         (let ((fila (prueba-fila-de (car r) g)))
           (and fila
                (if (null? (cdr r))
                    (null? (cdr fila))
                    (and (prueba-fila-de (cadr r) (map list (cdr fila)))
                         (seguir (cdr r)))))))))
(define (prueba-mas-corta-bien? r g)
  (if (eq? (prueba-distancia g) 'sin-forma-normal)
      (eq? r 'sin-forma-normal)
      (and (prueba-camino-bien? r g)
           (= (length r) (+ (prueba-distancia g) 1)))))
(define prueba-grafos-chicos
  (let loop ((ts (append terminos-de-catedra terminos-codificados terminos-ocultos
                         prueba-terminos-del-grafo))
             (hechos '()))
    (cond ((null? ts) (reverse hechos))
          ((symbol? (prueba-grafo (car ts) 15)) (loop (cdr ts) hechos))
          (else (loop (cdr ts) (cons (prueba-grafo (car ts) 15) hechos))))))
(probar "reduccion-mas-corta: el argumento que se copia"
        (prueba-reduccion-alfa (reduccion-mas-corta (prueba-grafo '((λ x (x x)) ((λ y y) a)) 20)))
        (prueba-reduccion-alfa '(((λ x (x x)) ((λ y y) a)) ((λ x (x x)) a) (a a))))
(probar "reduccion-mas-corta: la función constante, por afuera"
        (prueba-reduccion-alfa (reduccion-mas-corta (prueba-grafo '((λ x a) ((λ y y) b)) 20)))
        (prueba-reduccion-alfa '(((λ x a) ((λ y y) b)) a)))
(probar "reduccion-mas-corta: un camino que ninguna estrategia elige"
        (prueba-reduccion-alfa
         (reduccion-mas-corta (prueba-grafo '((λ u (u u)) ((λ v w) ((λ y y) b))) 20)))
        (prueba-reduccion-alfa '(((λ u (u u)) ((λ v w) ((λ y y) b))) ((λ u (u u)) w) (w w))))
(probar "reduccion-mas-corta: una forma normal es una reducción de un término"
        (prueba-reduccion-alfa (reduccion-mas-corta '(((λ x (x y))))))
        (prueba-reduccion-alfa '((λ x (x y)))))
(probar "reduccion-mas-corta: Ω" (reduccion-mas-corta (prueba-grafo prueba-omega 10))
        'sin-forma-normal)
(probar "reduccion-mas-corta: dos términos en un ciclo"
        (reduccion-mas-corta
         (prueba-grafo '(((λ x (λ y ((y x) x))) (λ x (λ y ((y x) x)))) (λ x (λ y ((y x) x)))) 10))
        'sin-forma-normal)
(probar "reduccion-mas-corta: una tabla con un atajo"
        (reduccion-mas-corta '((a b c) (b d) (c e) (d e) (e)))
        '(a c e))
(probar "reduccion-mas-corta: una tabla con un ciclo y una salida"
        (reduccion-mas-corta '((a b) (b a c) (c)))
        '(a b c))
(probar "reduccion-mas-corta: un sucesor escrito con otros nombres que su fila"
        (prueba-reduccion-alfa (reduccion-mas-corta '((((λ x x) (λ y y)) (λ y y)) ((λ z z)))))
        (prueba-reduccion-alfa '(((λ x x) (λ y y)) (λ z z))))
(probar "reduccion-mas-corta: en los grafos de las colecciones y de los términos del grafo"
        (map (lambda (g) (prueba-mas-corta-bien? (reduccion-mas-corta g) g)) prueba-grafos-chicos)
        (prueba-todos-verdaderos prueba-grafos-chicos))
(probar "menor-cantidad-de-pasos: el argumento que se copia"
        (menor-cantidad-de-pasos (prueba-grafo '((λ x (x x)) ((λ y y) a)) 20)) 2)
(probar "menor-cantidad-de-pasos: tres copias"
        (menor-cantidad-de-pasos (prueba-grafo '((λ x (x (x x))) ((λ y y) z)) 20)) 2)
(probar "menor-cantidad-de-pasos: un camino que ninguna estrategia elige"
        (menor-cantidad-de-pasos (prueba-grafo '((λ u (u u)) ((λ v w) ((λ y y) b))) 20)) 2)
(probar "menor-cantidad-de-pasos: el término de 6-5-06"
        (menor-cantidad-de-pasos (prueba-grafo prueba-t0 20)) 3)
(probar "menor-cantidad-de-pasos: la función constante aplicada a Ω"
        (menor-cantidad-de-pasos (prueba-grafo (list '(λ x a) prueba-omega) 20)) 1)
(probar "menor-cantidad-de-pasos: una forma normal" (menor-cantidad-de-pasos '((a))) 0)
(probar "menor-cantidad-de-pasos: Ω" (menor-cantidad-de-pasos (prueba-grafo prueba-omega 10))
        'sin-forma-normal)
(probar "menor-cantidad-de-pasos: una tabla con un atajo"
        (menor-cantidad-de-pasos '((a b c) (b d) (c e) (d e) (e))) 2)
(probar "menor-cantidad-de-pasos: en los grafos de las colecciones y de los términos del grafo"
        (map menor-cantidad-de-pasos prueba-grafos-chicos)
        (map prueba-distancia prueba-grafos-chicos))
;;; contexto
; El reductor de las etapas 9.3 a 9.6, compacto: los mismos casos, sin
; la interfaz, sobre las listas (λ x m) y (m n).
(define (sin-todos x l)
  (cond ((null? l) '())
        ((eq? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
(define (libres t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (sin-todos (cadr t) (libres (caddr t))))
        (else (append (libres (car t)) (libres (cadr t))))))
(define (sin-cifras-adelante cs)
  (if (and (pair? cs) (char-numeric? (car cs)))
      (sin-cifras-adelante (cdr cs))
      cs))
(define (nombre-nuevo x tomados)
  (let ((raiz (list->string
               (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x))))))))
    (let buscar ((k 1))
      (let ((y (string->symbol (string-append raiz (number->string k)))))
        (if (memq y tomados) (buscar (+ k 1)) y)))))
(define (sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((not (eq? (car m) 'λ))
         (list (sustituido n x (car m)) (sustituido n x (cadr m))))
        ((eq? (cadr m) x) m)
        ((or (not (memq (cadr m) (libres n))) (not (memq x (libres (caddr m)))))
         (list 'λ (cadr m) (sustituido n x (caddr m))))
        (else
         (let ((z (nombre-nuevo (cadr m) (append (libres n) (libres (caddr m))))))
           (list 'λ z (sustituido n x (sustituido z (cadr m) (caddr m))))))))
(define (redex? t)
  (and (pair? t) (not (eq? (car t) 'λ)) (pair? (car t)) (eq? (car (car t)) 'λ)))
(define (reducido r)
  (sustituido (cadr r) (cadr (car r)) (caddr (car r))))
; Un paso en el cuerpo de una λ, o #f.
(define (en-el-cuerpo paso t)
  (let ((c (paso (caddr t))))
    (if c (list 'λ (cadr t) c) #f)))
; Un paso en el operador, si no en el operando, o #f.
(define (en-las-partes paso t)
  (let ((o (paso (car t))))
    (if o
        (list o (cadr t))
        (let ((a (paso (cadr t))))
          (if a (list (car t) a) #f)))))
(define (paso-normal t)
  (cond ((symbol? t) #f)
        ((eq? (car t) 'λ) (en-el-cuerpo paso-normal t))
        ((redex? t) (reducido t))
        (else (en-las-partes paso-normal t))))
(define (paso-aplicativo t)
  (cond ((symbol? t) #f)
        ((eq? (car t) 'λ) (en-el-cuerpo paso-aplicativo t))
        (else (or (en-las-partes paso-aplicativo t)
                  (and (redex? t) (reducido t))))))
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
; Cuántos pasos da t con paso hasta su forma normal, con a lo sumo tope,
; o sin-forma-normal.
(define (pasos t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) 0)
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((faltan (pasos siguiente paso (- tope 1))))
             (if (number? faltan) (+ 1 faltan) faltan))))))
; Los sucesores de la etapa 9.6, y alfa-equivalentes? con los índices
; de De Bruijn.
(define (sucesores t)
  (cond ((symbol? t) '())
        ((eq? (car t) 'λ) (map (lambda (c) (list 'λ (cadr t) c)) (sucesores (caddr t))))
        (else (append (if (redex? t) (list (reducido t)) '())
                      (map (lambda (o) (list o (cadr t))) (sucesores (car t)))
                      (map (lambda (a) (list (car t) a)) (sucesores (cadr t)))))))
(define (en-indices t ligadas)
  (cond ((symbol? t)
         (let ((resto (memq t ligadas)))
           (if resto (- (length ligadas) (length resto)) t)))
        ((eq? (car t) 'λ) (list 'λ (en-indices (caddr t) (cons (cadr t) ligadas))))
        (else (list (en-indices (car t) ligadas) (en-indices (cadr t) ligadas)))))
(define (alfa-equivalentes? a b)
  (equal? (en-indices a '()) (en-indices b '())))
; Los términos de ts que no están en vistos, salvo α, sin repetir.
(define (nuevos ts vistos)
  (cond ((null? ts) '())
        ((let buscar ((l vistos))
           (and (pair? l) (or (alfa-equivalentes? (car l) (car ts)) (buscar (cdr l)))))
         (nuevos (cdr ts) vistos))
        (else (cons (car ts) (nuevos (cdr ts) (cons (car ts) vistos))))))
; La menor cantidad de pasos hasta la forma normal, en cualquier orden,
; con a lo sumo tope pasos, o sin-forma-normal: por niveles, como la
; anchura de la sección 4.7. nivel tiene los términos a k pasos que no
; estaban más cerca.
(define (por-niveles nivel vistos k tope)
  (cond ((null? nivel) 'sin-forma-normal)
        ((memq #t (map (lambda (t) (null? (sucesores t))) nivel)) k)
        ((= k tope) 'sin-forma-normal)
        (else
         (let ((siguiente (nuevos (apply append (map sucesores nivel)) vistos)))
           (por-niveles siguiente (append siguiente vistos) (+ k 1) tope)))))
(define (pasos-mas-corto t tope)
  (por-niveles (list t) (list t) 0 tope))
(define omega '((λ x (x x)) (λ x (x x))))
;;; predecir
(pasos '((λ x (x x)) ((λ y y) a)) paso-normal 100)         ; ⇒ 3
; El orden normal copia el argumento antes de reducirlo, y lo reduce dos veces.
(pasos '((λ x (x x)) ((λ y y) a)) paso-aplicativo 100)     ; ⇒ 2
; El aplicativo lo reduce una vez, antes de copiarlo.
(pasos-mas-corto '((λ x (x x)) ((λ y y) a)) 10)            ; ⇒ 2
; Ningún camino tiene un solo paso: el término no es una forma normal después de reducir cualquiera de sus dos redex. El aplicativo es uno de los más cortos.
(pasos '((λ x a) ((λ y y) b)) paso-normal 100)             ; ⇒ 1
; El redex de afuera descarta el argumento sin reducirlo.
(pasos '((λ x a) ((λ y y) b)) paso-aplicativo 100)         ; ⇒ 2
; El aplicativo reduce un argumento que después se descarta.
(pasos-mas-corto '((λ x a) ((λ y y) b)) 10)                ; ⇒ 1
; Aquí el más corto es el normal.
(pasos-mas-corto (list '(λ x a) omega) 10)                 ; ⇒ 1
; El aplicativo no llega nunca, y el normal llega en un paso: es el más corto.
(pasos '((λ u (u u)) ((λ v w) ((λ y y) b))) paso-normal 100) ; ⇒ 3
; El normal copia el argumento ((λv.w) ((λy.y) b)) y lo reduce dos veces, un paso cada una, porque la λv descarta lo de adentro.
(pasos '((λ u (u u)) ((λ v w) ((λ y y) b))) paso-aplicativo 100) ; ⇒ 3
; El aplicativo reduce primero (λy.y b), el redex de más adentro, que después la λv descarta: un paso perdido.
(pasos-mas-corto '((λ u (u u)) ((λ v w) ((λ y y) b))) 10)  ; ⇒ 2
; Reducir primero ((λv.w) ((λy.y) b)), que da w, y después (λu.(u u) w): dos pasos. Ninguna de las dos estrategias elige ese camino: el normal empieza por afuera, y el aplicativo por (λy.y b).
(pasos '((λ x (x (x x))) ((λ y y) z)) paso-normal 100)     ; ⇒ 4
; Tres copias del argumento sin reducir: el paso de afuera y uno por copia.
(pasos-mas-corto '((λ x (x (x x))) ((λ y y) z)) 10)        ; ⇒ 2
; El aplicativo: un paso en el argumento y otro afuera.
(pasos-mas-corto omega 10)                                 ; ⇒ sin-forma-normal
; El único sucesor de Ω es Ω: el segundo nivel queda vacío, porque Ω ya se vio, y no hay forma normal en ningún camino.
