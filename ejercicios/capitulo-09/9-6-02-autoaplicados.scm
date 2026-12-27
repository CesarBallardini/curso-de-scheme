; fuentes: BB-ej-4.6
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

; A. con-ciclo?: si en la tabla algún nodo vuelve a sí mismo, siguiendo
; una flecha o más. La tabla está completa: cada sucesor es, salvo α, el
; nodo de una fila.
;    (con-ciclo? '((a b) (b c) (c a)))                         ; ⇒ #t
;    (con-ciclo? '((a b c) (b c) (c)))                         ; ⇒ #f
;    (con-ciclo? (grafo-de-reduccion '((λ x (x x)) (λ x (x x))) 10)) ; ⇒ #t
; firma: grafo -> booleano
(define (con-ciclo? grafo)
  ...)

; B. clase-del-grafo: con el grafo de reducción de t, con a lo sumo tope
; nodos, uno de estos símbolos:
; - demasiados-nodos, si el grafo tiene más de tope nodos;
; - sin-forma-normal, si ningún nodo es una forma normal;
; - puede-no-terminar, si hay una forma normal y también un ciclo;
; - termina-siempre, si hay una forma normal y ningún ciclo.
;    (clase-del-grafo '((λ x (x x)) (λ y y)) 10)                 ; ⇒ termina-siempre
;    (clase-del-grafo '((λ x a) ((λ x (x x)) (λ x (x x)))) 10)   ; ⇒ puede-no-terminar
; firma: termino natural -> simbolo
(define (clase-del-grafo t tope)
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

; alcanzados: los nodos a los que se llega desde los pendientes, con el
; recorrido en anchura de 4-7-anchura sobre la tabla; vistos tiene los
; ya encontrados.
; firma: (lista-de termino) grafo (lista-de termino) -> (lista-de termino)
(define (alcanzados pendientes grafo vistos)
  (cond ((cola-vacia? pendientes) vistos)
        ((pertenece-salvo-alfa? (frente pendientes) vistos)
         (alcanzados (sin-frente pendientes) grafo vistos))
        (else
         (alcanzados (encolados (cdr (fila-de (frente pendientes) grafo))
                                (sin-frente pendientes))
                     grafo
                     (cons (frente pendientes) vistos)))))
; vuelve?: si desde los sucesores del nodo de la fila se llega al nodo.
; firma: (lista-de termino) grafo -> booleano
(define (vuelve? fila grafo)
  (pertenece-salvo-alfa? (car fila) (alcanzados (cdr fila) grafo '())))
; firma: (lista-de (lista-de termino)) grafo -> booleano
(define (alguna-vuelve? filas grafo)
  (cond ((null? filas) #f)
        ((vuelve? (car filas) grafo) #t)
        (else (alguna-vuelve? (cdr filas) grafo))))
; firma: grafo -> booleano
(define (con-ciclo? grafo)
  (alguna-vuelve? grafo grafo))

; clase-del-grafo: con la tabla completa, primero si hay forma normal,
; y después si hay un ciclo.
; firma: termino natural -> simbolo
(define (clase-del-grafo t tope)
  (let ((grafo (grafo-de-reduccion t tope)))
    (cond ((symbol? grafo) grafo)
          ((null? (formas-normales-del-grafo grafo)) 'sin-forma-normal)
          ((con-ciclo? grafo) 'puede-no-terminar)
          (else 'termina-siempre))))
;;; alternativa podando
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

; Los nodos sin sucesores no están en ningún ciclo. Se quitan, con las
; flechas que llegan a ellos, y se repite: si la tabla se vacía, no hay
; ciclo; si queda una fila a la que no se le puede quitar nada, todos sus
; nodos tienen sucesores entre ellos, y se puede andar para siempre.
; firma: (lista-de termino) (lista-de termino) -> (lista-de termino)
(define (sin-los-de l quitados)
  (cond ((null? l) '())
        ((pertenece-salvo-alfa? (car l) quitados) (sin-los-de (cdr l) quitados))
        (else (cons (car l) (sin-los-de (cdr l) quitados)))))
; firma: grafo -> (lista-de termino)
(define (sin-salida grafo)
  (cond ((null? grafo) '())
        ((null? (cdr (car grafo))) (cons (car (car grafo)) (sin-salida (cdr grafo))))
        (else (sin-salida (cdr grafo)))))
; podado: la tabla sin los nodos de quitados, ni sus filas ni sus flechas.
; firma: grafo (lista-de termino) -> grafo
(define (podado grafo quitados)
  (cond ((null? grafo) '())
        ((pertenece-salvo-alfa? (car (car grafo)) quitados) (podado (cdr grafo) quitados))
        (else (cons (cons (car (car grafo)) (sin-los-de (cdr (car grafo)) quitados))
                    (podado (cdr grafo) quitados)))))
; firma: grafo -> booleano
(define (con-ciclo? grafo)
  (cond ((null? grafo) #f)
        ((null? (sin-salida grafo)) #t)
        (else (con-ciclo? (podado grafo (sin-salida grafo))))))

; clase-del-grafo: con la tabla completa, primero si hay forma normal,
; y después si hay un ciclo.
; firma: termino natural -> simbolo
(define (clase-del-grafo t tope)
  (let ((grafo (grafo-de-reduccion t tope)))
    (cond ((symbol? grafo) grafo)
          ((null? (formas-normales-del-grafo grafo)) 'sin-forma-normal)
          ((con-ciclo? grafo) 'puede-no-terminar)
          (else 'termina-siempre))))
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
(define (prueba-alcanzados pendientes g vistos)
  (cond ((null? pendientes) vistos)
        ((prueba-fila-de (car pendientes) vistos)
         (prueba-alcanzados (cdr pendientes) g vistos))
        (else (prueba-alcanzados (append (cdr pendientes) (cdr (prueba-fila-de (car pendientes) g)))
                                 g
                                 (cons (list (car pendientes)) vistos)))))
(define (prueba-con-ciclo? g)
  (let loop ((filas g))
    (cond ((null? filas) #f)
          ((prueba-fila-de (car (car filas)) (prueba-alcanzados (cdr (car filas)) g '())) #t)
          (else (loop (cdr filas))))))
(define (prueba-clase t tope)
  (let ((g (prueba-grafo t tope)))
    (cond ((symbol? g) g)
          ((null? (prueba-formas-normales g)) 'sin-forma-normal)
          ((prueba-con-ciclo? g) 'puede-no-terminar)
          (else 'termina-siempre))))
(define prueba-dos-en-ciclo
  '(((λ x (λ y ((y x) x))) (λ x (λ y ((y x) x)))) (λ x (λ y ((y x) x)))))
(probar "con-ciclo?: tres nodos en un ciclo" (prueba-si (con-ciclo? '((a b) (b c) (c a)))) #t)
(probar "con-ciclo?: sin ciclo, con dos caminos que se juntan"
        (prueba-si (con-ciclo? '((a b c) (b c) (c)))) #f)
(probar "con-ciclo?: un lazo" (prueba-si (con-ciclo? '((a b) (b b)))) #t)
(probar "con-ciclo?: un ciclo que no pasa por el primer nodo"
        (prueba-si (con-ciclo? '((a b) (b c) (c d) (d b) (e)))) #t)
(probar "con-ciclo?: un nodo solo" (prueba-si (con-ciclo? '((a)))) #f)
(probar "con-ciclo?: un sucesor escrito con otros nombres que su fila"
        (prueba-si (con-ciclo? '((((λ x (x x)) (λ x (x x))) ((λ y (y y)) (λ z (z z))))))) #t)
(probar "con-ciclo?: Ω" (prueba-si (con-ciclo? (prueba-grafo prueba-omega 10))) #t)
(probar "con-ciclo?: dos términos en un ciclo"
        (prueba-si (con-ciclo? (prueba-grafo prueba-dos-en-ciclo 10))) #t)
(probar "con-ciclo?: el grafo de 6-5-06" (prueba-si (con-ciclo? (prueba-grafo prueba-t0 10))) #f)
(probar "con-ciclo?: la función constante aplicada a Ω"
        (prueba-si (con-ciclo? (prueba-grafo (list '(λ x a) prueba-omega) 10))) #t)
(probar "clase-del-grafo: la identidad aplicada a sí misma"
        (clase-del-grafo '((λ x (x x)) (λ y y)) 10) 'termina-siempre)
(probar "clase-del-grafo: el término de 6-5-06" (clase-del-grafo prueba-t0 10) 'termina-siempre)
(probar "clase-del-grafo: con tope 5, el de 6-5-06 no entra"
        (clase-del-grafo prueba-t0 5) 'demasiados-nodos)
(probar "clase-del-grafo: la función constante aplicada a Ω"
        (clase-del-grafo (list '(λ x a) prueba-omega) 10) 'puede-no-terminar)
(probar "clase-del-grafo: Ω" (clase-del-grafo prueba-omega 10) 'sin-forma-normal)
(probar "clase-del-grafo: dos términos en un ciclo" (clase-del-grafo prueba-dos-en-ciclo 10)
        'sin-forma-normal)
(probar "clase-del-grafo: un término que crece" (clase-del-grafo prueba-omega-3 15)
        'demasiados-nodos)
(probar "clase-del-grafo: la función constante aplicada a un término que crece"
        (clase-del-grafo (list '(λ x a) prueba-omega-3) 15) 'demasiados-nodos)
(probar "clase-del-grafo: las tres colecciones y los términos del grafo, con tope 15"
        (map (lambda (t) (clase-del-grafo t 15))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo))
        (map (lambda (t) (prueba-clase t 15))
             (append terminos-de-catedra terminos-codificados terminos-ocultos
                     prueba-terminos-del-grafo)))
;;; clasificar
; ¿Cómo es el grafo de reducción de cada término?
; opciones: finito con forma normal, finito sin forma normal, infinito con forma normal, infinito sin forma normal
"(λx.(x x) λy.y)"                                       ; ⇒ finito con forma normal
; Tres nodos en fila: (λy.y λy.y) y λy.y. clase-del-grafo responde termina-siempre.
"(λx.(x x) λx.(x x))"                                   ; ⇒ finito sin forma normal
; Ω: un nodo con un lazo. clase-del-grafo responde sin-forma-normal con cualquier tope de 1 o más.
"((A A) A), con A = λx.λy.((y x) x)"                    ; ⇒ finito sin forma normal
; Dos nodos en un ciclo: (A A) da λy.((y A) A), y aplicado a A vuelve a ((A A) A). Ninguno de los dos es una forma normal.
"(λx.((x x) x) λx.((x x) x))"                           ; ⇒ infinito sin forma normal
; Cada paso agrega una copia: ((M M) M), después (((M M) M) M), y así. Los términos son cada vez más largos, y ninguno se repite: con cualquier tope, clase-del-grafo responde demasiados-nodos.
"(λx.λy.y (λx.(x x) λx.(x x)))"                         ; ⇒ finito con forma normal
; Dos nodos: el de afuera descarta Ω y da λy.y; reducir Ω deja el término igual, un lazo. clase-del-grafo responde puede-no-terminar.
"(λx.a (λx.((x x) x) λx.((x x) x)))"                    ; ⇒ infinito con forma normal
; El redex de afuera da a en un paso, pero reducir el argumento lo hace crecer sin fin, y cada término que crece es un nodo distinto. clase-del-grafo responde demasiados-nodos, aunque la forma normal está a un paso.
"λf.(λx.(f (x x)) λx.(f (x x)))"                        ; ⇒ infinito sin forma normal
; Y: el único redex da λf.(f (λx.(f (x x)) λx.(f (x x)))), que tiene otra vez el mismo redex adentro, y cada paso agrega una f.
"((λx.λy.((x x) y) λx.λy.((x x) y)) λz.z)"              ; ⇒ infinito sin forma normal
; (A A) da λy.((A A) y), que aplicado a λz.z vuelve a ((A A) λz.z): un ciclo. Pero reducir la (A A) de adentro de λy.((A A) y) da λy.(λy.((A A) y) y), donde la λy de adentro tapa a la de afuera, y así sin fin, con términos cada vez más largos. Ningún término del grafo deja de tener a (A A) adentro.
"((λx.λy.y λx.(x x)) λx.(x x))"                         ; ⇒ finito con forma normal
; Parece Ω, pero λx.λy.y descarta su primer argumento: da (λy.y λx.(x x)), y después λx.(x x), una forma normal. Tres nodos.
