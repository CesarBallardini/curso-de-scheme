; fuentes: MK-ED-1..9
;;; propuesto
; A. dialogo: las dos frases, alternadas sin fin: la primera, la
;    segunda, la primera, ... Con ciclo.
;    (primeros 3 (dialogo '(falta mucho) '(falta poco)))
;                                 ; ⇒ ((falta mucho) (falta poco) (falta mucho))
; B. palabras-numeradas: la palabra, un espacio y un número, desde 1.
;    Con iterado y mapa-flujo.
;    (primeros 3 (palabras-numeradas "fila"))  ; ⇒ ("fila 1" "fila 2" "fila 3")
; C. naturales-marcados: los naturales desde 1, cada uno en un par con
;    si o no, según sea múltiplo de 3 o no. Sin dividir: con un ciclo.
;    (primeros 4 naturales-marcados)  ; ⇒ ((1 . no) (2 . no) (3 . si) (4 . no))
; D. multiplos-de: los múltiplos positivos de k, k, 2k, 3k, ... Con
;    iterado. minimo-comun-multiplo: el primero de los múltiplos de a que
;    es múltiplo de b. Con primero-en-flujo.
;    (primeros 4 (multiplos-de 7))      ; ⇒ (7 14 21 28)
;    (minimo-comun-multiplo 4 6)        ; ⇒ 12
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; ciclo y emparejar-flujos, del ejemplo 6-3-turnos.
(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

(define (emparejar-flujos a b)
  (cons (cons (cabeza a) (cabeza b))
        (delay (emparejar-flujos (cola a) (cola b)))))

; iterado y primero-en-flujo, del ejercicio 6-3-01.
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

(define (primero-en-flujo p s)
  (if (p (cabeza s))
      (cabeza s)
      (primero-en-flujo p (cola s))))

; combinar-flujos, del ejercicio 6-3-06.
(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

; firma: a a -> (flujo-de a)
(define (dialogo frase-1 frase-2)
  ...)

; firma: cadena -> (flujo-de cadena)
(define (palabras-numeradas palabra)
  ...)

; firma: (flujo-de (par-de natural-positivo simbolo))
(define naturales-marcados
  ...)

; firma: natural-positivo -> (flujo-de natural-positivo)
(define (multiplos-de k)
  ...)

; firma: natural-positivo natural-positivo -> natural-positivo
(define (minimo-comun-multiplo a b)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

(define (emparejar-flujos a b)
  (cons (cons (cabeza a) (cabeza b))
        (delay (emparejar-flujos (cola a) (cola b)))))

(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

(define (primero-en-flujo p s)
  (if (p (cabeza s))
      (cabeza s)
      (primero-en-flujo p (cola s))))

; Las dos frases forman una lista de dos, que se repite sin fin.
(define (dialogo frase-1 frase-2)
  (ciclo (list frase-1 frase-2)))

; Los naturales desde 1, cada uno pegado a la palabra.
(define (palabras-numeradas palabra)
  (mapa-flujo (lambda (n) (string-append palabra " " (number->string n)))
              (iterado (lambda (n) (+ n 1)) 1)))

; Cada tercer natural es múltiplo de 3: las marcas no, no, si se repiten
; al mismo paso que los naturales.
(define naturales-marcados
  (emparejar-flujos (iterado (lambda (n) (+ n 1)) 1)
                    (ciclo '(no no si))))

; Cada múltiplo es el anterior más k.
(define (multiplos-de k)
  (iterado (lambda (m) (+ m k)) k))

; El primer múltiplo de a que b divide.
(define (minimo-comun-multiplo a b)
  (primero-en-flujo (lambda (m) (= 0 (remainder m b)))
                    (multiplos-de a)))
;;; alternativa con-combinar-flujos
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

(define (primero-en-flujo p s)
  (if (p (cabeza s))
      (cabeza s)
      (primero-en-flujo p (cola s))))

(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

; Un flujo que se contiene a sí mismo: dos pares, y el segundo promete
; el primero. Es cíclico en la memoria, como unos.
(define (dialogo frase-1 frase-2)
  (letrec ((idas-y-vueltas
            (cons frase-1 (delay (cons frase-2 (delay idas-y-vueltas))))))
    idas-y-vueltas))

; La palabra repetida sin fin, combinada con los naturales desde 1,
; posición por posición: el zipWith con repeat de Haskell.
(define (palabras-numeradas palabra)
  (combinar-flujos (lambda (p n) (string-append p " " (number->string n)))
                   (ciclo (list palabra))
                   (iterado (lambda (n) (+ n 1)) 1)))

; El par de cada natural, armado con combinar-flujos y cons.
(define naturales-marcados
  (combinar-flujos cons
                   (iterado (lambda (n) (+ n 1)) 1)
                   (ciclo '(no no si))))

; Los múltiplos de k: los naturales desde 1, multiplicados por k.
(define (multiplos-de k)
  (mapa-flujo (lambda (n) (* k n)) (iterado (lambda (n) (+ n 1)) 1)))

; Se buscan entre los múltiplos del mayor, que son menos.
(define (minimo-comun-multiplo a b)
  (let ((mayor (max a b))
        (menor (min a b)))
    (primero-en-flujo (lambda (m) (= 0 (remainder m menor)))
                      (multiplos-de mayor))))
;;; pruebas
(probar "A: el diálogo, de a dos"
        (primeros 5 (dialogo '(otra vez) '(bueno)))
        '((otra vez) (bueno) (otra vez) (bueno) (otra vez)))
(probar "A: la frase de la posición 101 es la segunda"
        (elemento (dialogo "uno" "dos") 101)
        "dos")
(probar "B: palabras numeradas"
        (primeros 4 (palabras-numeradas "mesa"))
        '("mesa 1" "mesa 2" "mesa 3" "mesa 4"))
(probar "B: la palabra número 250"
        (elemento (palabras-numeradas "turno") 249)
        "turno 250")
(probar "C: los primeros seis marcados"
        (primeros 6 naturales-marcados)
        '((1 . no) (2 . no) (3 . si) (4 . no) (5 . no) (6 . si)))
(probar "C: 300 es múltiplo de 3"
        (elemento naturales-marcados 299)
        '(300 . si))
(probar "C: la marca coincide con el resto, del 1 al 40"
        (memq #f (map (lambda (par)
                        (eq? (eq? (cdr par) 'si) (= 0 (remainder (car par) 3))))
                      (primeros 40 naturales-marcados)))
        #f)
(probar "D: los múltiplos de 7"
        (primeros 4 (multiplos-de 7))
        '(7 14 21 28))
(probar "D: el múltiplo número 100 de 12"
        (elemento (multiplos-de 12) 99)
        1200)
(probar "D: el mínimo común múltiplo de 4 y 6"
        (minimo-comun-multiplo 4 6)
        12)
(probar "D: con un número que divide al otro"
        (minimo-comun-multiplo 5 35)
        35)
(probar "D: dos números coprimos"
        (minimo-comun-multiplo 9 14)
        126)
(probar "D: igual que lcm"
        (minimo-comun-multiplo 84 90)
        (lcm 84 90))
