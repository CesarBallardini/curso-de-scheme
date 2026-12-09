; fuentes: FA02-P1-15
;;; propuesto
; En un cifrado por sustitución cada letra se cambia siempre por la
; misma otra letra, y dos letras distintas nunca se cambian por la misma.
; Un mensaje cifrado es una lista de palabras, cadenas en minúsculas.
; Una sustitución conocida en parte es una tabla de la sección 3.9 que
; lleva cada letra cifrada (un carácter) a su letra clara. Para leer un
; mensaje se prueba, palabra por palabra, cada palabra del diccionario
; del mismo largo que sea compatible con la tabla armada hasta ahí.
; Escribir:
; A. tabla-ajustada: la tabla extendida para que las letras de la
;    palabra cifrada lleven a las de la clara, del mismo largo; #f si
;    una letra cifrada ya lleva a otra letra, o si una letra clara ya es
;    la imagen de otra letra cifrada.
; B. sustituciones: la lista de éxitos, las tablas con las que cada
;    palabra del mensaje se lee como una palabra del diccionario.
; C. lecturas: los mensajes claros, uno por cada tabla de sustituciones.
; El diccionario tiene 14 palabras; los mensajes, hasta 4.
; (lecturas '("sq" "dqk") diccionario) ; ⇒ (("la" "mar") ("la" "pan"))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

(define diccionario
  '("el" "la" "de" "un" "sol" "mar" "pan" "gato" "casa" "come" "mesa"
    "toma" "luna" "perro"))

; firma: cadena cadena (tabla-de caracter caracter) -> (o-falso (tabla-de caracter caracter))
(define (tabla-ajustada cifrada clara tabla)
  ...)

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (tabla-de caracter caracter))
(define (sustituciones cifradas diccionario)
  ...)

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (lecturas cifradas diccionario)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

(define diccionario
  '("el" "la" "de" "un" "sol" "mar" "pan" "gato" "casa" "come" "mesa"
    "toma" "luna" "perro"))

; imagen?: alguna letra cifrada de la tabla ya lleva a la letra clara.
; firma: caracter (tabla-de caracter caracter) -> booleano
(define (imagen? letra tabla)
  (cond ((null? tabla) #f)
        ((char=? (cdr (car tabla)) letra) #t)
        (else (imagen? letra (cdr tabla)))))

; Letra por letra: si la cifrada no está en la tabla, se agrega, salvo
; que la clara ya sea imagen de otra; si está, tiene que llevar a la
; misma clara.
; firma: cadena cadena (tabla-de caracter caracter) -> (o-falso (tabla-de caracter caracter))
(define (tabla-ajustada cifrada clara tabla)
  (let ajustar ((cs (string->list cifrada))
                (ls (string->list clara))
                (tabla tabla))
    (if (null? cs)
        tabla
        (let ((anterior (valor-de (car cs) tabla #f)))
          (cond ((not anterior)
                 (if (imagen? (car ls) tabla)
                     #f
                     (ajustar (cdr cs) (cdr ls) (extendida (car cs) (car ls) tabla))))
                ((char=? anterior (car ls)) (ajustar (cdr cs) (cdr ls) tabla))
                (else #f))))))

; Las tablas que leen las palabras que faltan, partiendo de la tabla
; armada hasta ahí. Cada palabra del diccionario que no se puede ajustar
; corta su rama en el acto: da la lista vacía, y mapeo-aplanado la junta
; con las demás.
; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (tabla-de caracter caracter))
(define (sustituciones cifradas diccionario)
  (let buscar ((palabras cifradas) (tabla '()))
    (if (null? palabras)
        (list tabla)
        (mapeo-aplanado
         (lambda (clara)
           (let ((nueva (and (= (string-length clara) (string-length (car palabras)))
                             (tabla-ajustada (car palabras) clara tabla))))
             (if nueva
                 (buscar (cdr palabras) nueva)
                 '())))
         diccionario))))

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (lecturas cifradas diccionario)
  (map (lambda (tabla)
         (map (lambda (palabra)
                (list->string (map (lambda (c) (valor-de c tabla #\?))
                                   (string->list palabra))))
              cifradas))
       (sustituciones cifradas diccionario)))
;;; alternativa generar-y-filtrar
; Sin podar: primero todas las maneras de elegir, para cada palabra
; cifrada, una del diccionario del mismo largo; después se arma la tabla
; de cada elección y se quedan las que no dan #f.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

(define diccionario
  '("el" "la" "de" "un" "sol" "mar" "pan" "gato" "casa" "come" "mesa"
    "toma" "luna" "perro"))

; firma: caracter (tabla-de caracter caracter) -> booleano
(define (imagen? letra tabla)
  (cond ((null? tabla) #f)
        ((char=? (cdr (car tabla)) letra) #t)
        (else (imagen? letra (cdr tabla)))))

; firma: cadena cadena (tabla-de caracter caracter) -> (o-falso (tabla-de caracter caracter))
(define (tabla-ajustada cifrada clara tabla)
  (let ajustar ((cs (string->list cifrada))
                (ls (string->list clara))
                (tabla tabla))
    (if (null? cs)
        tabla
        (let ((anterior (valor-de (car cs) tabla #f)))
          (cond ((not anterior)
                 (if (imagen? (car ls) tabla)
                     #f
                     (ajustar (cdr cs) (cdr ls) (extendida (car cs) (car ls) tabla))))
                ((char=? anterior (car ls)) (ajustar (cdr cs) (cdr ls) tabla))
                (else #f))))))

; elecciones: para cada palabra cifrada, una del diccionario de su largo.
; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (elecciones cifradas diccionario)
  (if (null? cifradas)
      '(())
      (mapeo-aplanado
       (lambda (clara)
         (map (lambda (resto) (cons clara resto))
              (elecciones (cdr cifradas) diccionario)))
       (filtrar (lambda (clara)
                  (= (string-length clara) (string-length (car cifradas))))
                diccionario))))

; La tabla de una elección entera, o #f si alguna palabra no se ajusta.
; firma: (lista-de cadena) (lista-de cadena) (o-falso (tabla-de caracter caracter)) -> (o-falso (tabla-de caracter caracter))
(define (tabla-de-eleccion cifradas claras tabla)
  (cond ((not tabla) #f)
        ((null? cifradas) tabla)
        (else (tabla-de-eleccion (cdr cifradas)
                                 (cdr claras)
                                 (tabla-ajustada (car cifradas) (car claras) tabla)))))

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (tabla-de caracter caracter))
(define (sustituciones cifradas diccionario)
  (filtrar (lambda (tabla) (if tabla #t #f))
           (map (lambda (claras) (tabla-de-eleccion cifradas claras '()))
                (elecciones cifradas diccionario))))

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (lecturas cifradas diccionario)
  (map (lambda (tabla)
         (map (lambda (palabra)
                (list->string (map (lambda (c) (valor-de c tabla #\?))
                                   (string->list palabra))))
              cifradas))
       (sustituciones cifradas diccionario)))
;;; pruebas
(probar "ajustada: dos letras nuevas"
        (let ((tabla (tabla-ajustada "ab" "el" '())))
          (list (length tabla) (cdr (assv #\a tabla)) (cdr (assv #\b tabla))))
        '(2 #\e #\l))
(probar "ajustada: una letra repetida, coherente"
        (length (tabla-ajustada "aba" "ele" '()))
        2)
(probar "ajustada: una letra cifrada con dos claras"
        (tabla-ajustada "aba" "ela" '())
        #f)
(probar "ajustada: dos cifradas con la misma clara"
        (tabla-ajustada "ab" "ee" '())
        #f)
(probar "ajustada: sobre una tabla que ya tiene la letra"
        (let ((tabla (tabla-ajustada "ac" "es" (list (cons #\a #\e)))))
          (list (length tabla) (cdr (assv #\c tabla))))
        '(2 #\s))
(probar "ajustada: la clara ya es de otra cifrada"
        (tabla-ajustada "c" "e" (list (cons #\a #\e)))
        #f)
(probar "sustituciones: sin palabras, la tabla vacía"
        (sustituciones '() diccionario)
        '(()))
(probar "sustituciones: dos lecturas"
        (length (sustituciones '("sq" "dqk") diccionario))
        2)
(probar "sustituciones: ninguna palabra con una letra doble"
        (sustituciones '("aa") diccionario)
        '())
(probar "sustituciones: una tabla, con las ocho letras del mensaje"
        (map (lambda (tabla) (length tabla))
             (sustituciones '("ts" "uqzg" "zgdq" "lgs") diccionario))
        '(8))
(probar "lecturas: una sola"
        (lecturas '("ts" "uqzg" "zgdq" "lgs") diccionario)
        '(("el" "gato" "toma" "sol")))
(probar "lecturas: otra, con una palabra de cinco"
        (lecturas '("ts" "htkkg" "egdt" "hqf") diccionario)
        '(("el" "perro" "come" "pan")))
(probar "lecturas: dos, en cualquier orden"
        (let ((ls (lecturas '("sq" "dqk") diccionario)))
          (list (length ls)
                (if (member '("la" "mar") ls) #t #f)
                (if (member '("la" "pan") ls) #t #f)))
        '(2 #t #t))
(probar "lecturas: cuatro, en cualquier orden"
        (let ((ls (lecturas '("dqk" "uqzg") diccionario)))
          (list (length ls)
                (apply + (map (lambda (l) (if (member l ls) 1 0))
                              '(("sol" "come") ("sol" "toma")
                                ("mar" "gato") ("pan" "gato"))))))
        '(4 4))
(probar "lecturas: la forma de la palabra elige"
        (lecturas '("qwew") diccionario)
        '(("casa")))
(probar "lecturas: dos palabras que no pueden ser la misma"
        (lecturas '("ab" "cb") diccionario)
        '())
