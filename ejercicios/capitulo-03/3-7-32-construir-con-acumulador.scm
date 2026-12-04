; fuentes: FRSF-fos-primerosN, FT98-Q1-2, UCO13-P4-E8
;;; propuesto
; primeros-de-cola: los primeros n elementos de l (todos, si l es más
; corta), con un proceso iterativo. primeros-sobre agrega cada elemento al
; final de los ya tomados, con con-ultimo.
; Invariante: (primeros-sobre n l tomados) = tomados seguida de los
; primeros n de l
; cons-de-primeros: cuántos cons hace (primeros n l) si l tiene al menos n
; elementos; cons-de-primeros-de-cola: cuántos hace (primeros-de-cola n l),
; contando los de con-ultimo.
; primos-de-cola: los primos de una lista, en el mismo orden, con un
; proceso iterativo: primos-invertidos-sobre los junta al revés, y al
; final se da vuelta con invertida.
; (primeros-de-cola 2 '(a b c)) ; ⇒ (a b)
; (primos-de-cola '(4 7 9 2 11)) ; ⇒ (7 2 11)

; primeros (ejercicio 3-2-08): recursiva.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; con-ultimo (sección 3.3): l con x agregado al final.
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; invertida (★ 3-7-01).
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; primo? (ejercicio 2-5-02).
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: natural (lista-de a) (lista-de a) -> (lista-de a)
(define (primeros-sobre n l tomados)
  ...)

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros-de-cola n l)
  ...)

; firma: natural -> natural
(define (cons-de-primeros n)
  ...)

; firma: natural -> natural
(define (cons-de-primeros-de-cola n)
  ...)

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define (primos-invertidos-sobre l hallados)
  ...)

; firma: (lista-de natural) -> (lista-de natural)
(define (primos-de-cola l)
  ...)
;;; solucion
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; Invariante: (primeros-sobre n l tomados) = tomados seguida de los
; primeros n de l
; firma: natural (lista-de a) (lista-de a) -> (lista-de a)
(define (primeros-sobre n l tomados)
  (if (or (= n 0) (null? l))
      tomados
      (primeros-sobre (- n 1) (cdr l) (con-ultimo tomados (car l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros-de-cola n l)
  (primeros-sobre n l '()))

; Un cons por elemento tomado.
; firma: natural -> natural
(define (cons-de-primeros n)
  n)

; con-ultimo sobre una lista de k elementos hace k + 1 cons: 1 + 2 + ... + n.
; firma: natural -> natural
(define (cons-de-primeros-de-cola n)
  (quotient (* n (+ n 1)) 2))

; Invariante: (primos-invertidos-sobre l hallados) = los primos de l, al
; revés, delante de hallados
; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define (primos-invertidos-sobre l hallados)
  (cond ((null? l) hallados)
        ((primo? (car l))
         (primos-invertidos-sobre (cdr l) (cons (car l) hallados)))
        (else (primos-invertidos-sobre (cdr l) hallados))))

; firma: (lista-de natural) -> (lista-de natural)
(define (primos-de-cola l)
  (invertida (primos-invertidos-sobre l '())))
;;; pruebas
(probar "primeros dos" (primeros-de-cola 2 '(a b c)) '(a b))
(probar "más de los que hay" (primeros-de-cola 5 '(a b)) '(a b))
(probar "ninguno" (primeros-de-cola 0 '(a b)) '())
(probar "como primeros" (primeros-de-cola 4 '(9 8 7 6 5)) (primeros 4 '(9 8 7 6 5)))
(probar "tomados quedan adelante" (primeros-sobre 2 '(c d e) '(a b)) '(a b c d))
(probar "cons de primeros" (cons-de-primeros 10) 10)
(probar "cons de la de cola con 1" (cons-de-primeros-de-cola 1) 1)
(probar "cons de la de cola con 10" (cons-de-primeros-de-cola 10) 55)
(probar "primos en orden" (primos-de-cola '(4 7 9 2 11)) '(7 2 11))
(probar "ningún primo" (primos-de-cola '(1 4 6)) '())
(probar "la vacía" (primos-de-cola '()) '())
(probar "al revés antes de invertir" (primos-invertidos-sobre '(2 3 4 5) '()) '(5 3 2))
;;; contexto
; Cuatro maneras de armar el intervalo de m a n.
(define (intervalo-a m n)
  (if (> m n)
      '()
      (cons m (intervalo-a (+ m 1) n))))
(define (intervalo-b m n hechos)
  (if (> m n)
      hechos
      (intervalo-b (+ m 1) n (cons m hechos))))
(define (intervalo-c m n hechos)
  (if (> m n)
      (reverse hechos)
      (intervalo-c (+ m 1) n (cons m hechos))))
(define (intervalo-d m n hechos)
  (if (> m n)
      hechos
      (intervalo-d m (- n 1) (cons n hechos))))
;;; predecir
(intervalo-a 1 4)                              ; ⇒ (1 2 3 4)
(intervalo-b 1 4 '())                          ; ⇒ (4 3 2 1)
; Sube de m a n y pone cada número adelante: el último en entrar, 4,
; queda primero.
(intervalo-c 1 4 '())                          ; ⇒ (1 2 3 4)
; La misma lista al revés de b, dada vuelta al final.
(intervalo-d 1 4 '())                          ; ⇒ (1 2 3 4)
; Baja de n a m: el último en entrar es m, que queda adelante.
;;; clasificar
; opciones: iterativo, recursivo
(intervalo-a 1 4)                              ; ⇒ recursivo
; Deja un cons pendiente por cada número.
(intervalo-b 1 4 '())                          ; ⇒ iterativo
(intervalo-c 1 4 '())                          ; ⇒ iterativo
; La llamada de intervalo-c está en cola; reverse, al final, también
; recorre la lista con un acumulador.
(intervalo-d 1 4 '())                          ; ⇒ iterativo
;;; clasificar
; opciones: n, 2n, n(n+1)/2
"Los cons que hace intervalo-a para un intervalo de n números" ; ⇒ n
"Los cons que hace intervalo-b para un intervalo de n números" ; ⇒ n
"Los cons que hace intervalo-c, contando los de reverse" ; ⇒ 2n
; n para armar la lista al revés y otros n para darla vuelta.
"Los cons que hace intervalo-d para un intervalo de n números" ; ⇒ n
"Los cons que hace primeros-de-cola para tomar n elementos" ; ⇒ n(n+1)/2
; con-ultimo copia toda la lista tomada cada vez: 1 + 2 + ... + n.
