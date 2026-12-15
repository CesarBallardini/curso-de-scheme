; fuentes: 61A-H8.X
;;; propuesto
; Las expresiones son las de un Scheme chico, como datos: números,
; variables, (lambda (x ...) cuerpo) con un solo cuerpo, y llamadas, que
; son todas las demás listas. Se supone que la expresión no usa los
; nombres v1, v2, v3, ...
; A. renombrada: recibe una expresión e, una tabla renombres de pares
;    (viejo . nuevo) y el número n del próximo nombre nuevo. Devuelve un
;    par: la expresión con sus variables ligadas renombradas, y el número
;    del próximo nombre nuevo después de los que usó.
;    (renombrada 'y '((y . v2)) 7)               ; ⇒ (v2 . 7)
;    (renombrada '(lambda (x) (f x)) '() 4)      ; ⇒ ((lambda (v4) (f v4)) . 5)
; B. con-nombres-unicos: la expresión con sus variables ligadas
;    renombradas v1, v2, ..., en el orden en que aparecen sus parámetros,
;    de izquierda a derecha. Las libres quedan como están.
;    (con-nombres-unicos '(lambda (x y) ((lambda (x) (+ x y)) x)))
;    ; ⇒ (lambda (v1 v2) ((lambda (v3) (+ v3 v2)) v1))

; El nombre nuevo número n: v1, v2, ...
; firma: natural-positivo -> simbolo
(define (nombre-nuevo n)
  (string->symbol (string-append "v" (number->string n))))

; firma: expresion (tabla-de simbolo simbolo) natural-positivo -> (par-de expresion natural-positivo)
(define (renombrada e renombres n)
  ...)

; firma: expresion -> expresion
(define (con-nombres-unicos e)
  ...)
;;; solucion
(define (nombre-nuevo n)
  (string->symbol (string-append "v" (number->string n))))

; Los pares (parametro . nombre-nuevo) de una lista de parámetros, con
; nombres nuevos desde el número n.
; firma: (lista-de simbolo) natural-positivo -> (tabla-de simbolo simbolo)
(define (renombres-de-parametros parametros n)
  (if (null? parametros)
      '()
      (cons (cons (car parametros) (nombre-nuevo n))
            (renombres-de-parametros (cdr parametros) (+ n 1)))))

; Una lista de expresiones, de izquierda a derecha: cada una empieza a
; numerar donde terminó la anterior.
; firma: (lista-de expresion) (tabla-de simbolo simbolo) natural-positivo -> (par-de (lista-de expresion) natural-positivo)
(define (expresiones-renombradas es renombres n)
  (if (null? es)
      (cons '() n)
      (let* ((primera (renombrada (car es) renombres n))
             (resto (expresiones-renombradas (cdr es) renombres (cdr primera))))
        (cons (cons (car primera) (car resto))
              (cdr resto)))))

; Una variable se busca en la tabla: si está, la liga una lambda de
; alrededor; si no, es libre. Una lambda toma un nombre nuevo por
; parámetro, y su cuerpo ve esos renombres antes que los de afuera.
(define (renombrada e renombres n)
  (cond ((symbol? e)
         (let ((par (assq e renombres)))
           (cons (if par (cdr par) e) n)))
        ((not (pair? e))
         (cons e n))
        ((eq? (car e) 'lambda)
         (let* ((nuevos (renombres-de-parametros (cadr e) n))
                (cuerpo (renombrada (caddr e)
                                    (append nuevos renombres)
                                    (+ n (length nuevos)))))
           (cons (list 'lambda (map cdr nuevos) (car cuerpo))
                 (cdr cuerpo))))
        (else
         (expresiones-renombradas e renombres n))))

(define (con-nombres-unicos e)
  (car (renombrada e '() 1)))
;;; alternativa contando-parametros
(define (nombre-nuevo n)
  (string->symbol (string-append "v" (number->string n))))

(define (renombres-de-parametros parametros n)
  (if (null? parametros)
      '()
      (cons (cons (car parametros) (nombre-nuevo n))
            (renombres-de-parametros (cdr parametros) (+ n 1)))))

; Cuántos nombres nuevos necesita una expresión: sus parámetros, en
; todas las lambda que tiene adentro.
; firma: expresion -> natural
(define (cantidad-de-parametros e)
  (cond ((not (pair? e)) 0)
        ((eq? (car e) 'lambda)
         (+ (length (cadr e)) (cantidad-de-parametros (caddr e))))
        (else (apply + (map cantidad-de-parametros e)))))

; Solo la expresión renombrada, sin el número siguiente: en una llamada,
; cada parte empieza a numerar después de los parámetros de las
; anteriores, que se cuentan.
; firma: expresion (tabla-de simbolo simbolo) natural-positivo -> expresion
(define (expresion-renombrada e renombres n)
  (cond ((symbol? e)
         (let ((par (assq e renombres)))
           (if par (cdr par) e)))
        ((not (pair? e)) e)
        ((eq? (car e) 'lambda)
         (let ((nuevos (renombres-de-parametros (cadr e) n)))
           (list 'lambda
                 (map cdr nuevos)
                 (expresion-renombrada (caddr e)
                                       (append nuevos renombres)
                                       (+ n (length nuevos))))))
        (else (llamada-renombrada e renombres n))))

; firma: (lista-de expresion) (tabla-de simbolo simbolo) natural-positivo -> (lista-de expresion)
(define (llamada-renombrada es renombres n)
  (if (null? es)
      '()
      (cons (expresion-renombrada (car es) renombres n)
            (llamada-renombrada (cdr es)
                                renombres
                                (+ n (cantidad-de-parametros (car es)))))))

(define (renombrada e renombres n)
  (cons (expresion-renombrada e renombres n)
        (+ n (cantidad-de-parametros e))))

(define (con-nombres-unicos e)
  (car (renombrada e '() 1)))
;;; pruebas
(probar "una variable ligada toma su nombre nuevo"
        (renombrada 'y '((y . v2)) 7)
        '(v2 . 7))
(probar "una variable libre queda igual"
        (renombrada 'z '((y . v2)) 7)
        '(z . 7))
(probar "un número queda igual y no gasta nombres"
        (renombrada 5 '() 1)
        '(5 . 1))
(probar "una lambda gasta un nombre por parámetro"
        (renombrada '(lambda (x) (f x)) '() 4)
        '((lambda (v4) (f v4)) . 5))
(probar "una llamada con una ligada de afuera y una lambda adentro"
        (renombrada '(g x (lambda (x) x)) '((x . v1)) 2)
        '((g v1 (lambda (v2) v2)) . 3))
(probar "dos lambda anidadas con el mismo parámetro"
        (con-nombres-unicos '(lambda (x) (lambda (x) x)))
        '(lambda (v1) (lambda (v2) v2)))
(probar "la x de adentro y la de afuera quedan distintas"
        (con-nombres-unicos '(lambda (x y) ((lambda (x) (+ x y)) x)))
        '(lambda (v1 v2) ((lambda (v3) (+ v3 v2)) v1)))
(probar "dos lambda lado a lado"
        (con-nombres-unicos '((lambda (a) a) (lambda (a) (a 1))))
        '((lambda (v1) v1) (lambda (v2) (v2 1))))
(probar "la cuenta sigue después de una lambda con otra adentro"
        (con-nombres-unicos '(f (lambda (x) (lambda (y) (x y))) (lambda (z) z)))
        '(f (lambda (v1) (lambda (v2) (v1 v2))) (lambda (v3) v3)))
(probar "sin lambda no cambia nada"
        (con-nombres-unicos '(+ a 1))
        '(+ a 1))
(probar "una lambda sin parámetros"
        (con-nombres-unicos '(lambda () (lambda (x) x)))
        '(lambda () (lambda (v1) v1)))
(probar "una variable sola"
        (con-nombres-unicos 'x)
        'x)
