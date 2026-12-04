; fuentes: HtDP2e-ej-186
;;; propuesto
; Una prueba por propiedades no compara con un valor esperado: comprueba
; propiedades que todo resultado correcto cumple.
; ordenamiento-correcto?: si resultado es un ordenamiento correcto de l:
; está ordenado de menor a mayor, y tiene los mismos elementos, cada uno
; tantas veces como en l.
; ordenada?, apariciones (de la sección 3.4) y largo ya están escritas.
; (ordenamiento-correcto? '(3 1 2) '(1 2 3)) ; ⇒ #t
; (ordenamiento-correcto? '(3 1 2) '()) ; ⇒ #f

; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        (else (and (<= (car l) (car (cdr l)))
                   (ordenada? (cdr l))))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (ordenamiento-correcto? l resultado)
  ...)
;;; solucion
; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        (else (and (<= (car l) (car (cdr l)))
                   (ordenada? (cdr l))))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; mismas-apariciones?: si cada elemento de por-mirar aparece tantas veces
; en a como en b.
; firma: (lista-de a) (lista-de a) (lista-de a) -> booleano
(define (mismas-apariciones? por-mirar a b)
  (cond ((null? por-mirar) #t)
        ((= (apariciones (car por-mirar) a) (apariciones (car por-mirar) b))
         (mismas-apariciones? (cdr por-mirar) a b))
        (else #f)))

; Con el mismo largo, si cada elemento de l aparece tantas veces en el
; resultado como en l, el resultado no tiene lugar para otros elementos.
; firma: (lista-de numero) (lista-de numero) -> booleano
(define (ordenamiento-correcto? l resultado)
  (and (ordenada? resultado)
       (= (largo l) (largo resultado))
       (mismas-apariciones? l l resultado)))
;;; pruebas
(probar "correcto" (ordenamiento-correcto? '(3 1 2) '(1 2 3)) #t)
(probar "la vacía tramposa" (ordenamiento-correcto? '(3 1 2) '()) #f)
(probar "inventada" (ordenamiento-correcto? '(3 1 2) '(1 2 4)) #f)
(probar "un elemento de más" (ordenamiento-correcto? '(3 1 2) '(1 2 3 4)) #f)
(probar "desordenada" (ordenamiento-correcto? '(3 1 2) '(3 1 2)) #f)
(probar "pierde un repetido" (ordenamiento-correcto? '(2 1 2) '(1 2 3)) #f)
(probar "cambia un repetido" (ordenamiento-correcto? '(2 1 2) '(1 1 2)) #f)
(probar "con repetidos" (ordenamiento-correcto? '(2 1 2) '(1 2 2)) #t)
(probar "con sort" (ordenamiento-correcto? '(5 3 9 3) (sort '(5 3 9 3) <)) #t)
(probar "la vacía" (ordenamiento-correcto? '() '()) #t)
