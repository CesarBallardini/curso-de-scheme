; fuentes: —
; Numerales de Church como datos de prueba. Los términos que las
; secciones 6.6 y 6.7 redujeron a mano, reducidos por el programa: la
; suma de dos y tres, y el factorial de tres con el combinador Y.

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

; Del ejemplo 9-5-tope-de-pasos.
; firma: termino natural -> (termino o simbolo)
(define (forma-normal-en-orden-normal t tope)
  (let ((siguiente (paso-normal t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal-en-orden-normal siguiente (- tope 1))))))

; firma: termino natural -> (termino o simbolo)
(define (forma-normal-en-orden-aplicativo t tope)
  (let ((siguiente (paso-aplicativo t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal-en-orden-aplicativo siguiente (- tope 1))))))

; Cuántos pasos da t en orden normal hasta su forma normal, con a lo
; sumo tope; o sin-forma-normal. Cada paso suma uno a los que faltan.
; firma: termino natural -> (natural o simbolo)
(define (pasos-en-orden-normal t tope)
  (let ((siguiente (paso-normal t)))
    (cond ((not siguiente) 0)
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((faltan (pasos-en-orden-normal siguiente (- tope 1))))
             (if (number? faltan)
                 (+ 1 faltan)
                 faltan))))))

; Los términos de las secciones 6.6 y 6.7, como datos, en minúscula.
(define verdadero '(λ x (λ y x)))
(define falso '(λ x (λ y y)))
(define uno '(λ f (λ x (f x))))
(define dos '(λ f (λ x (f (f x)))))
(define tres '(λ f (λ x (f (f (f x))))))
(define cinco '(λ f (λ x (f (f (f (f (f x))))))))
(define seis '(λ f (λ x (f (f (f (f (f (f x)))))))))
(define suma '(λ m (λ n (λ f (λ x ((m f) ((n f) x)))))))
(define producto '(λ m (λ n (λ f (m (n f))))))
(define predecesor
  '(λ n (λ f (λ x (((n (λ g (λ h (h (g f))))) (λ u x)) (λ u u))))))
(define y '(λ f ((λ x (f (x x))) (λ x (f (x x))))))

; ((SUMA DOS) TRES) llega a CINCO en seis pasos, en los dos órdenes.
(define suma-dos-tres (crea-aplicacion (crea-aplicacion suma dos) tres))
(forma-normal-en-orden-normal suma-dos-tres 100)
                                              ; ⇒ (λ f (λ x (f (f (f (f (f x)))))))
(equal? (forma-normal-en-orden-normal suma-dos-tres 100) cinco)
                                              ; ⇒ #t
(pasos-en-orden-normal suma-dos-tres 100)     ; ⇒ 6
(equal? (forma-normal-en-orden-aplicativo suma-dos-tres 100) cinco)
                                              ; ⇒ #t

; ((PRODUCTO DOS) TRES) llega a SEIS.
(equal? (forma-normal-en-orden-normal
         (crea-aplicacion (crea-aplicacion producto dos) tres) 100)
        seis)                                 ; ⇒ #t

; ES-CERO? = λn.((n λz.FALSO) VERDADERO)
(define es-cero
  (crea-abstraccion
   'n
   (crea-aplicacion (crea-aplicacion 'n (crea-abstraccion 'z falso))
                    verdadero)))
(forma-normal-en-orden-normal (crea-aplicacion es-cero '(λ f (λ x x))) 10)
                                              ; ⇒ (λ x (λ y x))
(forma-normal-en-orden-normal (crea-aplicacion es-cero dos) 10)
                                              ; ⇒ (λ x (λ y y))

; El funcional del factorial, con los numerales en lugar de los números:
; F = λf.λn.(((ES-CERO? n) UNO) ((PRODUCTO n) (f (PREDECESOR n))))
(define funcional-del-factorial
  (crea-abstraccion
   'f
   (crea-abstraccion
    'n
    (crea-aplicacion
     (crea-aplicacion (crea-aplicacion es-cero 'n) uno)
     (crea-aplicacion (crea-aplicacion producto 'n)
                      (crea-aplicacion 'f (crea-aplicacion predecesor 'n)))))))
(define factorial (crea-aplicacion y funcional-del-factorial))

; ((Y F) TRES) llega a SEIS en orden normal. Tarda un par de segundos:
; son 646 pasos, sobre términos de hasta 1430 nodos.
(define factorial-de-tres (crea-aplicacion factorial tres))
(forma-normal-en-orden-normal factorial-de-tres 1000)
                                              ; ⇒ (λ f (λ x (f (f (f (f (f (f x))))))))

; El factorial de dos, más corto, para contar sus pasos.
(pasos-en-orden-normal (crea-aplicacion factorial dos) 1000)
                                              ; ⇒ 127

; En orden aplicativo, el primer redex que reduce está adentro de Y, y
; reducirlo da otro igual: no llega nunca.
(forma-normal-en-orden-aplicativo factorial-de-tres 100)
                                              ; ⇒ sin-forma-normal
