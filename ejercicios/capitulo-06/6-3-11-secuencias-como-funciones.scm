; fuentes: HtDP2e-ej-298, ML-7.25, ML-7.26, ML-7.27, ML-7.28, ML-7.56, CA-9.22
;;; propuesto
; La misma secuencia infinita, escrita de tres maneras.
; A. Como función de la posición, contando desde 0, como en el ejemplo
;    6-3-secuencias: factoriales-como-funcion, cuyo valor en i es i!, y
;    potencias-como-funcion, que recibe x y devuelve la función cuyo
;    valor en i es x elevado a la i.
;    ((potencias-como-funcion 2) 10)            ; ⇒ 1024
; B. Como flujo definido a partir de sí mismo: flujo-de-cuadrados, que
;    empieza en 0 y en el que cada uno es el anterior más el impar que
;    sigue (0, 0 + 1, 1 + 3, 4 + 5, ...), y flujo-de-potencias, que
;    recibe x: empieza en 1 y cada uno es el anterior por x.
;    (primeros 4 (flujo-de-potencias 10))       ; ⇒ (1 10 100 1000)
; C. Con las secuencias del ejercicio 6-2-05, un par de largo y función,
;    y el largo infinito escrito con el símbolo infinito:
;    secuencia-infinita, la secuencia de largo infinito cuyo elemento i
;    es (elemento-en i), y potencias-de-3, la secuencia 1, 3, 9, 27, ...
;    (elemento-secuencia potencias-de-3 4)      ; ⇒ 81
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

; Del ejemplo 6-3-flujos.
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; Del ejemplo 6-3-implicitos.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; Del ejercicio 6-2-05.
(define (secuencia largo elemento-en)
  (cons largo elemento-en))

(define (largo-secuencia s)
  (car s))

(define (elemento-secuencia s i)
  ((cdr s) i))

(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))

; A.
; firma: natural -> natural-positivo
(define (factoriales-como-funcion i)
  ...)

; firma: numero -> (natural -> numero)
(define (potencias-como-funcion x)
  ...)

; B.
; firma: (flujo-de natural)
(define flujo-de-cuadrados
  ...)

; firma: numero -> (flujo-de numero)
(define (flujo-de-potencias x)
  ...)

; C.
; firma: (natural -> a) -> (secuencia-de a)
(define (secuencia-infinita elemento-en)
  ...)

; firma: (secuencia-de natural-positivo)
(define potencias-de-3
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

(define (secuencia largo elemento-en)
  (cons largo elemento-en))

(define (largo-secuencia s)
  (car s))

(define (elemento-secuencia s i)
  ((cdr s) i))

(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))

; A. El factorial de la sección 1.8 es ya la función de la posición.
; firma: natural -> natural-positivo
(define (factoriales-como-funcion i)
  (if (= i 0)
      1
      (* i (factoriales-como-funcion (- i 1)))))

; Una función que, dada la posición, eleva x.
; firma: numero -> (natural -> numero)
(define (potencias-como-funcion x)
  (lambda (i) (expt x i)))

; B. Los impares, y los cuadrados: 0, y la suma de los cuadrados con los
; impares. El elemento k + 1 es k² + (2k + 1) = (k + 1)².
(define impares
  (mapa-flujo (lambda (n) (+ (* 2 n) 1)) (naturales-desde 0)))

; firma: (flujo-de natural)
(define flujo-de-cuadrados
  (cons 0 (delay (sumar-flujos flujo-de-cuadrados impares))))

; 1, y el mapa de «por x» sobre el mismo flujo. letrec da nombre al
; flujo de cada x, para que su cola pueda referirse a él.
; firma: numero -> (flujo-de numero)
(define (flujo-de-potencias x)
  (letrec ((potencias
            (cons 1 (delay (mapa-flujo (lambda (p) (* x p)) potencias)))))
    potencias))

; C. El largo es el símbolo infinito; la función, la que se recibe.
; firma: (natural -> a) -> (secuencia-de a)
(define (secuencia-infinita elemento-en)
  (secuencia 'infinito elemento-en))

; firma: (secuencia-de natural-positivo)
(define potencias-de-3
  (secuencia-infinita (potencias-como-funcion 3)))
;;; alternativa con-generadores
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

(define (secuencia largo elemento-en)
  (cons largo elemento-en))

(define (largo-secuencia s)
  (car s))

(define (elemento-secuencia s i)
  ((cdr s) i))

(define (secuencia-como-lista s)
  (let recorrido ((i (- (largo-secuencia s) 1))
                  (hechos '()))
    (if (< i 0)
        hechos
        (recorrido (- i 1) (cons (elemento-secuencia s i) hechos)))))

; intervalo, de la sección 3.6.
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; A. La fórmula de MacLennan: el producto de 1 a i. Con i = 0 el
; intervalo es vacío, y (apply * '()) es 1.
(define (factoriales-como-funcion i)
  (apply * (intervalo 1 i)))

; La potencia como producto de i equis, sin expt.
(define (potencias-como-funcion x)
  (lambda (i) (apply * (map (lambda (k) x) (intervalo 1 i)))))

; B. Generadores con argumentos: cada par lleva lo necesario para armar
; el siguiente, sin leer el propio flujo.
(define flujo-de-cuadrados
  (let desde ((cuadrado 0) (impar 1))
    (cons cuadrado (delay (desde (+ cuadrado impar) (+ impar 2))))))

(define (flujo-de-potencias x)
  (let desde ((potencia 1))
    (cons potencia (delay (desde (* x potencia))))))

; C. Igual que la solución.
(define (secuencia-infinita elemento-en)
  (secuencia 'infinito elemento-en))

(define potencias-de-3
  (secuencia-infinita (lambda (i) (expt 3 i))))
;;; pruebas
(probar "A: los primeros factoriales"
        (map factoriales-como-funcion '(0 1 2 3 4 5 6))
        '(1 1 2 6 24 120 720))
(probar "A: el factorial de 20, sin calcular los anteriores como flujo"
        (factoriales-como-funcion 20)
        2432902008176640000)
(probar "A: potencias de 2"
        (map (potencias-como-funcion 2) '(0 1 2 10))
        '(1 2 4 1024))
(probar "A: potencias de un racional y de un negativo"
        (list ((potencias-como-funcion 1/2) 3) ((potencias-como-funcion -3) 3))
        '(1/8 -27))
(probar "B: los primeros cuadrados"
        (primeros 8 flujo-de-cuadrados)
        '(0 1 4 9 16 25 36 49))
(probar "B: el cuadrado en la posición 300"
        (elemento flujo-de-cuadrados 300)
        90000)
(probar "B: potencias de 3"
        (primeros 6 (flujo-de-potencias 3))
        '(1 3 9 27 81 243))
(probar "B: potencias de 2/3"
        (elemento (flujo-de-potencias 2/3) 4)
        16/81)
(probar "B: el primero es 1, sin multiplicar por x"
        (cabeza (flujo-de-potencias 'no-es-un-numero))
        1)
(probar "A y B dan las mismas potencias"
        (equal? (primeros 8 (flujo-de-potencias 5))
                (map (potencias-como-funcion 5) '(0 1 2 3 4 5 6 7)))
        #t)
(probar "C: el largo es infinito"
        (largo-secuencia (secuencia-infinita (lambda (i) (* 10 i))))
        'infinito)
(probar "C: un elemento lejano"
        (elemento-secuencia (secuencia-infinita (lambda (i) (* 10 i))) 700)
        7000)
(probar "C: construirla no aplica la función"
        (largo-secuencia (secuencia-infinita (lambda (i) (/ i 0))))
        'infinito)
(probar "C: las potencias de 3"
        (map (lambda (i) (elemento-secuencia potencias-de-3 i)) '(0 1 2 3 4))
        '(1 3 9 27 81))
(probar "C: el largo de potencias-de-3"
        (largo-secuencia potencias-de-3)
        'infinito)
(probar "las tres representaciones dan lo mismo en la posición 12"
        (list (elemento-secuencia potencias-de-3 12)
              ((potencias-como-funcion 3) 12)
              (elemento (flujo-de-potencias 3) 12))
        '(531441 531441 531441))
(probar-error "C: secuencia-como-lista no puede con un largo infinito"
              (secuencia-como-lista potencias-de-3))
