; fuentes: —
; El grafo de reducción, primero con lo que ya hay. Los pasos de las dos
; estrategias de la etapa 9.4 dan, desde cada término, uno o dos
; términos siguientes; el recorrido en anchura de la sección 4.7 los
; junta en una tabla de adyacencia, con una fila por término.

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

; Los términos que dan paso-normal y paso-aplicativo desde t. Los dos
; dan #f exactamente en las formas normales: si uno no tiene paso, el
; otro tampoco. Si los dos dan el mismo término, va una sola vez.
; firma: termino -> (lista-de termino)
(define (pasos-de-las-estrategias t)
  (let ((normal (paso-normal t))
        (aplicativo (paso-aplicativo t)))
    (cond ((not normal) '())
          ((equal? normal aplicativo) (list normal))
          (else (list normal aplicativo)))))

; filas-en-anchura: el recorrido en anchura de 4-7-anchura, que arma una
; fila (termino siguiente ...) por cada término que sale de la cola.
; hechas tiene las filas ya armadas, al revés. Un término que ya tiene
; fila no se vuelve a mirar: assoc la busca, comparando con equal?.
; firma: (lista-de termino) grafo -> grafo
(define (filas-en-anchura pendientes hechas)
  (cond ((cola-vacia? pendientes) (reverse hechas))
        ((assoc (frente pendientes) hechas)
         (filas-en-anchura (sin-frente pendientes) hechas))
        (else
         (let ((siguientes (pasos-de-las-estrategias (frente pendientes))))
           (filas-en-anchura (encolados siguientes (sin-frente pendientes))
                             (cons (cons (frente pendientes) siguientes) hechas))))))

; El grafo de los términos a los que se llega desde t con las dos
; estrategias, como tabla de adyacencia. Termina solo si son finitos.
; firma: termino -> grafo
(define (grafo-de-las-estrategias t)
  (filas-en-anchura (list t) '()))

; Un término de la colección de la cátedra, con dos redex: el término
; entero y (λy.y x), adentro del argumento.
(define de-la-catedra '((λ f (f a)) (λ x ((λ y y) x))))
(redexes de-la-catedra)                                  ; ⇒ (((λ f (f a)) (λ x ((λ y y) x))) ((λ y y) x))
(paso-normal de-la-catedra)                              ; ⇒ ((λ x ((λ y y) x)) a)
(paso-aplicativo de-la-catedra)                          ; ⇒ ((λ f (f a)) (λ x x))
(pasos-de-las-estrategias de-la-catedra)                 ; ⇒ (((λ x ((λ y y) x)) a) ((λ f (f a)) (λ x x)))

; Su grafo: seis filas. Las dos de ((λ y y) a) y ((λ x x) a) son el
; mismo término, salvo el nombre de la variable ligada.
(grafo-de-las-estrategias de-la-catedra)                 ; ⇒ ((((λ f (f a)) (λ x ((λ y y) x))) ((λ x ((λ y y) x)) a) ((λ f (f a)) (λ x x))) (((λ x ((λ y y) x)) a) ((λ y y) a) ((λ x x) a)) (((λ f (f a)) (λ x x)) ((λ x x) a)) (((λ y y) a) a) (((λ x x) a) a) (a))
(length (grafo-de-las-estrategias de-la-catedra))        ; ⇒ 6
(alfa-equivalentes? '((λ y y) a) '((λ x x) a))
                                              ; ⇒ #t

; El término del ejercicio 6-5-06, con sus dos redex uno al lado del
; otro. Las dos estrategias empiezan por el de la izquierda, y el grafo
; que arman tiene cinco filas: falta el término que sale de reducir
; primero el de la derecha.
(define t0 '(((λ x x) (λ y (y b))) ((λ z z) a)))
(pasos-de-las-estrategias t0)                 ; ⇒ (((λ y (y b)) ((λ z z) a)))
(grafo-de-las-estrategias t0)                 ; ⇒ (((((λ x x) (λ y (y b))) ((λ z z) a)) ((λ y (y b)) ((λ z z) a))) (((λ y (y b)) ((λ z z) a)) (((λ z z) a) b) ((λ y (y b)) a)) ((((λ z z) a) b) (a b)) (((λ y (y b)) a) (a b)) ((a b)))
(length (grafo-de-las-estrategias t0))        ; ⇒ 5

; Ω: un solo término, cuyo paso es él mismo. La fila dice que Ω sigue a
; Ω: una flecha que vuelve al mismo nodo.
(define omega '((λ x (x x)) (λ x (x x))))
(grafo-de-las-estrategias omega)              ; ⇒ ((((λ x (x x)) (λ x (x x))) ((λ x (x x)) (λ x (x x)))))

; La función constante aplicada a Ω: dos nodos, uno con un lazo.
(grafo-de-las-estrategias (list '(λ x a) omega))
                                              ; ⇒ ((((λ x a) ((λ x (x x)) (λ x (x x)))) a ((λ x a) ((λ x (x x)) (λ x (x x))))) (a))

; Un término con un renombre en un camino y no en el otro: dos filas sin
; siguientes, que son la misma forma normal salvo α.
(grafo-de-las-estrategias '((λ x (λ y (x y))) ((λ z w) y)))
                                              ; ⇒ ((((λ x (λ y (x y))) ((λ z w) y)) (λ y1 (((λ z w) y) y1)) ((λ x (λ y (x y))) w)) ((λ y1 (((λ z w) y) y1)) (λ y1 (w y1))) (((λ x (λ y (x y))) w) (λ y (w y))) ((λ y1 (w y1))) ((λ y (w y))))
(alfa-equivalentes? '(λ y1 (w y1)) '(λ y (w y)))
                                              ; ⇒ #t
