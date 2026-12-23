; fuentes: FRSF-guia1-ej1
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

; Una función por producción de la gramática. Cada una recibe una lista
; de fichas, lee un término al principio y devuelve el par
; (termino . fichas-que-sobran), o #f si no puede leerlo.
;   termino     = variable | abstraccion | aplicacion
;   abstraccion = λ variable . termino
;   aplicacion  = ( termino termino )
;    (termino-y-resto (fichas "(f x) y"))  ; ⇒ ((f x) y)
;    (termino-y-resto (fichas ")"))        ; ⇒ #f

; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-y-resto fs)
  ...)

; Recibe fichas que empiezan con λ.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-y-resto fs)
  ...)

; Recibe fichas que empiezan con #\(.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-y-resto fs)
  ...)

; termino-de-texto: el término del texto, como lista, o #f si el texto
; no es un término (también si sobran fichas al final).
;    (termino-de-texto "λx.(x y)")   ; ⇒ (λ x (x y))
;    (termino-de-texto "(x y z)")    ; ⇒ #f
; firma: cadena -> (o-falso termino)
(define (termino-de-texto texto)
  ...)

; texto-valido?: #t si el texto es un término, #f si no.
; firma: cadena -> booleano
(define (texto-valido? texto)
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

; firma: cadena -> booleano
(define (texto-valido? texto)
  (if (termino-de-texto texto) #t #f))
;;; alternativa con-or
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

; El resto de fs después de la ficha f, o #f si fs no empieza con f.
; firma: ficha (lista-de ficha) -> (o-falso (lista-de ficha))
(define (despues-de f fs)
  (if (and (pair? fs) (eqv? (car fs) f))
      (cdr fs)
      #f))

; variable, la tercera producción con su función.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (variable-y-resto fs)
  (if (and (pair? fs) (variable? (car fs)))
      (cons (crea-variable (car fs)) (cdr fs))
      #f))

; La barra de la gramática se lee «o»: se prueba cada producción, y la
; primera que lee da la respuesta. Como cada una falla en su primera
; ficha, nunca se lee dos veces lo mismo.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-y-resto fs)
  (or (variable-y-resto fs)
      (abstraccion-y-resto fs)
      (aplicacion-y-resto fs)))

; Cada paso de la secuencia lee lo que dejó el anterior, y and corta en
; el primero que falla.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-y-resto fs)
  (let ((tras-lambda (despues-de 'λ fs)))
    (and tras-lambda
         (pair? tras-lambda)
         (variable? (car tras-lambda))
         (let ((tras-punto (despues-de #\. (cdr tras-lambda))))
           (and tras-punto
                (let ((cuerpo (termino-y-resto tras-punto)))
                  (and cuerpo
                       (cons (crea-abstraccion (car tras-lambda) (car cuerpo))
                             (cdr cuerpo)))))))))

; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-y-resto fs)
  (let ((tras-abre (despues-de #\( fs)))
    (and tras-abre
         (let ((operador (termino-y-resto tras-abre)))
           (and operador
                (let ((operando (termino-y-resto (cdr operador))))
                  (and operando
                       (let ((tras-cierra (despues-de #\) (cdr operando))))
                         (and tras-cierra
                              (cons (crea-aplicacion (car operador) (car operando))
                                    tras-cierra))))))))))

; firma: cadena -> (o-falso termino)
(define (termino-de-texto texto)
  (let ((fs (fichas texto)))
    (and fs
         (let ((leido (termino-y-resto fs)))
           (and leido
                (null? (cdr leido))
                (car leido))))))

; firma: cadena -> booleano
(define (texto-valido? texto)
  (not (not (termino-de-texto texto))))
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
(probar "una variable" (termino-de-texto "x") 'x)
(probar "una variable con cifras" (termino-de-texto "x1") 'x1)
(probar "la identidad" (termino-de-texto "λx.x") '(λ x x))
(probar "una abstracción" (termino-de-texto "λx.(x y)") '(λ x (x y)))
(probar "una aplicación de abstracciones" (termino-de-texto "(λx.x λy.y)") '((λ x x) (λ y y)))
(probar "dos veces" (termino-de-texto "λf.λx.(f (f x))") '(λ f (λ x (f (f x)))))
(probar "una aplicación cuyo operador es una aplicación"
        (termino-de-texto "((λx.λy.x a) b)") '(((λ x (λ y x)) a) b))
(probar "aplicaciones dentro de una aplicación" (termino-de-texto "((a b) (c d))") '((a b) (c d)))
(probar "el cuerpo llega hasta donde termina su término"
        (termino-de-texto "(λx.x y)") '((λ x x) y))
(probar "espacios de más" (termino-de-texto "  λ x . ( x   y ) ") '(λ x (x y)))
(probar "Ω" (termino-de-texto "(λx.(x x) λx.(x x))") '((λ x (x x)) (λ x (x x))))
(probar "tres términos entre paréntesis" (termino-de-texto "(x y z)") #f)
(probar "un punto en lugar de una λ" (termino-de-texto "λx.y.(x y)") #f)
(probar "dos parámetros entre paréntesis" (termino-de-texto "λ(x y).x") #f)
(probar "una aplicación sin paréntesis" (termino-de-texto "λx.x x") #f)
(probar "paréntesis alrededor de una abstracción" (termino-de-texto "(λx.(x x))") #f)
(probar "un paréntesis sin cerrar" (termino-de-texto "(x y") #f)
(probar "un paréntesis sin cerrar, adentro" (termino-de-texto "λx.((x y) z") #f)
(probar "una λ sin punto" (termino-de-texto "λx(x y)") #f)
(probar "una λ sin nombre" (termino-de-texto "λ.x") #f)
(probar "dos λ seguidas" (termino-de-texto "λλx.x") #f)
(probar "un punto sin cuerpo" (termino-de-texto "λx.") #f)
(probar "fichas que sobran" (termino-de-texto "(x y))") #f)
(probar "dos variables sin paréntesis" (termino-de-texto "x y") #f)
(probar "un paréntesis que cierra solo" (termino-de-texto ")") #f)
(probar "un punto solo" (termino-de-texto ".") #f)
(probar "paréntesis vacíos" (termino-de-texto "()") #f)
(probar "un término solo entre paréntesis" (termino-de-texto "(x)") #f)
(probar "el texto vacío" (termino-de-texto "") #f)
(probar "un carácter que no va" (termino-de-texto "λx.(x+y)") #f)
(probar "la barra no es λ" (termino-de-texto "\\x.x") #f)
(probar "texto-valido? de un término" (texto-valido? "λx.(x y)") #t)
(probar "texto-valido? de una variable" (texto-valido? "x") #t)
(probar "texto-valido? de tres términos" (texto-valido? "(x y z)") #f)
(probar "texto-valido? del texto vacío" (texto-valido? "") #f)
(probar "texto-valido? de un carácter que no va" (texto-valido? "λx.x!") #f)
(probar "ida y vuelta: terminos-de-catedra"
        (map (lambda (t) (termino-de-texto (texto-del-termino t))) terminos-de-catedra)
        terminos-de-catedra)
(probar "ida y vuelta: terminos-codificados"
        (map (lambda (t) (termino-de-texto (texto-del-termino t))) terminos-codificados)
        terminos-codificados)
(probar "ida y vuelta: terminos-ocultos"
        (map (lambda (t) (termino-de-texto (texto-del-termino t))) terminos-ocultos)
        terminos-ocultos)
