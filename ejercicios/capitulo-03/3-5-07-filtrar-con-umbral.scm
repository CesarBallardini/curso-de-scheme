; fuentes: CS2500-S23-HW6-1, FRBA08-G3-1.4, CS017-F17-HW4-1, FRBA08-G3-1.17
;;; propuesto
; las-de-largo-menor: las cadenas de l con menos de n caracteres.
; ajustados-bajo-el-umbral: los números de l menores que u, cada par con
; uno sumado y cada impar con uno restado.
; positivos: los números mayores que 0.
; las-de-una-palabra: las cadenas que no tienen ningún espacio.
; largos-de-las-mayusculas: el largo de cada cadena que empieza con una
; letra mayúscula.
; vocalosas: las cadenas con más vocales que consonantes. Las cadenas son
; palabras sin tildes, solo con letras minúsculas.
; (las-de-largo-menor 4 '("sol" "luna" "mar")) ; ⇒ ("sol" "mar")
; (ajustados-bajo-el-umbral 10 '(4 15 7 10)) ; ⇒ (5 6)
; (largos-de-las-mayusculas '("Rosario" "rio" "Parana")) ; ⇒ (7 6)
; (vocalosas '("aire" "tren" "oia" "casa")) ; ⇒ ("aire" "oia")

; cantidad-de-vocales, del ejercicio 3-4-08, ya escrita.
(define vocales '(#\a #\e #\i #\o #\u))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? x (car l)) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de caracter) -> numero
(define (vocales-en cs)
  (cond ((null? cs) 0)
        ((pertenece? (car cs) vocales) (+ 1 (vocales-en (cdr cs))))
        (else (vocales-en (cdr cs)))))

; firma: cadena -> numero
(define (cantidad-de-vocales p)
  (vocales-en (string->list p)))

; firma: numero (lista-de cadena) -> (lista-de cadena)
(define (las-de-largo-menor n l)
  ...)

; firma: numero (lista-de entero) -> (lista-de entero)
(define (ajustados-bajo-el-umbral u l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (positivos l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (las-de-una-palabra l)
  ...)

; firma: (lista-de cadena) -> (lista-de numero)
(define (largos-de-las-mayusculas l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (vocalosas l)
  ...)
;;; solucion
(define vocales '(#\a #\e #\i #\o #\u))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? x (car l)) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de caracter) -> numero
(define (vocales-en cs)
  (cond ((null? cs) 0)
        ((pertenece? (car cs) vocales) (+ 1 (vocales-en (cdr cs))))
        (else (vocales-en (cdr cs)))))

; firma: cadena -> numero
(define (cantidad-de-vocales p)
  (vocales-en (string->list p)))

; firma: numero (lista-de cadena) -> (lista-de cadena)
(define (las-de-largo-menor n l)
  (cond ((null? l) '())
        ((< (string-length (car l)) n)
         (cons (car l) (las-de-largo-menor n (cdr l))))
        (else (las-de-largo-menor n (cdr l)))))

; ajustado: un par con uno sumado, un impar con uno restado.
; firma: entero -> entero
(define (ajustado x)
  (if (even? x)
      (+ x 1)
      (- x 1)))

; firma: numero (lista-de entero) -> (lista-de entero)
(define (ajustados-bajo-el-umbral u l)
  (cond ((null? l) '())
        ((< (car l) u)
         (cons (ajustado (car l)) (ajustados-bajo-el-umbral u (cdr l))))
        (else (ajustados-bajo-el-umbral u (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (positivos l)
  (cond ((null? l) '())
        ((> (car l) 0) (cons (car l) (positivos (cdr l))))
        (else (positivos (cdr l)))))

; una-palabra?: si la cadena no tiene ningún espacio.
; firma: cadena -> booleano
(define (una-palabra? s)
  (not (pertenece? #\space (string->list s))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (las-de-una-palabra l)
  (cond ((null? l) '())
        ((una-palabra? (car l)) (cons (car l) (las-de-una-palabra (cdr l))))
        (else (las-de-una-palabra (cdr l)))))

; empieza-con-mayuscula?: si la cadena no es vacía y su primer carácter es
; una letra mayúscula.
; firma: cadena -> booleano
(define (empieza-con-mayuscula? s)
  (and (> (string-length s) 0)
       (char-upper-case? (string-ref s 0))))

; firma: (lista-de cadena) -> (lista-de numero)
(define (largos-de-las-mayusculas l)
  (cond ((null? l) '())
        ((empieza-con-mayuscula? (car l))
         (cons (string-length (car l)) (largos-de-las-mayusculas (cdr l))))
        (else (largos-de-las-mayusculas (cdr l)))))

; vocalosa?: más vocales que consonantes.
; firma: cadena -> booleano
(define (vocalosa? s)
  (let ((de-vocales (cantidad-de-vocales s)))
    (> de-vocales (- (string-length s) de-vocales))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (vocalosas l)
  (cond ((null? l) '())
        ((vocalosa? (car l)) (cons (car l) (vocalosas (cdr l))))
        (else (vocalosas (cdr l)))))
;;; pruebas
(probar "cortas" (las-de-largo-menor 4 '("sol" "luna" "mar")) '("sol" "mar"))
(probar "ninguna corta" (las-de-largo-menor 1 '("sol" "")) '(""))
(probar "cortas de la vacía" (las-de-largo-menor 4 '()) '())
(probar "ajustados" (ajustados-bajo-el-umbral 10 '(4 15 7 10)) '(5 6))
(probar "ajustados, ninguno pasa" (ajustados-bajo-el-umbral 0 '(4 7)) '())
(probar "ajustados, negativos" (ajustados-bajo-el-umbral 0 '(-2 -3 5)) '(-1 -4))
(probar "positivos" (positivos '(3 -1 0 2.5 -7)) '(3 2.5))
(probar "positivos de la vacía" (positivos '()) '())
(probar "una palabra" (las-de-una-palabra '("hola" "buen dia" "chau")) '("hola" "chau"))
(probar "una palabra, ninguna" (las-de-una-palabra '("a b")) '())
(probar "mayúsculas" (largos-de-las-mayusculas '("Rosario" "rio" "Parana")) '(7 6))
(probar "mayúsculas, con la vacía" (largos-de-las-mayusculas '("" "Ana")) '(3))
(probar "vocalosas" (vocalosas '("aire" "tren" "oia" "casa")) '("aire" "oia"))
(probar "vocalosas, empate" (vocalosas '("mesa" "ea")) '("ea"))
