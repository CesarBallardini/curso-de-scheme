; fuentes: —
;;; propuesto
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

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

; fichas, de la etapa 9.1 (ejercicio 9-1-01, dada): λ es el símbolo λ,
; el punto y los paréntesis son los caracteres #\. #\( #\), y cada
; nombre es un símbolo; #f si el texto tiene un carácter que no va.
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

; termino-o-error: el término del texto, como termino-de-texto, o, si el
; texto no es un término, la lista (error k esperado), con la posición k
; de la primera ficha que no encaja, contando desde 1, y lo que se
; esperaba en su lugar:
; - nombre, después de una λ;
; - punto, después del nombre de una λ;
; - termino, donde tiene que empezar un término (al principio, después
;   del punto, y las dos partes de una aplicación);
; - cierra, después de las dos partes de una aplicación;
; - fin, si el término termina y sobran fichas.
; Si el texto termina antes, k es la cantidad de fichas más uno. Si
; fichas da #f, la respuesta es (error k caracter), con k la posición
; del carácter que no va en el texto, contando desde 1 y con los
; espacios.
;    (termino-o-error "λx.(x y)")  ; ⇒ (λ x (x y))
;    (termino-o-error "λx(x y)")   ; ⇒ (error 3 punto)
;    (termino-o-error "(x y")      ; ⇒ (error 4 cierra)
;    (termino-o-error "λx.(x+y)")  ; ⇒ (error 6 caracter)
; firma: cadena -> (termino o (lista simbolo natural simbolo))
(define (termino-o-error texto)
  ...)
;;; solucion
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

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

; fichas, de la etapa 9.1 (ejercicio 9-1-01, dada): λ es el símbolo λ,
; el punto y los paréntesis son los caracteres #\. #\( #\), y cada
; nombre es un símbolo; #f si el texto tiene un carácter que no va.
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

; Mientras se lee, un fallo es la lista (#f resto esperado): el resto de
; las fichas desde la que no encajó, y lo que se esperaba. Empieza con
; #f, que nunca es un término, así que no se confunde con un par
; (termino . resto) de una lectura que anduvo. En las firmas, fallo es
; esa lista, y lectura abrevia ((par-de termino (lista-de ficha)) o fallo).
; firma: (lista-de ficha) simbolo -> fallo
(define (fallo resto esperado)
  (list #f resto esperado))
; firma: lectura -> booleano
(define (fallo? leido)
  (not (car leido)))

; firma: (lista-de ficha) -> lectura
(define (termino-y-resto fs)
  (cond ((null? fs) (fallo fs 'termino))
        ((eq? (car fs) 'λ) (abstraccion-y-resto fs))
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\() (aplicacion-y-resto fs))
        (else (fallo fs 'termino))))

; Cada parte que falta da su propio fallo, con el resto desde ella.
; firma: (lista-de ficha) -> lectura
(define (abstraccion-y-resto fs)
  (cond ((not (and (pair? (cdr fs)) (variable? (cadr fs))))
         (fallo (cdr fs) 'nombre))
        ((not (and (pair? (cddr fs)) (eqv? (caddr fs) #\.)))
         (fallo (cddr fs) 'punto))
        (else
         (let ((cuerpo (termino-y-resto (cdddr fs))))
           (if (fallo? cuerpo)
               cuerpo
               (cons (crea-abstraccion (cadr fs) (car cuerpo))
                     (cdr cuerpo)))))))

; firma: (lista-de ficha) -> lectura
(define (aplicacion-y-resto fs)
  (let ((operador (termino-y-resto (cdr fs))))
    (if (fallo? operador)
        operador
        (let ((operando (termino-y-resto (cdr operador))))
          (cond ((fallo? operando) operando)
                ((and (pair? (cdr operando)) (eqv? (cadr operando) #\)))
                 (cons (crea-aplicacion (car operador) (car operando))
                       (cddr operando)))
                (else (fallo (cdr operando) 'cierra)))))))

; La posición de la primera ficha del resto: las que se leyeron antes,
; más uno. Si el resto es vacío, es la cantidad de fichas más uno.
; firma: (lista-de ficha) (lista-de ficha) -> natural
(define (posicion fs resto)
  (+ (- (length fs) (length resto)) 1))

; La posición del primer carácter que no va, sabiendo que hay uno: k es
; la posición de (car cs). Un nombre se saltea entero, porque una cifra
; es ilegal solo al principio de un nombre.
; firma: (lista-de caracter) natural -> natural
(define (posicion-ilegal cs k)
  (cond ((or (char=? (car cs) #\space)
             (char=? (car cs) #\λ)
             (puntuacion? (car cs)))
         (posicion-ilegal (cdr cs) (+ k 1)))
        ((letra? (car cs))
         (let ((leido (nombre-y-resto cs)))
           (posicion-ilegal (cdr leido)
                            (+ k (- (length cs) (length (cdr leido)))))))
        (else k)))

; firma: cadena -> (termino o (lista simbolo natural simbolo))
(define (termino-o-error texto)
  (let* ((cs (string->list texto))
         (fs (fichas-de-caracteres cs)))
    (if fs
        (let ((leido (termino-y-resto fs)))
          (cond ((fallo? leido)
                 (list 'error (posicion fs (cadr leido)) (caddr leido)))
                ((null? (cdr leido)) (car leido))
                (else (list 'error (posicion fs (cdr leido)) 'fin))))
        (list 'error (posicion-ilegal cs 1) 'caracter))))
;;; pruebas
; El texto de un término en la notación de la cátedra (ejemplo
; 6-4-terminos), para la ida y la vuelta.
(define (texto-del-termino t)
  (cond ((symbol? t) (symbol->string t))
        ((eq? (car t) 'λ)
         (string-append "λ" (symbol->string (cadr t))
                        "." (texto-del-termino (caddr t))))
        (else
         (string-append "(" (texto-del-termino (car t))
                        " " (texto-del-termino (cadr t)) ")"))))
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
    (λ punto (λ abre (abre punto)))))
(probar "un término" (termino-o-error "λx.(x y)") '(λ x (x y)))
(probar "una variable" (termino-o-error "x") 'x)
(probar "una aplicación" (termino-o-error "(λx.x λy.y)") '((λ x x) (λ y y)))
(probar "una variable llamada error" (termino-o-error "error") 'error)
(probar "una λ sin punto" (termino-o-error "λx(x y)") '(error 3 punto))
(probar "una λ sin nombre" (termino-o-error "λ.x") '(error 2 nombre))
(probar "dos λ seguidas" (termino-o-error "λλx.x") '(error 2 nombre))
(probar "un punto sin cuerpo" (termino-o-error "λx.") '(error 4 termino))
(probar "un paréntesis sin cerrar" (termino-o-error "(x y") '(error 4 cierra))
(probar "un paréntesis sin cerrar, adentro" (termino-o-error "λx.(x (y z)") '(error 10 cierra))
(probar "tres términos entre paréntesis" (termino-o-error "(x y z)") '(error 4 cierra))
(probar "paréntesis alrededor de una abstracción" (termino-o-error "(λx.(x x))") '(error 9 termino))
(probar "un término solo entre paréntesis" (termino-o-error "(x)") '(error 3 termino))
(probar "paréntesis vacíos" (termino-o-error "()") '(error 2 termino))
(probar "un paréntesis que cierra solo" (termino-o-error ")") '(error 1 termino))
(probar "un punto al principio" (termino-o-error ".x") '(error 1 termino))
(probar "el texto vacío" (termino-o-error "") '(error 1 termino))
(probar "solo espacios" (termino-o-error "   ") '(error 1 termino))
(probar "dos variables sin paréntesis" (termino-o-error "x y") '(error 2 fin))
(probar "una aplicación sin paréntesis" (termino-o-error "λx.x x") '(error 5 fin))
(probar "un paréntesis de más" (termino-o-error "(x y))") '(error 5 fin))
(probar "un + adentro" (termino-o-error "λx.(x+y)") '(error 6 caracter))
(probar "los espacios cuentan" (termino-o-error "  +") '(error 3 caracter))
(probar "una cifra al principio de un nombre" (termino-o-error "λx.1") '(error 4 caracter))
(probar "una cifra dentro de un nombre no es un error" (termino-o-error "λx1.x1") '(λ x1 x1))
(probar "la barra no es λ" (termino-o-error "\\x.x") '(error 1 caracter))
(probar "el carácter ilegal después de un nombre largo" (termino-o-error "(suma12 x;)") '(error 10 caracter))
(probar "ida y vuelta: terminos-de-catedra"
        (map (lambda (t) (termino-o-error (texto-del-termino t))) terminos-de-catedra)
        terminos-de-catedra)
(probar "ida y vuelta: terminos-codificados"
        (map (lambda (t) (termino-o-error (texto-del-termino t))) terminos-codificados)
        terminos-codificados)
(probar "ida y vuelta: terminos-ocultos"
        (map (lambda (t) (termino-o-error (texto-del-termino t))) terminos-ocultos)
        terminos-ocultos)
