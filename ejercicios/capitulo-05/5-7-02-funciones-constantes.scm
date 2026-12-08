; fuentes: ML-6.99, ML-6.100, ML-6.101, CS3-fa02-mt2-PCc
;;; propuesto
; A. constante: recibe un valor k y devuelve la función que da k,
;    reciba lo que reciba.
; B. en-blanco: recibe una palabra (una cadena) y devuelve una cadena de
;    blancos del mismo largo, con map y constante sobre sus caracteres.
; C. blancos: recibe un natural n y devuelve la cadena de n blancos, con
;    intervalo y constante.
; D. todas-las-parejas: todas las parejas de un grupo, con
;    parejas-que-cumplen (ya escrita) y una función constante.
; ((constante 'sol) 42)                      ; ⇒ sol
; (en-blanco "gato")                         ; ⇒ "    "
; (blancos 2)                                ; ⇒ "  "
; (todas-las-parejas '(luz teo noel))
;                     ; ⇒ ((luz . teo) (luz . noel) (teo . noel))

; intervalo, de la sección 3.6: los enteros de m a n.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Una pareja es un par (a . b) de dos personas de un grupo, con la que
; está antes en el grupo a la izquierda, como en el ejercicio 3-6-39.
; parejas-que-cumplen: las parejas del grupo que cumplen p. El predicado
; p recibe la pareja entera.
; firma: ((par-de a a) -> booleano) (lista-de a) -> (lista-de (par-de a a))
(define (parejas-que-cumplen p grupo)
  (if (null? grupo)
      '()
      (append (filtrar p (map (lambda (otra) (cons (car grupo) otra))
                              (cdr grupo)))
              (parejas-que-cumplen p (cdr grupo)))))

; Por ejemplo, las parejas cuyos nombres tienen el mismo largo.
; firma: (par-de simbolo simbolo) -> booleano
(define (mismo-largo? pareja)
  (= (string-length (symbol->string (car pareja)))
     (string-length (symbol->string (cdr pareja)))))

; (parejas-que-cumplen mismo-largo? '(luz teo noel ines))
;                                 ; ⇒ ((luz . teo) (noel . ines))

; firma: a -> (b -> a)
(define (constante k)
  ...)

; firma: cadena -> cadena
(define (en-blanco palabra)
  ...)

; firma: natural -> cadena
(define (blancos n)
  ...)

; firma: (lista-de a) -> (lista-de (par-de a a))
(define (todas-las-parejas grupo)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: ((par-de a a) -> booleano) (lista-de a) -> (lista-de (par-de a a))
(define (parejas-que-cumplen p grupo)
  (if (null? grupo)
      '()
      (append (filtrar p (map (lambda (otra) (cons (car grupo) otra))
                              (cdr grupo)))
              (parejas-que-cumplen p (cdr grupo)))))

; La función que devuelve constante no mira su argumento.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; Cada carácter de la palabra pasa a ser un blanco: map con la función
; constante #\space. La lista de blancos vuelve a ser una cadena.
; firma: cadena -> cadena
(define (en-blanco palabra)
  (list->string (map (constante #\space) (string->list palabra))))

; Una lista cualquiera de n elementos sirve igual que los caracteres de
; una palabra: los enteros de 1 a n.
; firma: natural -> cadena
(define (blancos n)
  (list->string (map (constante #\space) (intervalo 1 n))))

; Todas las parejas son las que cumplen un predicado que dice que sí a
; todas.
; firma: (lista-de a) -> (lista-de (par-de a a))
(define (todas-las-parejas grupo)
  (parejas-que-cumplen (constante #t) grupo))
;;; alternativa por-el-largo
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: ((par-de a a) -> booleano) (lista-de a) -> (lista-de (par-de a a))
(define (parejas-que-cumplen p grupo)
  (if (null? grupo)
      '()
      (append (filtrar p (map (lambda (otra) (cons (car grupo) otra))
                              (cdr grupo)))
              (parejas-que-cumplen p (cdr grupo)))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: natural -> cadena
(define (blancos n)
  (list->string (map (constante #\space) (intervalo 1 n))))

; La palabra solo aporta su largo.
; firma: cadena -> cadena
(define (en-blanco palabra)
  (blancos (string-length palabra)))

; firma: (lista-de a) -> (lista-de (par-de a a))
(define (todas-las-parejas grupo)
  (parejas-que-cumplen (constante #t) grupo))
;;; alternativa con-make-string
; R5RS ya trae la cadena de n copias de un carácter: make-string.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: ((par-de a a) -> booleano) (lista-de a) -> (lista-de (par-de a a))
(define (parejas-que-cumplen p grupo)
  (if (null? grupo)
      '()
      (append (filtrar p (map (lambda (otra) (cons (car grupo) otra))
                              (cdr grupo)))
              (parejas-que-cumplen p (cdr grupo)))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: natural -> cadena
(define (blancos n)
  (make-string n #\space))

; firma: cadena -> cadena
(define (en-blanco palabra)
  (make-string (string-length palabra) #\space))

; firma: (lista-de a) -> (lista-de (par-de a a))
(define (todas-las-parejas grupo)
  (parejas-que-cumplen (constante #t) grupo))
;;; pruebas
(probar "constante devuelve un procedimiento" (procedure? (constante 7)) #t)
(probar "la constante 7" ((constante 7) 3) 7)
(probar "la constante sol, con una lista" ((constante 'sol) '(1 2 3)) 'sol)
(probar "la constante #f" ((constante #f) 'x) #f)
(probar "la constante de una lista" ((constante '(a b)) 0) '(a b))
(probar "map de una constante" (map (constante 0) '(5 8 13)) '(0 0 0))
(probar "dos constantes a la vez, cada una con su valor"
        (let ((uno (constante 1)) (be (constante 'b)))
          (list (uno 'z) (be 'z) (uno 9)))
        '(1 b 1))
(probar "en-blanco de gato" (en-blanco "gato") "    ")
(probar "en-blanco de una letra" (en-blanco "a") " ")
(probar "en-blanco de la cadena vacía" (en-blanco "") "")
(probar "en-blanco de una palabra larga" (string-length (en-blanco "murcielago")) 10)
(probar "en-blanco solo tiene blancos"
        (filtrar (lambda (c) (not (char=? c #\space)))
                 (string->list (en-blanco "rio")))
        '())
(probar "tres blancos" (blancos 3) "   ")
(probar "un blanco" (blancos 1) " ")
(probar "cero blancos" (blancos 0) "")
(probar "doce blancos" (string-length (blancos 12)) 12)
(probar "parejas de tres" (todas-las-parejas '(luz teo noel))
        '((luz . teo) (luz . noel) (teo . noel)))
(probar "parejas de dos" (todas-las-parejas '(ana beto)) '((ana . beto)))
(probar "una persona no forma pareja" (todas-las-parejas '(ana)) '())
(probar "el grupo vacío" (todas-las-parejas '()) '())
(probar "cuántas con cinco" (length (todas-las-parejas '(a b c d e))) 10)
(probar "todas, aunque no tengan el mismo largo"
        (todas-las-parejas '(luz noel))
        '((luz . noel)))
