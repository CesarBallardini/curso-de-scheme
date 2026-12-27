; fuentes: HtDP2e-ej-255, HtDP2e-ej-239, HtDP2e-ej-240, HtDP2e-ej-241, HtDP2e-ej-242
;;; propuesto
; D. Una lista no vacía de números es (list n), o (cons n l), con n un
;    número y l una lista no vacía de números. La de booleanos es igual,
;    con booleanos. Las dos definiciones, escritas como predicados que
;    reciben un dato cualquiera, están abajo. Escribir lista-no-vacia-de?,
;    que recibe además el predicado de la clase de los elementos, y
;    reescribir las dos como casos particulares.
; E. Un dato en capas de cadenas es una cadena, o una capa que envuelve
;    otro dato en capas de cadenas; el de números, igual con números. Una
;    capa es el registro (capa contenido). Escribir en-capas?, que recibe
;    el predicado de la clase de la base, y cadena-en-capas? y
;    numero-en-capas? como casos particulares.
; F. sufijo-que-empieza-con: el sufijo de l que empieza en la primera
;    aparición de x (comparando con equal?), o #f si x no está.
; (lista-no-vacia-de? symbol? '(a b))                  ; ⇒ #t
; (en-capas? string? (crea-capa (crea-capa "hola")))   ; ⇒ #t
; (sufijo-que-empieza-con 'c '(a b c d c))             ; ⇒ (c d c)

; firma: a -> booleano
(define (lista-no-vacia-de-numeros? x)
  (and (pair? x)
       (number? (car x))
       (or (null? (cdr x))
           (lista-no-vacia-de-numeros? (cdr x)))))

; firma: a -> booleano
(define (lista-no-vacia-de-booleanos? x)
  (and (pair? x)
       (boolean? (car x))
       (or (null? (cdr x))
           (lista-no-vacia-de-booleanos? (cdr x)))))

; firma: (a -> booleano) a -> booleano
(define (lista-no-vacia-de? elemento? x)
  ...)

; firma: a -> booleano
(define (lista-no-vacia-de-numeros? x)
  ...)

; firma: a -> booleano
(define (lista-no-vacia-de-booleanos? x)
  ...)

; La capa, un registro de la sección 4.1.
; firma: (capas-de a) -> (capas-de a)
(define (crea-capa contenido)
  (list 'capa contenido))

; firma: a -> booleano
(define (capa? x)
  (and (pair? x) (eq? (car x) 'capa)))

; firma: (capas-de a) -> (capas-de a)
(define (capa-contenido c)
  (cadr c))

; firma: (a -> booleano) a -> booleano
(define (en-capas? base? x)
  ...)

; firma: a -> booleano
(define (cadena-en-capas? x)
  ...)

; firma: a -> booleano
(define (numero-en-capas? x)
  ...)

; firma: a (lista-de a) -> (o-falso (lista-de a))
(define (sufijo-que-empieza-con x l)
  ...)
;;; solucion
; Lo único que cambia entre las dos versiones concretas es la pregunta
; sobre el primer elemento: number? o boolean?. Pasa a ser el parámetro
; elemento?, que también va en la llamada recursiva.
; firma: (a -> booleano) a -> booleano
(define (lista-no-vacia-de? elemento? x)
  (and (pair? x)
       (elemento? (car x))
       (or (null? (cdr x))
           (lista-no-vacia-de? elemento? (cdr x)))))

; firma: a -> booleano
(define (lista-no-vacia-de-numeros? x)
  (lista-no-vacia-de? number? x))

; firma: a -> booleano
(define (lista-no-vacia-de-booleanos? x)
  (lista-no-vacia-de? boolean? x))

; firma: (capas-de a) -> (capas-de a)
(define (crea-capa contenido)
  (list 'capa contenido))

; firma: a -> booleano
(define (capa? x)
  (and (pair? x) (eq? (car x) 'capa)))

; firma: (capas-de a) -> (capas-de a)
(define (capa-contenido c)
  (cadr c))

; Dos cláusulas, como la definición: una base, o una capa cuyo contenido
; está en capas.
; firma: (a -> booleano) a -> booleano
(define (en-capas? base? x)
  (or (base? x)
      (and (capa? x)
           (en-capas? base? (capa-contenido x)))))

; firma: a -> booleano
(define (cadena-en-capas? x)
  (en-capas? string? x))

; firma: a -> booleano
(define (numero-en-capas? x)
  (en-capas? number? x))

; firma: a (lista-de a) -> (o-falso (lista-de a))
(define (sufijo-que-empieza-con x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) l)
        (else (sufijo-que-empieza-con x (cdr l)))))
;;; alternativa con-member
; member, de R5RS, devuelve justamente el sufijo que empieza con x, o #f.
; firma: (a -> booleano) a -> booleano
(define (lista-no-vacia-de? elemento? x)
  (and (pair? x)
       (elemento? (car x))
       (or (null? (cdr x))
           (lista-no-vacia-de? elemento? (cdr x)))))

; firma: a -> booleano
(define (lista-no-vacia-de-numeros? x)
  (lista-no-vacia-de? number? x))

; firma: a -> booleano
(define (lista-no-vacia-de-booleanos? x)
  (lista-no-vacia-de? boolean? x))

; firma: (capas-de a) -> (capas-de a)
(define (crea-capa contenido)
  (list 'capa contenido))

; firma: a -> booleano
(define (capa? x)
  (and (pair? x) (eq? (car x) 'capa)))

; firma: (capas-de a) -> (capas-de a)
(define (capa-contenido c)
  (cadr c))

; Con cond, una pregunta por cláusula de la definición.
; firma: (a -> booleano) a -> booleano
(define (en-capas? base? x)
  (cond ((base? x) #t)
        ((capa? x) (en-capas? base? (capa-contenido x)))
        (else #f)))

; firma: a -> booleano
(define (cadena-en-capas? x)
  (en-capas? string? x))

; firma: a -> booleano
(define (numero-en-capas? x)
  (en-capas? number? x))

; firma: a (lista-de a) -> (o-falso (lista-de a))
(define (sufijo-que-empieza-con x l)
  (member x l))
;;; pruebas
(probar "D: números" (lista-no-vacia-de? number? '(3 1/2 -4)) #t)
(probar "D: un solo elemento" (lista-no-vacia-de? string? '("sol")) #t)
(probar "D: la vacía no" (lista-no-vacia-de? number? '()) #f)
(probar "D: un elemento de otra clase" (lista-no-vacia-de? number? '(3 a 4)) #f)
(probar "D: un símbolo no es una lista" (lista-no-vacia-de? symbol? 'a) #f)
(probar "D: una lista impropia no" (lista-no-vacia-de? number? '(1 . 2)) #f)
(probar "D: con una lambda" (lista-no-vacia-de? (lambda (x) (and (number? x) (> x 0))) '(1 2 -3)) #f)
(probar "D: de números" (lista-no-vacia-de-numeros? '(8 0)) #t)
(probar "D: de números, con un booleano" (lista-no-vacia-de-numeros? '(8 #t)) #f)
(probar "D: de booleanos" (lista-no-vacia-de-booleanos? '(#t #f #f)) #t)
(probar "D: de booleanos, la vacía" (lista-no-vacia-de-booleanos? '()) #f)
(probar "E: una base" (en-capas? string? "hola") #t)
(probar "E: dos capas" (en-capas? string? (crea-capa (crea-capa "hola"))) #t)
(probar "E: la base de otra clase" (en-capas? string? (crea-capa (crea-capa 5))) #f)
(probar "E: números" (en-capas? number? (crea-capa 5)) #t)
(probar "E: con symbol?" (en-capas? symbol? (crea-capa 'x)) #t)
(probar "E: la vacía no es un número" (en-capas? number? '()) #f)
(probar "E: de cadenas" (cadena-en-capas? (crea-capa "a")) #t)
(probar "E: de números, con una cadena" (numero-en-capas? (crea-capa "a")) #f)
(probar "E: de números, sin capas" (numero-en-capas? 7) #t)
(probar "F: la primera aparición" (sufijo-que-empieza-con 'c '(a b c d c)) '(c d c))
(probar "F: no está" (sufijo-que-empieza-con 'z '(a b)) #f)
(probar "F: la vacía" (sufijo-que-empieza-con 'a '()) #f)
(probar "F: el último" (sufijo-que-empieza-con 3 '(1 2 3)) '(3))
(probar "F: compara con equal?" (sufijo-que-empieza-con (list 1 2) '((0) (1 2) (3))) '((1 2) (3)))
(probar "F: buscar #f" (sufijo-que-empieza-con #f '(1 #f 2)) '(#f 2))
;;; escribir
; Cada firma o clase, como una lista citada, con la notación de las
; firmas: (lista-de t), (par-de t u), (lista-no-vacia-de t) y
; (o-falso t), la clase de los t y de #f. Las variables de tipo se
; llaman a, b, c… en el orden en que aparecen.
; ? A. La firma de mapeo usada solo con números: recibe una función de
;   números en números y una lista de números, y devuelve una lista de
;   números.
'((numero -> numero) (lista-de numero) -> (lista-de numero))
; Es la firma de map-n en How to Design Programs: todo es número.
; ? A. La misma, usada solo con cadenas.
'((cadena -> cadena) (lista-de cadena) -> (lista-de cadena))
; Comparada con la anterior, cambia en cuatro lugares, y en todos cambia lo mismo: numero por cadena.
; ? A. La firma que abstrae las dos anteriores.
'((a -> a) (lista-de a) -> (lista-de a))
; Lo que cambia pasa a ser una variable de tipo, a, como en la receta de abstracción un valor que cambia pasa a ser un parámetro. Instanciarla con a = numero da la primera, y con a = cadena, la segunda.
; ? A. La firma de mapeo, '((a -> b) (lista-de a) -> (lista-de b)),
;   instanciada para la llamada (mapeo string-length '("sol" "luna")).
'((cadena -> numero) (lista-de cadena) -> (lista-de numero))
; a es cadena, porque los elementos son cadenas, y b es numero, porque string-length devuelve un número. La abstracta de la fila anterior no alcanza para esta llamada: pide que la función devuelva lo mismo que recibe.
; ? B. La clase de los pares de dos números, como instancia de (par-de t u).
'(par-de numero numero)
; t = numero y u = numero: los dos parámetros pueden recibir la misma clase.
; ? B. La de los pares de un número y un carácter.
'(par-de numero caracter)
; El orden importa: el número va en el car.
; ? B. La de los pares de una cadena y un booleano.
'(par-de cadena booleano)
; ? B. La de las listas de pares de una cadena y un booleano.
'(lista-de (par-de cadena booleano))
; Una instancia puede ser el argumento de otra: la de afuera dice que es una lista, la de adentro qué hay en ella.
; ? B. La de los pares de un número y una lista de cadenas.
'(par-de numero (lista-de cadena))
; Ahora la lista va adentro, como u.
; ? C. La de las listas no vacías de booleanos.
'(lista-no-vacia-de booleano)
; Es la clase que reconoce lista-no-vacia-de-booleanos? de la parte D.
; ? C. La firma de sufijo-que-empieza-con, de la parte F.
'(a (lista-de a) -> (o-falso (lista-de a)))
; Devuelve una lista de a, o #f si x no está. En How to Design Programs, [Maybe [List-of X]].
;;; clasificar
; Cada valor, en la clase de pares a la que pertenece, o ninguna.
; opciones: (par-de numero numero), (par-de numero caracter), (par-de cadena booleano), (par-de numero (lista-de numero)), ninguna
'(5 . 8)                               ; ⇒ (par-de numero numero)
; Un número en el car y otro en el cdr.
'(2 . #\z)                             ; ⇒ (par-de numero caracter)
'("sol" . #t)                          ; ⇒ (par-de cadena booleano)
'(#t . "sol")                          ; ⇒ ninguna
; Los mismos tipos, en el orden contrario: (par-de booleano cadena), que no está en el menú.
'(1 2)                                 ; ⇒ (par-de numero (lista-de numero))
; Una lista de dos números es un par: su car es 1 y su cdr es la lista (2).
'(7)                                   ; ⇒ (par-de numero (lista-de numero))
; Su cdr es la lista vacía, que también es una lista de números.
;;; clasificar
; La clase de cada descripción: la de afuera dice qué es el valor entero.
; opciones: (o-falso cadena), (o-falso (lista-de cadena)), (lista-de (o-falso cadena))
"El nombre del alumno de un legajo, o #f si el legajo no existe." ; ⇒ (o-falso cadena)
; Un solo valor: una cadena, o #f.
"Los nombres de los alumnos de un curso, o #f si el curso no existe." ; ⇒ (o-falso (lista-de cadena))
; O toda la lista, o #f: la lista no tiene ningún #f adentro.
"Para cada legajo de una lista de legajos, el nombre del alumno, o #f si ese legajo no existe." ; ⇒ (lista-de (o-falso cadena))
; Siempre una lista, y cada elemento puede ser una cadena o #f.
'("Ana" #f "Luis")                     ; ⇒ (lista-de (o-falso cadena))
; Un #f adentro de la lista: solo la tercera clase lo admite.
