; fuentes: HtDP2e-ej-364, HtDP2e-ej-365, HtDP2e-ej-366, HtDP2e-ej-370, HtDP2e-ej-371
;;; propuesto
; Un xml es una cadena o un elemento.
; Un elemento es uno de:
;   (cons simbolo (lista-de xml))                             sin atributos
;   (cons simbolo (cons (lista-de atributo) (lista-de xml)))  con atributos
; Un atributo es (list simbolo cadena): su nombre y su valor.
; Ejemplos: (br), (p "Hola"), (img ((src "gato.png"))),
; (a ((href "/inicio")) "volver").

; atributos?: si x, lo que sigue al nombre de un elemento, es una lista
; de atributos. Una lista de atributos es vacía o empieza con un par; un
; xml es una cadena o empieza con un símbolo.
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; valor-del-atributo: el valor del atributo llamado nombre, o #f si la
; lista no lo tiene. assq, de la sección 3.9, devuelve el par entero.
; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; A. El nombre, los atributos y el contenido de un elemento. Un elemento
;    sin atributos tiene la lista de atributos vacía.
; (elemento-atributos '(p "Hola"))                      ; ⇒ ()
; (elemento-contenido '(a ((href "/inicio")) "volver")) ; ⇒ ("volver")

; firma: elemento -> simbolo
(define (elemento-nombre e)
  ...)

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  ...)

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  ...)

; B. Una palabra es el elemento (palabra ((texto cadena))): sin contenido
;    y con un solo atributo, texto. palabra? recibe un dato cualquiera.
; (palabra? '(palabra ((texto "mate"))))      ; ⇒ #t
; (palabra-texto '(palabra ((texto "mate")))) ; ⇒ "mate"

; firma: a -> booleano
(define (palabra? x)
  ...)

; firma: palabra -> cadena
(define (palabra-texto p)
  ...)

; Tres palabras, con textos distintos.
; firma: (lista-de palabra)
(define palabras-de-ejemplo
  ...)
;;; solucion
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; El nombre es siempre el primero.
; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; Lo que sigue al nombre puede no existir, empezar con una lista de
; atributos o empezar con el contenido.
; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; Las mismas tres preguntas: con atributos, el contenido empieza después.
; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; Una palabra: una lista de dos elementos, palabra y una lista con un
; solo atributo, que es texto y tiene una cadena.
; firma: a -> booleano
(define (palabra? x)
  (and (list? x)
       (= (length x) 2)
       (eq? (car x) 'palabra)
       (list? (cadr x))
       (= (length (cadr x)) 1)
       (atributo-texto? (car (cadr x)))))

; firma: a -> booleano
(define (atributo-texto? a)
  (and (list? a)
       (= (length a) 2)
       (eq? (car a) 'texto)
       (string? (cadr a))))

; firma: palabra -> cadena
(define (palabra-texto p)
  (valor-del-atributo 'texto (elemento-atributos p)))

; firma: (lista-de palabra)
(define palabras-de-ejemplo
  '((palabra ((texto "mate")))
    (palabra ((texto "bombilla")))
    (palabra ((texto "")))))
;;; alternativa sin-atributos-dos-veces
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; con-atributos?: si e trae una lista de atributos después del nombre.
; Las dos funciones que siguen hacen una sola pregunta.
; firma: elemento -> booleano
(define (con-atributos? e)
  (and (pair? (cdr e)) (atributos? (cadr e))))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (if (con-atributos? e) (cadr e) '()))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (if (con-atributos? e) (cddr e) (cdr e)))

; La forma se compara entera con equal?, salvo el texto, que puede ser
; cualquier cadena: se arma la palabra con ese texto y se compara.
; firma: a -> booleano
(define (palabra? x)
  (and (list? x)
       (= (length x) 2)
       (list? (cadr x))
       (= (length (cadr x)) 1)
       (list? (car (cadr x)))
       (= (length (car (cadr x))) 2)
       (string? (cadr (car (cadr x))))
       (equal? x (list 'palabra (list (list 'texto (cadr (car (cadr x)))))))))

; firma: palabra -> cadena
(define (palabra-texto p)
  (cadr (car (cadr p))))

; firma: (lista-de palabra)
(define palabras-de-ejemplo
  (list (list 'palabra (list (list 'texto "yerba")))
        (list 'palabra (list (list 'texto "termo")))
        (list 'palabra (list (list 'texto "agua caliente")))))
;;; pruebas
(probar "A: el nombre de un elemento vacío" (elemento-nombre '(br)) 'br)
(probar "A: un elemento vacío no tiene atributos" (elemento-atributos '(br)) '())
(probar "A: un elemento vacío no tiene contenido" (elemento-contenido '(br)) '())
(probar "A: sin atributos, con una cadena" (elemento-atributos '(p "Hola")) '())
(probar "A: el contenido es una cadena" (elemento-contenido '(p "Hola")) '("Hola"))
(probar "A: con atributos y sin contenido"
        (elemento-atributos '(img ((src "gato.png"))))
        '((src "gato.png")))
(probar "A: con atributos, el contenido vacío"
        (elemento-contenido '(img ((src "gato.png"))))
        '())
(probar "A: el nombre de un elemento con atributos"
        (elemento-nombre '(a ((href "/inicio")) "volver"))
        'a)
(probar "A: el contenido después de los atributos"
        (elemento-contenido '(a ((href "/inicio")) "volver"))
        '("volver"))
(probar "A: sin atributos, con elementos"
        (elemento-contenido '(ul (li "uno") (li "dos")))
        '((li "uno") (li "dos")))
(probar "A: los atributos no se confunden con un elemento"
        (elemento-atributos '(ul (li "uno") (li "dos")))
        '())
(probar "A: la lista de atributos vacía, escrita"
        (elemento-atributos '(ul () (li "uno")))
        '())
(probar "A: la lista de atributos vacía no es contenido"
        (elemento-contenido '(ul () (li "uno")))
        '((li "uno")))
(probar "A: dos atributos y contenido mezclado"
        (elemento-atributos '(div ((id "pie") (class "chico")) (p "fin") "chau"))
        '((id "pie") (class "chico")))
(probar "A: contenido mezclado"
        (elemento-contenido '(div ((id "pie") (class "chico")) (p "fin") "chau"))
        '((p "fin") "chau"))
(probar "A: una cadena primero"
        (elemento-contenido '(p "Hola " (b "mundo")))
        '("Hola " (b "mundo")))
(probar "B: una palabra" (palabra? '(palabra ((texto "mate")))) #t)
(probar "B: el texto vacío también" (palabra? '(palabra ((texto "")))) #t)
(probar "B: sin atributos no es una palabra" (palabra? '(palabra)) #f)
(probar "B: con contenido no es una palabra" (palabra? '(palabra ((texto "a")) "b")) #f)
(probar "B: otro atributo" (palabra? '(palabra ((color "rojo")))) #f)
(probar "B: dos atributos" (palabra? '(palabra ((texto "a") (color "rojo")))) #f)
(probar "B: un símbolo en lugar de una cadena" (palabra? '(palabra ((texto mate)))) #f)
(probar "B: otro nombre" (palabra? '(p ((texto "mate")))) #f)
(probar "B: una cadena no es una palabra" (palabra? "mate") #f)
(probar "B: un símbolo no es una palabra" (palabra? 'palabra) #f)
(probar "B: un par con punto no es una palabra" (palabra? '(palabra . 3)) #f)
(probar "B: el texto" (palabra-texto '(palabra ((texto "mate")))) "mate")
(probar "B: un texto con espacios"
        (palabra-texto '(palabra ((texto "agua caliente"))))
        "agua caliente")
(define (palabra-de-referencia? x)
  (and (list? x)
       (= (length x) 2)
       (eq? (car x) 'palabra)
       (list? (cadr x))
       (= (length (cadr x)) 1)
       (list? (car (cadr x)))
       (= (length (car (cadr x))) 2)
       (eq? (car (car (cadr x))) 'texto)
       (string? (cadr (car (cadr x))))))
(define (todas-palabras? l)
  (or (null? l)
      (and (palabra-de-referencia? (car l)) (todas-palabras? (cdr l)))))
(define (textos l)
  (if (null? l)
      '()
      (cons (cadr (car (cadr (car l)))) (textos (cdr l)))))
(probar "B: tres palabras de ejemplo" (length palabras-de-ejemplo) 3)
(probar "B: las tres son palabras" (todas-palabras? palabras-de-ejemplo) #t)
(probar "B: con textos distintos"
        (let ((t (textos palabras-de-ejemplo)))
          (or (equal? (car t) (cadr t))
              (equal? (car t) (caddr t))
              (equal? (cadr t) (caddr t))))
        #f)
;;; escribir
; Cada fragmento de XML, escrito como S-expresión. La etiqueta corta
; <x /> es lo mismo que <x></x>, un elemento sin contenido, y los
; atributos van en el orden en que aparecen.
; ? <paso desde="norte" hasta="sur" />
'(paso ((desde "norte") (hasta "sur")))
; Un elemento sin contenido y con dos atributos: el nombre, y después la lista de atributos, con un par de paréntesis por atributo. Los valores son cadenas; los nombres, símbolos.
; ? <ol><li><dato /><dato /></li><li><dato /></li></ol>
'(ol (li (dato) (dato)) (li (dato)))
; Ningún elemento tiene atributos: después de cada nombre viene el contenido. Cada <dato /> es la lista de un solo elemento (dato).
;;; clasificar
; La versión más chica de la definición en la que cabe cada S-expresión:
; v0, solo un nombre, como (inicio); v1, un nombre seguido de elementos de
; v1, sin atributos ni cadenas; v2, un nombre, atributos optativos y
; elementos de v2; con cadenas, la definición de este ejercicio.
; opciones: v0, v1, v2, con cadenas
'(inicio) ; ⇒ v0
; Un nombre solo, sin atributos ni contenido.
'(ol (li (dato) (dato)) (li (dato))) ; ⇒ v1
; Hay contenido, pero ningún atributo ni ninguna cadena.
'(paso ((desde "norte") (hasta "sur"))) ; ⇒ v2
; Tiene atributos: v0 y v1 no los admiten.
'(tablero (casilla (pasto)) (jugador ((nombre "ana")))) ; ⇒ v2
; El tablero no tiene atributos, pero el jugador sí: alcanza con un elemento que los tenga.
'(ul () (li (dato))) ; ⇒ v2
; La () después de ul es una lista de atributos vacía. En v1, cada elemento del contenido empieza con un nombre, y () no tiene ninguno.
'(p "Hola " (b "mundo")) ; ⇒ con cadenas
; Las cadenas del contenido solo caben en la definición que las admite.
;;; escribir
; Cada S-expresión, escrita como documento XML en una cadena: sin
; espacios entre las etiquetas, con los valores de los atributos entre
; comillas simples, y cada elemento con su etiqueta de apertura y su
; etiqueta de cierre, sin la forma corta.
; ? El documento de '(servidor ((nombre "aula.ejemplo.ar")))
"<servidor nombre='aula.ejemplo.ar'></servidor>"
; Un elemento con un atributo y sin contenido: el atributo va adentro de la etiqueta de apertura.
; ? El documento de '(tablero (casilla (pasto)) (jugador ((nombre "ana"))))
"<tablero><casilla><pasto></pasto></casilla><jugador nombre='ana'></jugador></tablero>"
; El tablero tiene dos elementos adentro: la casilla, que tiene adentro el pasto, y el jugador, con su atributo.
; ? El documento de '(inicio)
"<inicio></inicio>"
; Solo el nombre: la etiqueta de apertura y la de cierre, sin nada en el medio.
; ? El documento de '(p "Hola " (b "mundo"))
"<p>Hola <b>mundo</b></p>"
; Las cadenas del contenido son el texto del documento, sin comillas. El espacio después de Hola es parte de la primera cadena.
