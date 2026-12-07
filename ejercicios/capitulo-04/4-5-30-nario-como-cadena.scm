; fuentes: L99-P70
;;; propuesto
; Un árbol n-ario de símbolos de una letra, escrito como cadena: cada
; nodo es su valor, seguido de sus hijos, uno tras otro, y de un ^ que
; marca la vuelta al padre.
; (cadena-del-nario ejemplo) ; ⇒ "afg^^c^bd^e^^^"

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; El árbol de L-99: la a con tres hijos, f, c y b.
(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))

; A. La cadena de un árbol y la de un bosque: las de sus árboles, una
; tras otra.
; firma: (arbol-nario-de simbolo) -> cadena
(define (cadena-del-nario a)
  ...)

; firma: (bosque-de simbolo) -> cadena
(define (cadena-del-bosque b)
  ...)

; B. Leer: el árbol (o el bosque) escrito al principio de una lista de
; caracteres, y lo que sigue, como un par. El bosque termina en el ^ del
; padre, y lo consume.
; firma: (lista-de caracter) -> (par-de (arbol-nario-de simbolo) (lista-de caracter))
(define (nario-y-resto cs)
  ...)

; firma: (lista-de caracter) -> (par-de (bosque-de simbolo) (lista-de caracter))
(define (bosque-y-resto cs)
  ...)

; firma: cadena -> (arbol-nario-de simbolo)
(define (nario-de-cadena s)
  ...)
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))

; El valor, los hijos y la vuelta al padre.
; firma: (arbol-nario-de simbolo) -> cadena
(define (cadena-del-nario a)
  (string-append (symbol->string (nodo-valor a))
                 (cadena-del-bosque (nodo-hijos a))
                 "^"))

; firma: (bosque-de simbolo) -> cadena
(define (cadena-del-bosque b)
  (if (null? b)
      ""
      (string-append (cadena-del-nario (car b))
                     (cadena-del-bosque (cdr b)))))

; firma: caracter -> simbolo
(define (simbolo-del-caracter c)
  (string->symbol (string c)))

; Un árbol empieza con su valor; sus hijos son el bosque que sigue, que
; consume el ^ del final.
; firma: (lista-de caracter) -> (par-de (arbol-nario-de simbolo) (lista-de caracter))
(define (nario-y-resto cs)
  (let ((hijos (bosque-y-resto (cdr cs))))
    (cons (crea-nodo (simbolo-del-caracter (car cs)) (car hijos))
          (cdr hijos))))

; Un ^ termina el bosque. Si no, empieza un árbol, y después de él sigue
; el resto del bosque.
; firma: (lista-de caracter) -> (par-de (bosque-de simbolo) (lista-de caracter))
(define (bosque-y-resto cs)
  (if (char=? (car cs) #\^)
      (cons '() (cdr cs))
      (let* ((primero (nario-y-resto cs))
             (otros (bosque-y-resto (cdr primero))))
        (cons (cons (car primero) (car otros))
              (cdr otros)))))

; firma: cadena -> (arbol-nario-de simbolo)
(define (nario-de-cadena s)
  (car (nario-y-resto (string->list s))))
;;; alternativa sobre
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))

; firma: simbolo -> caracter
(define (caracter-del-simbolo x)
  (string-ref (symbol->string x) 0))

; Los caracteres de un árbol delante de resto: el ^ va delante de resto,
; los hijos delante del ^, y el valor delante de todo.
; firma: (arbol-nario-de simbolo) (lista-de caracter) -> (lista-de caracter)
(define (caracteres-del-nario-sobre a resto)
  (cons (caracter-del-simbolo (nodo-valor a))
        (caracteres-del-bosque-sobre (nodo-hijos a) (cons #\^ resto))))

; firma: (bosque-de simbolo) (lista-de caracter) -> (lista-de caracter)
(define (caracteres-del-bosque-sobre b resto)
  (if (null? b)
      resto
      (caracteres-del-nario-sobre (car b)
                                  (caracteres-del-bosque-sobre (cdr b) resto))))

; firma: (arbol-nario-de simbolo) -> cadena
(define (cadena-del-nario a)
  (list->string (caracteres-del-nario-sobre a '())))

; firma: (bosque-de simbolo) -> cadena
(define (cadena-del-bosque b)
  (list->string (caracteres-del-bosque-sobre b '())))

; firma: caracter -> simbolo
(define (simbolo-del-caracter c)
  (string->symbol (string c)))

; firma: (lista-de caracter) -> (par-de (arbol-nario-de simbolo) (lista-de caracter))
(define (nario-y-resto cs)
  (let ((hijos (bosque-y-resto (cdr cs))))
    (cons (crea-nodo (simbolo-del-caracter (car cs)) (car hijos))
          (cdr hijos))))

; firma: (lista-de caracter) -> (par-de (bosque-de simbolo) (lista-de caracter))
(define (bosque-y-resto cs)
  (if (char=? (car cs) #\^)
      (cons '() (cdr cs))
      (let* ((primero (nario-y-resto cs))
             (otros (bosque-y-resto (cdr primero))))
        (cons (cons (car primero) (car otros))
              (cdr otros)))))

; firma: cadena -> (arbol-nario-de simbolo)
(define (nario-de-cadena s)
  (car (nario-y-resto (string->list s))))
;;; pruebas
(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))
(probar "el árbol de L-99, como cadena" (cadena-del-nario ejemplo) "afg^^c^bd^e^^^")
(probar "el árbol de L-99, leído" (nario-de-cadena "afg^^c^bd^e^^^") ejemplo)
(probar "una hoja" (cadena-del-nario (crea-nodo 'c '())) "c^")
(probar "una hoja, leída" (nario-de-cadena "c^") (crea-nodo 'c '()))
(probar "el bosque vacío" (cadena-del-bosque '()) "")
(probar "el bosque de la raíz" (cadena-del-bosque (nodo-hijos ejemplo)) "fg^^c^bd^e^^")
(probar "una raíz con tres hojas"
        (nario-de-cadena "ab^c^d^^")
        (crea-nodo 'a (list (crea-nodo 'b '()) (crea-nodo 'c '()) (crea-nodo 'd '()))))
(probar "una cadena de tres nodos"
        (cadena-del-nario (crea-nodo 'x (list (crea-nodo 'y (list (crea-nodo 'z '()))))))
        "xyz^^^")
(probar "ida y vuelta"
        (cadena-del-nario (nario-de-cadena "mnp^q^^r^st^u^v^^^"))
        "mnp^q^^r^st^u^v^^^")
(probar "nario-y-resto deja lo que sigue"
        (nario-y-resto (string->list "bd^^e^^"))
        (cons (crea-nodo 'b (list (crea-nodo 'd '()))) (string->list "e^^")))
(probar "bosque-y-resto consume el ^ del padre"
        (bosque-y-resto (string->list "d^e^^xy"))
        (cons (list (crea-nodo 'd '()) (crea-nodo 'e '())) (string->list "xy")))
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(define ejemplo
  (crea-nodo 'a
             (list (crea-nodo 'f (list (crea-nodo 'g '())))
                   (crea-nodo 'c '())
                   (crea-nodo 'b (list (crea-nodo 'd '())
                                       (crea-nodo 'e '()))))))
(probar "con otra representación: el árbol se escribe distinto"
        (crea-nodo 'c '())
        '(c ()))
(probar "con otra representación: como cadena"
        (cadena-del-nario ejemplo)
        "afg^^c^bd^e^^^")
(probar "con otra representación: leído"
        (nario-de-cadena "afg^^c^bd^e^^^")
        ejemplo)
(probar "con otra representación: una hoja, leída"
        (nario-de-cadena "c^")
        '(c ()))
