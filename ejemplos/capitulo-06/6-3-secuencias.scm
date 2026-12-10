; fuentes: ML-7-ej4
; Otra manera de tener una secuencia infinita: la función que da el
; elemento de cada posición, contando desde 0. Nada se guarda: cada
; pedido aplica la función.
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; Los primeros n elementos de una secuencia, en una lista.
; firma: natural (natural -> a) -> (lista-de a)
(define (primeros-de-secuencia n s)
  (map s (intervalo 0 (- n 1))))

(define (naturales-como-funcion i)
  i)

(define (cuadrados i)
  (* i i))

(primeros-de-secuencia 6 naturales-como-funcion)  ; ⇒ (0 1 2 3 4 5)
(cuadrados 1000)                                  ; ⇒ 1000000

; Las operaciones de los flujos, para secuencias. El resto empieza una
; posición más adelante; antepuesta agrega un elemento en la posición 0;
; el mapa es una composición.
; firma: (natural -> a) -> (natural -> a)
(define (resto-de-secuencia s)
  (lambda (i) (s (+ i 1))))

; firma: a (natural -> a) -> (natural -> a)
(define (antepuesta x s)
  (lambda (i)
    (if (= i 0)
        x
        (s (- i 1)))))

; firma: (a -> b) (natural -> a) -> (natural -> b)
(define (mapa-de-secuencia f s)
  (lambda (i) (f (s i))))

(primeros-de-secuencia 4 (resto-de-secuencia cuadrados))   ; ⇒ (1 4 9 16)
(primeros-de-secuencia 4 (antepuesta 'cero cuadrados))     ; ⇒ (cero 0 1 4)
(primeros-de-secuencia 4 (mapa-de-secuencia - cuadrados))  ; ⇒ (0 -1 -4 -9)

; Los primos como función de la posición: cada pedido busca desde 2.
(define (primo? n)
  (let con-divisor ((d 2))
    (cond ((> (* d d) n) #t)
          ((= 0 (remainder n d)) #f)
          (else (con-divisor (+ d 1))))))

; firma: natural -> natural
(define (primo-en i)
  (let buscado ((n 2) (faltan i))
    (cond ((not (primo? n)) (buscado (+ n 1) faltan))
          ((= faltan 0) n)
          (else (buscado (+ n 1) (- faltan 1))))))

(primeros-de-secuencia 10 primo-en)   ; ⇒ (2 3 5 7 11 13 17 19 23 29)
(primo-en 99)                         ; ⇒ 541
