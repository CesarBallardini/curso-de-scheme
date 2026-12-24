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

; fichas y termino-de-texto, de la etapa 9.1 (ejercicios 9-1-01 y
; 9-1-02, dadas): λ es el símbolo λ, el punto y los paréntesis son los
; caracteres #\. #\( #\), y cada nombre es un símbolo; #f si el texto
; no es un término.
; firma: caracter -> booleano
(define (letra? c)
  (and (char<=? #\a c) (char<=? c #\z)))
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; firma: (lista-de caracter) -> (par-de (lista-de caracter) (lista-de caracter))
(define (letras-y-cifras cs)
  (if (and (pair? cs)
           (or (letra? (car cs)) (cifra? (car cs))))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (cons (car cs) (car siguiente))
              (cdr siguiente)))
      (cons '() cs)))
; firma: (lista-de caracter) -> (o-falso (par-de simbolo (lista-de caracter)))
(define (nombre-y-resto cs)
  (if (and (pair? cs) (letra? (car cs)))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (string->symbol
               (list->string (cons (car cs) (car siguiente))))
              (cdr siguiente)))
      #f))
; firma: caracter -> booleano
(define (puntuacion? c)
  (or (char=? c #\.) (char=? c #\() (char=? c #\))))
; firma: ficha (o-falso (lista-de ficha)) -> (o-falso (lista-de ficha))
(define (agregada f resto)
  (if resto
      (cons f resto)
      #f))
; firma: (lista-de caracter) -> (o-falso (lista-de ficha))
(define (fichas-de-caracteres cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\space) (fichas-de-caracteres (cdr cs)))
        ((char=? (car cs) #\λ)
         (agregada 'λ (fichas-de-caracteres (cdr cs))))
        ((puntuacion? (car cs))
         (agregada (car cs) (fichas-de-caracteres (cdr cs))))
        ((letra? (car cs))
         (let ((leido (nombre-y-resto cs)))
           (agregada (car leido) (fichas-de-caracteres (cdr leido)))))
        (else #f)))
; firma: cadena -> (o-falso (lista-de ficha))
(define (fichas texto)
  (fichas-de-caracteres (string->list texto)))

; termino = variable | abstraccion | aplicacion: la primera ficha decide
; la producción. Una ficha que no empieza ninguna (un punto, un
; paréntesis que cierra, o ninguna ficha) no es el principio de un
; término.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-y-resto fs)
  (cond ((null? fs) #f)
        ((eq? (car fs) 'λ) (abstraccion-y-resto fs))
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\() (aplicacion-y-resto fs))
        (else #f)))

; abstraccion = λ variable . termino: después de la λ, un nombre y un
; punto; el cuerpo es el término que empieza después del punto, y llega
; hasta donde ese término termina.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-y-resto fs)
  (if (and (pair? (cdr fs))
           (variable? (cadr fs))
           (pair? (cddr fs))
           (eqv? (caddr fs) #\.))
      (let ((cuerpo (termino-y-resto (cdddr fs))))
        (if cuerpo
            (cons (crea-abstraccion (cadr fs) (car cuerpo))
                  (cdr cuerpo))
            #f))
      #f))

; aplicacion = ( termino termino ): el operador se lee después del
; paréntesis, el operando en lo que sobra del operador, y después tiene
; que venir el paréntesis que cierra.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-y-resto fs)
  (let ((operador (termino-y-resto (cdr fs))))
    (if operador
        (let ((operando (termino-y-resto (cdr operador))))
          (if (and operando
                   (pair? (cdr operando))
                   (eqv? (cadr operando) #\)))
              (cons (crea-aplicacion (car operador) (car operando))
                    (cddr operando))
              #f))
        #f)))

; El texto es un término si se puede leer uno y no sobra ninguna ficha.
; firma: cadena -> (o-falso termino)
(define (termino-de-texto texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-y-resto fs)))
          (if (and leido (null? (cdr leido)))
              (car leido)
              #f))
        #f)))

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

; tabla-de-apariciones, de la etapa 9.2 (ejercicio 9-2-02, dada), con
; sin-repetidos (3-8-01) y nombre-anterior? (3-9-14).
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Las marcas sueltas, de izquierda a derecha: el mismo recorrido, que
; junta las marcas en una lista en lugar de armar el término.
; firma: termino (lista-de simbolo) -> (lista-de (lista simbolo simbolo))
(define (marcas-entre t declaradas)
  (cond ((variable? t)
         (list (list (if (pertenece? (nombre-de-variable t) declaradas) 'ligada 'libre)
                     (nombre-de-variable t))))
        ((abstraccion? t)
         (marcas-entre (cuerpo-de t) (cons (parametro-de t) declaradas)))
        (else (append (marcas-entre (operador-de t) declaradas)
                      (marcas-entre (operando-de t) declaradas)))))

; Cuántas veces está la marca (clase x) en la lista.
; firma: simbolo simbolo (lista-de (lista simbolo simbolo)) -> natural
(define (cantidad-de-marcas clase x marcas)
  (cond ((null? marcas) 0)
        ((equal? (car marcas) (list clase x))
         (+ 1 (cantidad-de-marcas clase x (cdr marcas))))
        (else (cantidad-de-marcas clase x (cdr marcas)))))

; Una fila por cada nombre que aparece, en orden alfabético.
; firma: termino -> (lista-de (lista simbolo natural natural))
(define (tabla-de-apariciones t)
  (let ((marcas (marcas-entre t '())))
    (map (lambda (x)
           (list x
                 (cantidad-de-marcas 'libre x marcas)
                 (cantidad-de-marcas 'ligada x marcas)))
         (sort (sin-repetidos (map cadr marcas)) nombre-anterior?))))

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

; A. analisis: el ejercicio 2 de los parciales, entero, sobre el texto
; de un término en la notación de la cátedra. Si el texto es un término,
; la lista (termino redexes tabla reduccion):
; - termino, el término leído, como lista: dice que el texto es válido;
; - redexes, sus redex en preorden;
; - tabla, su tabla de apariciones libres y ligadas;
; - reduccion, su reducción con paso, dando a lo sumo tope pasos, o
;   sin-forma-normal.
; Si el texto no es un término, #f.
;    (analisis "(λx.z (λx.(x x) λx.(x x)))" paso-normal 10)
;    ; ⇒ (((λ x z) ((λ x (x x)) (λ x (x x))))
;    ;    (((λ x z) ((λ x (x x)) (λ x (x x)))) ((λ x (x x)) (λ x (x x))))
;    ;    ((x 0 4) (z 1 0))
;    ;    (((λ x z) ((λ x (x x)) (λ x (x x)))) z))
;    (analisis "λx.(x y z)" paso-normal 10)       ; ⇒ #f
; firma: cadena (termino -> (o-falso termino)) natural -> (o-falso lista)
(define (analisis texto paso tope)
  ...)

; B. reduccion-en-texto: la reducción del texto, como en el papel: la
; lista de los textos de cada término, escritos con texto-del-termino;
; sin-forma-normal si no llega en tope pasos, y #f si el texto no es un
; término.
;    (reduccion-en-texto "(λx.z (λx.(x x) λx.(x x)))" paso-normal 10)
;    ; ⇒ ("(λx.z (λx.(x x) λx.(x x)))" "z")
; firma: cadena (termino -> (o-falso termino)) natural -> (o-falso ((lista-de cadena) o simbolo))
(define (reduccion-en-texto texto paso tope)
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

; fichas y termino-de-texto, de la etapa 9.1 (ejercicios 9-1-01 y
; 9-1-02, dadas): λ es el símbolo λ, el punto y los paréntesis son los
; caracteres #\. #\( #\), y cada nombre es un símbolo; #f si el texto
; no es un término.
; firma: caracter -> booleano
(define (letra? c)
  (and (char<=? #\a c) (char<=? c #\z)))
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; firma: (lista-de caracter) -> (par-de (lista-de caracter) (lista-de caracter))
(define (letras-y-cifras cs)
  (if (and (pair? cs)
           (or (letra? (car cs)) (cifra? (car cs))))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (cons (car cs) (car siguiente))
              (cdr siguiente)))
      (cons '() cs)))
; firma: (lista-de caracter) -> (o-falso (par-de simbolo (lista-de caracter)))
(define (nombre-y-resto cs)
  (if (and (pair? cs) (letra? (car cs)))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (string->symbol
               (list->string (cons (car cs) (car siguiente))))
              (cdr siguiente)))
      #f))
; firma: caracter -> booleano
(define (puntuacion? c)
  (or (char=? c #\.) (char=? c #\() (char=? c #\))))
; firma: ficha (o-falso (lista-de ficha)) -> (o-falso (lista-de ficha))
(define (agregada f resto)
  (if resto
      (cons f resto)
      #f))
; firma: (lista-de caracter) -> (o-falso (lista-de ficha))
(define (fichas-de-caracteres cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\space) (fichas-de-caracteres (cdr cs)))
        ((char=? (car cs) #\λ)
         (agregada 'λ (fichas-de-caracteres (cdr cs))))
        ((puntuacion? (car cs))
         (agregada (car cs) (fichas-de-caracteres (cdr cs))))
        ((letra? (car cs))
         (let ((leido (nombre-y-resto cs)))
           (agregada (car leido) (fichas-de-caracteres (cdr leido)))))
        (else #f)))
; firma: cadena -> (o-falso (lista-de ficha))
(define (fichas texto)
  (fichas-de-caracteres (string->list texto)))

; termino = variable | abstraccion | aplicacion: la primera ficha decide
; la producción. Una ficha que no empieza ninguna (un punto, un
; paréntesis que cierra, o ninguna ficha) no es el principio de un
; término.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-y-resto fs)
  (cond ((null? fs) #f)
        ((eq? (car fs) 'λ) (abstraccion-y-resto fs))
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\() (aplicacion-y-resto fs))
        (else #f)))

; abstraccion = λ variable . termino: después de la λ, un nombre y un
; punto; el cuerpo es el término que empieza después del punto, y llega
; hasta donde ese término termina.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-y-resto fs)
  (if (and (pair? (cdr fs))
           (variable? (cadr fs))
           (pair? (cddr fs))
           (eqv? (caddr fs) #\.))
      (let ((cuerpo (termino-y-resto (cdddr fs))))
        (if cuerpo
            (cons (crea-abstraccion (cadr fs) (car cuerpo))
                  (cdr cuerpo))
            #f))
      #f))

; aplicacion = ( termino termino ): el operador se lee después del
; paréntesis, el operando en lo que sobra del operador, y después tiene
; que venir el paréntesis que cierra.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-y-resto fs)
  (let ((operador (termino-y-resto (cdr fs))))
    (if operador
        (let ((operando (termino-y-resto (cdr operador))))
          (if (and operando
                   (pair? (cdr operando))
                   (eqv? (cadr operando) #\)))
              (cons (crea-aplicacion (car operador) (car operando))
                    (cddr operando))
              #f))
        #f)))

; El texto es un término si se puede leer uno y no sobra ninguna ficha.
; firma: cadena -> (o-falso termino)
(define (termino-de-texto texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-y-resto fs)))
          (if (and leido (null? (cdr leido)))
              (car leido)
              #f))
        #f)))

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

; tabla-de-apariciones, de la etapa 9.2 (ejercicio 9-2-02, dada), con
; sin-repetidos (3-8-01) y nombre-anterior? (3-9-14).
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Las marcas sueltas, de izquierda a derecha: el mismo recorrido, que
; junta las marcas en una lista en lugar de armar el término.
; firma: termino (lista-de simbolo) -> (lista-de (lista simbolo simbolo))
(define (marcas-entre t declaradas)
  (cond ((variable? t)
         (list (list (if (pertenece? (nombre-de-variable t) declaradas) 'ligada 'libre)
                     (nombre-de-variable t))))
        ((abstraccion? t)
         (marcas-entre (cuerpo-de t) (cons (parametro-de t) declaradas)))
        (else (append (marcas-entre (operador-de t) declaradas)
                      (marcas-entre (operando-de t) declaradas)))))

; Cuántas veces está la marca (clase x) en la lista.
; firma: simbolo simbolo (lista-de (lista simbolo simbolo)) -> natural
(define (cantidad-de-marcas clase x marcas)
  (cond ((null? marcas) 0)
        ((equal? (car marcas) (list clase x))
         (+ 1 (cantidad-de-marcas clase x (cdr marcas))))
        (else (cantidad-de-marcas clase x (cdr marcas)))))

; Una fila por cada nombre que aparece, en orden alfabético.
; firma: termino -> (lista-de (lista simbolo natural natural))
(define (tabla-de-apariciones t)
  (let ((marcas (marcas-entre t '())))
    (map (lambda (x)
           (list x
                 (cantidad-de-marcas 'libre x marcas)
                 (cantidad-de-marcas 'ligada x marcas)))
         (sort (sin-repetidos (map cadr marcas)) nombre-anterior?))))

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

; Una vez leído, cada parte del ejercicio es una llamada.
; firma: termino (termino -> (o-falso termino)) natural -> lista
(define (analisis-del-termino t paso tope)
  (list t
        (redexes t)
        (tabla-de-apariciones t)
        (reduccion t paso tope)))
; firma: cadena (termino -> (o-falso termino)) natural -> (o-falso lista)
(define (analisis texto paso tope)
  (let ((t (termino-de-texto texto)))
    (if t
        (analisis-del-termino t paso tope)
        #f)))

; La reducción es la cuarta parte del análisis; si es una lista, se
; escribe cada término.
; firma: cadena (termino -> (o-falso termino)) natural -> (o-falso ((lista-de cadena) o simbolo))
(define (reduccion-en-texto texto paso tope)
  (let ((partes (analisis texto paso tope)))
    (cond ((not partes) #f)
          ((eq? (cadddr partes) 'sin-forma-normal) 'sin-forma-normal)
          (else (map texto-del-termino (cadddr partes))))))
;;; alternativa sin-pasar-por-el-analisis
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

; fichas y termino-de-texto, de la etapa 9.1 (ejercicios 9-1-01 y
; 9-1-02, dadas): λ es el símbolo λ, el punto y los paréntesis son los
; caracteres #\. #\( #\), y cada nombre es un símbolo; #f si el texto
; no es un término.
; firma: caracter -> booleano
(define (letra? c)
  (and (char<=? #\a c) (char<=? c #\z)))
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; firma: (lista-de caracter) -> (par-de (lista-de caracter) (lista-de caracter))
(define (letras-y-cifras cs)
  (if (and (pair? cs)
           (or (letra? (car cs)) (cifra? (car cs))))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (cons (car cs) (car siguiente))
              (cdr siguiente)))
      (cons '() cs)))
; firma: (lista-de caracter) -> (o-falso (par-de simbolo (lista-de caracter)))
(define (nombre-y-resto cs)
  (if (and (pair? cs) (letra? (car cs)))
      (let ((siguiente (letras-y-cifras (cdr cs))))
        (cons (string->symbol
               (list->string (cons (car cs) (car siguiente))))
              (cdr siguiente)))
      #f))
; firma: caracter -> booleano
(define (puntuacion? c)
  (or (char=? c #\.) (char=? c #\() (char=? c #\))))
; firma: ficha (o-falso (lista-de ficha)) -> (o-falso (lista-de ficha))
(define (agregada f resto)
  (if resto
      (cons f resto)
      #f))
; firma: (lista-de caracter) -> (o-falso (lista-de ficha))
(define (fichas-de-caracteres cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\space) (fichas-de-caracteres (cdr cs)))
        ((char=? (car cs) #\λ)
         (agregada 'λ (fichas-de-caracteres (cdr cs))))
        ((puntuacion? (car cs))
         (agregada (car cs) (fichas-de-caracteres (cdr cs))))
        ((letra? (car cs))
         (let ((leido (nombre-y-resto cs)))
           (agregada (car leido) (fichas-de-caracteres (cdr leido)))))
        (else #f)))
; firma: cadena -> (o-falso (lista-de ficha))
(define (fichas texto)
  (fichas-de-caracteres (string->list texto)))

; termino = variable | abstraccion | aplicacion: la primera ficha decide
; la producción. Una ficha que no empieza ninguna (un punto, un
; paréntesis que cierra, o ninguna ficha) no es el principio de un
; término.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-y-resto fs)
  (cond ((null? fs) #f)
        ((eq? (car fs) 'λ) (abstraccion-y-resto fs))
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\() (aplicacion-y-resto fs))
        (else #f)))

; abstraccion = λ variable . termino: después de la λ, un nombre y un
; punto; el cuerpo es el término que empieza después del punto, y llega
; hasta donde ese término termina.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-y-resto fs)
  (if (and (pair? (cdr fs))
           (variable? (cadr fs))
           (pair? (cddr fs))
           (eqv? (caddr fs) #\.))
      (let ((cuerpo (termino-y-resto (cdddr fs))))
        (if cuerpo
            (cons (crea-abstraccion (cadr fs) (car cuerpo))
                  (cdr cuerpo))
            #f))
      #f))

; aplicacion = ( termino termino ): el operador se lee después del
; paréntesis, el operando en lo que sobra del operador, y después tiene
; que venir el paréntesis que cierra.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-y-resto fs)
  (let ((operador (termino-y-resto (cdr fs))))
    (if operador
        (let ((operando (termino-y-resto (cdr operador))))
          (if (and operando
                   (pair? (cdr operando))
                   (eqv? (cadr operando) #\)))
              (cons (crea-aplicacion (car operador) (car operando))
                    (cddr operando))
              #f))
        #f)))

; El texto es un término si se puede leer uno y no sobra ninguna ficha.
; firma: cadena -> (o-falso termino)
(define (termino-de-texto texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-y-resto fs)))
          (if (and leido (null? (cdr leido)))
              (car leido)
              #f))
        #f)))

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

; tabla-de-apariciones, de la etapa 9.2 (ejercicio 9-2-02, dada), con
; sin-repetidos (3-8-01) y nombre-anterior? (3-9-14).
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; nombre-anterior?, del ejercicio 3-9-14, dada: si el nombre a va antes
; que b en el orden alfabético. Para ordenar con sort.
; firma: simbolo simbolo -> booleano
(define (nombre-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Las marcas sueltas, de izquierda a derecha: el mismo recorrido, que
; junta las marcas en una lista en lugar de armar el término.
; firma: termino (lista-de simbolo) -> (lista-de (lista simbolo simbolo))
(define (marcas-entre t declaradas)
  (cond ((variable? t)
         (list (list (if (pertenece? (nombre-de-variable t) declaradas) 'ligada 'libre)
                     (nombre-de-variable t))))
        ((abstraccion? t)
         (marcas-entre (cuerpo-de t) (cons (parametro-de t) declaradas)))
        (else (append (marcas-entre (operador-de t) declaradas)
                      (marcas-entre (operando-de t) declaradas)))))

; Cuántas veces está la marca (clase x) en la lista.
; firma: simbolo simbolo (lista-de (lista simbolo simbolo)) -> natural
(define (cantidad-de-marcas clase x marcas)
  (cond ((null? marcas) 0)
        ((equal? (car marcas) (list clase x))
         (+ 1 (cantidad-de-marcas clase x (cdr marcas))))
        (else (cantidad-de-marcas clase x (cdr marcas)))))

; Una fila por cada nombre que aparece, en orden alfabético.
; firma: termino -> (lista-de (lista simbolo natural natural))
(define (tabla-de-apariciones t)
  (let ((marcas (marcas-entre t '())))
    (map (lambda (x)
           (list x
                 (cantidad-de-marcas 'libre x marcas)
                 (cantidad-de-marcas 'ligada x marcas)))
         (sort (sin-repetidos (map cadr marcas)) nombre-anterior?))))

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

; Una vez leído, cada parte del ejercicio es una llamada.
; firma: termino (termino -> (o-falso termino)) natural -> lista
(define (analisis-del-termino t paso tope)
  (list t
        (redexes t)
        (tabla-de-apariciones t)
        (reduccion t paso tope)))
; firma: cadena (termino -> (o-falso termino)) natural -> (o-falso lista)
(define (analisis texto paso tope)
  (let ((t (termino-de-texto texto)))
    (if t
        (analisis-del-termino t paso tope)
        #f)))

; Leer el texto y reducir directamente, sin armar las otras tres partes.
; firma: cadena (termino -> (o-falso termino)) natural -> (o-falso ((lista-de cadena) o simbolo))
(define (reduccion-en-texto texto paso tope)
  (let ((t (termino-de-texto texto)))
    (if t
        (let ((r (reduccion t paso tope)))
          (if (eq? r 'sin-forma-normal)
              r
              (map texto-del-termino r)))
        #f)))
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
(define (prueba-reduccion-alfa r)
  (if (list? r) (map prueba-sin-nombres r) r))
; El análisis, con la reducción salvo α.
(define (prueba-analisis-alfa a)
  (if (and (list? a) (= (length a) 4))
      (list (car a) (cadr a) (caddr a) (prueba-reduccion-alfa (cadddr a)))
      a))
(probar "analisis: un parcial con captura, en orden normal"
        (prueba-analisis-alfa (analisis "(λx.λy.(y x) (λz.z y))" paso-normal 10))
        (prueba-analisis-alfa
         '(((λ x (λ y (y x))) ((λ z z) y))
           (((λ x (λ y (y x))) ((λ z z) y)) ((λ z z) y))
           ((x 0 1) (y 1 1) (z 0 1))
           (((λ x (λ y (y x))) ((λ z z) y)) (λ y1 (y1 ((λ z z) y))) (λ y1 (y1 y))))))
(probar "analisis: el mismo parcial, en orden aplicativo"
        (prueba-analisis-alfa (analisis "(λx.λy.(y x) (λz.z y))" paso-aplicativo 10))
        (prueba-analisis-alfa
         '(((λ x (λ y (y x))) ((λ z z) y))
           (((λ x (λ y (y x))) ((λ z z) y)) ((λ z z) y))
           ((x 0 1) (y 1 1) (z 0 1))
           (((λ x (λ y (y x))) ((λ z z) y)) ((λ x (λ y (y x))) y) (λ y1 (y1 y))))))
(probar "analisis: un numeral aplicado, en orden normal"
        (prueba-analisis-alfa (analisis "((λf.λx.(f (f x)) λy.y) a)" paso-normal 10))
        (prueba-analisis-alfa
         '((((λ f (λ x (f (f x)))) (λ y y)) a)
           (((λ f (λ x (f (f x)))) (λ y y)))
           ((a 1 0) (f 0 2) (x 0 1) (y 0 1))
           ((((λ f (λ x (f (f x)))) (λ y y)) a)
            ((λ x ((λ y y) ((λ y y) x))) a)
            ((λ y y) ((λ y y) a))
            ((λ y y) a)
            a))))
(probar "analisis: tres redex, en orden aplicativo"
        (prueba-analisis-alfa (analisis "(λx.(λy.(x y) a) (λz.(z z) b))" paso-aplicativo 10))
        (prueba-analisis-alfa
         '(((λ x ((λ y (x y)) a)) ((λ z (z z)) b))
           (((λ x ((λ y (x y)) a)) ((λ z (z z)) b)) ((λ y (x y)) a) ((λ z (z z)) b))
           ((a 1 0) (b 1 0) (x 0 1) (y 0 1) (z 0 2))
           (((λ x ((λ y (x y)) a)) ((λ z (z z)) b))
            ((λ x (x a)) ((λ z (z z)) b))
            ((λ x (x a)) (b b))
            ((b b) a)))))
(probar "analisis: la función constante aplicada a Ω, en orden aplicativo"
        (prueba-analisis-alfa (analisis "(λx.z (λx.(x x) λx.(x x)))" paso-aplicativo 10))
        '(((λ x z) ((λ x (x x)) (λ x (x x))))
          (((λ x z) ((λ x (x x)) (λ x (x x)))) ((λ x (x x)) (λ x (x x))))
          ((x 0 4) (z 1 0))
          sin-forma-normal))
(probar "analisis: un tope chico" (cadddr (analisis "((λf.λx.(f (f x)) λy.y) a)" paso-normal 3))
        'sin-forma-normal)
(probar "analisis: una aplicación de tres términos no es un término"
        (analisis "λx.(x y z)" paso-normal 10) #f)
(probar "analisis: un paréntesis sin cerrar" (analisis "(λx.x" paso-normal 10) #f)
(probar "analisis: un carácter que no va" (analisis "λx.x+1" paso-normal 10) #f)
(probar "reduccion-en-texto: el parcial con captura, en orden normal"
        (reduccion-en-texto "(λx.λy.(y x) (λz.z y))" paso-normal 10)
        '("(λx.λy.(y x) (λz.z y))" "λy1.(y1 (λz.z y))" "λy1.(y1 y)"))
(probar "reduccion-en-texto: tres redex, en orden normal"
        (reduccion-en-texto "(λx.(λy.(x y) a) (λz.(z z) b))" paso-normal 10)
        '("(λx.(λy.(x y) a) (λz.(z z) b))" "(λy.((λz.(z z) b) y) a)" "((λz.(z z) b) a)"
          "((b b) a)"))
(probar "reduccion-en-texto: una variable" (reduccion-en-texto "w2" paso-normal 0) '("w2"))
(probar "reduccion-en-texto: Ω"
        (reduccion-en-texto "(λx.(x x) λx.(x x))" paso-normal 20) 'sin-forma-normal)
(probar "reduccion-en-texto: un texto que no es un término"
        (reduccion-en-texto "λ.x" paso-normal 10) #f)
