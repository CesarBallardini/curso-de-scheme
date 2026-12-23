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

; La convención de la mayoría de los libros escribe menos paréntesis:
; - la aplicación no lleva paréntesis y asocia a izquierda: f a b es
;   ((f a) b), y f (a b) es (f (a b));
; - el cuerpo de una λ llega hasta el final: λx.x y es λx.(x y); una λ
;   que no está al final va entre paréntesis: (λx.x) y.
; A. texto-convencional: el texto de un término con la convención, sin
;    paréntesis de más; las partes de una aplicación van separadas por
;    un espacio, y cada λ se escribe sola (λx.λy.x, no λx y.x).
;    (texto-convencional '((λ x x) (λ y y)))  ; ⇒ "(λx.x) λy.y"
;    (texto-convencional '((f (λ x x)) y))    ; ⇒ "f (λx.x) y"
; B. termino-de-texto-convencional: el término de un texto escrito con
;    la convención, o #f. La gramática:
;      termino     = abstraccion | atomo { atomo } [ abstraccion ]
;      abstraccion = λ variable . termino
;      atomo       = variable | ( termino )
;    donde los átomos y la abstracción del final se aplican de izquierda
;    a derecha.
;    (termino-de-texto-convencional "λx.x y")   ; ⇒ (λ x (x y))
;    (termino-de-texto-convencional "f a λx.x") ; ⇒ ((f a) (λ x x))

; firma: termino -> cadena
(define (texto-convencional t)
  ...)

; firma: cadena -> (o-falso termino)
(define (termino-de-texto-convencional texto)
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

; A. Si un término necesita paréntesis depende de lo que lo sigue: una λ
; que no está al final se los pone, porque su cuerpo se comería lo que
; viene después. al-final? dice si nada sigue al término hasta el final
; del texto o del paréntesis que lo encierra.
; firma: termino booleano -> cadena
(define (escrito t al-final?)
  (cond ((variable? t) (symbol->string t))
        ((abstraccion? t)
         (let ((sin-parentesis
                (string-append "λ" (symbol->string (parametro-de t)) "."
                               (escrito (cuerpo-de t) #t))))
           (if al-final?
               sin-parentesis
               (string-append "(" sin-parentesis ")"))))
        (else
         (string-append
          (escrito (operador-de t) #f)
          " "
          (if (aplicacion? (operando-de t))
              (string-append "(" (escrito (operando-de t) #t) ")")
              (escrito (operando-de t) al-final?))))))

; firma: termino -> cadena
(define (texto-convencional t)
  (escrito t #t))

; B. Una función por categoría de la gramática.
; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (termino-y-resto fs)
  (cond ((null? fs) #f)
        ((eq? (car fs) 'λ) (abstraccion-y-resto fs))
        (else
         (let ((primero (atomo-y-resto fs)))
           (if primero
               (aplicados-y-resto (car primero) (cdr primero))
               #f)))))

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

; { atomo } [ abstraccion ]: leido es el término armado hasta ahora; cada
; átomo que sigue lo vuelve el operador de una aplicación nueva, y una λ
; se lleva todo lo que queda.
; firma: termino (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (aplicados-y-resto leido fs)
  (cond ((and (pair? fs) (eq? (car fs) 'λ))
         (let ((abstraccion (abstraccion-y-resto fs)))
           (if abstraccion
               (cons (crea-aplicacion leido (car abstraccion))
                     (cdr abstraccion))
               #f)))
        ((and (pair? fs) (or (variable? (car fs)) (eqv? (car fs) #\()))
         (let ((siguiente (atomo-y-resto fs)))
           (if siguiente
               (aplicados-y-resto (crea-aplicacion leido (car siguiente))
                                  (cdr siguiente))
               #f)))
        (else (cons leido fs))))

; firma: (lista-de ficha) -> (o-falso (par-de termino (lista-de ficha)))
(define (atomo-y-resto fs)
  (cond ((null? fs) #f)
        ((variable? (car fs)) (cons (crea-variable (car fs)) (cdr fs)))
        ((eqv? (car fs) #\()
         (let ((adentro (termino-y-resto (cdr fs))))
           (if (and adentro
                    (pair? (cdr adentro))
                    (eqv? (cadr adentro) #\)))
               (cons (car adentro) (cddr adentro))
               #f)))
        (else #f)))

; firma: cadena -> (o-falso termino)
(define (termino-de-texto-convencional texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-y-resto fs)))
          (if (and leido (null? (cdr leido)))
              (car leido)
              #f))
        #f)))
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
    (λ punto (λ abre (abre punto)))))
(probar "texto de una variable" (texto-convencional 'x) "x")
(probar "texto: el cuerpo llega hasta el final" (texto-convencional '(λ x (x y))) "λx.x y")
(probar "texto: una λ que no está al final" (texto-convencional '((λ x x) (λ y y))) "(λx.x) λy.y")
(probar "texto de dos veces" (texto-convencional '(λ f (λ x (f (f x))))) "λf.λx.f (f x)")
(probar "texto de Ω" (texto-convencional '((λ x (x x)) (λ x (x x)))) "(λx.x x) λx.x x")
(probar "texto: la aplicación asocia a izquierda"
        (texto-convencional '(((λ x (λ y x)) a) b)) "(λx.λy.x) a b")
(probar "texto: una λ en medio" (texto-convencional '((f (λ x x)) y)) "f (λx.x) y")
(probar "texto: un operando que es una aplicación" (texto-convencional '(f (a b))) "f (a b)")
(probar "texto: un operador que es una λ, dentro de una λ"
        (texto-convencional '(λ x ((λ y y) x))) "λx.(λy.y) x")
(probar "texto: una λ al final de una aplicación" (texto-convencional '((x y) (λ z z))) "x y λz.z")
(probar "texto: un operando que es una aplicación de una λ"
        (texto-convencional '((λ x x) ((λ y y) z))) "(λx.x) ((λy.y) z)")
(probar "texto: una λ al final, dentro de un operando"
        (texto-convencional '((f (g (λ x x))) y)) "f (g λx.x) y")
(probar "leer una variable" (termino-de-texto-convencional "x") 'x)
(probar "leer: el cuerpo llega hasta el final" (termino-de-texto-convencional "λx.x y") '(λ x (x y)))
(probar "leer: la aplicación asocia a izquierda" (termino-de-texto-convencional "f a b") '((f a) b))
(probar "leer: un operando entre paréntesis" (termino-de-texto-convencional "f (a b)") '(f (a b)))
(probar "leer: una λ entre paréntesis" (termino-de-texto-convencional "(λx.x) y") '((λ x x) y))
(probar "leer: una λ al final" (termino-de-texto-convencional "f a λx.x") '((f a) (λ x x)))
(probar "leer Ω" (termino-de-texto-convencional "(λx.x x) λx.x x") '((λ x (x x)) (λ x (x x))))
(probar "leer: una λ en medio" (termino-de-texto-convencional "f (λx.x) y") '((f (λ x x)) y))
(probar "leer el texto vacío" (termino-de-texto-convencional "") #f)
(probar "leer un punto sin cuerpo" (termino-de-texto-convencional "λx.") #f)
(probar "leer un paréntesis sin cerrar" (termino-de-texto-convencional "f (a b") #f)
(probar "leer un paréntesis de más" (termino-de-texto-convencional "f a)") #f)
(probar "leer paréntesis vacíos" (termino-de-texto-convencional "()") #f)
(probar "leer una λ sin nombre" (termino-de-texto-convencional "λ.x") #f)
(probar "leer un carácter que no va" (termino-de-texto-convencional "f + a") #f)
(probar "ida y vuelta: terminos-de-catedra"
        (map (lambda (t) (termino-de-texto-convencional (texto-convencional t))) terminos-de-catedra)
        terminos-de-catedra)
(probar "ida y vuelta: terminos-codificados"
        (map (lambda (t) (termino-de-texto-convencional (texto-convencional t))) terminos-codificados)
        terminos-codificados)
(probar "ida y vuelta: terminos-ocultos"
        (map (lambda (t) (termino-de-texto-convencional (texto-convencional t))) terminos-ocultos)
        terminos-ocultos)
