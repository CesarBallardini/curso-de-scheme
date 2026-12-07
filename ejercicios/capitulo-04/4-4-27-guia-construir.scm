; fuentes: CA-8.28, CA-8.29
;;; propuesto
; Con los registros y los datos del ejercicio 4-4-18, construir la guía
; a partir de una lista de abonados. Escribir:
; A. por-primera-etiqueta, que reparte una lista de etiquetados (todos
;    con etiquetas) en ocho listas, una por tecla de la 2 a la 9, cada
;    una con los de esa primera etiqueta, ya sin ella y en el orden en
;    que venían; con con-primera-etiqueta, que está escrita;
; B. valores-sin-etiquetas, los valores de los etiquetados sin
;    etiquetas, y con-etiquetas, los etiquetados que todavía tienen;
; C. guia-de-etiquetados, la guía de una lista de etiquetados (la
;    vacía, si no hay ninguno; si no, los sin etiquetas en la raíz y el
;    resto repartido en los ocho hijos), con guias-de-listas, la lista
;    de las guías de una lista de listas;
; D. etiquetados-de-abonados y guia-de-abonados.
; (equal? (guia-de-abonados (list ada bea ana ema eva lu luz teo))
;         guia-de-ejemplo)                       ; ⇒ #t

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

; Del ejercicio 4-4-18.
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

; firma: (lista-de natural) guia -> (lista-de a)
(define (valores-de-teclas teclas g)
  (cond ((guia-vacia? g) '())
        ((null? teclas) (guia-valores g))
        (else (valores-de-teclas (cdr teclas)
                                 (guia-hijo g (car teclas))))))

; Los etiquetados cuya primera etiqueta es tecla, sin esa etiqueta.
; Ninguno tiene las etiquetas vacías.
; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  (cond ((null? es) '())
        ((= (primera-etiqueta (car es)) tecla)
         (cons (sin-primera-etiqueta (car es))
               (con-primera-etiqueta (cdr es) tecla)))
        (else (con-primera-etiqueta (cdr es) tecla))))

; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
  ...)

; firma: (lista-de etiquetado) -> (lista-de a)
(define (valores-sin-etiquetas es)
  ...)

; firma: (lista-de etiquetado) -> (lista-de etiquetado)
(define (con-etiquetas es)
  ...)

; firma: (lista-de etiquetado) -> guia
(define (guia-de-etiquetados es)
  ...)

; firma: (lista-de (lista-de etiquetado)) -> (lista-de guia)
(define (guias-de-listas listas)
  ...)

; firma: (lista-de abonado) -> (lista-de etiquetado)
(define (etiquetados-de-abonados as)
  ...)

; firma: (lista-de abonado) -> guia
(define (guia-de-abonados as)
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

; Del ejercicio 4-4-18.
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

; firma: (lista-de natural) guia -> (lista-de a)
(define (valores-de-teclas teclas g)
  (cond ((guia-vacia? g) '())
        ((null? teclas) (guia-valores g))
        (else (valores-de-teclas (cdr teclas)
                                 (guia-hijo g (car teclas))))))

; Los etiquetados cuya primera etiqueta es tecla, sin esa etiqueta.
; Ninguno tiene las etiquetas vacías.
; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  (cond ((null? es) '())
        ((= (primera-etiqueta (car es)) tecla)
         (cons (sin-primera-etiqueta (car es))
               (con-primera-etiqueta (cdr es) tecla)))
        (else (con-primera-etiqueta (cdr es) tecla))))

; Una lista por tecla, desde la 2 hasta la 9.
; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
  (por-primera-etiqueta-desde 2 es))

; firma: natural (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta-desde tecla es)
  (if (> tecla 9)
      '()
      (cons (con-primera-etiqueta es tecla)
            (por-primera-etiqueta-desde (+ tecla 1) es))))

; Los valores de los etiquetados que ya no tienen etiquetas, en orden.
; firma: (lista-de etiquetado) -> (lista-de a)
(define (valores-sin-etiquetas es)
  (cond ((null? es) '())
        ((etiquetas-vacias? (car es))
         (cons (etiquetado-valor (car es)) (valores-sin-etiquetas (cdr es))))
        (else (valores-sin-etiquetas (cdr es)))))

; Los etiquetados a los que les quedan etiquetas.
; firma: (lista-de etiquetado) -> (lista-de etiquetado)
(define (con-etiquetas es)
  (cond ((null? es) '())
        ((etiquetas-vacias? (car es)) (con-etiquetas (cdr es)))
        (else (cons (car es) (con-etiquetas (cdr es))))))

; Los de etiquetas vacías van a la raíz; el resto se reparte en ocho
; listas, y cada una da un hijo.
; firma: (lista-de etiquetado) -> guia
(define (guia-de-etiquetados es)
  (if (null? es)
      guia-vacia
      (crea-guia (valores-sin-etiquetas es)
                 (guias-de-listas (por-primera-etiqueta (con-etiquetas es))))))

; La guía de cada lista: el bosque de la guía.
; firma: (lista-de (lista-de etiquetado)) -> (lista-de guia)
(define (guias-de-listas listas)
  (if (null? listas)
      '()
      (cons (guia-de-etiquetados (car listas))
            (guias-de-listas (cdr listas)))))

; firma: (lista-de abonado) -> (lista-de etiquetado)
(define (etiquetados-de-abonados as)
  (if (null? as)
      '()
      (cons (abonado-etiquetado (car as))
            (etiquetados-de-abonados (cdr as)))))

; firma: (lista-de abonado) -> guia
(define (guia-de-abonados as)
  (guia-de-etiquetados (etiquetados-de-abonados as)))
;;; alternativa en-una-pasada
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

; Del ejercicio 4-4-18.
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

; firma: (lista-de natural) guia -> (lista-de a)
(define (valores-de-teclas teclas g)
  (cond ((guia-vacia? g) '())
        ((null? teclas) (guia-valores g))
        (else (valores-de-teclas (cdr teclas)
                                 (guia-hijo g (car teclas))))))

; Los etiquetados cuya primera etiqueta es tecla, sin esa etiqueta.
; Ninguno tiene las etiquetas vacías.
; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  (cond ((null? es) '())
        ((= (primera-etiqueta (car es)) tecla)
         (cons (sin-primera-etiqueta (car es))
               (con-primera-etiqueta (cdr es) tecla)))
        (else (con-primera-etiqueta (cdr es) tecla))))

; Cada etiquetado va, sin su primera etiqueta, adelante de la lista de
; su tecla; el resto ya está repartido. Una sola pasada por la lista.
; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
  (if (null? es)
      (list '() '() '() '() '() '() '() '())
      (agregado-en (- (primera-etiqueta (car es)) 2)
                   (sin-primera-etiqueta (car es))
                   (por-primera-etiqueta (cdr es)))))

; Las listas, con x adelante de la de posición k (desde 0).
; firma: natural a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (agregado-en k x listas)
  (if (= k 0)
      (cons (cons x (car listas)) (cdr listas))
      (cons (car listas) (agregado-en (- k 1) x (cdr listas)))))

; Los valores de los etiquetados que ya no tienen etiquetas, en orden.
; firma: (lista-de etiquetado) -> (lista-de a)
(define (valores-sin-etiquetas es)
  (cond ((null? es) '())
        ((etiquetas-vacias? (car es))
         (cons (etiquetado-valor (car es)) (valores-sin-etiquetas (cdr es))))
        (else (valores-sin-etiquetas (cdr es)))))

; Los etiquetados a los que les quedan etiquetas.
; firma: (lista-de etiquetado) -> (lista-de etiquetado)
(define (con-etiquetas es)
  (cond ((null? es) '())
        ((etiquetas-vacias? (car es)) (con-etiquetas (cdr es)))
        (else (cons (car es) (con-etiquetas (cdr es))))))

; Los de etiquetas vacías van a la raíz; el resto se reparte en ocho
; listas, y cada una da un hijo.
; firma: (lista-de etiquetado) -> guia
(define (guia-de-etiquetados es)
  (if (null? es)
      guia-vacia
      (crea-guia (valores-sin-etiquetas es)
                 (guias-de-listas (por-primera-etiqueta (con-etiquetas es))))))

; La guía de cada lista: el bosque de la guía.
; firma: (lista-de (lista-de etiquetado)) -> (lista-de guia)
(define (guias-de-listas listas)
  (if (null? listas)
      '()
      (cons (guia-de-etiquetados (car listas))
            (guias-de-listas (cdr listas)))))

; firma: (lista-de abonado) -> (lista-de etiquetado)
(define (etiquetados-de-abonados as)
  (if (null? as)
      '()
      (cons (abonado-etiquetado (car as))
            (etiquetados-de-abonados (cdr as)))))

; firma: (lista-de abonado) -> guia
(define (guia-de-abonados as)
  (guia-de-etiquetados (etiquetados-de-abonados as)))
;;; pruebas
(probar "repartir la lista vacía da ocho listas vacías"
        (por-primera-etiqueta '())
        '(() () () () () () () ()))
(probar "Ana va a la lista de la 2, y Lu a la de la 5"
        (por-primera-etiqueta (list (abonado-etiquetado lu) (abonado-etiquetado ana)))
        (list (list (crea-etiquetado '(6 2) ana)) '() '() (list (crea-etiquetado '(8) lu))
              '() '() '() '()))
(probar "en cada lista, en el orden en que venían"
        (car (por-primera-etiqueta (etiquetados-de-abonados (list bea ana ada))))
        (list (crea-etiquetado '(3 2) bea) (crea-etiquetado '(6 2) ana) (crea-etiquetado '(3 2) ada)))
(probar "siempre ocho listas"
        (length (por-primera-etiqueta (list (abonado-etiquetado teo))))
        8)
(probar "los valores sin etiquetas, en orden"
        (valores-sin-etiquetas (list (crea-etiquetado '() lu) (crea-etiquetado '(9) luz) (crea-etiquetado '() eva)))
        (list lu eva))
(probar "los que todavía tienen etiquetas"
        (con-etiquetas (list (crea-etiquetado '() lu) (crea-etiquetado '(9) luz) (crea-etiquetado '() eva)))
        (list (crea-etiquetado '(9) luz)))
(probar "la guía de ninguno es la vacía"
        (guia-de-etiquetados '())
        guia-vacia)
(probar "un etiquetado sin etiquetas queda en la raíz"
        (guia-de-etiquetados (list (crea-etiquetado '() teo)))
        (crea-guia-por-teclas (list teo) '()))
(probar "la guía de los ocho es la del ejercicio 4-4-18"
        (guia-de-abonados (list ada bea ana ema eva lu luz teo))
        guia-de-ejemplo)
(probar "el orden de la lista no cambia la forma, sí el de los valores de un nodo"
        (valores-de-teclas '(2 3 2) (guia-de-abonados (list teo luz lu eva ema ana bea ada)))
        (list bea ada))
(probar "Lu y Luz: Lu queda en un nodo con un hijo"
        (guia-de-abonados (list luz lu))
        (crea-guia-por-teclas
         '()
         (list (cons 5 (crea-guia-por-teclas
                        '()
                        (list (cons 8 (crea-guia-por-teclas
                                       (list lu)
                                       (list (cons 9 (crea-guia-por-teclas (list luz) '())))))))))))
(probar "consultar la guía construida"
        (valores-de-teclas '(3 8 2) (guia-de-abonados (list ada bea ana ema eva lu luz teo)))
        (list eva))
(probar "guias-de-listas de dos listas"
        (guias-de-listas (list '() (list (crea-etiquetado '() ana))))
        (list guia-vacia (crea-guia-por-teclas (list ana) '())))
(probar "los etiquetados de dos abonados"
        (etiquetados-de-abonados (list teo lu))
        (list (crea-etiquetado '(8 3 6) teo) (crea-etiquetado '(5 8) lu)))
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
(probar "con otra representación: Lu y Luz"
        (guia-de-abonados (list lu luz))
        (crea-guia-por-teclas
         '()
         (list (cons 5 (crea-guia-por-teclas
                        '()
                        (list (cons 8 (crea-guia-por-teclas
                                       (list lu)
                                       (list (cons 9 (crea-guia-por-teclas (list luz) '())))))))))))
(probar "con otra representación: Ada y Bea en el mismo nodo"
        (valores-de-teclas '(2 3 2) (guia-de-abonados (list ada ana bea)))
        (list ada bea))
(probar "con otra representación: el reparto"
        (por-primera-etiqueta (list (abonado-etiquetado eva)))
        (list '() (list (crea-etiquetado '(8 2) eva)) '() '() '() '() '() '()))
