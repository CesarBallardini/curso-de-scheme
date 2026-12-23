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

; termino-de-texto-abreviado: el término de un texto que puede usar dos
; abreviaturas de los libros, o #f si no es un término:
; - varios parámetros: λx y.M es λx.λy.M;
; - una aplicación de varios términos: (M N P) es ((M N) P), y así con
;   más términos: la aplicación asocia a izquierda.
;   termino     = variable | abstraccion | aplicacion
;   abstraccion = λ variable { variable } . termino
;   aplicacion  = ( termino termino { termino } )
; Los textos sin abreviar se siguen leyendo igual.
;    (termino-de-texto-abreviado "λx y.(x y)")  ; ⇒ (λ x (λ y (x y)))
;    (termino-de-texto-abreviado "(f a b)")     ; ⇒ ((f a) b)
;    (termino-de-texto-abreviado "(f)")         ; ⇒ #f
; firma: cadena -> (o-falso termino)
(define (termino-de-texto-abreviado texto)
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

; { variable }: los nombres que siguen, hasta la primera ficha que no es
; un nombre. Como toda repetición, nunca falla.
; firma: (lista-de ficha) -> (par-de (lista-de simbolo) (lista-de ficha))
(define (nombres-y-resto fs)
  (if (and (pair? fs) (variable? (car fs)))
      (let ((siguientes (nombres-y-resto (cdr fs))))
        (cons (cons (car fs) (car siguientes))
              (cdr siguientes)))
      (cons '() fs)))

; { termino } dentro de una aplicación: los términos que siguen, hasta el
; paréntesis que cierra (que queda en el resto) o el final. Falla si uno
; de ellos no se puede leer.
; firma: (lista-de ficha) -> (o-falso (par-de (lista-de termino) (lista-de ficha)))
(define (terminos-y-resto fs)
  (if (or (null? fs) (eqv? (car fs) #\)))
      (cons '() fs)
      (let ((primero (termino-abreviado-y-resto fs)))
        (if primero
            (let ((siguientes (terminos-y-resto (cdr primero))))
              (if siguientes
                  (cons (cons (car primero) (car siguientes))
                        (cdr siguientes))
                  #f))
            #f))))

; Una λ por parámetro, la primera afuera: λx y z.M es λx.λy.λz.M.
; firma: (lista-de simbolo) termino -> termino
(define (abstracciones parametros cuerpo)
  (if (null? parametros)
      cuerpo
      (crea-abstraccion (car parametros)
                        (abstracciones (cdr parametros) cuerpo))))

; La aplicación asocia a izquierda: (M N P) es ((M N) P). El operador
; crece con cada operando, como el acumulador de la sección 3.7.
; firma: termino (lista-de termino) -> termino
(define (aplicaciones operador operandos)
  (if (null? operandos)
      operador
      (aplicaciones (crea-aplicacion operador (car operandos))
                    (cdr operandos))))

; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-abreviado-y-resto fs)
  (cond ((null? fs) #f)
        ((eq? (car fs) 'λ) (abstraccion-abreviada-y-resto fs))
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\() (aplicacion-abreviada-y-resto fs))
        (else #f)))

; Después de la λ, uno o más nombres y un punto.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-abreviada-y-resto fs)
  (let ((leidos (nombres-y-resto (cdr fs))))
    (if (and (pair? (car leidos))
             (pair? (cdr leidos))
             (eqv? (cadr leidos) #\.))
        (let ((cuerpo (termino-abreviado-y-resto (cddr leidos))))
          (if cuerpo
              (cons (abstracciones (car leidos) (car cuerpo))
                    (cdr cuerpo))
              #f))
        #f)))

; Después del paréntesis, dos o más términos y el paréntesis que cierra.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-abreviada-y-resto fs)
  (let ((leidos (terminos-y-resto (cdr fs))))
    (if (and leidos
             (pair? (car leidos))
             (pair? (cdr (car leidos)))
             (pair? (cdr leidos))
             (eqv? (cadr leidos) #\)))
        (cons (aplicaciones (car (car leidos)) (cdr (car leidos)))
              (cddr leidos))
        #f)))

; firma: cadena -> (o-falso termino)
(define (termino-de-texto-abreviado texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-abreviado-y-resto fs)))
          (if (and leido (null? (cdr leido)))
              (car leido)
              #f))
        #f)))
;;; alternativa con-plegados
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

; { variable }: los nombres que siguen, hasta la primera ficha que no es
; un nombre. Como toda repetición, nunca falla.
; firma: (lista-de ficha) -> (par-de (lista-de simbolo) (lista-de ficha))
(define (nombres-y-resto fs)
  (if (and (pair? fs) (variable? (car fs)))
      (let ((siguientes (nombres-y-resto (cdr fs))))
        (cons (cons (car fs) (car siguientes))
              (cdr siguientes)))
      (cons '() fs)))

; { termino } dentro de una aplicación: los términos que siguen, hasta el
; paréntesis que cierra (que queda en el resto) o el final. Falla si uno
; de ellos no se puede leer.
; firma: (lista-de ficha) -> (o-falso (par-de (lista-de termino) (lista-de ficha)))
(define (terminos-y-resto fs)
  (if (or (null? fs) (eqv? (car fs) #\)))
      (cons '() fs)
      (let ((primero (termino-abreviado-y-resto fs)))
        (if primero
            (let ((siguientes (terminos-y-resto (cdr primero))))
              (if siguientes
                  (cons (cons (car primero) (car siguientes))
                        (cdr siguientes))
                  #f))
            #f))))

; Los plegados de la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; Las λ se arman desde la derecha, desde el cuerpo hacia afuera: un
; plegado a derecha con crea-abstraccion.
; firma: (lista-de simbolo) termino -> termino
(define (abstracciones parametros cuerpo)
  (plegar-derecha crea-abstraccion cuerpo parametros))

; Las aplicaciones, desde la izquierda: un plegado a izquierda con
; crea-aplicacion, que recibe primero lo armado y después el operando.
; firma: termino (lista-de termino) -> termino
(define (aplicaciones operador operandos)
  (plegar-izquierda crea-aplicacion operador operandos))

; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-abreviado-y-resto fs)
  (cond ((null? fs) #f)
        ((eq? (car fs) 'λ) (abstraccion-abreviada-y-resto fs))
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\() (aplicacion-abreviada-y-resto fs))
        (else #f)))

; Después de la λ, uno o más nombres y un punto.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (abstraccion-abreviada-y-resto fs)
  (let ((leidos (nombres-y-resto (cdr fs))))
    (if (and (pair? (car leidos))
             (pair? (cdr leidos))
             (eqv? (cadr leidos) #\.))
        (let ((cuerpo (termino-abreviado-y-resto (cddr leidos))))
          (if cuerpo
              (cons (abstracciones (car leidos) (car cuerpo))
                    (cdr cuerpo))
              #f))
        #f)))

; Después del paréntesis, dos o más términos y el paréntesis que cierra.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicacion-abreviada-y-resto fs)
  (let ((leidos (terminos-y-resto (cdr fs))))
    (if (and leidos
             (pair? (car leidos))
             (pair? (cdr (car leidos)))
             (pair? (cdr leidos))
             (eqv? (cadr leidos) #\)))
        (cons (aplicaciones (car (car leidos)) (cdr (car leidos)))
              (cddr leidos))
        #f)))

; firma: cadena -> (o-falso termino)
(define (termino-de-texto-abreviado texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-abreviado-y-resto fs)))
          (if (and leido (null? (cdr leido)))
              (car leido)
              #f))
        #f)))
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
(probar "dos parámetros" (termino-de-texto-abreviado "λx y.(x y)") '(λ x (λ y (x y))))
(probar "dos veces, con dos parámetros"
        (termino-de-texto-abreviado "λf x.(f (f x))") '(λ f (λ x (f (f x)))))
(probar "tres parámetros y una aplicación de tres"
        (termino-de-texto-abreviado "λa b s.(s a b)") '(λ a (λ b (λ s ((s a) b)))))
(probar "una aplicación de tres" (termino-de-texto-abreviado "(f a b)") '((f a) b))
(probar "una aplicación de cuatro" (termino-de-texto-abreviado "(f a b c)") '(((f a) b) c))
(probar "una abstracción aplicada a dos"
        (termino-de-texto-abreviado "(λx y.x a b)") '(((λ x (λ y x)) a) b))
(probar "la suma de Church abreviada"
        (termino-de-texto-abreviado "λm n f x.(m f (n f x))")
        '(λ m (λ n (λ f (λ x ((m f) ((n f) x)))))))
(probar "una aplicación de tres dentro de otra"
        (termino-de-texto-abreviado "(f (g a b) c)") '((f ((g a) b)) c))
(probar "abreviada y sin abreviar, mezcladas"
        (termino-de-texto-abreviado "λx.λy z.(x y z)") '(λ x (λ y (λ z ((x y) z)))))
(probar "con espacios de más" (termino-de-texto-abreviado " ( f  a  b ) ") '((f a) b))
(probar "sin abreviar: una variable" (termino-de-texto-abreviado "x") 'x)
(probar "sin abreviar: una aplicación" (termino-de-texto-abreviado "(x y)") '(x y))
(probar "un término solo entre paréntesis" (termino-de-texto-abreviado "(f)") #f)
(probar "paréntesis vacíos" (termino-de-texto-abreviado "()") #f)
(probar "una λ sin parámetros" (termino-de-texto-abreviado "λ.x") #f)
(probar "parámetros sin punto" (termino-de-texto-abreviado "λx y") #f)
(probar "una aplicación sin cerrar" (termino-de-texto-abreviado "(f a b") #f)
(probar "fichas que sobran" (termino-de-texto-abreviado "λx y.x z") #f)
(probar "dos variables sin paréntesis" (termino-de-texto-abreviado "x y") #f)
(probar "el texto vacío" (termino-de-texto-abreviado "") #f)
(probar "un carácter que no va" (termino-de-texto-abreviado "(f a, b)") #f)
(probar "sin abreviar: terminos-de-catedra"
        (map (lambda (t) (termino-de-texto-abreviado (texto-del-termino t))) terminos-de-catedra)
        terminos-de-catedra)
(probar "sin abreviar: terminos-codificados"
        (map (lambda (t) (termino-de-texto-abreviado (texto-del-termino t))) terminos-codificados)
        terminos-codificados)
(probar "sin abreviar: terminos-ocultos"
        (map (lambda (t) (termino-de-texto-abreviado (texto-del-termino t))) terminos-ocultos)
        terminos-ocultos)
