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

; forma-normal y reduccion, de la etapa 9.5 (ejercicio 9-5-01, dadas).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
; reduccion: los mismos casos; t va delante de la reducción de lo que
; sigue, salvo que esa no haya llegado.
; firma: termino (termino -> (o-falso termino)) natural -> ((lista-de termino) o simbolo)
(define (reduccion t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) (list t))
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((resto (reduccion siguiente paso (- tope 1))))
             (if (eq? resto 'sin-forma-normal)
                 resto
                 (cons t resto)))))))

; Los términos de 6.6 y del ejercicio 6-6-12, como datos (dados).
(define verdadero '(λ x (λ y x)))
(define falso '(λ x (λ y y)))
(define suma '(λ m (λ n (λ f (λ x ((m f) ((n f) x)))))))
(define producto '(λ m (λ n (λ f (m (n f))))))
(define potencia '(λ m (λ n (n m))))
(define es-cero
  (list 'λ 'n (list (list 'n (list 'λ 'z falso)) verdadero)))

; A. numero-de-numeral: si t es un numeral de Church, λf.λx.(f (f … x)),
; cuántas veces aplica f; si no, #f. Los dos parámetros pueden tener
; cualquier nombre; si se llaman igual, las apariciones son de la λ de
; adentro: λx.λx.x es el cero, y λx.λx.(x x) no es un numeral.
;    (numero-de-numeral '(λ f (λ x (f (f (f x))))))   ; ⇒ 3
;    (numero-de-numeral '(λ g (λ y y)))               ; ⇒ 0
;    (numero-de-numeral '(λ f (λ x (x f))))           ; ⇒ #f
; firma: termino -> (o-falso natural)
(define (numero-de-numeral t)
  ...)

; B. numeral-de-numero: el numeral de Church de n, con los parámetros f
; y x.
;    (numeral-de-numero 2)                ; ⇒ (λ f (λ x (f (f x))))
; firma: natural -> termino
(define (numeral-de-numero n)
  ...)

; C. booleano-de-termino: #t si t es el verdadero, λx.λy.x, #f si es el
; falso, λx.λy.y, con cualquier nombre en los parámetros; si no, el
; símbolo no-es-booleano.
;    (booleano-de-termino '(λ a (λ b a)))     ; ⇒ #t
;    (booleano-de-termino '(λ f (λ x (f x)))) ; ⇒ no-es-booleano
; firma: termino -> (booleano o simbolo)
(define (booleano-de-termino t)
  ...)

; D. calculado: el número que da la operación (suma, producto o
; potencia) aplicada a los numerales de m y n, reducida en orden normal
; con a lo sumo 1000 pasos; #f si la forma normal no es un numeral o no
; se llega.
;    (calculado suma 2 3)                  ; ⇒ 5
;    (calculado potencia 2 3)              ; ⇒ 8
; firma: termino natural natural -> (o-falso natural)
(define (calculado operacion m n)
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

; forma-normal y reduccion, de la etapa 9.5 (ejercicio 9-5-01, dadas).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
; reduccion: los mismos casos; t va delante de la reducción de lo que
; sigue, salvo que esa no haya llegado.
; firma: termino (termino -> (o-falso termino)) natural -> ((lista-de termino) o simbolo)
(define (reduccion t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) (list t))
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((resto (reduccion siguiente paso (- tope 1))))
             (if (eq? resto 'sin-forma-normal)
                 resto
                 (cons t resto)))))))

; Los términos de 6.6 y del ejercicio 6-6-12, como datos (dados).
(define verdadero '(λ x (λ y x)))
(define falso '(λ x (λ y y)))
(define suma '(λ m (λ n (λ f (λ x ((m f) ((n f) x)))))))
(define producto '(λ m (λ n (λ f (m (n f))))))
(define potencia '(λ m (λ n (n m))))
(define es-cero
  (list 'λ 'n (list (list 'n (list 'λ 'z falso)) verdadero)))

; Cuántas f hay antes de llegar a x, en el cuerpo de un numeral; #f si
; el cuerpo tiene otra forma. Si f y x se llaman igual, la f de adentro
; es la x: solo vale la x sola.
; firma: simbolo simbolo termino -> (o-falso natural)
(define (aplicaciones-de f x cuerpo)
  (cond ((and (variable? cuerpo) (eq? (nombre-de-variable cuerpo) x)) 0)
        ((and (aplicacion? cuerpo)
              (not (eq? f x))
              (variable? (operador-de cuerpo))
              (eq? (nombre-de-variable (operador-de cuerpo)) f))
         (let ((adentro (aplicaciones-de f x (operando-de cuerpo))))
           (if adentro
               (+ 1 adentro)
               #f)))
        (else #f)))
; firma: termino -> (o-falso natural)
(define (numero-de-numeral t)
  (if (and (abstraccion? t)
           (abstraccion? (cuerpo-de t)))
      (aplicaciones-de (parametro-de t)
                       (parametro-de (cuerpo-de t))
                       (cuerpo-de (cuerpo-de t)))
      #f))

; El cuerpo de n aplicaciones de f a x: (f (f … x)).
; firma: natural -> termino
(define (cuerpo-de-numeral n)
  (if (= n 0)
      (crea-variable 'x)
      (crea-aplicacion (crea-variable 'f) (cuerpo-de-numeral (- n 1)))))
; firma: natural -> termino
(define (numeral-de-numero n)
  (crea-abstraccion 'f (crea-abstraccion 'x (cuerpo-de-numeral n))))

; Un booleano es λa.λb.c, con c una variable: el primero si c es a y
; las dos se llaman distinto (si no, la c es la b de adentro), el
; segundo si c es b.
; firma: termino -> (booleano o simbolo)
(define (booleano-de-termino t)
  (if (and (abstraccion? t)
           (abstraccion? (cuerpo-de t))
           (variable? (cuerpo-de (cuerpo-de t))))
      (let ((a (parametro-de t))
            (b (parametro-de (cuerpo-de t)))
            (c (nombre-de-variable (cuerpo-de (cuerpo-de t)))))
        (cond ((eq? c b) #f)
              ((eq? c a) #t)
              (else 'no-es-booleano)))
      'no-es-booleano))

; La operación se aplica a los dos numerales, currificada, y la forma
; normal se lee como número. sin-forma-normal no es un numeral: da #f.
; firma: termino natural natural -> (o-falso natural)
(define (calculado operacion m n)
  (numero-de-numeral
   (forma-normal (crea-aplicacion (crea-aplicacion operacion (numeral-de-numero m))
                                  (numeral-de-numero n))
                 paso-normal
                 1000)))
;;; alternativa contando-hacia-adelante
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

; forma-normal y reduccion, de la etapa 9.5 (ejercicio 9-5-01, dadas).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
; reduccion: los mismos casos; t va delante de la reducción de lo que
; sigue, salvo que esa no haya llegado.
; firma: termino (termino -> (o-falso termino)) natural -> ((lista-de termino) o simbolo)
(define (reduccion t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) (list t))
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((resto (reduccion siguiente paso (- tope 1))))
             (if (eq? resto 'sin-forma-normal)
                 resto
                 (cons t resto)))))))

; Los términos de 6.6 y del ejercicio 6-6-12, como datos (dados).
(define verdadero '(λ x (λ y x)))
(define falso '(λ x (λ y y)))
(define suma '(λ m (λ n (λ f (λ x ((m f) ((n f) x)))))))
(define producto '(λ m (λ n (λ f (m (n f))))))
(define potencia '(λ m (λ n (n m))))
(define es-cero
  (list 'λ 'n (list (list 'n (list 'λ 'z falso)) verdadero)))

; El cuerpo se recorre con un contador que sube: al llegar a x, el
; contador es la respuesta. La llamada recursiva es lo último que se
; hace.
; firma: simbolo simbolo termino natural -> (o-falso natural)
(define (aplicaciones-desde f x cuerpo k)
  (cond ((and (variable? cuerpo) (eq? (nombre-de-variable cuerpo) x)) k)
        ((and (aplicacion? cuerpo)
              (not (eq? f x))
              (equal? (operador-de cuerpo) (crea-variable f)))
         (aplicaciones-desde f x (operando-de cuerpo) (+ k 1)))
        (else #f)))
; firma: termino -> (o-falso natural)
(define (numero-de-numeral t)
  (if (and (abstraccion? t)
           (abstraccion? (cuerpo-de t)))
      (aplicaciones-desde (parametro-de t)
                          (parametro-de (cuerpo-de t))
                          (cuerpo-de (cuerpo-de t))
                          0)
      #f))

; El numeral de n con un acumulador: se envuelve x en n aplicaciones.
; firma: natural termino -> termino
(define (envuelto n cuerpo)
  (if (= n 0)
      cuerpo
      (envuelto (- n 1) (crea-aplicacion (crea-variable 'f) cuerpo))))
; firma: natural -> termino
(define (numeral-de-numero n)
  (crea-abstraccion 'f (crea-abstraccion 'x (envuelto n (crea-variable 'x)))))

; Un booleano es λa.λb.c, con c una variable: el primero si c es a y
; las dos se llaman distinto (si no, la c es la b de adentro), el
; segundo si c es b.
; firma: termino -> (booleano o simbolo)
(define (booleano-de-termino t)
  (if (and (abstraccion? t)
           (abstraccion? (cuerpo-de t))
           (variable? (cuerpo-de (cuerpo-de t))))
      (let ((a (parametro-de t))
            (b (parametro-de (cuerpo-de t)))
            (c (nombre-de-variable (cuerpo-de (cuerpo-de t)))))
        (cond ((eq? c b) #f)
              ((eq? c a) #t)
              (else 'no-es-booleano)))
      'no-es-booleano))

; La operación se aplica a los dos numerales, currificada, y la forma
; normal se lee como número. sin-forma-normal no es un numeral: da #f.
; firma: termino natural natural -> (o-falso natural)
(define (calculado operacion m n)
  (numero-de-numeral
   (forma-normal (crea-aplicacion (crea-aplicacion operacion (numeral-de-numero m))
                                  (numeral-de-numero n))
                 paso-normal
                 1000)))
;;; alternativa aplicandolo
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

; forma-normal y reduccion, de la etapa 9.5 (ejercicio 9-5-01, dadas).
; forma-normal: un paso por llamada, con el tope como contador. Si no
; hay paso, t ya es la forma normal; si hay y el contador está en cero,
; no se llegó a tiempo.
; firma: termino (termino -> (o-falso termino)) natural -> (termino o simbolo)
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
; reduccion: los mismos casos; t va delante de la reducción de lo que
; sigue, salvo que esa no haya llegado.
; firma: termino (termino -> (o-falso termino)) natural -> ((lista-de termino) o simbolo)
(define (reduccion t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) (list t))
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((resto (reduccion siguiente paso (- tope 1))))
             (if (eq? resto 'sin-forma-normal)
                 resto
                 (cons t resto)))))))

; Los términos de 6.6 y del ejercicio 6-6-12, como datos (dados).
(define verdadero '(λ x (λ y x)))
(define falso '(λ x (λ y y)))
(define suma '(λ m (λ n (λ f (λ x ((m f) ((n f) x)))))))
(define producto '(λ m (λ n (λ f (m (n f))))))
(define potencia '(λ m (λ n (n m))))
(define es-cero
  (list 'λ 'n (list (list 'n (list 'λ 'z falso)) verdadero)))

; Cuántas f hay antes de llegar a x, en el cuerpo de un numeral; #f si
; el cuerpo tiene otra forma. Si f y x se llaman igual, la f de adentro
; es la x: solo vale la x sola.
; firma: simbolo simbolo termino -> (o-falso natural)
(define (aplicaciones-de f x cuerpo)
  (cond ((and (variable? cuerpo) (eq? (nombre-de-variable cuerpo) x)) 0)
        ((and (aplicacion? cuerpo)
              (not (eq? f x))
              (variable? (operador-de cuerpo))
              (eq? (nombre-de-variable (operador-de cuerpo)) f))
         (let ((adentro (aplicaciones-de f x (operando-de cuerpo))))
           (if adentro
               (+ 1 adentro)
               #f)))
        (else #f)))
; firma: termino -> (o-falso natural)
(define (numero-de-numeral t)
  (if (and (abstraccion? t)
           (abstraccion? (cuerpo-de t)))
      (aplicaciones-de (parametro-de t)
                       (parametro-de (cuerpo-de t))
                       (cuerpo-de (cuerpo-de t)))
      #f))

; El cuerpo de n aplicaciones de f a x: (f (f … x)).
; firma: natural -> termino
(define (cuerpo-de-numeral n)
  (if (= n 0)
      (crea-variable 'x)
      (crea-aplicacion (crea-variable 'f) (cuerpo-de-numeral (- n 1)))))
; firma: natural -> termino
(define (numeral-de-numero n)
  (crea-abstraccion 'f (crea-abstraccion 'x (cuerpo-de-numeral n))))

; Un booleano codificado es una elección (sección 6.6): aplicado a dos
; variables que no están en t, la forma normal es la primera o la
; segunda. Los nombres nuevos se eligen con nombre-nuevo, para que no
; choquen con una variable libre de t.
; firma: termino -> (booleano o simbolo)
(define (booleano-de-termino t)
  (let ((primera (nombre-nuevo 'si (libres t)))
        (segunda (nombre-nuevo 'no (libres t))))
    (let ((elegida (forma-normal (crea-aplicacion (crea-aplicacion t (crea-variable primera))
                                                  (crea-variable segunda))
                                 paso-normal
                                 100)))
      (cond ((equal? elegida (crea-variable primera)) #t)
            ((equal? elegida (crea-variable segunda)) #f)
            (else 'no-es-booleano)))))

; La operación se aplica a los dos numerales, currificada, y la forma
; normal se lee como número. sin-forma-normal no es un numeral: da #f.
; firma: termino natural natural -> (o-falso natural)
(define (calculado operacion m n)
  (numero-de-numeral
   (forma-normal (crea-aplicacion (crea-aplicacion operacion (numeral-de-numero m))
                                  (numeral-de-numero n))
                 paso-normal
                 1000)))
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
(probar "numero-de-numeral: el cero" (numero-de-numeral '(λ f (λ x x))) 0)
(probar "numero-de-numeral: el uno" (numero-de-numeral '(λ f (λ x (f x)))) 1)
(probar "numero-de-numeral: el tres, con otros nombres"
        (numero-de-numeral '(λ g (λ y (g (g (g y)))))) 3)
(probar "numero-de-numeral: el dos que da la potencia, con x y x1"
        (numero-de-numeral '(λ x (λ x1 (x (x x1))))) 2)
(probar "numero-de-numeral: λx.λx.x es el cero" (numero-de-numeral '(λ x (λ x x))) 0)
(probar "numero-de-numeral: en λx.λx.(x x) las dos x son la de adentro"
        (numero-de-numeral '(λ x (λ x (x x)))) #f)
(probar "numero-de-numeral: λf.λf.(f (f f)) tampoco"
        (numero-de-numeral '(λ f (λ f (f (f f))))) #f)
(probar "numero-de-numeral: x aplicada a f" (numero-de-numeral '(λ f (λ x (x f)))) #f)
(probar "numero-de-numeral: f aplicada a sí misma"
        (numero-de-numeral '(λ f (λ x ((f f) x)))) #f)
(probar "numero-de-numeral: otra función adentro"
        (numero-de-numeral '(λ f (λ x (f (g x))))) #f)
(probar "numero-de-numeral: termina en otra variable"
        (numero-de-numeral '(λ f (λ x (f y)))) #f)
(probar "numero-de-numeral: un parámetro solo" (numero-de-numeral '(λ x x)) #f)
(probar "numero-de-numeral: una variable" (numero-de-numeral 'x) #f)
(probar "numero-de-numeral: una aplicación" (numero-de-numeral '((λ f (λ x x)) y)) #f)
(probar "numeral-de-numero: el cero"
        (prueba-sin-nombres (numeral-de-numero 0)) (prueba-sin-nombres '(λ f (λ x x))))
(probar "numeral-de-numero: el dos"
        (prueba-sin-nombres (numeral-de-numero 2)) (prueba-sin-nombres '(λ f (λ x (f (f x))))))
(probar "numeral-de-numero y numero-de-numeral, ida y vuelta del 0 al 12"
        (map (lambda (k) (numero-de-numeral (numeral-de-numero k)))
             '(0 1 2 3 4 5 6 7 8 9 10 11 12))
        '(0 1 2 3 4 5 6 7 8 9 10 11 12))
(probar "booleano-de-termino: el verdadero" (booleano-de-termino '(λ x (λ y x))) #t)
(probar "booleano-de-termino: el falso" (booleano-de-termino '(λ x (λ y y))) #f)
(probar "booleano-de-termino: el verdadero, con otros nombres"
        (booleano-de-termino '(λ a (λ b a))) #t)
(probar "booleano-de-termino: el verdadero, con los nombres cruzados"
        (booleano-de-termino '(λ b (λ a b))) #t)
(probar "booleano-de-termino: el falso, con los nombres cruzados"
        (booleano-de-termino '(λ y (λ x x))) #f)
(probar "booleano-de-termino: una variable libre que se llama si"
        (booleano-de-termino '(λ a (λ b si))) 'no-es-booleano)
(probar "booleano-de-termino: λa.λa.a es el falso" (booleano-de-termino '(λ a (λ a a))) #f)
(probar "booleano-de-termino: el cero es el falso" (booleano-de-termino '(λ f (λ x x))) #f)
(probar "booleano-de-termino: otra variable"
        (booleano-de-termino '(λ a (λ b c))) 'no-es-booleano)
(probar "booleano-de-termino: el uno" (booleano-de-termino '(λ f (λ x (f x)))) 'no-es-booleano)
(probar "booleano-de-termino: la identidad" (booleano-de-termino '(λ a a)) 'no-es-booleano)
(probar "booleano-de-termino: una variable" (booleano-de-termino 'v) 'no-es-booleano)
(probar "booleano-de-termino: ES-CERO? del cero, reducido"
        (booleano-de-termino
         (forma-normal (crea-aplicacion es-cero (numeral-de-numero 0)) paso-normal 100))
        #t)
(probar "booleano-de-termino: ES-CERO? del tres, reducido"
        (booleano-de-termino
         (forma-normal (crea-aplicacion es-cero (numeral-de-numero 3)) paso-normal 100))
        #f)
(probar "calculado: la suma" (calculado suma 2 3) 5)
(probar "calculado: la suma con el cero" (calculado suma 0 4) 4)
(probar "calculado: el producto" (calculado producto 2 3) 6)
(probar "calculado: el producto por cero" (calculado producto 3 0) 0)
(probar "calculado: la potencia" (calculado potencia 2 3) 8)
(probar "calculado: la potencia al revés" (calculado potencia 3 2) 9)
(probar "calculado: la potencia de uno" (calculado potencia 1 4) 1)
(probar "calculado: la tabla de la suma, del 0 al 3"
        (map (lambda (m) (map (lambda (n) (calculado suma m n)) '(0 1 2 3))) '(0 1 2 3))
        '((0 1 2 3) (1 2 3 4) (2 3 4 5) (3 4 5 6)))
(probar "calculado: la tabla del producto, del 1 al 3"
        (map (lambda (m) (map (lambda (n) (calculado producto m n)) '(1 2 3))) '(1 2 3))
        '((1 2 3) (2 4 6) (3 6 9)))
(probar "calculado: una operación que se queda con el primero"
        (calculado '(λ m (λ n m)) 2 3) 2)
(probar "calculado: una operación que no da un numeral"
        (calculado '(λ m (λ n (λ x x))) 2 3) #f)
(probar "calculado: una operación sin forma normal"
        (calculado '(λ m (λ n ((λ x (x x)) (λ x (x x))))) 1 1) #f)
