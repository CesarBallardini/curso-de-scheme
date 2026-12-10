; fuentes: ML-7.43, ML-7.46, ML-7.47, ML-7.49
;;; propuesto
; Los lenguajes del ejercicio 6-3-23: una cadena es una lista de
; símbolos, y un lenguaje es un flujo de cadenas que termina en '() si
; es finito. Concatenar dos cadenas es hacer su append.
; A. concatenacion-de-lenguajes: las cadenas s t, con s de a y t de b.
;    Cada una tiene que aparecer en alguna posición, en cualquier
;    orden, aunque a y b sean infinitos; si los dos son finitos, el
;    flujo termina. Una manera: recorrer los pares en diagonal, primero
;    (s0 t0), después (s1 t0) y (s0 t1), después (s2 t0), (s1 t1) y
;    (s0 t2), y así.
; B. clausura-positiva: las concatenaciones de una o más cadenas de s.
; C. clausura-de-kleene: la cadena vacía y las de la clausura positiva.
; Pista: la clausura positiva es la concatenación de s con la de Kleene.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; Del ejercicio 6-3-23.
(define (lenguaje-de-una-cadena c)
  (cons c (delay '())))

(define (union-de-lenguajes a b)
  (if (null? a)
      b
      (cons (cabeza a) (delay (union-de-lenguajes b (cola a))))))

; Del ejemplo 6-3-primera-solucion.
(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; firma: (flujo-de (lista-de simbolo)) (flujo-de (lista-de simbolo))
;        -> (flujo-de (lista-de simbolo))
(define (concatenacion-de-lenguajes a b)
  ...)

; firma: (flujo-de (lista-de simbolo)) -> (flujo-de (lista-de simbolo))
(define (clausura-positiva s)
  ...)

; firma: (flujo-de (lista-de simbolo)) -> (flujo-de (lista-de simbolo))
(define (clausura-de-kleene s)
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

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; El flujo s desde la posición n; '() si s tiene n elementos o menos.
; firma: (flujo-de a) natural -> (flujo-de a)
(define (desde-posicion s n)
  (cond ((null? s) '())
        ((= n 0) s)
        (else (desde-posicion (cola s) (- n 1)))))

; Las cadenas s_i t_j con i + j = k, de i = k a i = 0, salteando las
; posiciones que no existen en un lenguaje finito.
; firma: (flujo-de (lista-de simbolo)) (flujo-de (lista-de simbolo)) natural
;        -> (lista-de (lista-de simbolo))
(define (cadenas-de-la-diagonal a b k)
  (let recorrido ((i k))
    (if (< i 0)
        '()
        (let ((desde-a (desde-posicion a i))
              (desde-b (desde-posicion b (- k i))))
          (if (or (null? desde-a) (null? desde-b))
              (recorrido (- i 1))
              (cons (append (cabeza desde-a) (cabeza desde-b))
                    (recorrido (- i 1))))))))

; Las diagonales una tras otra; la siguiente, prometida. La primera
; diagonal vacía marca el final: después de ella no hay más cadenas.
; firma: (flujo-de (lista-de simbolo)) (flujo-de (lista-de simbolo))
;        -> (flujo-de (lista-de simbolo))
(define (concatenacion-de-lenguajes a b)
  (let desde-diagonal ((k 0))
    (let ((cadenas (cadenas-de-la-diagonal a b k)))
      (if (null? cadenas)
          '()
          (concatenado-diferido (flujo-de-lista cadenas)
                                (delay (desde-diagonal (+ k 1))))))))

; S+ = S S*: una cadena de s, seguida de cero o más.
; firma: (flujo-de (lista-de simbolo)) -> (flujo-de (lista-de simbolo))
(define (clausura-positiva s)
  (concatenacion-de-lenguajes s (clausura-de-kleene s)))

; S* = la cadena vacía, y la promesa de S+. Sin la promesa, cada una
; llamaría a la otra sin fin.
; firma: (flujo-de (lista-de simbolo)) -> (flujo-de (lista-de simbolo))
(define (clausura-de-kleene s)
  (cons '() (delay (clausura-positiva s))))
;;; alternativa kleene-a-partir-de-si-misma
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

(define (desde-posicion s n)
  (cond ((null? s) '())
        ((= n 0) s)
        (else (desde-posicion (cola s) (- n 1)))))

(define (cadenas-de-la-diagonal a b k)
  (let recorrido ((i k))
    (if (< i 0)
        '()
        (let ((desde-a (desde-posicion a i))
              (desde-b (desde-posicion b (- k i))))
          (if (or (null? desde-a) (null? desde-b))
              (recorrido (- i 1))
              (cons (append (cabeza desde-a) (cabeza desde-b))
                    (recorrido (- i 1))))))))

(define (concatenacion-de-lenguajes a b)
  (let desde-diagonal ((k 0))
    (let ((cadenas (cadenas-de-la-diagonal a b k)))
      (if (null? cadenas)
          '()
          (concatenado-diferido (flujo-de-lista cadenas)
                                (delay (desde-diagonal (+ k 1))))))))

; S* = la cadena vacía seguida de S S*: un flujo definido a partir de
; sí mismo. Las cadenas de S* ya calculadas se comparten, en lugar de
; calcularse de nuevo en cada nivel.
(define (clausura-de-kleene s)
  (letrec ((estrella (cons '() (delay (concatenacion-de-lenguajes s estrella)))))
    estrella))

(define (clausura-positiva s)
  (cola (clausura-de-kleene s)))
;;; alternativa por-intercalado
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (union-de-lenguajes a b)
  (if (null? a)
      b
      (cons (cabeza a) (delay (union-de-lenguajes b (cola a))))))

; Las cadenas de l, cada una con el prefijo p adelante.
; firma: (lista-de simbolo) (flujo-de (lista-de simbolo))
;        -> (flujo-de (lista-de simbolo))
(define (prefijadas p l)
  (if (null? l)
      '()
      (cons (append p (cabeza l)) (delay (prefijadas p (cola l))))))

; s0 t0; después, intercaladas, las s0 t de las t que siguen y la
; concatenación del resto de a con b, como los pares de SICP 3.5.3.
(define (concatenacion-de-lenguajes a b)
  (if (or (null? a) (null? b))
      '()
      (cons (append (cabeza a) (cabeza b))
            (delay (union-de-lenguajes
                    (prefijadas (cabeza a) (cola b))
                    (concatenacion-de-lenguajes (cola a) b))))))

(define (clausura-positiva s)
  (concatenacion-de-lenguajes s (clausura-de-kleene s)))

(define (clausura-de-kleene s)
  (cons '() (delay (clausura-positiva s))))
;;; pruebas
(probar "la concatenación de dos finitos tiene los cuatro productos"
        (let ((obtenidas (primeros 4 (concatenacion-de-lenguajes
                                      (cons '(x) (delay (cons '(y z) (delay '()))))
                                      (cons '(u) (delay (cons '(v) (delay '()))))))))
          (map (lambda (c) (if (member c obtenidas) #t #f))
               '((x u) (x v) (y z u) (y z v))))
        '(#t #t #t #t))
(probar "y termina después del cuarto"
        (let ((c (concatenacion-de-lenguajes
                  (cons '(x) (delay (cons '(y z) (delay '()))))
                  (cons '(u) (delay (cons '(v) (delay '())))))))
          (cola (cola (cola (cola c)))))
        '())
(probar "la primera es la concatenación de las dos primeras"
        (cabeza (concatenacion-de-lenguajes (cons '(b u) (delay '()))
                                            (cons '(e n o) (delay '()))))
        '(b u e n o))
(probar "con el lenguaje vacío, la concatenación es vacía"
        (list (concatenacion-de-lenguajes '() (cons '(u) (delay '())))
              (concatenacion-de-lenguajes (cons '(u) (delay '())) '()))
        '(() ()))
(probar "el lenguaje de la cadena vacía es el neutro"
        (primeros 2 (concatenacion-de-lenguajes (cons '() (delay '()))
                                                (cons '(x) (delay (cons '(y z) (delay '()))))))
        '((x) (y z)))
(probar "finito por infinito: (y z a a a) aparece entre las primeras 10"
        (if (member '(y z a a a)
                    (primeros 10 (concatenacion-de-lenguajes
                                  (cons '(x) (delay (cons '(y z) (delay '()))))
                                  (let siguientes ((c '()))
                                    (cons c (delay (siguientes (cons 'a c))))))))
            #t
            #f)
        #t)
(probar "infinito por finito: (a a y z) aparece entre las primeras 10"
        (if (member '(a a y z)
                    (primeros 10 (concatenacion-de-lenguajes
                                  (let siguientes ((c '()))
                                    (cons c (delay (siguientes (cons 'a c)))))
                                  (cons '(x) (delay (cons '(y z) (delay '())))))))
            #t
            #f)
        #t)
(probar "la concatenación no calcula los restos para dar la primera"
        (cabeza (concatenacion-de-lenguajes (cons '(p) (delay (car '())))
                                            (cons '(q) (delay (car '())))))
        '(p q))
(probar "la clausura positiva de {a, b} llega a (b b b) entre las primeras 24"
        (if (member '(b b b)
                    (primeros 24 (clausura-positiva
                                  (cons '(a) (delay (cons '(b) (delay '())))))))
            #t
            #f)
        #t)
(probar "la clausura positiva de {a, b} no tiene la cadena vacía"
        (if (member '()
                    (primeros 24 (clausura-positiva
                                  (cons '(a) (delay (cons '(b) (delay '())))))))
            #t
            #f)
        #f)
(probar "la clausura de Kleene de {o}"
        (primeros 5 (clausura-de-kleene (cons '(o) (delay '()))))
        '(() (o) (o o) (o o o) (o o o o)))
(probar "la clausura de Kleene de {a, b} llega a (a b a) entre las primeras 24"
        (if (member '(a b a)
                    (primeros 24 (clausura-de-kleene
                                  (cons '(a) (delay (cons '(b) (delay '())))))))
            #t
            #f)
        #t)
(probar "las clausuras del lenguaje vacío"
        (list (clausura-positiva '())
              (primeros 1 (clausura-de-kleene '()))
              (cola (clausura-de-kleene '())))
        '(() (()) ()))
(probar "las clausuras no calculan el resto de s para dar la primera"
        (list (cabeza (clausura-de-kleene (cons '(p) (delay (car '())))))
              (cabeza (clausura-positiva (cons '(p) (delay (car '()))))))
        '(() (p)))
