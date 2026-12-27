; fuentes: TSPL-12.5.2, TSPL-12.6.4
;;; propuesto
; A. cadena-escrita: la cadena que write escribiría para un dato hecho de
; números, símbolos, cadenas, caracteres, booleanos, la lista vacía y
; pares. Una cadena va entre comillas, con \ delante de cada " y de cada
; \ que tenga adentro; un carácter va con #\ adelante (#\space y
; #\newline para el espacio y el salto de línea).
; (cadena-escrita '(a "b" (c . 1))) ; ⇒ "(a \"b\" (c . 1))"
; B. cadena-mostrada: la que escribiría display: las cadenas sin
; comillas y los caracteres sin #\, a cualquier profundidad.
; (cadena-mostrada '(a "b" #\c)) ; ⇒ "(a b c)"
; C. formateada: el formato con cada ~a cambiado por el siguiente
; argumento, mostrado, y cada ~s, por el siguiente, escrito. Cualquier
; otro carácter se copia.
; (formateada "~a + ~a = ~s" 3 4 "siete") ; ⇒ "3 + 4 = \"siete\""

; firma: valor -> cadena
(define (cadena-escrita x)
  ...)

; firma: valor -> cadena
(define (cadena-mostrada x)
  ...)

; firma: cadena valor ... -> cadena
(define (formateada formato . argumentos)
  ...)
;;; solucion
; firma: caracter -> cadena
(define (cadena-del-caracter c)
  (cond ((char=? c #\space) "#\\space")
        ((char=? c #\newline) "#\\newline")
        (else (string-append "#\\" (string c)))))

; Los caracteres de una cadena, con \ delante de " y de \, y la comilla
; que cierra al final.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (caracteres-escapados cs)
  (cond ((null? cs) (list #\"))
        ((or (char=? (car cs) #\") (char=? (car cs) #\\))
         (cons #\\ (cons (car cs) (caracteres-escapados (cdr cs)))))
        (else (cons (car cs) (caracteres-escapados (cdr cs))))))

; firma: cadena -> cadena
(define (cadena-entre-comillas s)
  (list->string (cons #\" (caracteres-escapados (string->list s)))))

; La representación de x. mostrar? dice si las cadenas y los caracteres
; van como los escribe display (#t) o como los escribe write (#f).
; firma: valor booleano -> cadena
(define (cadena-del-dato x mostrar?)
  (cond ((number? x) (number->string x))
        ((symbol? x) (symbol->string x))
        ((boolean? x) (if x "#t" "#f"))
        ((null? x) "()")
        ((char? x) (if mostrar? (string x) (cadena-del-caracter x)))
        ((string? x) (if mostrar? x (cadena-entre-comillas x)))
        ((pair? x) (string-append "(" (cadena-de-los-elementos x mostrar?) ")"))
        (else "#<desconocido>")))

; Los elementos de un par, sin los paréntesis de afuera: el car, y
; después, según el cdr, nada, un espacio y los siguientes, o un punto y
; el cdr.
; firma: par booleano -> cadena
(define (cadena-de-los-elementos x mostrar?)
  (cond ((null? (cdr x)) (cadena-del-dato (car x) mostrar?))
        ((pair? (cdr x))
         (string-append (cadena-del-dato (car x) mostrar?)
                        " "
                        (cadena-de-los-elementos (cdr x) mostrar?)))
        (else (string-append (cadena-del-dato (car x) mostrar?)
                             " . "
                             (cadena-del-dato (cdr x) mostrar?)))))

; firma: valor -> cadena
(define (cadena-escrita x)
  (cadena-del-dato x #f))

; firma: valor -> cadena
(define (cadena-mostrada x)
  (cadena-del-dato x #t))

; Si cs empieza con ~ y la letra de una directiva, el argumento va en su
; lugar y se sigue con los demás; si no, el carácter se copia.
; firma: (lista-de caracter) (lista-de valor) -> cadena
(define (texto-formateado cs argumentos)
  (cond ((null? cs) "")
        ((and (char=? (car cs) #\~) (pair? (cdr cs)) (char=? (cadr cs) #\a))
         (string-append (cadena-mostrada (car argumentos))
                        (texto-formateado (cddr cs) (cdr argumentos))))
        ((and (char=? (car cs) #\~) (pair? (cdr cs)) (char=? (cadr cs) #\s))
         (string-append (cadena-escrita (car argumentos))
                        (texto-formateado (cddr cs) (cdr argumentos))))
        (else (string-append (string (car cs))
                             (texto-formateado (cdr cs) argumentos)))))

; firma: cadena valor ... -> cadena
(define (formateada formato . argumentos)
  (texto-formateado (string->list formato) argumentos))
;;; alternativa sobre
; firma: caracter -> cadena
(define (cadena-del-caracter c)
  (cond ((char=? c #\space) "#\\space")
        ((char=? c #\newline) "#\\newline")
        (else (string-append "#\\" (string c)))))

; Los caracteres de s, escapados, delante de resto.
; firma: (lista-de caracter) (lista-de caracter) -> (lista-de caracter)
(define (escapados-sobre cs resto)
  (cond ((null? cs) resto)
        ((or (char=? (car cs) #\") (char=? (car cs) #\\))
         (cons #\\ (cons (car cs) (escapados-sobre (cdr cs) resto))))
        (else (cons (car cs) (escapados-sobre (cdr cs) resto)))))

; Como un búfer: los caracteres de x se ponen delante de resto, que es
; todo lo que se escribe después de x.
; firma: valor booleano (lista-de caracter) -> (lista-de caracter)
(define (caracteres-del-dato-sobre x mostrar? resto)
  (cond ((number? x) (append (string->list (number->string x)) resto))
        ((symbol? x) (append (string->list (symbol->string x)) resto))
        ((boolean? x) (cons #\# (cons (if x #\t #\f) resto)))
        ((null? x) (cons #\( (cons #\) resto)))
        ((char? x)
         (if mostrar?
             (cons x resto)
             (append (string->list (cadena-del-caracter x)) resto)))
        ((string? x)
         (if mostrar?
             (append (string->list x) resto)
             (cons #\" (escapados-sobre (string->list x) (cons #\" resto)))))
        ((pair? x) (cons #\( (elementos-sobre x mostrar? (cons #\) resto))))
        (else (append (string->list "#<desconocido>") resto))))

; Los elementos de un par delante de resto: primero se arma lo que va
; después del car, y el car va delante de eso.
; firma: par booleano (lista-de caracter) -> (lista-de caracter)
(define (elementos-sobre x mostrar? resto)
  (caracteres-del-dato-sobre
   (car x)
   mostrar?
   (cond ((null? (cdr x)) resto)
         ((pair? (cdr x)) (cons #\space (elementos-sobre (cdr x) mostrar? resto)))
         (else (cons #\space
                     (cons #\.
                           (cons #\space
                                 (caracteres-del-dato-sobre (cdr x) mostrar? resto))))))))

; firma: valor -> cadena
(define (cadena-escrita x)
  (list->string (caracteres-del-dato-sobre x #f '())))

; firma: valor -> cadena
(define (cadena-mostrada x)
  (list->string (caracteres-del-dato-sobre x #t '())))

; firma: (lista-de caracter) (lista-de valor) -> (lista-de caracter)
(define (caracteres-formateados cs argumentos)
  (cond ((null? cs) '())
        ((and (char=? (car cs) #\~) (pair? (cdr cs)) (char=? (cadr cs) #\a))
         (caracteres-del-dato-sobre (car argumentos) #t
                                    (caracteres-formateados (cddr cs) (cdr argumentos))))
        ((and (char=? (car cs) #\~) (pair? (cdr cs)) (char=? (cadr cs) #\s))
         (caracteres-del-dato-sobre (car argumentos) #f
                                    (caracteres-formateados (cddr cs) (cdr argumentos))))
        (else (cons (car cs) (caracteres-formateados (cdr cs) argumentos)))))

; firma: cadena valor ... -> cadena
(define (formateada formato . argumentos)
  (list->string (caracteres-formateados (string->list formato) argumentos)))
;;; pruebas
(probar "A: una lista" (cadena-escrita '(a b c)) "(a b c)")
(probar "A: una cadena va entre comillas" (cadena-escrita "hola") "\"hola\"")
(probar "A: números" (cadena-escrita '(42 -7/2 2.5)) "(42 -7/2 2.5)")
(probar "A: booleanos y la lista vacía" (cadena-escrita '(#t #f ())) "(#t #f ())")
(probar "A: la lista vacía sola" (cadena-escrita '()) "()")
(probar "A: un par con punto" (cadena-escrita '(1 . 2)) "(1 . 2)")
(probar "A: una lista impropia" (cadena-escrita '(1 2 . 3)) "(1 2 . 3)")
(probar "A: anidada, con una cadena, un carácter y un par"
        (cadena-escrita '((a "b") #\c (d . e)))
        "((a \"b\") #\\c (d . e))")
(probar "A: el espacio" (cadena-escrita #\space) "#\\space")
(probar "A: comillas adentro de una cadena"
        (cadena-escrita "di \"hola\"")
        "\"di \\\"hola\\\"\"")
(probar "A: una barra adentro de una cadena" (cadena-escrita "a\\b") "\"a\\\\b\"")
(probar "A: un símbolo" (cadena-escrita 'mate) "mate")
(probar "B: las cadenas, sin comillas"
        (cadena-mostrada '((a "b") #\c (d . "e")))
        "((a b) c (d . e))")
(probar "B: una cadena sola" (cadena-mostrada "hola") "hola")
(probar "B: un carácter solo" (cadena-mostrada #\z) "z")
(probar "B: como A sin cadenas ni caracteres"
        (cadena-mostrada '(1 (2 . x) #f))
        "(1 (2 . x) #f)")
(probar "C: tres ~a" (formateada "~a + ~a = ~a" 3 4 7) "3 + 4 = 7")
(probar "C: ~s y ~a con la misma cadena"
        (formateada "~s y ~a" "mate" "mate")
        "\"mate\" y mate")
(probar "C: sin directivas" (formateada "sin nada") "sin nada")
(probar "C: una lista mostrada" (formateada "[~a]" '(1 (2 "x"))) "[(1 (2 x))]")
(probar "C: una lista escrita" (formateada "[~s]" '(1 (2 "x"))) "[(1 (2 \"x\"))]")
(probar "C: una ~ al final se copia" (formateada "100~") "100~")
(probar "C: otra directiva se copia" (formateada "~x~a" 1) "~x1")
(probar-error "C: falta un argumento" (formateada "~a y ~a" 1))
