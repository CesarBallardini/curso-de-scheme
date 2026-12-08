; fuentes: CA-8.27
;;; propuesto
; Los abonados y los valores etiquetados de los ejercicios 4-4-18 y
; 4-4-27: cada etiquetado junta un abonado con las teclas de su nombre.
; Escribir, sin recursión:
; A. con-primera-etiqueta: los etiquetados de una lista cuya primera
;    etiqueta es la tecla dada, sin esa etiqueta, en su orden. Ninguno
;    tiene las etiquetas vacías. Con filtrar y map: primero quedarse con
;    los de esa tecla, después quitarles la etiqueta.
; B. por-primera-etiqueta: el reparto de una lista de etiquetados en
;    ocho listas, una por tecla de la 2 a la 9, cada una con los de esa
;    primera etiqueta, ya sin ella. Con map sobre la lista de teclas.
; (map etiquetado-etiquetas (con-primera-etiqueta etiquetados 5))
; ; ⇒ ((8) (8 9))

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

(define etiquetados
  (map abonado-etiquetado (list ada bea ana ema eva lu luz teo)))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  ...)

; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Dos pasos encadenados: filtrar con una lambda que ve tecla, y map
; con el selector que quita la etiqueta.
; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  (map sin-primera-etiqueta
       (filtrar (lambda (e) (= (primera-etiqueta e) tecla)) es)))

; Una lista por tecla: la lambda ve es, y recibe cada tecla.
; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
  (map (lambda (tecla) (con-primera-etiqueta es tecla))
       '(2 3 4 5 6 7 8 9)))
;;; alternativa con-mapeo-aplanado
; Cada etiquetado da una lista: con él adentro, ya sin la etiqueta, si
; es de la tecla, o vacía si no. mapeo-aplanado las junta.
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

; mapeo-aplanado, de la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  (mapeo-aplanado (lambda (e)
                    (if (= (primera-etiqueta e) tecla)
                        (list (sin-primera-etiqueta e))
                        '()))
                  es))

; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
  (map (lambda (tecla) (con-primera-etiqueta es tecla))
       '(2 3 4 5 6 7 8 9)))
;;; alternativa de-primer-orden
; Las versiones del ejercicio 4-4-27, con su recursión.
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

; firma: (lista-de etiquetado) natural -> (lista-de etiquetado)
(define (con-primera-etiqueta es tecla)
  (cond ((null? es) '())
        ((= (primera-etiqueta (car es)) tecla)
         (cons (sin-primera-etiqueta (car es))
               (con-primera-etiqueta (cdr es) tecla)))
        (else (con-primera-etiqueta (cdr es) tecla))))

; firma: (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta es)
  (por-primera-etiqueta-desde 2 es))

; firma: natural (lista-de etiquetado) -> (lista-de (lista-de etiquetado))
(define (por-primera-etiqueta-desde tecla es)
  (if (> tecla 9)
      '()
      (cons (con-primera-etiqueta es tecla)
            (por-primera-etiqueta-desde (+ tecla 1) es))))
;;; pruebas
(probar "A: los de la 5, sin el 5"
        (con-primera-etiqueta (map abonado-etiquetado (list lu ada luz)) 5)
        (list (crea-etiquetado '(8) lu) (crea-etiquetado '(8 9) luz)))
(probar "A: los de la 2, en su orden"
        (map etiquetado-valor (con-primera-etiqueta (map abonado-etiquetado (list bea teo ana ada)) 2))
        (list bea ana ada))
(probar "A: otra tecla, otra respuesta"
        (map etiquetado-valor (con-primera-etiqueta (map abonado-etiquetado (list bea teo ana ada)) 8))
        (list teo))
(probar "A: ninguno de esa tecla" (con-primera-etiqueta (map abonado-etiquetado (list ema eva)) 7) '())
(probar "A: la lista vacía" (con-primera-etiqueta '() 2) '())
(probar "A: uno con una sola etiqueta queda sin etiquetas"
        (con-primera-etiqueta (list (crea-etiquetado '(4) 'hola) (crea-etiquetado '(4 4) 'chau)) 4)
        (list (crea-etiquetado '() 'hola) (crea-etiquetado '(4) 'chau)))
(probar-error "A: un etiquetado sin etiquetas" (con-primera-etiqueta (list (crea-etiquetado '() lu)) 5))

(probar "B: repartir la lista vacía da ocho listas vacías"
        (por-primera-etiqueta '())
        '(() () () () () () () ()))
(probar "B: Ana va a la lista de la 2, y Lu a la de la 5"
        (por-primera-etiqueta (list (abonado-etiquetado lu) (abonado-etiquetado ana)))
        (list (list (crea-etiquetado '(6 2) ana)) '() '() (list (crea-etiquetado '(8) lu))
              '() '() '() '()))
(probar "B: en cada lista, en el orden en que venían"
        (car (por-primera-etiqueta (map abonado-etiquetado (list bea ana ada))))
        (list (crea-etiquetado '(3 2) bea) (crea-etiquetado '(6 2) ana) (crea-etiquetado '(3 2) ada)))
(probar "B: siempre ocho listas"
        (length (por-primera-etiqueta (list (abonado-etiquetado teo))))
        8)
(probar "B: entre las ocho están todos"
        (apply + (map length (por-primera-etiqueta (map abonado-etiquetado (list ada bea ana ema eva lu luz teo)))))
        8)
(define (crea-etiquetado etiquetas valor)
  (list etiquetas valor))
(define (etiquetado-etiquetas e)
  (car e))
(define (etiquetado-valor e)
  (cadr e))
(probar "A: con otra representación"
        (con-primera-etiqueta (list (abonado-etiquetado luz) (abonado-etiquetado eva)) 5)
        (list (crea-etiquetado '(8 9) luz)))
(probar "B: con otra representación"
        (por-primera-etiqueta (list (abonado-etiquetado eva)))
        (list '() (list (crea-etiquetado '(8 2) eva)) '() '() '() '() '() '()))
