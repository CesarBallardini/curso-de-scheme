; fuentes: ML-7.37
;;; propuesto
; Un real computable x es un flujo de racionales x0, x1, x2, ... cuyo
; elemento k está a distancia 1/2^k o menos de x. Cada operación tiene
; que devolver un flujo con la misma garantía.
; A. real-de-racional: el real de un racional q.
; B. suma-de-reales y diferencia-de-reales.
; C. producto-de-reales.
; D. orden-aproximado: compara x e y con sus elementos de la posición k.
;    Devuelve menor si con ellos se sabe que x < y, mayor si se sabe que
;    x > y, y cerca si xk e yk difieren en 2/2^k o menos.
;    (orden-aproximado raiz-de-2 (real-de-racional 3/2) 10)  ; ⇒ menor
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

; La raíz de 2 por bisección: abajo es el elemento, y la raíz está entre
; abajo y abajo + ancho, con ancho = 1/2^k.
; firma: (flujo-de numero)
(define raiz-de-2
  (let partiendo ((abajo 1) (ancho 1))
    (cons abajo
          (delay (let ((medio (+ abajo (/ ancho 2))))
                   (if (<= (* medio medio) 2)
                       (partiendo medio (/ ancho 2))
                       (partiendo abajo (/ ancho 2))))))))

; El número e: el elemento k es la suma de 1/i! para i de 0 a k + 1.
; firma: (flujo-de numero)
(define numero-e
  (let desde ((i 1) (termino 1) (suma 1))
    (let ((siguiente (/ termino i)))
      (cons (+ suma siguiente)
            (delay (desde (+ i 1) siguiente (+ suma siguiente)))))))

; firma: numero -> (flujo-de numero)
(define (real-de-racional q)
  ...)

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (suma-de-reales x y)
  ...)

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (diferencia-de-reales x y)
  ...)

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (producto-de-reales x y)
  ...)

; firma: (flujo-de numero) (flujo-de numero) natural -> simbolo
(define (orden-aproximado x y k)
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

(define raiz-de-2
  (let partiendo ((abajo 1) (ancho 1))
    (cons abajo
          (delay (let ((medio (+ abajo (/ ancho 2))))
                   (if (<= (* medio medio) 2)
                       (partiendo medio (/ ancho 2))
                       (partiendo abajo (/ ancho 2))))))))

(define numero-e
  (let desde ((i 1) (termino 1) (suma 1))
    (let ((siguiente (/ termino i)))
      (cons (+ suma siguiente)
            (delay (desde (+ i 1) siguiente (+ suma siguiente)))))))

; Todos los elementos son q, a distancia 0.
(define (real-de-racional q)
  (cons q (delay (real-de-racional q))))

; combinados: el flujo de (f xk yk), con x e y desde la posición
; desplazamiento.
; firma: (numero numero -> numero) (flujo-de numero) (flujo-de numero) natural -> (flujo-de numero)
(define (combinados f x y desplazamiento)
  (if (> desplazamiento 0)
      (combinados f (cola x) (cola y) (- desplazamiento 1))
      (cons (f (cabeza x) (cabeza y))
            (delay (combinados f (cola x) (cola y) 0)))))

; Con los elementos de la posición k + 1, cada uno a 1/2^(k+1) o menos,
; la suma queda a 1/2^k o menos.
(define (suma-de-reales x y)
  (combinados + x y 1))

(define (diferencia-de-reales x y)
  (combinados - x y 1))

; El error de xk yk es a lo sumo (|x| + |yk|) / 2^k, y |x| ≤ |x0| + 1,
; |yk| ≤ |y0| + 2. Se corre la posición s lugares, con 2^s mayor o igual
; que la suma de las dos cotas.
(define (producto-de-reales x y)
  (let ((cotas (+ (abs (cabeza x)) 1 (abs (cabeza y)) 2)))
    (let buscando ((s 0) (potencia 1))
      (if (>= potencia cotas)
          (combinados * x y s)
          (buscando (+ s 1) (* 2 potencia))))))

; Los dos elementos están a 1/2^k o menos de x y de y: si difieren en
; más que 2/2^k, el orden de x e y es el de xk e yk.
(define (orden-aproximado x y k)
  (let ((diferencia (- (elemento y k) (elemento x k)))
        (margen (/ 2 (expt 2 k))))
    (cond ((> diferencia margen) 'menor)
          ((< diferencia (- margen)) 'mayor)
          (else 'cerca))))
;;; alternativa con-sumar-flujos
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

(define raiz-de-2
  (let partiendo ((abajo 1) (ancho 1))
    (cons abajo
          (delay (let ((medio (+ abajo (/ ancho 2))))
                   (if (<= (* medio medio) 2)
                       (partiendo medio (/ ancho 2))
                       (partiendo abajo (/ ancho 2))))))))

(define numero-e
  (let desde ((i 1) (termino 1) (suma 1))
    (let ((siguiente (/ termino i)))
      (cons (+ suma siguiente)
            (delay (desde (+ i 1) siguiente (+ suma siguiente)))))))

; sumar-flujos, del ejemplo 6-3-implicitos, y multiplicar-flujos, del
; ejemplo 6-3-factoriales.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

(define (multiplicar-flujos a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (multiplicar-flujos (cola a) (cola b)))))

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; Un flujo que se contiene a sí mismo, como unos.
(define (real-de-racional q)
  (letrec ((constante (cons q (delay constante))))
    constante))

(define (suma-de-reales x y)
  (sumar-flujos (cola x) (cola y)))

; x - y es x + (-y), y -y tiene la misma garantía que y.
(define (diferencia-de-reales x y)
  (suma-de-reales x (mapa-flujo - y)))

; sin-primeros: el flujo desde la posición n.
(define (sin-primeros n s)
  (if (= n 0)
      s
      (sin-primeros (- n 1) (cola s))))

; Un corrimiento más generoso: 2^s mayor que la suma de las cotas por 4.
(define (producto-de-reales x y)
  (let ((cotas (* 4 (+ (abs (cabeza x)) (abs (cabeza y)) 3))))
    (let buscando ((s 0))
      (if (>= (expt 2 s) cotas)
          (multiplicar-flujos (sin-primeros s x) (sin-primeros s y))
          (buscando (+ s 1))))))

(define (orden-aproximado x y k)
  (let ((xk (elemento x k))
        (yk (elemento y k))
        (margen (/ 2 (expt 2 k))))
    (cond ((< (+ xk margen) yk) 'menor)
          ((< (+ yk margen) xk) 'mayor)
          (else 'cerca))))
;;; pruebas
(probar "el real de un racional"
        (primeros 3 (real-de-racional 2/3))
        '(2/3 2/3 2/3))
(probar "el real de un entero, lejos"
        (elemento (real-de-racional -5) 50)
        -5)
(probar "la suma de dos racionales"
        (primeros 3 (suma-de-reales (real-de-racional 1/3) (real-de-racional 1/6)))
        '(1/2 1/2 1/2))
(probar "la suma está a 1/2^n del valor, hasta la posición 12"
        (let ((s (suma-de-reales
                  (let desde ((e 1)) (cons (+ 1/3 e) (delay (desde (/ e 2)))))
                  (let desde ((e 1)) (cons (+ 10 e) (delay (desde (/ e 2))))))))
          (let todas ((n 0) (s s))
            (cond ((> n 12) #t)
                  ((<= (abs (- (cabeza s) 31/3)) (/ 1 (expt 2 n))) (todas (+ n 1) (cola s)))
                  (else #f))))
        #t)
(probar "la diferencia de dos racionales"
        (primeros 3 (diferencia-de-reales (real-de-racional 1/3) (real-de-racional 1/2)))
        '(-1/6 -1/6 -1/6))
(probar "la diferencia está a 1/2^n del valor, hasta la posición 12"
        (let ((d (diferencia-de-reales
                  (let desde ((e 1)) (cons (+ 1/3 e) (delay (desde (/ e 2)))))
                  (let desde ((e 1)) (cons (+ 10 e) (delay (desde (/ e 2))))))))
          (let todas ((n 0) (d d))
            (cond ((> n 12) #t)
                  ((<= (abs (- (cabeza d) -29/3)) (/ 1 (expt 2 n))) (todas (+ n 1) (cola d)))
                  (else #f))))
        #t)
(probar "el producto de dos racionales"
        (primeros 3 (producto-de-reales (real-de-racional 2/3) (real-de-racional 3/4)))
        '(1/2 1/2 1/2))
(probar "el producto de dos reales cercanos a 10 está a 1/2^n de 100"
        (let ((p (producto-de-reales
                  (let desde ((e 1)) (cons (+ 10 e) (delay (desde (/ e 2)))))
                  (let desde ((e -1)) (cons (+ 10 e) (delay (desde (/ e 2))))))))
          (let todas ((n 0) (p p))
            (cond ((> n 12) #t)
                  ((<= (abs (- (cabeza p) 100)) (/ 1 (expt 2 n))) (todas (+ n 1) (cola p)))
                  (else #f))))
        #t)
(probar "un producto negativo está a 1/2^n de -30"
        (let ((p (producto-de-reales
                  (real-de-racional -3)
                  (let desde ((e -1)) (cons (+ 10 e) (delay (desde (/ e 2))))))))
          (let todas ((n 0) (p p))
            (cond ((> n 12) #t)
                  ((<= (abs (- (cabeza p) -30)) (/ 1 (expt 2 n))) (todas (+ n 1) (cola p)))
                  (else #f))))
        #t)
(probar "un tercio es menor que un medio"
        (orden-aproximado (real-de-racional 1/3) (real-de-racional 1/2) 5)
        'menor)
(probar "un medio es mayor que un tercio"
        (orden-aproximado (real-de-racional 1/2) (real-de-racional 1/3) 5)
        'mayor)
(probar "un real y su límite están cerca"
        (orden-aproximado (let desde ((e 1)) (cons (+ 1/3 e) (delay (desde (/ e 2)))))
                          (real-de-racional 1/3)
                          10)
        'cerca)
(probar "0 y una milésima, en la posición 3: cerca"
        (orden-aproximado (real-de-racional 0) (real-de-racional 1/1000) 3)
        'cerca)
(probar "0 y una milésima, en la posición 12: se separan"
        (orden-aproximado (real-de-racional 0) (real-de-racional 1/1000) 12)
        'menor)
