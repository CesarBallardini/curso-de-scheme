; fuentes: HtDP2e-ej-363, HtDP2e-ej-367, HtDP2e-ej-368
;;; propuesto
; La definición de xml del ejercicio 4-5-11, reescrita: el nombre, que
; todo elemento tiene, va aparte de los dos finales posibles, y cada
; lista se define sin lista-de, con su vacía y su cons.
;   Un xml es una cadena o un elemento.
;   Un elemento es (cons simbolo final).
;   Un final es uno de:
;     - un cuerpo                              sin atributos
;     - (cons lista-de-atributos cuerpo)       con atributos
;   Un cuerpo es uno de:
;     - ()
;     - (cons xml cuerpo)
;   Una lista-de-atributos es una de:
;     - ()
;     - (cons atributo lista-de-atributos)
;   Un atributo es (list simbolo cadena).
; A. Escribir un predicado por cada clase de dato. Cada uno recibe un
;    dato cualquiera.
; (xml? '(a ((href "/inicio")) "volver")) ; ⇒ #t
; (xml? '(a ((href inicio)) "volver"))    ; ⇒ #f

; firma: a -> booleano
(define (xml? x)
  ...)

; firma: a -> booleano
(define (elemento? x)
  ...)

; firma: a -> booleano
(define (final? x)
  ...)

; firma: a -> booleano
(define (cuerpo? x)
  ...)

; firma: a -> booleano
(define (lista-de-atributos? x)
  ...)

; firma: a -> booleano
(define (atributo? x)
  ...)

; B. atributos? del ejercicio 4-5-11 recibe lo que viene después del
;    nombre de un elemento, y su firma decía «(lista-de atributo) o xml».
;    Un atributos-o-xml es una lista-de-atributos o un xml. Escribir su
;    predicado.
; firma: a -> booleano
(define (atributos-o-xml? x)
  ...)
;;; solucion
; Una pregunta por cada línea de la definición: una cadena o un elemento.
; firma: a -> booleano
(define (xml? x)
  (or (string? x) (elemento? x)))

; El comienzo común: un par con un símbolo adelante. El resto es un final.
; firma: a -> booleano
(define (elemento? x)
  (and (pair? x)
       (symbol? (car x))
       (final? (cdr x))))

; Los dos finales: un cuerpo solo, o una lista de atributos seguida de un
; cuerpo.
; firma: a -> booleano
(define (final? x)
  (or (cuerpo? x)
      (and (pair? x)
           (lista-de-atributos? (car x))
           (cuerpo? (cdr x)))))

; firma: a -> booleano
(define (cuerpo? x)
  (or (null? x)
      (and (pair? x)
           (xml? (car x))
           (cuerpo? (cdr x)))))

; firma: a -> booleano
(define (lista-de-atributos? x)
  (or (null? x)
      (and (pair? x)
           (atributo? (car x))
           (lista-de-atributos? (cdr x)))))

; Una lista de dos elementos: un símbolo y una cadena.
; firma: a -> booleano
(define (atributo? x)
  (and (pair? x)
       (symbol? (car x))
       (pair? (cdr x))
       (string? (cadr x))
       (null? (cddr x))))

; La definición nueva, como predicado: las dos clases de la firma.
; firma: a -> booleano
(define (atributos-o-xml? x)
  (or (lista-de-atributos? x) (xml? x)))
;;; alternativa dos-clausulas
; Como la definición de 4-5-11, con las dos clases de elemento escritas
; enteras. Un final es lo que, con un nombre adelante, da un elemento.
; firma: a -> booleano
(define (xml? x)
  (or (string? x) (elemento? x)))

; firma: a -> booleano
(define (elemento? x)
  (and (pair? x)
       (symbol? (car x))
       (or (cuerpo? (cdr x))
           (and (pair? (cdr x))
                (lista-de-atributos? (cadr x))
                (cuerpo? (cddr x))))))

; firma: a -> booleano
(define (final? x)
  (elemento? (cons 'cualquiera x)))

; firma: a -> booleano
(define (cuerpo? x)
  (cond ((null? x) #t)
        ((pair? x) (and (xml? (car x)) (cuerpo? (cdr x))))
        (else #f)))

; firma: a -> booleano
(define (lista-de-atributos? x)
  (cond ((null? x) #t)
        ((pair? x) (and (atributo? (car x)) (lista-de-atributos? (cdr x))))
        (else #f)))

; firma: a -> booleano
(define (atributo? x)
  (and (list? x)
       (= (length x) 2)
       (symbol? (car x))
       (string? (cadr x))))

; firma: a -> booleano
(define (atributos-o-xml? x)
  (or (lista-de-atributos? x) (xml? x)))
;;; pruebas
(probar "atributo: un nombre y un valor" (atributo? '(href "/inicio")) #t)
(probar "atributo: el valor es un símbolo" (atributo? '(href inicio)) #f)
(probar "atributo: el nombre es una cadena" (atributo? '("href" "/inicio")) #f)
(probar "atributo: tres elementos" (atributo? '(href "/a" "/b")) #f)
(probar "atributo: un par con punto" (atributo? '(href . "/inicio")) #f)
(probar "atributo: un nombre solo" (atributo? '(href)) #f)
(probar "lista de atributos: vacía" (lista-de-atributos? '()) #t)
(probar "lista de atributos: dos"
        (lista-de-atributos? '((id "pie") (class "chico")))
        #t)
(probar "lista de atributos: uno malo al final"
        (lista-de-atributos? '((id "pie") (class chico)))
        #f)
(probar "lista de atributos: un atributo suelto no es una lista de atributos"
        (lista-de-atributos? '(id "pie"))
        #f)
(probar "cuerpo: vacío" (cuerpo? '()) #t)
(probar "cuerpo: cadenas y elementos" (cuerpo? '("hola" (br) (b "chau"))) #t)
(probar "cuerpo: un número no es un xml" (cuerpo? '("hola" 3)) #f)
(probar "cuerpo: un símbolo no es un xml" (cuerpo? '(hola)) #f)
(probar "cuerpo: una cadena suelta no es un cuerpo" (cuerpo? "hola") #f)
(probar "final: vacío" (final? '()) #t)
(probar "final: solo atributos" (final? '(((src "gato.png")))) #t)
(probar "final: atributos y cuerpo" (final? '(((href "/inicio")) "volver")) #t)
(probar "final: la lista de atributos vacía" (final? '(() (li "uno"))) #t)
(probar "final: solo cuerpo" (final? '((li "uno") (li "dos"))) #t)
(probar "final: atributos en el medio" (final? '("hola" ((id "x")))) #f)
(probar "elemento: solo el nombre" (elemento? '(br)) #t)
(probar "elemento: con atributos y contenido" (elemento? '(a ((href "/inicio")) "volver")) #t)
(probar "elemento: sin nombre" (elemento? '("hola")) #f)
(probar "elemento: la lista vacía" (elemento? '()) #f)
(probar "elemento: un símbolo solo" (elemento? 'br) #f)
(probar "elemento: dos listas de atributos"
        (elemento? '(p ((id "a")) ((class "b")) "x"))
        #f)
(probar "xml: una cadena" (xml? "hola") #t)
(probar "xml: anidado"
        (xml? '(ul ((class "menu")) (li "uno") (li (ul (li "dos") (li "tres")))))
        #t)
(probar "xml: un error muy adentro"
        (xml? '(ul ((class "menu")) (li "uno") (li (ul (li "dos") (li tres)))))
        #f)
(probar "xml: un atributo sin valor" (xml? '(a ((href)) "volver")) #f)
(probar "xml: un número" (xml? 42) #f)
(probar "atributos-o-xml: la lista vacía" (atributos-o-xml? '()) #t)
(probar "atributos-o-xml: una lista de atributos" (atributos-o-xml? '((id "pie"))) #t)
(probar "atributos-o-xml: una cadena" (atributos-o-xml? "hola") #t)
(probar "atributos-o-xml: un elemento" (atributos-o-xml? '(li "uno")) #t)
(probar "atributos-o-xml: un símbolo" (atributos-o-xml? 'li) #f)
(probar "atributos-o-xml: un atributo con un número" (atributos-o-xml? '((id 3))) #f)
;;; clasificar
; Parte C. elemento-atributos, del ejercicio 4-5-11, recibe un elemento,
; cuyo cdr es una lista, y no tiene ninguna llamada recursiva. ¿Es
; verdadera o falsa cada afirmación?
; opciones: verdadera, falsa
"La plantilla de una función que recibe una lista lleva una llamada recursiva sobre el cdr." ; ⇒ verdadera
; Es la plantilla de siempre, y por eso la receta de diseño la pide: cuando lo que sigue al nombre se trata como una lista, aparece (f (cdr x)) en la cláusula del par.
"La lista de atributos, si está, es el primer elemento de lo que sigue al nombre." ; ⇒ verdadera
; Por eso basta con mirar el cadr: no hace falta seguir buscando.
"Un final no se define en términos de otro final: su cdr es un cuerpo." ; ⇒ verdadera
; La definición de final no se nombra a sí misma. La llamada recursiva de la plantilla recibiría un cuerpo, y en un cuerpo no hay atributos que buscar.
"elemento-atributos no recurre porque usa cadr, y cadr no se puede combinar con una llamada recursiva." ; ⇒ falsa
; cadr es (car (cdr x)): se puede usar junto a cualquier llamada. La razón está en la forma del dato, no en los selectores.
"Para devolver los atributos, elemento-atributos los recorre uno por uno." ; ⇒ falsa
; Devuelve la lista de atributos entera, tal como está, sin mirar adentro.
"elemento-atributos tarda lo mismo con un elemento de dos hijos que con uno de mil." ; ⇒ verdadera
; Hace a lo sumo dos preguntas y un cadr, sin recorrer nada: su costo es constante.
"Toda función que recibe una lista termina con una llamada recursiva sobre el cdr." ; ⇒ falsa
; car, cadr y elemento-nombre reciben listas y no recurren. La plantilla da un punto de partida, y la función final se queda solo con lo que necesita.
