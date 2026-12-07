; fuentes: C211-24-ps10
;;; propuesto
; Un árbol de prefijos guarda palabras (en minúsculas, sin tildes) como
; listas de caracteres: cada nodo es un carácter, y un camino desde la
; raíz es un prefijo. Un nodo final marca que una palabra termina en
; él. Un diccionario es un bosque de nodos, ordenado por carácter, sin
; dos con el mismo carácter. Escribir:
; A. cantidad-de-palabras y cantidad-de-palabras-bosque;
; B. palabras y palabras-bosque (listas de caracteres, en orden), y
;    listado, las palabras de un diccionario como cadenas;
; C. en-diccionario?, si una lista de caracteres es una palabra del
;    diccionario, con en-prefijo? para un nodo;
; D. con-palabra, el diccionario nuevo con una palabra más, todavía
;    ordenado, con prefijo-con-palabra para un nodo cuyo carácter es el
;    primero de la palabra;
; E. diccionario-de, el diccionario de una lista de cadenas;
; F. ordenadas, una lista de cadenas ordenada y sin repetidas.
; (listado diccionario)
; ; ⇒ ("mar" "masa" "mesa" "sal" "sol" "sola")
; (ordenadas '("sol" "mar" "sol" "ama")) ; ⇒ ("ama" "mar" "sol")

; Un nodo de un árbol de prefijos: un carácter, si alguna palabra
; termina en él, y sus hijos, ordenados por carácter.
; firma: caracter booleano (lista-de prefijo) -> prefijo
(define (crea-prefijo caracter final hijos)
  (list 'prefijo caracter final hijos))

; firma: prefijo -> caracter
(define (prefijo-caracter p)
  (cadr p))

; firma: prefijo -> booleano
(define (prefijo-final? p)
  (caddr p))

; firma: prefijo -> (lista-de prefijo)
(define (prefijo-hijos p)
  (cadddr p))

; firma: a -> booleano
(define (prefijo? x)
  (and (pair? x) (eq? (car x) 'prefijo)))

; Un diccionario es un bosque de prefijos, ordenado por carácter. Este
; guarda mar, masa, mesa, sal, sol y sola.
(define diccionario
  (list (crea-prefijo #\m #f
                      (list (crea-prefijo #\a #f
                                          (list (crea-prefijo #\r #t '())
                                                (crea-prefijo #\s #f
                                                              (list (crea-prefijo #\a #t '())))))
                            (crea-prefijo #\e #f
                                          (list (crea-prefijo #\s #f
                                                              (list (crea-prefijo #\a #t '())))))))
        (crea-prefijo #\s #f
                      (list (crea-prefijo #\a #f
                                          (list (crea-prefijo #\l #t '())))
                            (crea-prefijo #\o #f
                                          (list (crea-prefijo #\l #t
                                                              (list (crea-prefijo #\a #t '())))))))))

; firma: prefijo -> natural
(define (cantidad-de-palabras p)
  ...)

; firma: (lista-de prefijo) -> natural
(define (cantidad-de-palabras-bosque b)
  ...)

; firma: prefijo -> (lista-de (lista-de caracter))
(define (palabras p)
  ...)

; firma: (lista-de prefijo) -> (lista-de (lista-de caracter))
(define (palabras-bosque b)
  ...)

; firma: (lista-de prefijo) -> (lista-de cadena)
(define (listado b)
  ...)

; firma: (lista-de caracter) prefijo -> booleano
(define (en-prefijo? w p)
  ...)

; firma: (lista-de caracter) (lista-de prefijo) -> booleano
(define (en-diccionario? w b)
  ...)

; firma: (lista-de caracter) (lista-de prefijo) -> (lista-de prefijo)
(define (con-palabra w b)
  ...)

; firma: (lista-de caracter) prefijo -> prefijo
(define (prefijo-con-palabra w p)
  ...)

; firma: (lista-de cadena) -> (lista-de prefijo)
(define (diccionario-de cadenas)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (ordenadas cadenas)
  ...)
;;; solucion
; Un nodo de un árbol de prefijos: un carácter, si alguna palabra
; termina en él, y sus hijos, ordenados por carácter.
; firma: caracter booleano (lista-de prefijo) -> prefijo
(define (crea-prefijo caracter final hijos)
  (list 'prefijo caracter final hijos))

; firma: prefijo -> caracter
(define (prefijo-caracter p)
  (cadr p))

; firma: prefijo -> booleano
(define (prefijo-final? p)
  (caddr p))

; firma: prefijo -> (lista-de prefijo)
(define (prefijo-hijos p)
  (cadddr p))

; firma: a -> booleano
(define (prefijo? x)
  (and (pair? x) (eq? (car x) 'prefijo)))

; Un diccionario es un bosque de prefijos, ordenado por carácter. Este
; guarda mar, masa, mesa, sal, sol y sola.
(define diccionario
  (list (crea-prefijo #\m #f
                      (list (crea-prefijo #\a #f
                                          (list (crea-prefijo #\r #t '())
                                                (crea-prefijo #\s #f
                                                              (list (crea-prefijo #\a #t '())))))
                            (crea-prefijo #\e #f
                                          (list (crea-prefijo #\s #f
                                                              (list (crea-prefijo #\a #t '())))))))
        (crea-prefijo #\s #f
                      (list (crea-prefijo #\a #f
                                          (list (crea-prefijo #\l #t '())))
                            (crea-prefijo #\o #f
                                          (list (crea-prefijo #\l #t
                                                              (list (crea-prefijo #\a #t '())))))))))

; Uno si una palabra termina aquí, más las de los hijos.
; firma: prefijo -> natural
(define (cantidad-de-palabras p)
  (+ (if (prefijo-final? p) 1 0)
     (cantidad-de-palabras-bosque (prefijo-hijos p))))

; firma: (lista-de prefijo) -> natural
(define (cantidad-de-palabras-bosque b)
  (if (null? b)
      0
      (+ (cantidad-de-palabras (car b))
         (cantidad-de-palabras-bosque (cdr b)))))

; Las palabras que pasan por p, como listas de caracteres: la del propio
; carácter si es final, y después las de los hijos, con el carácter
; adelante.
; firma: prefijo -> (lista-de (lista-de caracter))
(define (palabras p)
  (let ((de-los-hijos (con-caracter-adelante
                       (prefijo-caracter p)
                       (palabras-bosque (prefijo-hijos p)))))
    (if (prefijo-final? p)
        (cons (list (prefijo-caracter p)) de-los-hijos)
        de-los-hijos)))

; firma: (lista-de prefijo) -> (lista-de (lista-de caracter))
(define (palabras-bosque b)
  (if (null? b)
      '()
      (append (palabras (car b))
              (palabras-bosque (cdr b)))))

; firma: caracter (lista-de (lista-de caracter)) -> (lista-de (lista-de caracter))
(define (con-caracter-adelante c listas)
  (if (null? listas)
      '()
      (cons (cons c (car listas))
            (con-caracter-adelante c (cdr listas)))))

; firma: (lista-de prefijo) -> (lista-de cadena)
(define (listado b)
  (cadenas-de (palabras-bosque b)))

; firma: (lista-de (lista-de caracter)) -> (lista-de cadena)
(define (cadenas-de listas)
  (if (null? listas)
      '()
      (cons (list->string (car listas))
            (cadenas-de (cdr listas)))))

; La palabra empieza con el carácter del nodo, y o termina ahí, en un
; nodo final, o sigue en los hijos.
; firma: (lista-de caracter) prefijo -> booleano
(define (en-prefijo? w p)
  (and (char=? (car w) (prefijo-caracter p))
       (if (null? (cdr w))
           (prefijo-final? p)
           (en-diccionario? (cdr w) (prefijo-hijos p)))))

; firma: (lista-de caracter) (lista-de prefijo) -> booleano
(define (en-diccionario? w b)
  (and (not (null? w))
       (not (null? b))
       (or (en-prefijo? w (car b))
           (en-diccionario? w (cdr b)))))

; Un nodo nuevo para el primer carácter, si no está; el resto de la
; palabra, insertado en ese nodo.
; firma: (lista-de caracter) (lista-de prefijo) -> (lista-de prefijo)
(define (con-palabra w b)
  (cond ((null? w) b)
        ((or (null? b) (char<? (car w) (prefijo-caracter (car b))))
         (cons (prefijo-con-palabra w (crea-prefijo (car w) #f '())) b))
        ((char=? (car w) (prefijo-caracter (car b)))
         (cons (prefijo-con-palabra w (car b)) (cdr b)))
        (else (cons (car b) (con-palabra w (cdr b))))))

; El nodo p, cuyo carácter es el primero de w, con w insertada.
; firma: (lista-de caracter) prefijo -> prefijo
(define (prefijo-con-palabra w p)
  (if (null? (cdr w))
      (crea-prefijo (prefijo-caracter p) #t (prefijo-hijos p))
      (crea-prefijo (prefijo-caracter p)
                    (prefijo-final? p)
                    (con-palabra (cdr w) (prefijo-hijos p)))))

; Se insertan de la última a la primera; el orden no cambia el
; diccionario.
; firma: (lista-de cadena) -> (lista-de prefijo)
(define (diccionario-de cadenas)
  (if (null? cadenas)
      '()
      (con-palabra (string->list (car cadenas))
                   (diccionario-de (cdr cadenas)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (ordenadas cadenas)
  (listado (diccionario-de cadenas)))
;;; alternativa con-orden
; Un nodo de un árbol de prefijos: un carácter, si alguna palabra
; termina en él, y sus hijos, ordenados por carácter.
; firma: caracter booleano (lista-de prefijo) -> prefijo
(define (crea-prefijo caracter final hijos)
  (list 'prefijo caracter final hijos))

; firma: prefijo -> caracter
(define (prefijo-caracter p)
  (cadr p))

; firma: prefijo -> booleano
(define (prefijo-final? p)
  (caddr p))

; firma: prefijo -> (lista-de prefijo)
(define (prefijo-hijos p)
  (cadddr p))

; firma: a -> booleano
(define (prefijo? x)
  (and (pair? x) (eq? (car x) 'prefijo)))

; Un diccionario es un bosque de prefijos, ordenado por carácter. Este
; guarda mar, masa, mesa, sal, sol y sola.
(define diccionario
  (list (crea-prefijo #\m #f
                      (list (crea-prefijo #\a #f
                                          (list (crea-prefijo #\r #t '())
                                                (crea-prefijo #\s #f
                                                              (list (crea-prefijo #\a #t '())))))
                            (crea-prefijo #\e #f
                                          (list (crea-prefijo #\s #f
                                                              (list (crea-prefijo #\a #t '())))))))
        (crea-prefijo #\s #f
                      (list (crea-prefijo #\a #f
                                          (list (crea-prefijo #\l #t '())))
                            (crea-prefijo #\o #f
                                          (list (crea-prefijo #\l #t
                                                              (list (crea-prefijo #\a #t '())))))))))

; Uno si una palabra termina aquí, más las de los hijos.
; firma: prefijo -> natural
(define (cantidad-de-palabras p)
  (+ (if (prefijo-final? p) 1 0)
     (cantidad-de-palabras-bosque (prefijo-hijos p))))

; firma: (lista-de prefijo) -> natural
(define (cantidad-de-palabras-bosque b)
  (if (null? b)
      0
      (+ (cantidad-de-palabras (car b))
         (cantidad-de-palabras-bosque (cdr b)))))

; Las palabras que pasan por p, como listas de caracteres: la del propio
; carácter si es final, y después las de los hijos, con el carácter
; adelante.
; firma: prefijo -> (lista-de (lista-de caracter))
(define (palabras p)
  (let ((de-los-hijos (con-caracter-adelante
                       (prefijo-caracter p)
                       (palabras-bosque (prefijo-hijos p)))))
    (if (prefijo-final? p)
        (cons (list (prefijo-caracter p)) de-los-hijos)
        de-los-hijos)))

; firma: (lista-de prefijo) -> (lista-de (lista-de caracter))
(define (palabras-bosque b)
  (if (null? b)
      '()
      (append (palabras (car b))
              (palabras-bosque (cdr b)))))

; firma: caracter (lista-de (lista-de caracter)) -> (lista-de (lista-de caracter))
(define (con-caracter-adelante c listas)
  (if (null? listas)
      '()
      (cons (cons c (car listas))
            (con-caracter-adelante c (cdr listas)))))

; firma: (lista-de prefijo) -> (lista-de cadena)
(define (listado b)
  (cadenas-de (palabras-bosque b)))

; firma: (lista-de (lista-de caracter)) -> (lista-de cadena)
(define (cadenas-de listas)
  (if (null? listas)
      '()
      (cons (list->string (car listas))
            (cadenas-de (cdr listas)))))

; firma: (lista-de caracter) prefijo -> booleano
(define (en-prefijo? w p)
  (and (char=? (car w) (prefijo-caracter p))
       (if (null? (cdr w))
           (prefijo-final? p)
           (en-diccionario? (cdr w) (prefijo-hijos p)))))

; El bosque está ordenado: si el primer carácter de la palabra es menor
; que el del primer nodo, no puede estar en ninguno de los que siguen.
; firma: (lista-de caracter) (lista-de prefijo) -> booleano
(define (en-diccionario? w b)
  (cond ((or (null? w) (null? b)) #f)
        ((char<? (car w) (prefijo-caracter (car b))) #f)
        ((char=? (car w) (prefijo-caracter (car b))) (en-prefijo? w (car b)))
        (else (en-diccionario? w (cdr b)))))

; La cadena de nodos de una palabra que no comparte nada, escrita aparte.
; firma: (lista-de caracter) -> prefijo
(define (cadena-de-prefijos w)
  (if (null? (cdr w))
      (crea-prefijo (car w) #t '())
      (crea-prefijo (car w) #f (list (cadena-de-prefijos (cdr w))))))

; firma: (lista-de caracter) (lista-de prefijo) -> (lista-de prefijo)
(define (con-palabra w b)
  (cond ((null? w) b)
        ((null? b) (list (cadena-de-prefijos w)))
        ((char<? (car w) (prefijo-caracter (car b)))
         (cons (cadena-de-prefijos w) b))
        ((char=? (car w) (prefijo-caracter (car b)))
         (cons (prefijo-con-palabra w (car b)) (cdr b)))
        (else (cons (car b) (con-palabra w (cdr b))))))

; firma: (lista-de caracter) prefijo -> prefijo
(define (prefijo-con-palabra w p)
  (if (null? (cdr w))
      (crea-prefijo (prefijo-caracter p) #t (prefijo-hijos p))
      (crea-prefijo (prefijo-caracter p)
                    (prefijo-final? p)
                    (con-palabra (cdr w) (prefijo-hijos p)))))

; Se insertan de la última a la primera; el orden no cambia el
; diccionario.
; firma: (lista-de cadena) -> (lista-de prefijo)
(define (diccionario-de cadenas)
  (if (null? cadenas)
      '()
      (con-palabra (string->list (car cadenas))
                   (diccionario-de (cdr cadenas)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (ordenadas cadenas)
  (listado (diccionario-de cadenas)))
;;; pruebas
(probar "el diccionario de ejemplo guarda seis palabras"
        (cantidad-de-palabras-bosque diccionario)
        6)
(probar "el diccionario vacío no guarda ninguna"
        (cantidad-de-palabras-bosque '())
        0)
(probar "las que empiezan con s: sal, sol y sola"
        (cantidad-de-palabras (cadr diccionario))
        3)
(probar "un nodo final sin hijos"
        (cantidad-de-palabras (crea-prefijo #\a #t '()))
        1)
(probar "las palabras de un nodo, como listas"
        (palabras (cadr diccionario))
        '((#\s #\a #\l) (#\s #\o #\l) (#\s #\o #\l #\a)))
(probar "las palabras del diccionario vacío"
        (palabras-bosque '())
        '())
(probar "el listado, en orden"
        (listado diccionario)
        '("mar" "masa" "mesa" "sal" "sol" "sola"))
(probar "una palabra de una letra"
        (listado (list (crea-prefijo #\y #t '())))
        '("y"))
(probar "sol está"
        (en-diccionario? (string->list "sol") diccionario)
        #t)
(probar "sola también: sigue después de un final"
        (en-diccionario? (string->list "sola") diccionario)
        #t)
(probar "mas es un prefijo, no una palabra"
        (en-diccionario? (string->list "mas") diccionario)
        #f)
(probar "solar se pasa del camino"
        (en-diccionario? (string->list "solar") diccionario)
        #f)
(probar "luna no empieza como ninguna"
        (en-diccionario? (string->list "luna") diccionario)
        #f)
(probar "la palabra vacía no está"
        (en-diccionario? '() diccionario)
        #f)
(probar "en-prefijo? con otro carácter"
        (en-prefijo? (string->list "sal") (car diccionario))
        #f)
(probar "agregar una palabra a un diccionario vacío"
        (con-palabra (string->list "pan") '())
        (list (crea-prefijo #\p #f (list (crea-prefijo #\a #f (list (crea-prefijo #\n #t '())))))))
(probar "agregar un prefijo de una que está: ma"
        (listado (con-palabra (string->list "ma") diccionario))
        '("ma" "mar" "masa" "mesa" "sal" "sol" "sola"))
(probar "agregar una que va en el medio"
        (listado (con-palabra (string->list "pez") diccionario))
        '("mar" "masa" "mesa" "pez" "sal" "sol" "sola"))
(probar "agregar una que va al principio y otra al final"
        (listado (con-palabra (string->list "zorro") (con-palabra (string->list "ala") diccionario)))
        '("ala" "mar" "masa" "mesa" "sal" "sol" "sola" "zorro"))
(probar "agregar una que ya está no cambia nada"
        (con-palabra (string->list "sol") diccionario)
        diccionario)
(probar "el diccionario viejo no cambia"
        (let ((nuevo (con-palabra (string->list "sal") (con-palabra (string->list "ola") diccionario))))
          (listado diccionario))
        '("mar" "masa" "mesa" "sal" "sol" "sola"))
(probar "prefijo-con-palabra marca un nodo interno como final"
        (prefijo-con-palabra (string->list "so") (cadr diccionario))
        (crea-prefijo #\s #f
                      (list (crea-prefijo #\a #f (list (crea-prefijo #\l #t '())))
                            (crea-prefijo #\o #t
                                          (list (crea-prefijo #\l #t (list (crea-prefijo #\a #t '()))))))))
(probar "el diccionario de las seis palabras, en otro orden"
        (diccionario-de '("sola" "mesa" "sal" "mar" "sol" "masa"))
        diccionario)
(probar "el diccionario de ninguna"
        (diccionario-de '())
        '())
(probar "ordenar, sin repetidas"
        (ordenadas '("sol" "mar" "sol" "a" "ama" "am"))
        '("a" "am" "ama" "mar" "sol"))
(probar "ordenar una lista ya ordenada"
        (ordenadas '("ala" "alas" "bote"))
        '("ala" "alas" "bote"))
(probar "la cadena vacía no entra"
        (ordenadas '("" "uno"))
        '("uno"))
(define (crea-prefijo caracter final hijos)
  (list final hijos caracter))
(define (prefijo-caracter p)
  (caddr p))
(define (prefijo-final? p)
  (car p))
(define (prefijo-hijos p)
  (cadr p))
(probar "con otra representación: ordenar"
        (ordenadas '("sol" "sal" "sola" "mar"))
        '("mar" "sal" "sol" "sola"))
(probar "con otra representación: buscar"
        (en-diccionario? (string->list "sola") (diccionario-de '("sol" "sal" "sola" "mar")))
        #t)
(probar "con otra representación: contar"
        (cantidad-de-palabras-bosque (diccionario-de '("sol" "sal" "sola" "mar" "sal")))
        4)
(probar "con otra representación: un prefijo no está"
        (en-diccionario? (string->list "so") (diccionario-de '("sol" "sal")))
        #f)
