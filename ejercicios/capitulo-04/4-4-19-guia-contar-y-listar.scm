; fuentes: CA-8.18, CA-8.19
;;; propuesto
; Con la guía del ejercicio 4-4-18 (los mismos registros y los mismos
; datos), escribir:
; A. cantidad-en-guia, cuántos valores guarda una guía en todos sus
;    nodos, con cantidad-en-guia-lista para una lista de guías;
; B. valores-de-guia, la lista de todos sus valores: primero los de la
;    raíz, después los del hijo de la tecla 2, los del de la 3, y así
;    hasta la 9; con valores-de-guia-lista para una lista de guías.
; (cantidad-en-guia guia-de-ejemplo)                    ; ⇒ 8
; (valores-de-guia (guia-hijo guia-de-ejemplo 5))
; ; ⇒ ((abonado "Lu" 4833) (abonado "Luz" 4914))

; Un abonado: su nombre y su teléfono.
; firma: cadena natural -> abonado
(define (crea-abonado nombre telefono)
  (list 'abonado nombre telefono))

; firma: abonado -> cadena
(define (abonado-nombre a)
  (cadr a))

; firma: abonado -> natural
(define (abonado-telefono a)
  (caddr a))

; firma: a -> booleano
(define (abonado? x)
  (and (pair? x) (eq? (car x) 'abonado)))

; Un valor etiquetado: la lista de teclas que lleva hasta él, y el valor.
; firma: (lista-de natural) a -> etiquetado
(define (crea-etiquetado etiquetas valor)
  (list 'etiquetado etiquetas valor))

; firma: etiquetado -> (lista-de natural)
(define (etiquetado-etiquetas e)
  (cadr e))

; firma: etiquetado -> a
(define (etiquetado-valor e)
  (caddr e))

; firma: a -> booleano
(define (etiquetado? x)
  (and (pair? x) (eq? (car x) 'etiquetado)))

; Una guía es vacía, o un nodo con la lista de sus valores y exactamente
; ocho hijos, uno por cada tecla de la 2 a la 9, en orden.
(define guia-vacia '())

; firma: guia -> booleano
(define (guia-vacia? g)
  (null? g))

; firma: (lista-de a) (lista-de guia) -> guia
(define (crea-guia valores hijos)
  (list 'guia valores hijos))

; firma: guia -> (lista-de a)
(define (guia-valores g)
  (cadr g))

; firma: guia -> (lista-de guia)
(define (guia-hijos g)
  (caddr g))

; El hijo de una tecla: el de la 2 es el primero de la lista.
; firma: guia natural -> guia
(define (guia-hijo g tecla)
  (list-ref (guia-hijos g) (- tecla 2)))

; Para escribir guías a mano: ramas es una lista de asociación
; ((tecla . guia) ...), y los hijos que no nombra quedan vacíos.
; firma: (lista-de a) (lista-de (par-de natural guia)) -> guia
(define (crea-guia-por-teclas valores ramas)
  (crea-guia valores (hijos-por-teclas 2 ramas)))

; firma: natural (lista-de (par-de natural guia)) -> (lista-de guia)
(define (hijos-por-teclas tecla ramas)
  (if (> tecla 9)
      '()
      (cons (let ((rama (assv tecla ramas)))
              (if rama (cdr rama) guia-vacia))
            (hijos-por-teclas (+ tecla 1) ramas))))

; La tecla del teléfono que lleva una letra.
; firma: caracter -> natural
(define (tecla-de c)
  (case (char-downcase c)
    ((#\a #\b #\c) 2)
    ((#\d #\e #\f) 3)
    ((#\g #\h #\i) 4)
    ((#\j #\k #\l) 5)
    ((#\m #\n #\o) 6)
    ((#\p #\q #\r #\s) 7)
    ((#\t #\u #\v) 8)
    (else 9)))

; Las teclas de un nombre, una por letra.
; firma: cadena -> (lista-de natural)
(define (teclas-de-nombre nombre)
  (teclas-de-caracteres (string->list nombre)))

; firma: (lista-de caracter) -> (lista-de natural)
(define (teclas-de-caracteres cs)
  (if (null? cs)
      '()
      (cons (tecla-de (car cs))
            (teclas-de-caracteres (cdr cs)))))

(define ada (crea-abonado "Ada" 4471))
(define bea (crea-abonado "Bea" 4502))
(define ana (crea-abonado "Ana" 4390))
(define ema (crea-abonado "Ema" 4618))
(define eva (crea-abonado "Eva" 4725))
(define lu (crea-abonado "Lu" 4833))
(define luz (crea-abonado "Luz" 4914))
(define teo (crea-abonado "Teo" 4256))

; La guía de los ocho, escrita a mano: Ada y Bea comparten las teclas
; 2-3-2, y Lu, 5-8, está en el camino de Luz, 5-8-9.
(define guia-de-ejemplo
  (crea-guia-por-teclas
   '()
   (list (cons 2 (crea-guia-por-teclas
                  '()
                  (list (cons 3 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ada bea) '())))))
                        (cons 6 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ana) '()))))))))
         (cons 3 (crea-guia-por-teclas
                  '()
                  (list (cons 6 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ema) '())))))
                        (cons 8 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list eva) '()))))))))
         (cons 5 (crea-guia-por-teclas
                  '()
                  (list (cons 8 (crea-guia-por-teclas
                                 (list lu)
                                 (list (cons 9 (crea-guia-por-teclas (list luz) '()))))))))
         (cons 8 (crea-guia-por-teclas
                  '()
                  (list (cons 3 (crea-guia-por-teclas
                                 '()
                                 (list (cons 6 (crea-guia-por-teclas (list teo) '())))))))))))

; firma: guia -> natural
(define (cantidad-en-guia g)
  ...)

; firma: (lista-de guia) -> natural
(define (cantidad-en-guia-lista gs)
  ...)

; firma: guia -> (lista-de a)
(define (valores-de-guia g)
  ...)

; firma: (lista-de guia) -> (lista-de a)
(define (valores-de-guia-lista gs)
  ...)
;;; solucion
; Un abonado: su nombre y su teléfono.
; firma: cadena natural -> abonado
(define (crea-abonado nombre telefono)
  (list 'abonado nombre telefono))

; firma: abonado -> cadena
(define (abonado-nombre a)
  (cadr a))

; firma: abonado -> natural
(define (abonado-telefono a)
  (caddr a))

; firma: a -> booleano
(define (abonado? x)
  (and (pair? x) (eq? (car x) 'abonado)))

; Un valor etiquetado: la lista de teclas que lleva hasta él, y el valor.
; firma: (lista-de natural) a -> etiquetado
(define (crea-etiquetado etiquetas valor)
  (list 'etiquetado etiquetas valor))

; firma: etiquetado -> (lista-de natural)
(define (etiquetado-etiquetas e)
  (cadr e))

; firma: etiquetado -> a
(define (etiquetado-valor e)
  (caddr e))

; firma: a -> booleano
(define (etiquetado? x)
  (and (pair? x) (eq? (car x) 'etiquetado)))

; Una guía es vacía, o un nodo con la lista de sus valores y exactamente
; ocho hijos, uno por cada tecla de la 2 a la 9, en orden.
(define guia-vacia '())

; firma: guia -> booleano
(define (guia-vacia? g)
  (null? g))

; firma: (lista-de a) (lista-de guia) -> guia
(define (crea-guia valores hijos)
  (list 'guia valores hijos))

; firma: guia -> (lista-de a)
(define (guia-valores g)
  (cadr g))

; firma: guia -> (lista-de guia)
(define (guia-hijos g)
  (caddr g))

; El hijo de una tecla: el de la 2 es el primero de la lista.
; firma: guia natural -> guia
(define (guia-hijo g tecla)
  (list-ref (guia-hijos g) (- tecla 2)))

; Para escribir guías a mano: ramas es una lista de asociación
; ((tecla . guia) ...), y los hijos que no nombra quedan vacíos.
; firma: (lista-de a) (lista-de (par-de natural guia)) -> guia
(define (crea-guia-por-teclas valores ramas)
  (crea-guia valores (hijos-por-teclas 2 ramas)))

; firma: natural (lista-de (par-de natural guia)) -> (lista-de guia)
(define (hijos-por-teclas tecla ramas)
  (if (> tecla 9)
      '()
      (cons (let ((rama (assv tecla ramas)))
              (if rama (cdr rama) guia-vacia))
            (hijos-por-teclas (+ tecla 1) ramas))))

; La tecla del teléfono que lleva una letra.
; firma: caracter -> natural
(define (tecla-de c)
  (case (char-downcase c)
    ((#\a #\b #\c) 2)
    ((#\d #\e #\f) 3)
    ((#\g #\h #\i) 4)
    ((#\j #\k #\l) 5)
    ((#\m #\n #\o) 6)
    ((#\p #\q #\r #\s) 7)
    ((#\t #\u #\v) 8)
    (else 9)))

; Las teclas de un nombre, una por letra.
; firma: cadena -> (lista-de natural)
(define (teclas-de-nombre nombre)
  (teclas-de-caracteres (string->list nombre)))

; firma: (lista-de caracter) -> (lista-de natural)
(define (teclas-de-caracteres cs)
  (if (null? cs)
      '()
      (cons (tecla-de (car cs))
            (teclas-de-caracteres (cdr cs)))))

(define ada (crea-abonado "Ada" 4471))
(define bea (crea-abonado "Bea" 4502))
(define ana (crea-abonado "Ana" 4390))
(define ema (crea-abonado "Ema" 4618))
(define eva (crea-abonado "Eva" 4725))
(define lu (crea-abonado "Lu" 4833))
(define luz (crea-abonado "Luz" 4914))
(define teo (crea-abonado "Teo" 4256))

; La guía de los ocho, escrita a mano: Ada y Bea comparten las teclas
; 2-3-2, y Lu, 5-8, está en el camino de Luz, 5-8-9.
(define guia-de-ejemplo
  (crea-guia-por-teclas
   '()
   (list (cons 2 (crea-guia-por-teclas
                  '()
                  (list (cons 3 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ada bea) '())))))
                        (cons 6 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ana) '()))))))))
         (cons 3 (crea-guia-por-teclas
                  '()
                  (list (cons 6 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ema) '())))))
                        (cons 8 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list eva) '()))))))))
         (cons 5 (crea-guia-por-teclas
                  '()
                  (list (cons 8 (crea-guia-por-teclas
                                 (list lu)
                                 (list (cons 9 (crea-guia-por-teclas (list luz) '()))))))))
         (cons 8 (crea-guia-por-teclas
                  '()
                  (list (cons 3 (crea-guia-por-teclas
                                 '()
                                 (list (cons 6 (crea-guia-por-teclas (list teo) '())))))))))))

; Los valores de la raíz, más los de los ocho hijos.
; firma: guia -> natural
(define (cantidad-en-guia g)
  (if (guia-vacia? g)
      0
      (+ (length (guia-valores g))
         (cantidad-en-guia-lista (guia-hijos g)))))

; firma: (lista-de guia) -> natural
(define (cantidad-en-guia-lista gs)
  (if (null? gs)
      0
      (+ (cantidad-en-guia (car gs))
         (cantidad-en-guia-lista (cdr gs)))))

; La misma forma, con append donde la otra suma.
; firma: guia -> (lista-de a)
(define (valores-de-guia g)
  (if (guia-vacia? g)
      '()
      (append (guia-valores g)
              (valores-de-guia-lista (guia-hijos g)))))

; firma: (lista-de guia) -> (lista-de a)
(define (valores-de-guia-lista gs)
  (if (null? gs)
      '()
      (append (valores-de-guia (car gs))
              (valores-de-guia-lista (cdr gs)))))
;;; alternativa sin-append
; Un abonado: su nombre y su teléfono.
; firma: cadena natural -> abonado
(define (crea-abonado nombre telefono)
  (list 'abonado nombre telefono))

; firma: abonado -> cadena
(define (abonado-nombre a)
  (cadr a))

; firma: abonado -> natural
(define (abonado-telefono a)
  (caddr a))

; firma: a -> booleano
(define (abonado? x)
  (and (pair? x) (eq? (car x) 'abonado)))

; Un valor etiquetado: la lista de teclas que lleva hasta él, y el valor.
; firma: (lista-de natural) a -> etiquetado
(define (crea-etiquetado etiquetas valor)
  (list 'etiquetado etiquetas valor))

; firma: etiquetado -> (lista-de natural)
(define (etiquetado-etiquetas e)
  (cadr e))

; firma: etiquetado -> a
(define (etiquetado-valor e)
  (caddr e))

; firma: a -> booleano
(define (etiquetado? x)
  (and (pair? x) (eq? (car x) 'etiquetado)))

; Una guía es vacía, o un nodo con la lista de sus valores y exactamente
; ocho hijos, uno por cada tecla de la 2 a la 9, en orden.
(define guia-vacia '())

; firma: guia -> booleano
(define (guia-vacia? g)
  (null? g))

; firma: (lista-de a) (lista-de guia) -> guia
(define (crea-guia valores hijos)
  (list 'guia valores hijos))

; firma: guia -> (lista-de a)
(define (guia-valores g)
  (cadr g))

; firma: guia -> (lista-de guia)
(define (guia-hijos g)
  (caddr g))

; El hijo de una tecla: el de la 2 es el primero de la lista.
; firma: guia natural -> guia
(define (guia-hijo g tecla)
  (list-ref (guia-hijos g) (- tecla 2)))

; Para escribir guías a mano: ramas es una lista de asociación
; ((tecla . guia) ...), y los hijos que no nombra quedan vacíos.
; firma: (lista-de a) (lista-de (par-de natural guia)) -> guia
(define (crea-guia-por-teclas valores ramas)
  (crea-guia valores (hijos-por-teclas 2 ramas)))

; firma: natural (lista-de (par-de natural guia)) -> (lista-de guia)
(define (hijos-por-teclas tecla ramas)
  (if (> tecla 9)
      '()
      (cons (let ((rama (assv tecla ramas)))
              (if rama (cdr rama) guia-vacia))
            (hijos-por-teclas (+ tecla 1) ramas))))

; La tecla del teléfono que lleva una letra.
; firma: caracter -> natural
(define (tecla-de c)
  (case (char-downcase c)
    ((#\a #\b #\c) 2)
    ((#\d #\e #\f) 3)
    ((#\g #\h #\i) 4)
    ((#\j #\k #\l) 5)
    ((#\m #\n #\o) 6)
    ((#\p #\q #\r #\s) 7)
    ((#\t #\u #\v) 8)
    (else 9)))

; Las teclas de un nombre, una por letra.
; firma: cadena -> (lista-de natural)
(define (teclas-de-nombre nombre)
  (teclas-de-caracteres (string->list nombre)))

; firma: (lista-de caracter) -> (lista-de natural)
(define (teclas-de-caracteres cs)
  (if (null? cs)
      '()
      (cons (tecla-de (car cs))
            (teclas-de-caracteres (cdr cs)))))

(define ada (crea-abonado "Ada" 4471))
(define bea (crea-abonado "Bea" 4502))
(define ana (crea-abonado "Ana" 4390))
(define ema (crea-abonado "Ema" 4618))
(define eva (crea-abonado "Eva" 4725))
(define lu (crea-abonado "Lu" 4833))
(define luz (crea-abonado "Luz" 4914))
(define teo (crea-abonado "Teo" 4256))

; La guía de los ocho, escrita a mano: Ada y Bea comparten las teclas
; 2-3-2, y Lu, 5-8, está en el camino de Luz, 5-8-9.
(define guia-de-ejemplo
  (crea-guia-por-teclas
   '()
   (list (cons 2 (crea-guia-por-teclas
                  '()
                  (list (cons 3 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ada bea) '())))))
                        (cons 6 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ana) '()))))))))
         (cons 3 (crea-guia-por-teclas
                  '()
                  (list (cons 6 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list ema) '())))))
                        (cons 8 (crea-guia-por-teclas
                                 '()
                                 (list (cons 2 (crea-guia-por-teclas (list eva) '()))))))))
         (cons 5 (crea-guia-por-teclas
                  '()
                  (list (cons 8 (crea-guia-por-teclas
                                 (list lu)
                                 (list (cons 9 (crea-guia-por-teclas (list luz) '()))))))))
         (cons 8 (crea-guia-por-teclas
                  '()
                  (list (cons 3 (crea-guia-por-teclas
                                 '()
                                 (list (cons 6 (crea-guia-por-teclas (list teo) '())))))))))))

; Los valores de una guía puestos delante de resto, sin append, como
; preorden-sobre de la sección 4.2.
; firma: guia (lista-de a) -> (lista-de a)
(define (valores-de-guia-sobre g resto)
  (if (guia-vacia? g)
      resto
      (valores-sobre (guia-valores g)
                     (valores-de-guia-lista-sobre (guia-hijos g) resto))))

; firma: (lista-de guia) (lista-de a) -> (lista-de a)
(define (valores-de-guia-lista-sobre gs resto)
  (if (null? gs)
      resto
      (valores-de-guia-sobre (car gs)
                             (valores-de-guia-lista-sobre (cdr gs) resto))))

; Los valores de un nodo delante de resto.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (valores-sobre vs resto)
  (if (null? vs)
      resto
      (cons (car vs) (valores-sobre (cdr vs) resto))))

; firma: guia -> (lista-de a)
(define (valores-de-guia g)
  (valores-de-guia-sobre g '()))

; firma: (lista-de guia) -> (lista-de a)
(define (valores-de-guia-lista gs)
  (valores-de-guia-lista-sobre gs '()))

; La cantidad, como el largo de la lista.
; firma: guia -> natural
(define (cantidad-en-guia g)
  (length (valores-de-guia g)))

; firma: (lista-de guia) -> natural
(define (cantidad-en-guia-lista gs)
  (length (valores-de-guia-lista gs)))
;;; pruebas
(probar "la guía de ejemplo guarda ocho valores"
        (cantidad-en-guia guia-de-ejemplo)
        8)
(probar "la guía vacía no guarda nada"
        (cantidad-en-guia guia-vacia)
        0)
(probar "un nodo con dos valores y sin hijos"
        (cantidad-en-guia (crea-guia-por-teclas (list ada bea) '()))
        2)
(probar "los que empiezan con la tecla 2: Ada, Bea y Ana"
        (cantidad-en-guia (guia-hijo guia-de-ejemplo 2))
        3)
(probar "la lista de los ocho hijos de la raíz"
        (cantidad-en-guia-lista (guia-hijos guia-de-ejemplo))
        8)
(probar "la lista vacía de guías"
        (cantidad-en-guia-lista '())
        0)
(probar "todos los valores, en orden"
        (valores-de-guia guia-de-ejemplo)
        (list ada bea ana ema eva lu luz teo))
(probar "los de la tecla 5: Lu antes que Luz"
        (valores-de-guia (guia-hijo guia-de-ejemplo 5))
        (list lu luz))
(probar "la guía vacía no tiene valores"
        (valores-de-guia guia-vacia)
        '())
(probar "la raíz no tiene valores, pero su guía sí"
        (valores-de-guia (crea-guia-por-teclas '() (list (cons 9 (crea-guia-por-teclas (list teo) '())))))
        (list teo))
(probar "los valores de una lista de guías, en orden"
        (valores-de-guia-lista (list (guia-hijo guia-de-ejemplo 8) guia-vacia (guia-hijo guia-de-ejemplo 3)))
        (list teo ema eva))
(probar "un nodo con valores y un hijo: primero los suyos"
        (valores-de-guia (crea-guia-por-teclas (list ana) (list (cons 4 (crea-guia-por-teclas (list ada) '())))))
        (list ana ada))
(define (crea-guia valores hijos)
  (list valores hijos))
(define (guia-valores g)
  (car g))
(define (guia-hijos g)
  (cadr g))
(probar "con otra representación: la cantidad"
        (cantidad-en-guia (crea-guia-por-teclas
                           (list lu)
                           (list (cons 9 (crea-guia-por-teclas (list luz) '())))))
        2)
(probar "con otra representación: los valores"
        (valores-de-guia (crea-guia-por-teclas
                          (list lu)
                          (list (cons 9 (crea-guia-por-teclas (list luz) '())))))
        (list lu luz))
(probar "con otra representación: un nodo de dos valores"
        (valores-de-guia (crea-guia-por-teclas (list ada bea) '()))
        (list ada bea))
