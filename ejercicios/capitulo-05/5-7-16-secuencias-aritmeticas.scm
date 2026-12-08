; fuentes: CA-9.2, CA-9.4, CA-ej-secuencia-ref-cons-append
;;; propuesto
; La interfaz de las secuencias, con secuencia-elemento y
; lista-de-secuencia del ejercicio 5-7-08. Todas las secuencias de este
; ejercicio responden también el mensaje elemento: un procedimiento del
; índice (desde 0), que da fuera-de-rango si no hay ese lugar.
; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> a
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

; firma: secuencia entero -> (o a simbolo)
(define (secuencia-elemento s i)
  ((s 'elemento) i))

; firma: secuencia -> (lista-de a)
(define (lista-de-secuencia s)
  (if (secuencia-vacia? s)
      '()
      (cons (secuencia-primero s)
            (lista-de-secuencia (secuencia-resto s)))))

; A. La secuencia de largo elementos que empieza en inicio y avanza de
; a incremento: (secuencia-aritmetica 5 6 -1) es <6, 5, 4, 3, 2>.
; firma: natural numero numero -> secuencia
(define (secuencia-aritmetica largo inicio incremento)
  ...)

; B. Los enteros de a hasta b, crecientes o decrecientes.
; firma: entero entero -> secuencia
(define (secuencia-desde-hasta a b)
  ...)

; C. La secuencia aritmética de largo elementos (al menos 2) que va de
; inicio a fin: (secuencia-con-extremos 5 11 4) es <5, 7, 9, 11>.
; firma: numero numero natural-positivo -> secuencia
(define (secuencia-con-extremos inicio fin largo)
  ...)

; D. Dos secuencia-de-lista que no recalculan el largo cada vez que se
; lo preguntan. La primera lo mide una vez, al construir.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista-medida l)
  ...)

; La segunda recibe la lista y su largo, y devuelve ese largo sin medir.
; firma: (lista-de a) natural -> secuencia
(define (secuencia-de-lista-de-largo l n)
  ...)

; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  ...)

; E. x delante de los elementos de s.
; firma: a secuencia -> secuencia
(define (secuencia-cons x s)
  ...)

; Los elementos de s y después los de t.
; firma: secuencia secuencia -> secuencia
(define (secuencia-concatenada s t)
  ...)
;;; solucion
; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> a
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

; firma: secuencia entero -> (o a simbolo)
(define (secuencia-elemento s i)
  ((s 'elemento) i))

; firma: secuencia -> (lista-de a)
(define (lista-de-secuencia s)
  (if (secuencia-vacia? s)
      '()
      (cons (secuencia-primero s)
            (lista-de-secuencia (secuencia-resto s)))))

; A. Una secuencia aritmética guarda tres números. El resto tiene un
; elemento menos y empieza un incremento más adelante; el elemento i se
; calcula, sin recorrer nada.
; firma: natural numero numero -> secuencia
(define (secuencia-aritmetica largo inicio incremento)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (= largo 0))
      ((primero) inicio)
      ((resto) (secuencia-aritmetica (- largo 1) (+ inicio incremento) incremento))
      ((largo) largo)
      ((elemento)
       (lambda (i)
         (if (and (<= 0 i) (< i largo))
             (+ inicio (* i incremento))
             'fuera-de-rango)))
      (else 'mensaje-desconocido))))

; B. De a hasta b, en el sentido que haga falta: un caso particular de A.
; firma: entero entero -> secuencia
(define (secuencia-desde-hasta a b)
  (if (<= a b)
      (secuencia-aritmetica (+ (- b a) 1) a 1)
      (secuencia-aritmetica (+ (- a b) 1) a -1)))

; C. Entre inicio y fin hay largo - 1 saltos iguales.
; firma: numero numero natural-positivo -> secuencia
(define (secuencia-con-extremos inicio fin largo)
  (secuencia-aritmetica largo inicio (/ (- fin inicio) (- largo 1))))

; D, primera versión: el largo se mide una vez, al construir. Pero el
; resto es otra secuencia medida, y se vuelve a medir.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista-medida l)
  (let ((n (length l)))
    (lambda (mensaje)
      (case mensaje
        ((vacia?) (null? l))
        ((primero) (car l))
        ((resto) (secuencia-de-lista-medida (cdr l)))
        ((largo) n)
        ((elemento)
         (lambda (i)
           (if (and (<= 0 i) (< i n))
               (list-ref l i)
               'fuera-de-rango)))
        (else 'mensaje-desconocido)))))

; D, segunda versión: quien construye pasa el largo, y el resto lo
; recibe ya calculado: n - 1.
; firma: (lista-de a) natural -> secuencia
(define (secuencia-de-lista-de-largo l n)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (null? l))
      ((primero) (car l))
      ((resto) (secuencia-de-lista-de-largo (cdr l) (- n 1)))
      ((largo) n)
      ((elemento)
       (lambda (i)
         (if (and (<= 0 i) (< i n))
             (list-ref l i)
             'fuera-de-rango)))
      (else 'mensaje-desconocido))))

; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  (secuencia-de-lista-de-largo l (length l)))

; E. x delante de s, sin saber cómo está hecha s: solo su interfaz. El
; largo se calcula una vez, con el de s.
; firma: a secuencia -> secuencia
(define (secuencia-cons x s)
  (let ((n (+ 1 (secuencia-largo s))))
    (lambda (mensaje)
      (case mensaje
        ((vacia?) #f)
        ((primero) x)
        ((resto) s)
        ((largo) n)
        ((elemento)
         (lambda (i)
           (if (= i 0)
               x
               (secuencia-elemento s (- i 1)))))
        (else 'mensaje-desconocido)))))

; Los elementos de s y después los de t. Si una de las dos es vacía, la
; otra ya es el resultado.
; firma: secuencia secuencia -> secuencia
(define (secuencia-concatenada s t)
  (cond ((secuencia-vacia? s) t)
        ((secuencia-vacia? t) s)
        (else
         (let ((largo-s (secuencia-largo s))
               (largo-t (secuencia-largo t)))
           (lambda (mensaje)
             (case mensaje
               ((vacia?) #f)
               ((primero) (secuencia-primero s))
               ((resto) (secuencia-concatenada (secuencia-resto s) t))
               ((largo) (+ largo-s largo-t))
               ((elemento)
                (lambda (i)
                  (if (< i largo-s)
                      (secuencia-elemento s i)
                      (secuencia-elemento t (- i largo-s)))))
               (else 'mensaje-desconocido)))))))
;;; alternativa cons-como-concatenada
; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> a
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

; firma: secuencia entero -> (o a simbolo)
(define (secuencia-elemento s i)
  ((s 'elemento) i))

; firma: secuencia -> (lista-de a)
(define (lista-de-secuencia s)
  (if (secuencia-vacia? s)
      '()
      (cons (secuencia-primero s)
            (lista-de-secuencia (secuencia-resto s)))))

; A. Una secuencia aritmética guarda tres números. El resto tiene un
; elemento menos y empieza un incremento más adelante; el elemento i se
; calcula, sin recorrer nada.
; firma: natural numero numero -> secuencia
(define (secuencia-aritmetica largo inicio incremento)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (= largo 0))
      ((primero) inicio)
      ((resto) (secuencia-aritmetica (- largo 1) (+ inicio incremento) incremento))
      ((largo) largo)
      ((elemento)
       (lambda (i)
         (if (and (<= 0 i) (< i largo))
             (+ inicio (* i incremento))
             'fuera-de-rango)))
      (else 'mensaje-desconocido))))

; B. De a hasta b, en el sentido que haga falta: un caso particular de A.
; firma: entero entero -> secuencia
(define (secuencia-desde-hasta a b)
  (if (<= a b)
      (secuencia-aritmetica (+ (- b a) 1) a 1)
      (secuencia-aritmetica (+ (- a b) 1) a -1)))

; C. Entre inicio y fin hay largo - 1 saltos iguales.
; firma: numero numero natural-positivo -> secuencia
(define (secuencia-con-extremos inicio fin largo)
  (secuencia-aritmetica largo inicio (/ (- fin inicio) (- largo 1))))

; D, primera versión: el largo se mide una vez, al construir. Pero el
; resto es otra secuencia medida, y se vuelve a medir.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista-medida l)
  (let ((n (length l)))
    (lambda (mensaje)
      (case mensaje
        ((vacia?) (null? l))
        ((primero) (car l))
        ((resto) (secuencia-de-lista-medida (cdr l)))
        ((largo) n)
        ((elemento)
         (lambda (i)
           (if (and (<= 0 i) (< i n))
               (list-ref l i)
               'fuera-de-rango)))
        (else 'mensaje-desconocido)))))

; D, segunda versión: quien construye pasa el largo, y el resto lo
; recibe ya calculado: n - 1.
; firma: (lista-de a) natural -> secuencia
(define (secuencia-de-lista-de-largo l n)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (null? l))
      ((primero) (car l))
      ((resto) (secuencia-de-lista-de-largo (cdr l) (- n 1)))
      ((largo) n)
      ((elemento)
       (lambda (i)
         (if (and (<= 0 i) (< i n))
             (list-ref l i)
             'fuera-de-rango)))
      (else 'mensaje-desconocido))))

; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  (secuencia-de-lista-de-largo l (length l)))

; E. Poner x delante de s es concatenar la secuencia de un elemento, x,
; con s.
; firma: a secuencia -> secuencia
(define (secuencia-cons x s)
  (secuencia-concatenada (secuencia-de-lista (list x)) s))

; Los elementos de s y después los de t. Si una de las dos es vacía, la
; otra ya es el resultado.
; firma: secuencia secuencia -> secuencia
(define (secuencia-concatenada s t)
  (cond ((secuencia-vacia? s) t)
        ((secuencia-vacia? t) s)
        (else
         (let ((largo-s (secuencia-largo s))
               (largo-t (secuencia-largo t)))
           (lambda (mensaje)
             (case mensaje
               ((vacia?) #f)
               ((primero) (secuencia-primero s))
               ((resto) (secuencia-concatenada (secuencia-resto s) t))
               ((largo) (+ largo-s largo-t))
               ((elemento)
                (lambda (i)
                  (if (< i largo-s)
                      (secuencia-elemento s i)
                      (secuencia-elemento t (- i largo-s)))))
               (else 'mensaje-desconocido)))))))
;;; pruebas
(probar "aritmética decreciente" (lista-de-secuencia (secuencia-aritmetica 5 6 -1)) '(6 5 4 3 2))
(probar "aritmética con racionales"
        (lista-de-secuencia (secuencia-aritmetica 4 1/2 1/4))
        '(1/2 3/4 1 5/4))
(probar "aritmética de largo 0" (secuencia-vacia? (secuencia-aritmetica 0 8 2)) #t)
(probar "aritmética con incremento 0" (lista-de-secuencia (secuencia-aritmetica 3 7 0)) '(7 7 7))
(probar "largo de una aritmética" (secuencia-largo (secuencia-aritmetica 7 0 3)) 7)
(probar "largo del resto" (secuencia-largo (secuencia-resto (secuencia-aritmetica 5 0 1))) 4)
(probar "elemento de una aritmética" (secuencia-elemento (secuencia-aritmetica 5 10 3) 4) 22)
(probar "aritmética fuera de rango"
        (list (secuencia-elemento (secuencia-aritmetica 5 10 3) 5)
              (secuencia-elemento (secuencia-aritmetica 5 10 3) -1))
        '(fuera-de-rango fuera-de-rango))
(probar "aritmética: mensaje desconocido" ((secuencia-aritmetica 2 1 1) 'ultimo) 'mensaje-desconocido)
(probar "dos aritméticas a la vez"
        (let ((pares (secuencia-aritmetica 4 0 2))
              (impares (secuencia-aritmetica 3 1 2)))
          (list (lista-de-secuencia pares) (lista-de-secuencia impares)))
        '((0 2 4 6) (1 3 5)))
(probar "desde-hasta creciente" (lista-de-secuencia (secuencia-desde-hasta 3 8)) '(3 4 5 6 7 8))
(probar "desde-hasta decreciente" (lista-de-secuencia (secuencia-desde-hasta 5 1)) '(5 4 3 2 1))
(probar "desde-hasta de un solo entero" (lista-de-secuencia (secuencia-desde-hasta 4 4)) '(4))
(probar "desde-hasta cruzando el cero" (lista-de-secuencia (secuencia-desde-hasta -2 2)) '(-2 -1 0 1 2))
(probar "elemento de una decreciente" (secuencia-elemento (secuencia-desde-hasta 10 1) 3) 7)
(probar "con extremos" (lista-de-secuencia (secuencia-con-extremos 5 11 4)) '(5 7 9 11))
(probar "con extremos y saltos racionales"
        (lista-de-secuencia (secuencia-con-extremos 0 1 4))
        '(0 1/3 2/3 1))
(probar "con extremos, hacia abajo" (lista-de-secuencia (secuencia-con-extremos 10 4 3)) '(10 7 4))
(probar "con extremos, solo los dos" (lista-de-secuencia (secuencia-con-extremos -3 9 2)) '(-3 9))
(probar "medida: los elementos" (lista-de-secuencia (secuencia-de-lista-medida '(a b c))) '(a b c))
(probar "medida: el largo y el del resto"
        (let ((s (secuencia-de-lista-medida '(a b c))))
          (list (secuencia-largo s) (secuencia-largo (secuencia-resto s))))
        '(3 2))
(probar "medida: elemento"
        (let ((s (secuencia-de-lista-medida '(a b c))))
          (list (secuencia-elemento s 1) (secuencia-elemento s 3)))
        '(b fuera-de-rango))
(probar "medida: la vacía" (secuencia-vacia? (secuencia-de-lista-medida '())) #t)
(probar "de-largo devuelve el largo que recibe, sin medir"
        (let ((s (secuencia-de-lista-de-largo '(a b c) 7)))
          (list (secuencia-largo s) (secuencia-largo (secuencia-resto s))))
        '(7 6))
(probar "secuencia-de-lista: los elementos" (lista-de-secuencia (secuencia-de-lista '(x y z))) '(x y z))
(probar "secuencia-de-lista: el largo del resto del resto"
        (secuencia-largo (secuencia-resto (secuencia-resto (secuencia-de-lista '(x y z)))))
        1)
(probar "secuencia-de-lista: elemento"
        (let ((s (secuencia-de-lista '(x y z))))
          (list (secuencia-elemento s 2) (secuencia-elemento s -1) (secuencia-elemento s 3)))
        '(z fuera-de-rango fuera-de-rango))
(probar "secuencia-de-lista: la vacía" (secuencia-largo (secuencia-de-lista '())) 0)
(probar "cons sobre una aritmética"
        (lista-de-secuencia (secuencia-cons 'a (secuencia-aritmetica 3 1 1)))
        '(a 1 2 3))
(probar "cons: el largo" (secuencia-largo (secuencia-cons 'a (secuencia-desde-hasta 9 5))) 6)
(probar "cons: el resto es la secuencia de atrás"
        (lista-de-secuencia (secuencia-resto (secuencia-cons 0 (secuencia-de-lista '(7 8)))))
        '(7 8))
(probar "cons: elementos"
        (let ((s (secuencia-cons 'a (secuencia-aritmetica 3 1 1))))
          (map (lambda (i) (secuencia-elemento s i)) '(-1 0 1 3 4)))
        '(fuera-de-rango a 1 3 fuera-de-rango))
(probar "cons sobre la vacía" (lista-de-secuencia (secuencia-cons 9 (secuencia-de-lista '()))) '(9))
(probar "cons de cons"
        (lista-de-secuencia (secuencia-cons 1 (secuencia-cons 2 (secuencia-de-lista '()))))
        '(1 2))
(probar "concatenada de dos representaciones"
        (lista-de-secuencia
         (secuencia-concatenada (secuencia-de-lista '(a b)) (secuencia-desde-hasta 3 1)))
        '(a b 3 2 1))
(probar "concatenada: el largo"
        (secuencia-largo
         (secuencia-concatenada (secuencia-de-lista '(a b)) (secuencia-desde-hasta 3 1)))
        5)
(probar "concatenada: elementos de las dos partes"
        (let ((s (secuencia-concatenada (secuencia-de-lista '(a b)) (secuencia-desde-hasta 3 1))))
          (map (lambda (i) (secuencia-elemento s i)) '(-1 0 1 2 4 5)))
        '(fuera-de-rango a b 3 1 fuera-de-rango))
(probar "concatenada con la vacía adelante"
        (lista-de-secuencia (secuencia-concatenada (secuencia-de-lista '()) (secuencia-aritmetica 2 5 5)))
        '(5 10))
(probar "concatenada con la vacía atrás"
        (lista-de-secuencia (secuencia-concatenada (secuencia-aritmetica 2 5 5) (secuencia-de-lista '())))
        '(5 10))
(probar "concatenada de dos vacías"
        (secuencia-vacia? (secuencia-concatenada (secuencia-de-lista '()) (secuencia-aritmetica 0 1 1)))
        #t)
(probar "concatenada: el largo del resto"
        (secuencia-largo
         (secuencia-resto (secuencia-concatenada (secuencia-de-lista '(a)) (secuencia-desde-hasta 1 3))))
        3)
(probar "concatenada de concatenadas, con un cons"
        (let ((s (secuencia-concatenada
                  (secuencia-cons 0 (secuencia-desde-hasta 1 2))
                  (secuencia-concatenada (secuencia-de-lista '(x)) (secuencia-aritmetica 2 10 -5)))))
          (list (lista-de-secuencia s) (secuencia-largo s) (secuencia-elemento s 4)))
        '((0 1 2 x 10 5) 6 10))
;;; escribir
; Pasos: los pares que recorre length, sumados en todas sus llamadas. Una
; lista de k elementos le cuesta k pasos. Responder con el número.
; ? Con la secuencia-de-lista del ejemplo de la sección (la que llama a
;   length cada vez que se le pregunta largo): construir la secuencia de
;   una lista de 10 elementos y recorrerla entera con lista-de-secuencia.
0
; lista-de-secuencia pregunta vacia?, primero y resto: ninguno llama a length.
; ? Lo mismo con secuencia-de-lista-medida.
55
; Cada secuencia que se construye mide su lista: la primera, 10 pares; la del resto, 9; y así hasta la vacía, 0. 10 + 9 + ... + 1 + 0 = 55.
; ? Lo mismo con la secuencia-de-lista de este ejercicio.
10
; length se llama una sola vez, al principio. Cada resto recibe su largo ya calculado, n - 1.
; ? Con la del ejemplo, recorriendo con una versión de lista-de-secuencia
;   que pregunta (= (secuencia-largo s) 0) en lugar de
;   (secuencia-vacia? s).
55
; Cada pregunta por el largo mide la lista que queda: 10, 9, ..., 0.
; ? Esa misma versión, con secuencia-de-lista-medida.
55
; Preguntar el largo no cuesta nada, pero cada construcción ya lo midió: los mismos 55 pasos, en otro momento.
; ? Esa misma versión, con la secuencia-de-lista de este ejercicio.
10
; El largo viaja de cada secuencia a su resto; solo se midió al principio.
; ? Recorrer con lista-de-secuencia una lista de 1000 elementos, con
;   secuencia-de-lista-medida.
500500
; 1000 + 999 + ... + 0 = 1000 · 1001 / 2. El costo crece con el cuadrado del largo; con la de este ejercicio serían 1000 pasos.
