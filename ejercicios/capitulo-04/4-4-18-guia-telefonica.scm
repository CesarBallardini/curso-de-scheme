; fuentes: CA-ej-trie-telefonico, CA-8.23, CA-8.24, CA-8.25, CA-8.26, CA-ej-trie-consulta-con-menu
;;; propuesto
; Una guía telefónica se consulta tecleando el nombre: cada letra es
; una tecla del 2 al 9. Un valor etiquetado junta un abonado con las
; teclas de su nombre. Una guía es vacía, o un nodo con los valores
; cuyo nombre lleva hasta él y ocho hijos, uno por tecla. Escribir:
; A. etiquetas-vacias?, si un valor etiquetado no tiene etiquetas;
; B. primera-etiqueta, su primera etiqueta;
; C. sin-primera-etiqueta, el valor etiquetado sin la primera etiqueta
;    (uno nuevo, con el mismo valor);
; D. abonado-etiquetado, el valor etiquetado de un abonado, con las
;    teclas de su nombre;
; E. valores-de-teclas, los valores del nodo al que llevan las teclas
;    apretadas, o () si no hay nodo.
; (primera-etiqueta (abonado-etiquetado luz))          ; ⇒ 5
; (valores-de-teclas '(2 3 2) guia-de-ejemplo)
; ; ⇒ ((abonado "Ada" 4471) (abonado "Bea" 4502))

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

; firma: etiquetado -> booleano
(define (etiquetas-vacias? e)
  ...)

; firma: etiquetado -> natural
(define (primera-etiqueta e)
  ...)

; firma: etiquetado -> etiquetado
(define (sin-primera-etiqueta e)
  ...)

; firma: abonado -> etiquetado
(define (abonado-etiquetado a)
  ...)

; firma: (lista-de natural) guia -> (lista-de a)
(define (valores-de-teclas teclas g)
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

; firma: etiquetado -> booleano
(define (etiquetas-vacias? e)
  (null? (etiquetado-etiquetas e)))

; firma: etiquetado -> natural
(define (primera-etiqueta e)
  (car (etiquetado-etiquetas e)))

; Un registro nuevo: el de e no cambia.
; firma: etiquetado -> etiquetado
(define (sin-primera-etiqueta e)
  (crea-etiquetado (cdr (etiquetado-etiquetas e))
                   (etiquetado-valor e)))

; firma: abonado -> etiquetado
(define (abonado-etiquetado a)
  (crea-etiquetado (teclas-de-nombre (abonado-nombre a)) a))

; Se baja por la guía una tecla por vez. Sin teclas, el nodo al que se
; llegó es el buscado; una guía vacía no tiene valores.
; firma: (lista-de natural) guia -> (lista-de a)
(define (valores-de-teclas teclas g)
  (cond ((guia-vacia? g) '())
        ((null? teclas) (guia-valores g))
        (else (valores-de-teclas (cdr teclas)
                                 (guia-hijo g (car teclas))))))
;;; alternativa en-dos-pasos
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

; firma: etiquetado -> booleano
(define (etiquetas-vacias? e)
  (null? (etiquetado-etiquetas e)))

; firma: etiquetado -> natural
(define (primera-etiqueta e)
  (car (etiquetado-etiquetas e)))

; firma: etiquetado -> etiquetado
(define (sin-primera-etiqueta e)
  (crea-etiquetado (cdr (etiquetado-etiquetas e))
                   (etiquetado-valor e)))

; firma: abonado -> etiquetado
(define (abonado-etiquetado a)
  (crea-etiquetado (teclas-de-nombre (abonado-nombre a)) a))

; Primero el nodo al que llevan las teclas, o la guía vacía.
; firma: (lista-de natural) guia -> guia
(define (guia-de-teclas teclas g)
  (if (or (null? teclas) (guia-vacia? g))
      g
      (guia-de-teclas (cdr teclas) (guia-hijo g (car teclas)))))

; Después, sus valores.
; firma: (lista-de natural) guia -> (lista-de a)
(define (valores-de-teclas teclas g)
  (let ((nodo (guia-de-teclas teclas g)))
    (if (guia-vacia? nodo)
        '()
        (guia-valores nodo))))
;;; pruebas
(probar "etiquetas vacías"
        (etiquetas-vacias? (crea-etiquetado '() ada))
        #t)
(probar "etiquetas no vacías"
        (etiquetas-vacias? (crea-etiquetado '(2 3 2) ada))
        #f)
(probar "la primera etiqueta de Teo"
        (primera-etiqueta (crea-etiquetado '(8 3 6) teo))
        8)
(probar "sin la primera etiqueta: quedan las otras"
        (etiquetado-etiquetas (sin-primera-etiqueta (crea-etiquetado '(5 8 9) luz)))
        '(8 9))
(probar "sin la primera etiqueta: el valor es el mismo"
        (abonado-telefono (etiquetado-valor (sin-primera-etiqueta (crea-etiquetado '(5 8 9) luz))))
        4914)
(probar "sin la primera etiqueta: el registro viejo no cambia"
        (let ((e (crea-etiquetado '(5 8 9) luz)))
          (let ((otro (sin-primera-etiqueta e)))
            (etiquetado-etiquetas e)))
        '(5 8 9))
(probar "el abonado etiquetado de Teo"
        (abonado-etiquetado teo)
        (crea-etiquetado '(8 3 6) teo))
(probar "la primera etiqueta del abonado etiquetado de Luz"
        (primera-etiqueta (abonado-etiquetado luz))
        5)
(probar "las teclas de Ada y de Bea son las mismas"
        (etiquetado-etiquetas (abonado-etiquetado bea))
        (etiquetado-etiquetas (abonado-etiquetado ada)))
(probar "2-3-2 lleva a Ada y a Bea"
        (valores-de-teclas '(2 3 2) guia-de-ejemplo)
        (list ada bea))
(probar "5-8 lleva a Lu, en un nodo con hijos"
        (valores-de-teclas '(5 8) guia-de-ejemplo)
        (list lu))
(probar "5-8-9 lleva a Luz"
        (valores-de-teclas '(5 8 9) guia-de-ejemplo)
        (list luz))
(probar "5 sola lleva a un nodo sin valores"
        (valores-de-teclas '(5) guia-de-ejemplo)
        '())
(probar "sin teclas, la raíz, que no tiene valores"
        (valores-de-teclas '() guia-de-ejemplo)
        '())
(probar "9-9 cae en una guía vacía"
        (valores-de-teclas '(9 9) guia-de-ejemplo)
        '())
(probar "más teclas de las que tiene el camino"
        (valores-de-teclas '(5 8 9 2) guia-de-ejemplo)
        '())
(probar "la guía vacía"
        (valores-de-teclas '(2) guia-vacia)
        '())
(define (crea-etiquetado etiquetas valor)
  (list etiquetas valor))
(define (etiquetado-etiquetas e)
  (car e))
(define (etiquetado-valor e)
  (cadr e))
(define (crea-guia valores hijos)
  (list valores hijos))
(define (guia-valores g)
  (car g))
(define (guia-hijos g)
  (cadr g))
(probar "con otra representación: la primera etiqueta"
        (primera-etiqueta (crea-etiquetado '(3 8 2) eva))
        3)
(probar "con otra representación: sin la primera etiqueta"
        (sin-primera-etiqueta (crea-etiquetado '(3 8 2) eva))
        (crea-etiquetado '(8 2) eva))
(probar "con otra representación: el abonado etiquetado"
        (abonado-etiquetado ema)
        (crea-etiquetado '(3 6 2) ema))
(probar "con otra representación: una guía chica"
        (valores-de-teclas '(5 8)
                           (crea-guia-por-teclas
                            '()
                            (list (cons 5 (crea-guia-por-teclas
                                           '()
                                           (list (cons 8 (crea-guia-por-teclas (list lu) '()))))))))
        (list lu))
