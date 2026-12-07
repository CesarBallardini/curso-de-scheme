; fuentes: HtDP2e-ej-382, HtDP2e-ej-386
;;; propuesto
; Los selectores del ejercicio 4-5-11.
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; Una página escrita como xml.
(define pagina
  '(html
    (head
     (title "Librería del Puerto")
     (meta ((content "18500") (itemprop "precio")))
     (meta ((content "+250") (itemprop "cambio"))))
    (body
     (h1 "Cuentos de la selva")
     (div ((class "ficha"))
          (meta ((itemprop "autor") (content "Horacio Quiroga")))
          (p "Edición de bolsillo.")))))

; B. contenido-de-meta: el valor del atributo content del primer
;    elemento meta, en preorden, cuyo atributo itemprop es propiedad, o
;    #f si no hay ninguno.
; (contenido-de-meta "precio" pagina) ; ⇒ "18500"
; (contenido-de-meta "autor" pagina)  ; ⇒ "Horacio Quiroga"
; (contenido-de-meta "isbn" pagina)   ; ⇒ #f

; firma: cadena xml -> cadena o #f
(define (contenido-de-meta propiedad x)
  ...)
;;; solucion
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

(define pagina
  '(html
    (head
     (title "Librería del Puerto")
     (meta ((content "18500") (itemprop "precio")))
     (meta ((content "+250") (itemprop "cambio"))))
    (body
     (h1 "Cuentos de la selva")
     (div ((class "ficha"))
          (meta ((itemprop "autor") (content "Horacio Quiroga")))
          (p "Edición de bolsillo.")))))

; meta-de?: si el elemento e es un meta con esa propiedad.
; firma: cadena elemento -> booleano
(define (meta-de? propiedad e)
  (and (eq? (elemento-nombre e) 'meta)
       (equal? (valor-del-atributo 'itemprop (elemento-atributos e)) propiedad)))

; Un xml es una cadena, que no tiene metas, o un elemento: el meta
; buscado, o uno en cuyo contenido hay que seguir buscando.
; firma: cadena xml -> cadena o #f
(define (contenido-de-meta propiedad x)
  (cond ((string? x) #f)
        ((meta-de? propiedad x)
         (valor-del-atributo 'content (elemento-atributos x)))
        (else (contenido-de-meta-en-lista propiedad (elemento-contenido x)))))

; El primero que encuentra algo, de izquierda a derecha: or devuelve el
; primer valor que no es #f.
; firma: cadena (lista-de xml) -> cadena o #f
(define (contenido-de-meta-en-lista propiedad l)
  (if (null? l)
      #f
      (or (contenido-de-meta propiedad (car l))
          (contenido-de-meta-en-lista propiedad (cdr l)))))
;;; alternativa sobre-car-y-cdr
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

(define pagina
  '(html
    (head
     (title "Librería del Puerto")
     (meta ((content "18500") (itemprop "precio")))
     (meta ((content "+250") (itemprop "cambio"))))
    (body
     (h1 "Cuentos de la selva")
     (div ((class "ficha"))
          (meta ((itemprop "autor") (content "Horacio Quiroga")))
          (p "Edición de bolsillo.")))))

; El xml leído como una lista anidada cualquiera, con dos preguntas: lo
; que no es un par no tiene metas; un par que empieza con el símbolo
; meta y tiene la propiedad es el buscado; cualquier otro par se recorre
; por el car y por el cdr, atributos incluidos.
; firma: cadena s-expresion -> cadena o #f
(define (contenido-de-meta propiedad x)
  (cond ((not (pair? x)) #f)
        ((and (eq? (car x) 'meta)
              (equal? (valor-del-atributo 'itemprop (elemento-atributos x)) propiedad))
         (valor-del-atributo 'content (elemento-atributos x)))
        (else (or (contenido-de-meta propiedad (car x))
                  (contenido-de-meta propiedad (cdr x))))))
;;; pruebas
(define libreria
  '(html
    (head
     (title "Librería del Puerto")
     (meta ((content "18500") (itemprop "precio")))
     (meta ((content "+250") (itemprop "cambio"))))
    (body
     (h1 "Cuentos de la selva")
     (div ((class "ficha"))
          (meta ((itemprop "autor") (content "Horacio Quiroga")))
          (p "Edición de bolsillo.")))))

(probar "un meta solo" (contenido-de-meta "piso" '(meta ((content "7") (itemprop "piso")))) "7")
(probar "un meta con otra propiedad"
        (contenido-de-meta "techo" '(meta ((content "7") (itemprop "piso"))))
        #f)
(probar "el precio" (contenido-de-meta "precio" libreria) "18500")
(probar "el cambio" (contenido-de-meta "cambio" libreria) "+250")
(probar "el autor, más adentro y con los atributos al revés"
        (contenido-de-meta "autor" libreria)
        "Horacio Quiroga")
(probar "una propiedad que no está" (contenido-de-meta "isbn" libreria) #f)
(probar "una cadena no tiene metas" (contenido-de-meta "precio" "precio") #f)
(probar "un elemento vacío" (contenido-de-meta "precio" '(br)) #f)
(probar "otro elemento con la misma propiedad no cuenta"
        (contenido-de-meta "precio" '(div (link ((itemprop "precio") (content "1"))) (p "precio")))
        #f)
(probar "el primero en preorden"
        (contenido-de-meta "x"
                           '(div (div (meta ((itemprop "x") (content "hondo"))))
                                 (meta ((itemprop "x") (content "afuera")))))
        "hondo")
(probar "un meta sin itemprop no es el buscado"
        (contenido-de-meta "x" '(p (meta ((content "nada"))) (meta ((itemprop "x") (content "si")))))
        "si")
(probar "un meta con contenido propio"
        (contenido-de-meta "y" '(head (meta ((itemprop "z") (content "1")) (meta ((itemprop "y") (content "2"))))))
        "2")
;;; contexto
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

(define semaforo
  '(control ((inicial "rojo"))
            (regla ((estado "rojo") (siguiente "verde")))
            (regla ((estado "verde") (siguiente "amarillo")))
            (regla ((estado "amarillo") (siguiente "rojo")))))
;;; predecir
; Parte A. Predecir el valor de cada expresión, con semaforo y los
; selectores del ejercicio 4-5-11.
(elemento-nombre semaforo) ; ⇒ control
; El primer elemento de la lista.
(elemento-atributos semaforo) ; ⇒ ((inicial "rojo"))
; La lista de atributos de control tiene uno solo.
(valor-del-atributo 'inicial (elemento-atributos semaforo)) ; ⇒ "rojo"
; El estado inicial, como cadena: así lo escribe el intérprete, con comillas.
(length (elemento-contenido semaforo)) ; ⇒ 3
; El contenido son las tres reglas: los atributos no cuentan.
(elemento-contenido (car (elemento-contenido semaforo))) ; ⇒ ()
; Cada regla tiene atributos y ningún contenido.
(valor-del-atributo 'siguiente (elemento-atributos (cadr (elemento-contenido semaforo)))) ; ⇒ "amarillo"
; La segunda regla dice que después del verde viene el amarillo.
(valor-del-atributo 'entrada (elemento-atributos (car (elemento-contenido semaforo)))) ; ⇒ #f
; Las reglas del semáforo no tienen un atributo entrada: assq devuelve #f.
;;; escribir
; La máquina blanco y negro empieza en el estado "blanco" y cambia de
; color con cada entrada: de blanco a negro y de negro a blanco.
; ? Su configuración, como S-expresión con la forma de semaforo: primero la regla del blanco, y en cada regla, estado antes que siguiente.
'(control ((inicial "blanco"))
          (regla ((estado "blanco") (siguiente "negro")))
          (regla ((estado "negro") (siguiente "blanco"))))
; En XML: <control inicial="blanco"><regla estado="blanco" siguiente="negro" /><regla estado="negro" siguiente="blanco" /></control>. Dos reglas, una por estado, y el estado inicial como atributo de control.
