; fuentes: ML-7.16, ML-7.17
;;; propuesto
; Para contar el trabajo de un reconocedor, cada combinador tiene un
; gemelo contado, con los mismos casos, que devuelve también la cuenta.
; A. secuencia-contada y alternativa-contada: los pasos de las dos
;    partes sumados, y los restos como en secuencia y alternativa.
; B. clausura-contada y clausura-positiva-contada.
; C. pasos-segun-largo: la lista de los pasos de r con una entrada de k
;    copias de s, para cada k de largos.
; ((secuencia-contada (terminal-contado 'a) (terminal-contado 'b)) '(a b c)) ; ⇒ (2 (c))
; (pasos-segun-largo (clausura-contada (terminal-contado 'a)) 'a '(0 1 5)) ; ⇒ (1 2 6)

; Los reconocedores y combinadores del ejercicio 5-9-30. En las firmas,
; reconocedor abrevia ((lista-de a) -> (lista-de (lista-de a))).
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Un reconocedor contado devuelve un par: cuántos pasos dio, y la lista
; de restos. Un paso es una aplicación de un terminal contado: cada vez
; que se mira el principio de una entrada. En las firmas, contado
; abrevia ((lista-de a) -> (par-de natural (lista-de (lista-de a)))).
; firma: (lista-de a) -> (par-de natural (lista-de (lista-de a)))
(define (palabra-vacia-contada entrada)
  (cons 0 (list entrada)))

; firma: a -> contado
(define (terminal-contado s)
  (lambda (entrada)
    (cons 1 ((terminal s) entrada))))

; firma: contado contado -> contado
(define (secuencia-contada r1 r2)
  ...)

; firma: contado contado -> contado
(define (alternativa-contada r1 r2)
  ...)

; firma: contado -> contado
(define (clausura-contada r)
  ...)

; firma: contado -> contado
(define (clausura-positiva-contada r)
  ...)

; firma: contado a (lista-de natural) -> (lista-de natural)
(define (pasos-segun-largo r s largos)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Un reconocedor contado devuelve un par: cuántos pasos dio, y la lista
; de restos. Un paso es una aplicación de un terminal contado: cada vez
; que se mira el principio de una entrada. En las firmas, contado
; abrevia ((lista-de a) -> (par-de natural (lista-de (lista-de a)))).
; firma: (lista-de a) -> (par-de natural (lista-de (lista-de a)))
(define (palabra-vacia-contada entrada)
  (cons 0 (list entrada)))

; firma: a -> contado
(define (terminal-contado s)
  (lambda (entrada)
    (cons 1 ((terminal s) entrada))))

; Los pasos de r1, más los de r2 en cada uno de los restos de r1; los
; restos, los de r2 juntos, como en secuencia.
; firma: contado contado -> contado
(define (secuencia-contada r1 r2)
  (lambda (entrada)
    (let* ((primero (r1 entrada))
           (siguientes (map r2 (cdr primero))))
      (cons (apply + (car primero) (map car siguientes))
            (apply append (map cdr siguientes))))))

; firma: contado contado -> contado
(define (alternativa-contada r1 r2)
  (lambda (entrada)
    (let ((de-r1 (r1 entrada))
          (de-r2 (r2 entrada)))
      (cons (+ (car de-r1) (car de-r2))
            (append (cdr de-r1) (cdr de-r2))))))

; Las mismas ecuaciones que clausura y clausura-positiva.
; firma: contado -> contado
(define (clausura-contada r)
  (lambda (entrada)
    ((alternativa-contada palabra-vacia-contada
                          (secuencia-contada r (clausura-contada r)))
     entrada)))

; firma: contado -> contado
(define (clausura-positiva-contada r)
  (secuencia-contada r (clausura-contada r)))

; firma: natural a -> (lista-de a)
(define (copias k s)
  (if (= k 0)
      '()
      (cons s (copias (- k 1) s))))

; firma: contado a (lista-de natural) -> (lista-de natural)
(define (pasos-segun-largo r s largos)
  (map (lambda (k) (car (r (copias k s)))) largos))
;;; alternativa con-let-con-nombre
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> reconocedor
(define (uno-de opciones)
  (lambda (entrada)
    (if (and (pair? entrada) (member (car entrada) opciones))
        (list (cdr entrada))
        '())))

; La vacía siempre se reconoce, sin consumir: el único resto es la
; entrada entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (palabra-vacia entrada)
  (list entrada))

; Un solo resto, el cdr, si la entrada empieza con s; ninguno si no.
; firma: a -> reconocedor
(define (terminal s)
  (lambda (entrada)
    (if (and (pair? entrada) (equal? (car entrada) s))
        (list (cdr entrada))
        '())))

; Cada resto de r1 es un lugar donde puede empezar r2: los cortes de la
; entrada que sirven, sin probarlos todos.
; firma: reconocedor reconocedor -> reconocedor
(define (secuencia r1 r2)
  (lambda (entrada)
    (mapeo-aplanado r2 (r1 entrada))))

; firma: reconocedor reconocedor -> reconocedor
(define (alternativa r1 r2)
  (lambda (entrada)
    (append (r1 entrada) (r2 entrada))))

; La ecuación: clausura de r es la vacía, o r seguido de clausura de r.
; La lambda demora (clausura r) hasta que hay una entrada: sin ella, la
; definición se llamaría a sí misma para siempre.
; firma: reconocedor -> reconocedor
(define (clausura r)
  (lambda (entrada)
    ((alternativa palabra-vacia (secuencia r (clausura r))) entrada)))

; firma: reconocedor -> reconocedor
(define (clausura-positiva r)
  (secuencia r (clausura r)))

; firma: reconocedor (lista-de a) -> booleano
(define (reconocida? r entrada)
  (if (member '() (r entrada)) #t #f))

; Un reconocedor contado devuelve un par: cuántos pasos dio, y la lista
; de restos. Un paso es una aplicación de un terminal contado: cada vez
; que se mira el principio de una entrada. En las firmas, contado
; abrevia ((lista-de a) -> (par-de natural (lista-de (lista-de a)))).
; firma: (lista-de a) -> (par-de natural (lista-de (lista-de a)))
(define (palabra-vacia-contada entrada)
  (cons 0 (list entrada)))

; firma: a -> contado
(define (terminal-contado s)
  (lambda (entrada)
    (cons 1 ((terminal s) entrada))))

; secuencia-contada con un plegado: recorre los restos de r1 sumando
; los pasos y juntando los restos en un solo par. La clausura, sin
; alternativa, como la alternativa clausura-directa de 5-9-30.
; firma: contado contado -> contado
(define (secuencia-contada r1 r2)
  (lambda (entrada)
    (let ((primero (r1 entrada)))
      (let sumar ((restos (cdr primero)) (pasos (car primero)) (juntos '()))
        (if (null? restos)
            (cons pasos juntos)
            (let ((siguiente (r2 (car restos))))
              (sumar (cdr restos)
                     (+ pasos (car siguiente))
                     (append juntos (cdr siguiente)))))))))

; firma: contado contado -> contado
(define (alternativa-contada r1 r2)
  (lambda (entrada)
    (let ((de-r1 (r1 entrada))
          (de-r2 (r2 entrada)))
      (cons (+ (car de-r1) (car de-r2))
            (append (cdr de-r1) (cdr de-r2))))))

; firma: contado -> contado
(define (clausura-contada r)
  (lambda (entrada)
    (let ((desde-r ((secuencia-contada r (clausura-contada r)) entrada)))
      (cons (car desde-r) (cons entrada (cdr desde-r))))))

; firma: contado -> contado
(define (clausura-positiva-contada r)
  (secuencia-contada r (clausura-contada r)))

; firma: contado a (lista-de natural) -> (lista-de natural)
(define (pasos-segun-largo r s largos)
  (map (lambda (k)
         (car (r (let armar ((i 0) (l '()))
                   (if (= i k) l (armar (+ i 1) (cons s l)))))))
       largos))
;;; pruebas
(probar "secuencia: pasos y restos"
        ((secuencia-contada (terminal-contado 'a) (terminal-contado 'b)) '(a b c))
        '(2 (c)))
(probar "secuencia: si r1 falla, r2 no mira"
        ((secuencia-contada (terminal-contado 'a) (terminal-contado 'b)) '(b))
        '(1))
(probar "secuencia: r2 en cada resto de r1"
        (car ((secuencia-contada (alternativa-contada (terminal-contado 'a) palabra-vacia-contada)
                                 (terminal-contado 'a))
              '(a a)))
        3)
(probar "alternativa: los pasos de las dos"
        ((alternativa-contada (terminal-contado 'a) (terminal-contado 'b)) '(b))
        '(2 ()))
(probar "alternativa: primero los restos de r1"
        ((alternativa-contada (terminal-contado 'a) palabra-vacia-contada) '(a))
        '(1 () (a)))
(probar "clausura: los restos, en cualquier orden"
        (let ((resultado ((clausura-contada (terminal-contado 'a)) '(a a b))))
          (cons (car resultado)
                (sort (cdr resultado) (lambda (x y) (> (length x) (length y))))))
        '(3 (a a b) (a b) (b)))
(probar "clausura de la vacía" ((clausura-contada (terminal-contado 'a)) '()) '(1 ()))
(probar "clausura-positiva: los restos, en cualquier orden"
        (let ((resultado ((clausura-positiva-contada (terminal-contado 'a)) '(a a b))))
          (cons (car resultado)
                (sort (cdr resultado) (lambda (x y) (> (length x) (length y))))))
        '(3 (a b) (b)))
(probar "clausura-positiva de la vacía"
        ((clausura-positiva-contada (terminal-contado 'a)) '())
        '(1))
(probar "pasos-segun-largo de un terminal"
        (pasos-segun-largo (terminal-contado 'a) 'a '(0 1 2))
        '(1 1 1))
(probar "clausura: n + 1"
        (pasos-segun-largo (clausura-contada (terminal-contado 'a)) 'a '(0 1 2 3 4 5 6))
        '(1 2 3 4 5 6 7))
(probar "clausura-positiva: n + 1"
        (pasos-segun-largo (clausura-positiva-contada (terminal-contado 'a)) 'a '(0 1 2 6))
        '(1 2 3 7))
(probar "secuencia de dos clausuras: (n + 1)(n + 4)/2"
        (pasos-segun-largo (secuencia-contada (clausura-contada (terminal-contado 'a))
                                              (clausura-contada (terminal-contado 'a)))
                           'a
                           '(0 1 2 3 4 5 6))
        (map (lambda (n) (/ (* (+ n 1) (+ n 4)) 2)) '(0 1 2 3 4 5 6)))
(probar "clausura-positiva de una clausura-positiva: 2^(n+1) - 1"
        (pasos-segun-largo (clausura-positiva-contada
                            (clausura-positiva-contada (terminal-contado 'a)))
                           'a
                           '(0 1 2 3 4 5 6 7 8))
        (map (lambda (n) (- (expt 2 (+ n 1)) 1)) '(0 1 2 3 4 5 6 7 8)))
(probar "una secuencia de dos terminales: a lo sumo 2"
        (pasos-segun-largo (secuencia-contada (terminal-contado 'a) (terminal-contado 'b))
                           'a
                           '(0 1 5))
        '(1 2 2))
;;; clasificar
; opciones: constante, lineal, cuadrático, cúbico, exponencial
"Los pasos de (secuencia-contada a b), con n letras a." ; ⇒ constante
; El terminal a mira una vez, y b una más si a reconoció: a lo sumo 2, sea cual sea n.
"Los pasos de (clausura-contada a), con n letras a." ; ⇒ lineal
; Un paso por cada a, y uno más con la entrada vacía, donde la clausura se detiene: n + 1.
"Los pasos de (clausura-positiva-contada a), con n letras a." ; ⇒ lineal
; Un paso del primer a y n de la clausura del resto: n + 1, como la clausura.
"Los pasos de (secuencia-contada (clausura-contada a) (clausura-contada a)), con n letras a." ; ⇒ cuadrático
; La primera clausura deja n + 1 restos, de largos 0 a n, y la segunda mira cada uno entero: n + 1 más 1 + 2 + … + (n + 1), que es (n + 1)(n + 4)/2.
"Los pasos de la secuencia de tres (clausura-contada a), con n letras a." ; ⇒ cúbico
; Cada uno de los n + 1 restos de la primera pasa por la secuencia de dos, que es cuadrática: la suma de cuadráticas es cúbica.
"Los pasos de (clausura-positiva-contada (clausura-positiva-contada a)), con n letras a." ; ⇒ exponencial
; Hay 2^(n-1) maneras de partir n letras en grupos no vacíos, y la búsqueda las recorre todas: 2^(n+1) − 1 pasos.
"Los pasos de (clausura-contada (alternativa-contada a (secuencia-contada a a))), con n letras a." ; ⇒ exponencial
; Cada vuelta puede tomar una a o dos: las maneras crecen como los números de Fibonacci.
