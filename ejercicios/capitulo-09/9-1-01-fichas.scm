; fuentes: —
;;; propuesto
; Las categorías de los caracteres y el lector de nombres (ejemplo
; 9-1-gramatica, dados).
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

; fichas: la lista de las fichas de un texto, o #f si el texto tiene un
; carácter que no es λ, un punto, un paréntesis, una letra, una cifra
; dentro de un nombre ni un espacio. Las fichas son:
; - el símbolo λ, por el carácter λ;
; - los caracteres #\. #\( y #\), tal cual;
; - cada nombre, como símbolo: una letra seguida de letras y cifras.
; Los espacios separan los nombres y no dan ninguna ficha.
;    (fichas "λx.(x y)")         ; ⇒ (λ x #\. #\( x y #\))
;    (fichas " ( suma1  x ) ")   ; ⇒ (#\( suma1 x #\))
;    (fichas "λx.(x+y)")         ; ⇒ #f
; firma: cadena -> (o-falso (lista-de ficha))
(define (fichas texto)
  ...)
;;; solucion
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

; Un carácter que se copia como ficha: el punto y los paréntesis.
; firma: caracter -> booleano
(define (puntuacion? c)
  (or (char=? c #\.) (char=? c #\() (char=? c #\))))

; La ficha f delante de las del resto, salvo que el resto haya fallado:
; un #f de cualquier lugar del texto llega hasta la respuesta.
; firma: ficha (o-falso (lista-de ficha)) -> (o-falso (lista-de ficha))
(define (agregada f resto)
  (if resto
      (cons f resto)
      #f))

; Un caso por clase de carácter; el primero de la lista decide cuál.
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
;;; alternativa con-case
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

; case compara con eqv?, que sirve para los caracteres (sección 1.6): una
; cláusula por carácter conocido, y else para los nombres y los errores.
; firma: (lista-de caracter) -> (o-falso (lista-de ficha))
(define (fichas-de-caracteres cs)
  (if (null? cs)
      '()
      (let ((c (car cs))
            (resto (cdr cs)))
        (case c
          ((#\space) (fichas-de-caracteres resto))
          ((#\λ) (let ((siguientes (fichas-de-caracteres resto)))
                   (and siguientes (cons 'λ siguientes))))
          ((#\. #\( #\)) (let ((siguientes (fichas-de-caracteres resto)))
                           (and siguientes (cons c siguientes))))
          (else
           (let ((leido (nombre-y-resto cs)))
             (and leido
                  (let ((siguientes (fichas-de-caracteres (cdr leido))))
                    (and siguientes (cons (car leido) siguientes))))))))))

; firma: cadena -> (o-falso (lista-de ficha))
(define (fichas texto)
  (fichas-de-caracteres (string->list texto)))
;;; alternativa nombre-en-acumulador
; firma: caracter -> booleano
(define (letra? c)
  (and (char<=? #\a c) (char<=? c #\z)))
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; Un solo recorrido, sin nombre-y-resto: el acumulador guarda, al revés,
; los caracteres del nombre que se está leyendo ('() si no hay ninguno).
; Cuando llega un carácter que no sigue un nombre, el nombre se cierra.
; firma: (lista-de caracter) (o-falso (lista-de ficha)) -> (o-falso (lista-de ficha))
(define (con-nombre nombre fs)
  (if (null? nombre)
      fs
      (and fs
           (cons (string->symbol (list->string (reverse nombre))) fs))))

; firma: (lista-de caracter) (lista-de caracter) -> (o-falso (lista-de ficha))
(define (fichas-leyendo cs nombre)
  (cond ((null? cs) (con-nombre nombre '()))
        ((or (letra? (car cs))
             (and (cifra? (car cs)) (pair? nombre)))
         (fichas-leyendo (cdr cs) (cons (car cs) nombre)))
        ((char=? (car cs) #\space)
         (con-nombre nombre (fichas-leyendo (cdr cs) '())))
        ((char=? (car cs) #\λ)
         (con-nombre nombre
                     (let ((siguientes (fichas-leyendo (cdr cs) '())))
                       (and siguientes (cons 'λ siguientes)))))
        ((or (char=? (car cs) #\.) (char=? (car cs) #\() (char=? (car cs) #\)))
         (con-nombre nombre
                     (let ((siguientes (fichas-leyendo (cdr cs) '())))
                       (and siguientes (cons (car cs) siguientes)))))
        (else #f)))

; firma: cadena -> (o-falso (lista-de ficha))
(define (fichas texto)
  (fichas-leyendo (string->list texto) '()))
;;; pruebas
; El texto de un término en la notación de la cátedra (ejemplo
; 6-4-terminos), para leer las colecciones del capítulo.
(define (texto-del-termino t)
  (cond ((symbol? t) (symbol->string t))
        ((eq? (car t) 'λ)
         (string-append "λ" (symbol->string (cadr t))
                        "." (texto-del-termino (caddr t))))
        (else
         (string-append "(" (texto-del-termino (car t))
                        " " (texto-del-termino (cadr t)) ")"))))
; Una copia de la solución, para comparar sobre las colecciones.
(define (fichas-de-referencia texto)
  (letrec ((letra-ref? (lambda (c) (and (char<=? #\a c) (char<=? c #\z))))
           (cifra-ref? (lambda (c) (and (char<=? #\0 c) (char<=? c #\9))))
           (nombre-ref (lambda (cs leidos)
                         (if (and (pair? cs) (or (letra-ref? (car cs)) (cifra-ref? (car cs))))
                             (nombre-ref (cdr cs) (cons (car cs) leidos))
                             (cons (string->symbol (list->string (reverse leidos))) cs))))
           (de (lambda (cs)
                 (cond ((null? cs) '())
                       ((char=? (car cs) #\space) (de (cdr cs)))
                       ((char=? (car cs) #\λ) (let ((r (de (cdr cs)))) (and r (cons 'λ r))))
                       ((memv (car cs) '(#\. #\( #\))) (let ((r (de (cdr cs)))) (and r (cons (car cs) r))))
                       ((letra-ref? (car cs))
                        (let* ((p (nombre-ref (cdr cs) (list (car cs))))
                               (r (de (cdr p))))
                          (and r (cons (car p) r))))
                       (else #f)))))
    (de (string->list texto))))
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
(probar "una variable" (fichas "x") '(x))
(probar "la identidad" (fichas "λx.x") '(λ x #\. x))
(probar "una abstracción con una aplicación" (fichas "λx.(x y)") '(λ x #\. #\( x y #\)))
(probar "la λ es el símbolo λ" (symbol? (car (fichas "λx.x"))) #t)
(probar "el punto es un carácter" (char? (caddr (fichas "λx.x"))) #t)
(probar "espacios de más" (fichas "  λ x . ( x   y )  ") '(λ x #\. #\( x y #\)))
(probar "espacios de menos" (fichas "(λx.x λy.y)") '(#\( λ x #\. x λ y #\. y #\)))
(probar "dos veces" (fichas "λf.λx.(f (f x))")
        '(λ f #\. λ x #\. #\( f #\( f x #\) #\)))
(probar "nombres de varias letras y con cifras" (fichas " ( suma1  x ) ") '(#\( suma1 x #\)))
(probar "un nombre de dos letras" (fichas "xy") '(xy))
(probar "dos nombres de una letra" (fichas "x y") '(x y))
(probar "una cifra en medio de un nombre" (fichas "a1b2") '(a1b2))
(probar "fichas no mira la gramática" (fichas ")(.x") '(#\) #\( #\. x))
(probar "el texto vacío" (fichas "") '())
(probar "solo espacios" (fichas "   ") '())
(probar "un + no es una ficha" (fichas "λx.(x+y)") #f)
(probar "la barra no es λ en este lector" (fichas "\\x.x") #f)
(probar "un nombre no empieza con una cifra" (fichas "λx.1") #f)
(probar "una coma" (fichas "(x,y)") #f)
(probar "el carácter ilegal al final" (fichas "λx.x;") #f)
(probar "el carácter ilegal al principio" (fichas "=λx.x") #f)
(probar "los textos de terminos-de-catedra"
        (map (lambda (t) (fichas (texto-del-termino t))) terminos-de-catedra)
        (map (lambda (t) (fichas-de-referencia (texto-del-termino t))) terminos-de-catedra))
(probar "los textos de terminos-codificados"
        (map (lambda (t) (fichas (texto-del-termino t))) terminos-codificados)
        (map (lambda (t) (fichas-de-referencia (texto-del-termino t))) terminos-codificados))
(probar "los textos de terminos-ocultos"
        (map (lambda (t) (fichas (texto-del-termino t))) terminos-ocultos)
        (map (lambda (t) (fichas-de-referencia (texto-del-termino t))) terminos-ocultos))
