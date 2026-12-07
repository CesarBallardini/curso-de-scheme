; fuentes: HtDP2e-ej-372, HtDP2e-ej-373, HtDP2e-ej-374, HtDP2e-ej-375, HtDP2e-ej-376, HtDP2e-ej-377
;;; propuesto
; Una enumeracion es un elemento ul, con atributos o sin ellos, cuyo
; contenido son items. Un item es un elemento li, con atributos o sin
; ellos, cuyo contenido es una sola cosa: una cadena o una enumeracion.
; (ul (li "yerba") (li (ul (li "azúcar") (li "yerba"))) (li "pan"))
; se presenta como una lista de líneas, con un guion delante de cada
; ítem y dos espacios de sangría por cada nivel:
;   ("- yerba" "- - azúcar" "  - yerba" "- pan")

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

; crea-elemento: el elemento con ese nombre, esos atributos y ese
; contenido; sin atributos, no escribe la lista vacía.
; firma: simbolo (lista-de atributo) (lista-de xml) -> elemento
(define (crea-elemento nombre atributos contenido)
  (if (null? atributos)
      (cons nombre contenido)
      (cons nombre (cons atributos contenido))))

; sangradas: cada línea, con dos espacios delante.
; firma: (lista-de cadena) -> (lista-de cadena)
(define (sangradas lineas)
  (if (null? lineas)
      '()
      (cons (string-append "  " (car lineas))
            (sangradas (cdr lineas)))))

; marcadas: las líneas de un ítem, con un guion delante de la primera y
; sangría en las demás.
; firma: (lista-de cadena) -> (lista-de cadena)
(define (marcadas lineas)
  (if (null? lineas)
      '()
      (cons (string-append "- " (car lineas))
            (sangradas (cdr lineas)))))

; A. Las líneas de una enumeración, de una lista de ítems y de un ítem.
; (lineas-de-item '(li "mate"))                             ; ⇒ ("- mate")
; (lineas-de-enumeracion '(ul (li "uno") (li (ul (li "a"))))) ; ⇒ ("- uno" "- - a")

; firma: enumeracion -> (lista-de cadena)
(define (lineas-de-enumeracion e)
  ...)

; firma: (lista-de item) -> (lista-de cadena)
(define (lineas-de-items l)
  ...)

; firma: item -> (lista-de cadena)
(define (lineas-de-item i)
  ...)

; B. Casos de prueba de lineas-de-enumeracion: cada caso es la lista de
;    una enumeración y sus líneas.
; firma: (lista-de (lista enumeracion (lista-de cadena)))
(define casos-de-lineas
  (list (list '(ul (li "uno")) '("- uno"))
        ...))

; C. Cuántos ítems tienen el texto palabra, a cualquier profundidad, y
;    la enumeración con cada ítem de texto vieja cambiado por nueva.
; (apariciones-en-enumeracion "te" '(ul (li "te") (li (ul (li "te"))))) ; ⇒ 2

; firma: cadena enumeracion -> natural
(define (apariciones-en-enumeracion palabra e)
  ...)

; firma: cadena cadena enumeracion -> enumeracion
(define (enumeracion-sustituida nueva vieja e)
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

; firma: simbolo (lista-de atributo) (lista-de xml) -> elemento
(define (crea-elemento nombre atributos contenido)
  (if (null? atributos)
      (cons nombre contenido)
      (cons nombre (cons atributos contenido))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (sangradas lineas)
  (if (null? lineas)
      '()
      (cons (string-append "  " (car lineas))
            (sangradas (cdr lineas)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (marcadas lineas)
  (if (null? lineas)
      '()
      (cons (string-append "- " (car lineas))
            (sangradas (cdr lineas)))))

; A. Una enumeración tiene las líneas de sus ítems.
; firma: enumeracion -> (lista-de cadena)
(define (lineas-de-enumeracion e)
  (lineas-de-items (elemento-contenido e)))

; Las líneas de cada ítem, una tras otra.
; firma: (lista-de item) -> (lista-de cadena)
(define (lineas-de-items l)
  (if (null? l)
      '()
      (append (lineas-de-item (car l))
              (lineas-de-items (cdr l)))))

; Un ítem tiene una cadena o una enumeración: una línea o las de la
; enumeración, y en los dos casos, marcadas.
; firma: item -> (lista-de cadena)
(define (lineas-de-item i)
  (let ((contenido (car (elemento-contenido i))))
    (marcadas (if (string? contenido)
                  (list contenido)
                  (lineas-de-enumeracion contenido)))))

; B. Una enumeración vacía, una plana, una con atributos y una anidada
;    con dos ítems adentro.
; firma: (lista-de (lista enumeracion (lista-de cadena)))
(define casos-de-lineas
  (list (list '(ul (li "uno")) '("- uno"))
        (list '(ul) '())
        (list '(ul (li "uno") (li "dos")) '("- uno" "- dos"))
        (list '(ul ((class "menu")) (li "solo")) '("- solo"))
        (list '(ul (li (ul (li "a") (li "b"))) (li "c"))
              '("- - a" "  - b" "- c"))))

; C. Las apariciones: la misma recursión, con números en lugar de líneas.
; firma: cadena enumeracion -> natural
(define (apariciones-en-enumeracion palabra e)
  (apariciones-en-items palabra (elemento-contenido e)))

; firma: cadena (lista-de item) -> natural
(define (apariciones-en-items palabra l)
  (if (null? l)
      0
      (+ (apariciones-en-item palabra (car l))
         (apariciones-en-items palabra (cdr l)))))

; firma: cadena item -> natural
(define (apariciones-en-item palabra i)
  (let ((contenido (car (elemento-contenido i))))
    (cond ((not (string? contenido)) (apariciones-en-enumeracion palabra contenido))
          ((string=? contenido palabra) 1)
          (else 0))))

; La enumeración sustituida conserva los atributos de cada elemento.
; firma: cadena cadena enumeracion -> enumeracion
(define (enumeracion-sustituida nueva vieja e)
  (crea-elemento 'ul
                 (elemento-atributos e)
                 (items-sustituidos nueva vieja (elemento-contenido e))))

; firma: cadena cadena (lista-de item) -> (lista-de item)
(define (items-sustituidos nueva vieja l)
  (if (null? l)
      '()
      (cons (item-sustituido nueva vieja (car l))
            (items-sustituidos nueva vieja (cdr l)))))

; firma: cadena cadena item -> item
(define (item-sustituido nueva vieja i)
  (let ((contenido (car (elemento-contenido i))))
    (crea-elemento 'li
                   (elemento-atributos i)
                   (list (cond ((not (string? contenido))
                                (enumeracion-sustituida nueva vieja contenido))
                               ((string=? contenido vieja) nueva)
                               (else contenido))))))
;;; alternativa envoltorio-en-cada-rama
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

; firma: simbolo (lista-de atributo) (lista-de xml) -> elemento
(define (crea-elemento nombre atributos contenido)
  (if (null? atributos)
      (cons nombre contenido)
      (cons nombre (cons atributos contenido))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (sangradas lineas)
  (if (null? lineas)
      '()
      (cons (string-append "  " (car lineas))
            (sangradas (cdr lineas)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (marcadas lineas)
  (if (null? lineas)
      '()
      (cons (string-append "- " (car lineas))
            (sangradas (cdr lineas)))))

; firma: enumeracion -> (lista-de cadena)
(define (lineas-de-enumeracion e)
  (lineas-de-items (elemento-contenido e)))

; firma: (lista-de item) -> (lista-de cadena)
(define (lineas-de-items l)
  (if (null? l)
      '()
      (append (lineas-de-item (car l))
              (lineas-de-items (cdr l)))))

; El envoltorio, adentro de cada rama. En la de la cadena ya no hace
; falta marcadas: la única línea se arma directamente.
; firma: item -> (lista-de cadena)
(define (lineas-de-item i)
  (let ((contenido (car (elemento-contenido i))))
    (if (string? contenido)
        (list (string-append "- " contenido))
        (marcadas (lineas-de-enumeracion contenido)))))

; firma: (lista-de (lista enumeracion (lista-de cadena)))
(define casos-de-lineas
  (list (list '(ul) '())
        (list '(ul ((id "lista")) (li "x") (li "y") (li "z"))
              '("- x" "- y" "- z"))
        (list '(ul (li ((class "a")) (ul (li "p") (li (ul (li "q") (li "r"))))))
              '("- - p" "  - - q" "    - r"))))

; firma: cadena enumeracion -> natural
(define (apariciones-en-enumeracion palabra e)
  (apariciones-en-items palabra (elemento-contenido e)))

; firma: cadena (lista-de item) -> natural
(define (apariciones-en-items palabra l)
  (if (null? l)
      0
      (+ (apariciones-en-item palabra (car l))
         (apariciones-en-items palabra (cdr l)))))

; firma: cadena item -> natural
(define (apariciones-en-item palabra i)
  (let ((contenido (car (elemento-contenido i))))
    (cond ((not (string? contenido)) (apariciones-en-enumeracion palabra contenido))
          ((string=? contenido palabra) 1)
          (else 0))))

; firma: cadena cadena enumeracion -> enumeracion
(define (enumeracion-sustituida nueva vieja e)
  (crea-elemento 'ul
                 (elemento-atributos e)
                 (items-sustituidos nueva vieja (elemento-contenido e))))

; firma: cadena cadena (lista-de item) -> (lista-de item)
(define (items-sustituidos nueva vieja l)
  (if (null? l)
      '()
      (cons (item-sustituido nueva vieja (car l))
            (items-sustituidos nueva vieja (cdr l)))))

; firma: cadena cadena item -> item
(define (item-sustituido nueva vieja i)
  (let ((contenido (car (elemento-contenido i))))
    (crea-elemento 'li
                   (elemento-atributos i)
                   (list (cond ((not (string? contenido))
                                (enumeracion-sustituida nueva vieja contenido))
                               ((string=? contenido vieja) nueva)
                               (else contenido))))))
;;; pruebas
(define compras
  '(ul (li "yerba")
       (li (ul ((class "almacen")) (li "azúcar") (li "yerba")))
       (li ((class "ultimo")) "pan")))

(probar "A: un ítem con una cadena" (lineas-de-item '(li "mate")) '("- mate"))
(probar "A: un ítem con atributos" (lineas-de-item '(li ((id "x")) "mate")) '("- mate"))
(probar "A: un ítem con una enumeración"
        (lineas-de-item '(li (ul (li "a") (li "b"))))
        '("- - a" "  - b"))
(probar "A: sin ítems" (lineas-de-items '()) '())
(probar "A: dos ítems" (lineas-de-items '((li "a") (li "b"))) '("- a" "- b"))
(probar "A: la enumeración vacía" (lineas-de-enumeracion '(ul)) '())
(probar "A: una enumeración plana"
        (lineas-de-enumeracion '(ul (li "uno") (li "dos") (li "tres")))
        '("- uno" "- dos" "- tres"))
(probar "A: la lista de compras"
        (lineas-de-enumeracion compras)
        '("- yerba" "- - azúcar" "  - yerba" "- pan"))
(probar "A: tres niveles"
        (lineas-de-enumeracion '(ul (li (ul (li (ul (li "a") (li "b"))) (li "c")))))
        '("- - - a" "    - b" "  - c"))
(probar "A: con atributos en la enumeración"
        (lineas-de-enumeracion '(ul ((class "x")) (li "uno")))
        '("- uno"))

(define (ref-contenido e)
  (cond ((null? (cdr e)) '())
        ((or (null? (cadr e)) (and (pair? (cadr e)) (pair? (car (cadr e))))) (cddr e))
        (else (cdr e))))
(define (ref-con-atributos? e)
  (and (pair? (cdr e)) (pair? (cadr e)) (pair? (car (cadr e)))))
(define (ref-enumeracion e variante)
  (ref-items (ref-contenido e) variante))
(define (ref-items l variante)
  (cond ((null? l) '())
        ((eq? variante 'al-reves)
         (append (ref-items (cdr l) variante) (ref-item (car l) variante)))
        (else (append (ref-item (car l) variante) (ref-items (cdr l) variante)))))
(define (ref-item i variante)
  (let ((c (car (ref-contenido i))))
    (cond ((string? c) (list (string-append "- " c)))
          ((eq? variante 'sin-anidadas) (list "- "))
          (else (ref-marcadas (ref-enumeracion c variante) variante)))))
(define (ref-marcadas lineas variante)
  (if (null? lineas)
      '()
      (cons (string-append "- " (car lineas)) (ref-resto (cdr lineas) variante))))
(define (ref-resto lineas variante)
  (if (null? lineas)
      '()
      (cons (string-append (cond ((eq? variante 'sin-sangria) "")
                                 ((eq? variante 'todas-marcadas) "- ")
                                 (else "  "))
                           (car lineas))
            (ref-resto (cdr lineas) variante))))
(define (casos-bien? casos)
  (or (null? casos)
      (and (equal? (ref-enumeracion (car (car casos)) 'bien) (cadr (car casos)))
           (casos-bien? (cdr casos)))))
(define (detecta? casos variante)
  (and (pair? casos)
       (or (not (equal? (ref-enumeracion (car (car casos)) variante) (cadr (car casos))))
           (detecta? (cdr casos) variante))))
(define (hay-vacia? casos)
  (and (pair? casos)
       (or (null? (ref-contenido (car (car casos))))
           (hay-vacia? (cdr casos)))))
(define (hay-con-atributos? casos)
  (and (pair? casos)
       (or (ref-con-atributos? (car (car casos)))
           (hay-con-atributos? (cdr casos)))))

(probar "B: los resultados están bien" (casos-bien? casos-de-lineas) #t)
(probar "B: hay una enumeración vacía" (hay-vacia? casos-de-lineas) #t)
(probar "B: hay una enumeración con atributos" (hay-con-atributos? casos-de-lineas) #t)
(probar "B: descubren la versión que no sangra" (detecta? casos-de-lineas 'sin-sangria) #t)
(probar "B: descubren la versión que marca todas las líneas"
        (detecta? casos-de-lineas 'todas-marcadas)
        #t)
(probar "B: descubren la versión que invierte los ítems" (detecta? casos-de-lineas 'al-reves) #t)
(probar "B: descubren la versión que se saltea lo anidado"
        (detecta? casos-de-lineas 'sin-anidadas)
        #t)

(probar "C: ninguna aparición en la vacía" (apariciones-en-enumeracion "yerba" '(ul)) 0)
(probar "C: dos yerbas en las compras" (apariciones-en-enumeracion "yerba" compras) 2)
(probar "C: un pan con atributos" (apariciones-en-enumeracion "pan" compras) 1)
(probar "C: una palabra que no está" (apariciones-en-enumeracion "sal" compras) 0)
(probar "C: solo el texto entero cuenta" (apariciones-en-enumeracion "yer" compras) 0)
(probar "C: tres niveles"
        (apariciones-en-enumeracion "te" '(ul (li "te") (li (ul (li "te") (li (ul (li "te")))))))
        3)
(probar "C: sustituir en las compras"
        (enumeracion-sustituida "mate cocido" "yerba" compras)
        '(ul (li "mate cocido")
             (li (ul ((class "almacen")) (li "azúcar") (li "mate cocido")))
             (li ((class "ultimo")) "pan")))
(probar "C: una palabra que no está deja todo igual"
        (enumeracion-sustituida "sal" "pimienta" compras)
        compras)
(probar "C: la enumeración vacía" (enumeracion-sustituida "a" "b" '(ul)) '(ul))
(probar "C: los atributos de la enumeración quedan"
        (enumeracion-sustituida "chau" "hola" '(ul ((id "s")) (li "hola") (li "hola")))
        '(ul ((id "s")) (li "chau") (li "chau")))
(probar "C: no se cambia dos veces"
        (enumeracion-sustituida "b" "a" '(ul (li "a") (li "b")))
        '(ul (li "b") (li "b")))
(probar "C: las líneas de la sustituida"
        (lineas-de-enumeracion (enumeracion-sustituida "té" "yerba" compras))
        '("- té" "- - azúcar" "  - té" "- pan"))
;;; clasificar
; Parte D. lineas-de-item tiene marcadas envolviendo un if, que elige
; las líneas según el contenido del ítem. ¿Es verdadera o falsa cada
; afirmación?
; opciones: verdadera, falsa
"(marcadas (if p a b)) vale lo mismo que (if p (marcadas a) (marcadas b))." ; ⇒ verdadera
; El if elige una de las dos ramas y marcadas se aplica a la elegida: da lo mismo aplicarla antes o después de elegir. Vale porque nada tiene efectos.
"Si marcadas pasa adentro de cada rama, cambian las líneas de un ítem que tiene una enumeración." ; ⇒ falsa
; La rama de la enumeración da (marcadas (lineas-de-enumeracion contenido)), lo mismo que antes.
"Con marcadas en cada rama, la de la cadena puede armar su única línea directamente, con string-append." ; ⇒ verdadera
; Con una sola línea, marcadas solo le pone el guion delante: (list (string-append "- " contenido)).
"Con marcadas afuera del if, una tercera clase de contenido quedaría marcada sin escribir nada más." ; ⇒ verdadera
; Es la ventaja de la versión de afuera: la marca se escribe una vez, para todas las ramas.
"Solo la versión con marcadas adentro de cada rama sigue la plantilla del ítem." ; ⇒ falsa
; Las dos tienen las mismas dos preguntas, una por clase de contenido; dónde va la marca es una decisión de escritura.
