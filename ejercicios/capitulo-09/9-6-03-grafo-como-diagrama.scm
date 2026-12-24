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

; El texto de un término en la notación de la cátedra (ejemplo
; 6-4-terminos, dado), para probar la ida y la vuelta.
; firma: termino -> cadena
(define (texto-del-termino t)
  (cond ((symbol? t) (symbol->string t))
        ((eq? (car t) 'λ)
         (string-append "λ" (symbol->string (cadr t))
                        "." (texto-del-termino (caddr t))))
        (else
         (string-append "(" (texto-del-termino (car t))
                        " " (texto-del-termino (cadr t)) ")"))))

; A. numero-de-nodo: el número de la fila de la tabla cuyo nodo es
; α-equivalente a t, contando desde 1; #f si no hay ninguna.
;    (numero-de-nodo '(λ y y) '((((λ x x) (λ y y)) (λ y y)) ((λ z z)))) ; ⇒ 2
; firma: termino grafo -> (o-falso natural-positivo)
(define (numero-de-nodo t grafo)
  ...)

; B. lineas-mermaid: las líneas del diagrama de Mermaid de la tabla, una
; cadena por línea: primero "flowchart TB"; después, una por fila, en el
; orden de las filas, con el número k de la fila y el texto de su nodo:
; nk["texto"]; y al final una por cada sucesor de cada fila, en orden,
; "nk --> nj", con j el número de la fila del sucesor.
;    (lineas-mermaid '((((λ x x) (λ y y)) (λ y y)) ((λ z z))))
;    ; ⇒ ("flowchart TB" "n1[\"(λx.x λy.y)\"]" "n2[\"λz.z\"]" "n1 --> n2")
; firma: grafo -> (lista-de cadena)
(define (lineas-mermaid grafo)
  ...)

; C. texto-mermaid: las mismas líneas en una sola cadena, cada una
; seguida de un salto de línea, (string #\newline).
; firma: grafo -> cadena
(define (texto-mermaid grafo)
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

; El texto de un término en la notación de la cátedra (ejemplo
; 6-4-terminos, dado), para probar la ida y la vuelta.
; firma: termino -> cadena
(define (texto-del-termino t)
  (cond ((symbol? t) (symbol->string t))
        ((eq? (car t) 'λ)
         (string-append "λ" (symbol->string (cadr t))
                        "." (texto-del-termino (caddr t))))
        (else
         (string-append "(" (texto-del-termino (car t))
                        " " (texto-del-termino (cadr t)) ")"))))

; numero-desde: la posición de la fila de t, si la primera de grafo es
; la número k.
; firma: termino grafo natural-positivo -> (o-falso natural-positivo)
(define (numero-desde t grafo k)
  (cond ((null? grafo) #f)
        ((alfa-equivalentes? (car (car grafo)) t) k)
        (else (numero-desde t (cdr grafo) (+ k 1)))))
; firma: termino grafo -> (o-falso natural-positivo)
(define (numero-de-nodo t grafo)
  (numero-desde t grafo 1))

; El nombre del nodo número k en el diagrama: n1, n2, ...
; firma: natural-positivo -> cadena
(define (nombre-de-nodo k)
  (string-append "n" (number->string k)))
; Una línea por fila, desde la número k: n1["texto del término"].
; firma: grafo natural-positivo -> (lista-de cadena)
(define (lineas-de-nodos filas k)
  (if (null? filas)
      '()
      (cons (string-append (nombre-de-nodo k)
                           "[\"" (texto-del-termino (car (car filas))) "\"]")
            (lineas-de-nodos (cdr filas) (+ k 1)))))
; Las flechas que salen del nodo número k, una por sucesor.
; firma: natural-positivo (lista-de termino) grafo -> (lista-de cadena)
(define (flechas-desde k sucesores grafo)
  (map (lambda (s)
         (string-append (nombre-de-nodo k) " --> "
                        (nombre-de-nodo (numero-de-nodo s grafo))))
       sucesores))
; Las flechas de las filas, desde la número k.
; firma: grafo natural-positivo grafo -> (lista-de cadena)
(define (lineas-de-flechas filas k grafo)
  (if (null? filas)
      '()
      (append (flechas-desde k (cdr (car filas)) grafo)
              (lineas-de-flechas (cdr filas) (+ k 1) grafo))))
; firma: grafo -> (lista-de cadena)
(define (lineas-mermaid grafo)
  (cons "flowchart TB"
        (append (lineas-de-nodos grafo 1)
                (lineas-de-flechas grafo 1 grafo))))

; firma: grafo -> cadena
(define (texto-mermaid grafo)
  (apply string-append
         (map (lambda (linea) (string-append linea (string #\newline)))
              (lineas-mermaid grafo))))
;;; alternativa con-los-numeros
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

; El texto de un término en la notación de la cátedra (ejemplo
; 6-4-terminos, dado), para probar la ida y la vuelta.
; firma: termino -> cadena
(define (texto-del-termino t)
  (cond ((symbol? t) (symbol->string t))
        ((eq? (car t) 'λ)
         (string-append "λ" (symbol->string (cadr t))
                        "." (texto-del-termino (caddr t))))
        (else
         (string-append "(" (texto-del-termino (car t))
                        " " (texto-del-termino (cadr t)) ")"))))

; numero-desde: la posición de la fila de t, si la primera de grafo es
; la número k.
; firma: termino grafo natural-positivo -> (o-falso natural-positivo)
(define (numero-desde t grafo k)
  (cond ((null? grafo) #f)
        ((alfa-equivalentes? (car (car grafo)) t) k)
        (else (numero-desde t (cdr grafo) (+ k 1)))))
; firma: termino grafo -> (o-falso natural-positivo)
(define (numero-de-nodo t grafo)
  (numero-desde t grafo 1))

; Los números de 1 a n, y cada línea hecha con map sobre ellos y
; list-ref, que da el elemento número k - 1 de una lista.
; firma: natural -> (lista-de natural-positivo)
(define (numeros-hasta n)
  (if (= n 0)
      '()
      (append (numeros-hasta (- n 1)) (list n))))
; firma: natural-positivo -> cadena
(define (nombre-de-nodo k)
  (string-append "n" (number->string k)))
; firma: grafo -> (lista-de cadena)
(define (lineas-mermaid grafo)
  (let ((numeros (numeros-hasta (length grafo))))
    (cons "flowchart TB"
          (append
           (map (lambda (k)
                  (string-append (nombre-de-nodo k) "[\""
                                 (texto-del-termino (car (list-ref grafo (- k 1))))
                                 "\"]"))
                numeros)
           (apply append
                  (map (lambda (k)
                         (map (lambda (s)
                                (string-append (nombre-de-nodo k) " --> "
                                               (nombre-de-nodo (numero-de-nodo s grafo))))
                              (cdr (list-ref grafo (- k 1)))))
                       numeros))))))

; firma: grafo -> cadena
(define (texto-mermaid grafo)
  (apply string-append
         (map (lambda (linea) (string-append linea (string #\newline)))
              (lineas-mermaid grafo))))
;;; pruebas
(define prueba-grafo-t0
  '(((((λ x x) (λ y (y b))) ((λ z z) a)) ((λ y (y b)) ((λ z z) a))
           (((λ x x) (λ y (y b))) a))
          (((λ y (y b)) ((λ z z) a)) (((λ z z) a) b) ((λ y (y b)) a))
          ((((λ x x) (λ y (y b))) a) ((λ y (y b)) a))
          ((((λ z z) a) b) (a b))
          (((λ y (y b)) a) (a b))
          ((a b))))
(define prueba-grafo-catedra
  '((((λ f (f a)) (λ x ((λ y y) x))) ((λ x ((λ y y) x)) a) ((λ f (f a)) (λ x x)))
    (((λ x ((λ y y) x)) a) ((λ y y) a) ((λ x x) a))
    (((λ f (f a)) (λ x x)) ((λ x x) a))
    (((λ y y) a) a)
    (a)))
(define prueba-grafo-renombre
  '((((λ x (λ y (x y))) ((λ z w) y)) (λ y1 (((λ z w) y) y1)) ((λ x (λ y (x y))) w))
    ((λ y1 (((λ z w) y) y1)) (λ y1 (w y1)))
    (((λ x (λ y (x y))) w) (λ y (w y)))
    ((λ y1 (w y1)))))
(define prueba-grafo-omega
  '((((λ x (x x)) (λ x (x x))) ((λ x (x x)) (λ x (x x))))))
(define (prueba-con-saltos lineas)
  (apply string-append (map (lambda (l) (string-append l (string #\newline))) lineas)))
(probar "numero-de-nodo: el primero" (numero-de-nodo '(((λ x x) (λ y (y b))) ((λ z z) a))
                                                      prueba-grafo-t0) 1)
(probar "numero-de-nodo: el último" (numero-de-nodo '(a b) prueba-grafo-t0) 6)
(probar "numero-de-nodo: uno del medio" (numero-de-nodo '((λ y (y b)) a) prueba-grafo-t0) 5)
(probar "numero-de-nodo: con otros nombres que su fila"
        (numero-de-nodo '((λ u u) a) prueba-grafo-catedra) 4)
(probar "numero-de-nodo: un término que no es nodo"
        (numero-de-nodo '(b a) prueba-grafo-t0) #f)
(probar "lineas-mermaid: Ω, un nodo con un lazo"
        (lineas-mermaid prueba-grafo-omega)
        '("flowchart TB" "n1[\"(λx.(x x) λx.(x x))\"]" "n1 --> n1"))
(probar "lineas-mermaid: una forma normal"
        (lineas-mermaid '(((λ x (x y)))))
        '("flowchart TB" "n1[\"λx.(x y)\"]"))
(probar "lineas-mermaid: el grafo de 6-5-06"
        (lineas-mermaid prueba-grafo-t0)
        '("flowchart TB"
          "n1[\"((λx.x λy.(y b)) (λz.z a))\"]"
          "n2[\"(λy.(y b) (λz.z a))\"]"
          "n3[\"((λx.x λy.(y b)) a)\"]"
          "n4[\"((λz.z a) b)\"]"
          "n5[\"(λy.(y b) a)\"]"
          "n6[\"(a b)\"]"
          "n1 --> n2" "n1 --> n3" "n2 --> n4" "n2 --> n5" "n3 --> n5" "n4 --> n6" "n5 --> n6"))
(probar "lineas-mermaid: dos sucesores que son el mismo nodo, dos flechas"
        (lineas-mermaid prueba-grafo-catedra)
        '("flowchart TB"
          "n1[\"(λf.(f a) λx.(λy.y x))\"]"
          "n2[\"(λx.(λy.y x) a)\"]"
          "n3[\"(λf.(f a) λx.x)\"]"
          "n4[\"(λy.y a)\"]"
          "n5[\"a\"]"
          "n1 --> n2" "n1 --> n3" "n2 --> n4" "n2 --> n4" "n3 --> n4" "n4 --> n5"))
(probar "lineas-mermaid: un sucesor escrito con otros nombres que su fila"
        (lineas-mermaid prueba-grafo-renombre)
        '("flowchart TB"
          "n1[\"(λx.λy.(x y) (λz.w y))\"]"
          "n2[\"λy1.((λz.w y) y1)\"]"
          "n3[\"(λx.λy.(x y) w)\"]"
          "n4[\"λy1.(w y1)\"]"
          "n1 --> n2" "n1 --> n3" "n2 --> n4" "n3 --> n4"))
(probar "texto-mermaid: Ω"
        (texto-mermaid prueba-grafo-omega)
        (prueba-con-saltos '("flowchart TB" "n1[\"(λx.(x x) λx.(x x))\"]" "n1 --> n1")))
(probar "texto-mermaid: el grafo de 6-5-06"
        (texto-mermaid prueba-grafo-t0)
        (prueba-con-saltos (list "flowchart TB"
                                 "n1[\"((λx.x λy.(y b)) (λz.z a))\"]"
                                 "n2[\"(λy.(y b) (λz.z a))\"]"
                                 "n3[\"((λx.x λy.(y b)) a)\"]"
                                 "n4[\"((λz.z a) b)\"]"
                                 "n5[\"(λy.(y b) a)\"]"
                                 "n6[\"(a b)\"]"
                                 "n1 --> n2" "n1 --> n3" "n2 --> n4" "n2 --> n5" "n3 --> n5"
                                 "n4 --> n6" "n5 --> n6")))
(probar "texto-mermaid: una forma normal"
        (texto-mermaid '((a)))
        (string-append "flowchart TB" (string #\newline) "n1[\"a\"]" (string #\newline)))
