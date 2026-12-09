; fuentes: FA02-P1-3, FA02-P1-4
;;; propuesto
; Romper un mensaje cifrado con César sin conocer la clave: probar las 26
; claves y quedarse con los textos que pasan una prueba. Escribir:
; candidatos: los 26 pares (k . texto), con texto = el cifrado
;   descifrado con la clave k, para k de 0 a 25, en ese orden.
; descifrador: recibe un predicado parece? sobre cadenas y devuelve una
;   función que recibe un cifrado y da la lista de éxitos: los
;   candidatos cuyo texto cumple parece?, en el orden de las claves.
; descifrador-con-original: el descifrador de quien conoce el texto
;   original: sus éxitos son los candidatos iguales a ese original.
; parece-castellano?: el texto contiene, como palabra entera (entre
;   espacios, o al principio o al final), alguna de palabras-frecuentes.
; (list-ref (candidatos "krod") 3) ; ⇒ (3 . "hola")
; ((descifrador-con-original "hola") "krod") ; ⇒ ((3 . "hola"))
; ((descifrador parece-castellano?) "de") ; ⇒ ((0 . "de") (16 . "no"))

; Del ejercicio 3-5-37.
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: numero cadena -> cadena
(define (descifrada k s)
  (cifrada (- k) s))

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Del ejercicio 2-8-15: s está entera, seguida, dentro de l.
; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        (else (and (equal? (car s) (car l)) (prefijo? (cdr s) (cdr l))))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (segmento? s l)
  (or (prefijo? s l)
      (and (pair? l) (segmento? s (cdr l)))))

(define palabras-frecuentes '("el" "la" "de" "que" "no" "en"))

; firma: cadena -> (lista-de (natural . cadena))
(define (candidatos cifrado)
  ...)

; firma: (cadena -> booleano) -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador parece?)
  ...)

; firma: cadena -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador-con-original original)
  ...)

; firma: cadena -> booleano
(define (parece-castellano? texto)
  ...)
;;; solucion
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: numero cadena -> cadena
(define (descifrada k s)
  (cifrada (- k) s))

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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        (else (and (equal? (car s) (car l)) (prefijo? (cdr s) (cdr l))))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (segmento? s l)
  (or (prefijo? s l)
      (and (pair? l) (segmento? s (cdr l)))))

(define palabras-frecuentes '("el" "la" "de" "que" "no" "en"))

; Generar: una clave por cada número de 0 a 25, con su texto.
; firma: cadena -> (lista-de (natural . cadena))
(define (candidatos cifrado)
  (map (lambda (k) (cons k (descifrada k cifrado)))
       (intervalo 0 25)))

; Probar: la prueba llega como argumento, y el resultado es una función
; que espera el cifrado.
; firma: (cadena -> booleano) -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador parece?)
  (lambda (cifrado)
    (filtrar (lambda (candidato) (parece? (cdr candidato)))
             (candidatos cifrado))))

; Conocer el original es un caso particular de la prueba.
; firma: cadena -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador-con-original original)
  (descifrador (lambda (texto) (string=? texto original))))

; Con un espacio a cada lado del texto y de la palabra, la palabra está
; entera si es un segmento: «el» no se encuentra dentro de «papel».
; firma: cadena -> booleano
(define (parece-castellano? texto)
  (let ((letras (string->list (string-append " " texto " "))))
    (alguno? (lambda (palabra)
               (segmento? (string->list (string-append " " palabra " ")) letras))
             palabras-frecuentes)))
;;; alternativa por-palabras
; parece-castellano? parte el texto en palabras y pregunta si alguna está
; en la lista, con member.
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: numero cadena -> cadena
(define (descifrada k s)
  (cifrada (- k) s))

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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

(define palabras-frecuentes '("el" "la" "de" "que" "no" "en"))

; firma: cadena -> (lista-de (natural . cadena))
(define (candidatos cifrado)
  (map (lambda (k) (cons k (descifrada k cifrado)))
       (intervalo 0 25)))

; firma: (cadena -> booleano) -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador parece?)
  (lambda (cifrado)
    (filtrar (lambda (candidato) (parece? (cdr candidato)))
             (candidatos cifrado))))

; firma: cadena -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador-con-original original)
  (descifrador (lambda (texto) (string=? texto original))))

; palabras: las palabras de una lista de caracteres, separadas por
; espacios. La palabra en curso se junta al revés y se da vuelta al
; cerrarla; dos espacios seguidos no dan una palabra vacía.
; firma: (lista-de caracter) -> (lista-de cadena)
(define (palabras cs)
  (let juntar ((resto cs) (actual '()) (hechas '()))
    (cond ((null? resto)
           (reverse (if (null? actual)
                        hechas
                        (cons (list->string (reverse actual)) hechas))))
          ((char=? (car resto) #\space)
           (juntar (cdr resto)
                   '()
                   (if (null? actual)
                       hechas
                       (cons (list->string (reverse actual)) hechas))))
          (else (juntar (cdr resto) (cons (car resto) actual) hechas)))))

; firma: cadena -> booleano
(define (parece-castellano? texto)
  (alguno? (lambda (palabra) (if (member palabra palabras-frecuentes) #t #f))
           (palabras (string->list texto))))
;;; alternativa claves-primero
; descifrador filtra las claves, y después arma los pares de las que
; pasan: descifra dos veces las claves buenas, pero no guarda los textos
; de las que no pasan.
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: numero cadena -> cadena
(define (descifrada k s)
  (cifrada (- k) s))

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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        (else (and (equal? (car s) (car l)) (prefijo? (cdr s) (cdr l))))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (segmento? s l)
  (or (prefijo? s l)
      (and (pair? l) (segmento? s (cdr l)))))

(define palabras-frecuentes '("el" "la" "de" "que" "no" "en"))

; firma: cadena -> (lista-de (natural . cadena))
(define (candidatos cifrado)
  (map (lambda (k) (cons k (descifrada k cifrado)))
       (intervalo 0 25)))

; firma: (cadena -> booleano) -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador parece?)
  (lambda (cifrado)
    (map (lambda (k) (cons k (descifrada k cifrado)))
         (filtrar (lambda (k) (parece? (descifrada k cifrado)))
                  (intervalo 0 25)))))

; firma: cadena -> (cadena -> (lista-de (natural . cadena)))
(define (descifrador-con-original original)
  (descifrador (lambda (texto) (string=? texto original))))

; firma: cadena -> booleano
(define (parece-castellano? texto)
  (let ((letras (string->list (string-append " " texto " "))))
    (alguno? (lambda (palabra)
               (segmento? (string->list (string-append " " palabra " ")) letras))
             palabras-frecuentes)))
;;; pruebas
(probar "candidatos: son 26" (length (candidatos "krod")) 26)
(probar "candidatos: la clave 0 deja el texto" (car (candidatos "krod")) '(0 . "krod"))
(probar "candidatos: la clave 3" (list-ref (candidatos "krod") 3) '(3 . "hola"))
(probar "candidatos: la última da la vuelta" (list-ref (candidatos "a") 25) '(25 . "b"))
(probar "descifrador: devuelve una función" (procedure? (descifrador string?)) #t)
(probar "descifrador: si todo pasa, los 26"
        (length ((descifrador (lambda (texto) #t)) "xyz"))
        26)
(probar "descifrador: si nada pasa, la lista vacía"
        ((descifrador (lambda (texto) #f)) "xyz")
        '())
(probar "descifrador: con otra prueba"
        ((descifrador (lambda (texto) (char=? (string-ref texto 0) #\h))) "krod")
        '((3 . "hola")))
(probar "con original: el par del ejercicio 3-10-34"
        ((descifrador-con-original "hola") "krod")
        '((3 . "hola")))
(probar "con original: no es un César del original"
        ((descifrador-con-original "hola") "chau")
        '())
(probar "con original: sin cifrar"
        ((descifrador-con-original "mate") "mate")
        '((0 . "mate")))
(probar "con original: sin letras, todas las claves sirven"
        (length ((descifrador-con-original "!?") "!?"))
        26)
(probar "parece castellano: una palabra frecuente" (parece-castellano? "hoy es el dia") #t)
(probar "parece castellano: ninguna" (parece-castellano? "hoy llueve") #f)
(probar "parece castellano: sola" (parece-castellano? "que") #t)
(probar "parece castellano: al principio y al final"
        (list (parece-castellano? "la luna") (parece-castellano? "luna nueva en"))
        '(#t #t))
(probar "parece castellano: dentro de otra palabra no cuenta"
        (parece-castellano? "papel delante")
        #f)
(probar "romper: un mensaje"
        ((descifrador parece-castellano?) "guhuhu mufcgim nygjluhi buwcu yf joylni")
        '((20 . "manana salimos temprano hacia el puerto")))
(probar "romper: ninguna clave parece castellano"
        ((descifrador parece-castellano?) "mtd qqzjaj")
        '())
(probar "romper: dos palabras que son César una de la otra"
        ((descifrador parece-castellano?) "de")
        '((0 . "de") (16 . "no")))
(probar "romper: la clave buena está entre los éxitos"
        (let ((exitos ((descifrador parece-castellano?) "wl wwlgp pdel opmluz op wl xlnpel")))
          (if (member '(11 . "la llave esta debajo de la maceta") exitos) #t #f))
        #t)
;;; contexto
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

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
;;; escribir
; ? Con filtrar, intervalo y corrido: la lista de las claves, de 0 a 25,
;   con las que la letra h se cifra como k.
(filtrar (lambda (k) (char=? (corrido k #\h) #\k)) (intervalo 0 25))
; Un solo par de letras ya deja una sola clave: la lista de éxitos es (3). El ejercicio 3-10-34 la calcula sin probar, con una resta módulo 26.
; ? Cuántas claves prueba el descifrador en el peor caso, sea cual sea el
;   mensaje.
(length (intervalo 0 25))
; 26, y también en el mejor: la lista de éxitos prueba todas las claves, aunque la buena sea la primera.
; ? Cuántas claves habría que probar en el peor caso si la clave fuera un
;   par de corrimientos: uno para las letras de lugar par y otro para las
;   de lugar impar.
(* 26 26)
; Cada corrimiento tiene 26 valores, y se eligen por separado: 676.
