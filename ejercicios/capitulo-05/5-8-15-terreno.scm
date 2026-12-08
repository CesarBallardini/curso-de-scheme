; fuentes: C211-24-lab12b
;;; propuesto
; Un perfil de terreno es la lista de alturas, enteras, de puntos
; equidistantes. Se parte de un segmento con dos alturas, a y b, y en
; cada nivel se parte cada segmento por la mitad: la altura del punto
; medio es el promedio entero, (quotient (+ a b) 2), más un
; desplazamiento entre -rango y rango. En el nivel siguiente el rango
; es la mitad, (quotient rango 2).
; El desplazamiento lo decide una función que recibe una semilla y el
; rango, y devuelve el par (desplazamiento . semilla-siguiente).
; A. desplazamiento-al-azar: con (aleatorio semilla (+ (* 2 rango) 1)),
;    un entero k de 0 a 2·rango; el desplazamiento es k - rango.
;    (desplazamiento-al-azar 7 3)              ; ⇒ (-3 . 134456)
; B. terreno-y-semilla: recibe la función de desplazamiento, las alturas
;    a y b, el rango, la cantidad de niveles y una semilla, y devuelve el
;    par (alturas . semilla-siguiente). Con 0 niveles, las alturas son
;    (a b). Si no, se desplaza primero el punto medio, después se arma
;    la mitad izquierda y por último la derecha, y cada paso usa la
;    semilla que dejó el anterior.
;    (terreno-y-semilla (lambda (s r) (cons 0 s)) 0 8 4 2 1)
;                                              ; ⇒ ((0 2 4 6 8) . 1)
; C. terreno: solo las alturas, con desplazamiento-al-azar.
;    (terreno 0 0 8 2 7)                       ; ⇒ (0 -1 -5 -6 0)

; firma: natural natural -> (par-de entero natural)
(define (desplazamiento-al-azar semilla rango)
  ...)

; firma: (natural natural -> (par-de entero natural)) entero entero natural natural natural -> (par-de (lista-de entero) natural)
(define (terreno-y-semilla desplazamiento a b rango niveles semilla)
  ...)

; firma: entero entero natural natural natural -> (lista-de entero)
(define (terreno a b rango niveles semilla)
  ...)
;;; solucion
; A. Un entero de 0 a 2·rango, corrido para que quede entre -rango y
; rango. La semilla siguiente es la que devuelve aleatorio.
; firma: natural natural -> (par-de entero natural)
(define (desplazamiento-al-azar semilla rango)
  (let ((tirada (aleatorio semilla (+ (* 2 rango) 1))))
    (cons (- (car tirada) rango) (cdr tirada))))

; B. Cada paso recibe la semilla que dejó el anterior: el punto medio,
; la mitad izquierda y la derecha. Las dos mitades comparten el punto
; medio: la derecha se pega sin su primera altura.
; firma: (natural natural -> (par-de entero natural)) entero entero natural natural natural -> (par-de (lista-de entero) natural)
(define (terreno-y-semilla desplazamiento a b rango niveles semilla)
  (if (= niveles 0)
      (cons (list a b) semilla)
      (let* ((medio (desplazamiento semilla rango))
             (m (+ (quotient (+ a b) 2) (car medio)))
             (izquierda (terreno-y-semilla desplazamiento a m
                                           (quotient rango 2)
                                           (- niveles 1)
                                           (cdr medio)))
             (derecha (terreno-y-semilla desplazamiento m b
                                         (quotient rango 2)
                                         (- niveles 1)
                                         (cdr izquierda))))
        (cons (append (car izquierda) (cdr (car derecha)))
              (cdr derecha)))))

; C. La semilla final ya no hace falta.
; firma: entero entero natural natural natural -> (lista-de entero)
(define (terreno a b rango niveles semilla)
  (car (terreno-y-semilla desplazamiento-al-azar a b rango niveles semilla)))
;;; alternativa con-funcion-de-la-semilla
; La semilla se pasa como en la solución, pero el trabajo con los pares
; se reparte en dos funciones: una arma la mitad y la otra junta dos
; resultados.
; firma: natural natural -> (par-de entero natural)
(define (desplazamiento-al-azar semilla rango)
  (let ((tirada (aleatorio semilla (+ (* 2 rango) 1))))
    (cons (- (car tirada) rango) (cdr tirada))))

; Dos resultados seguidos (alturas . semilla): el primero termina donde
; empieza el segundo.
; firma: (par-de (lista-de entero) natural) (par-de (lista-de entero) natural) -> (par-de (lista-de entero) natural)
(define (juntados primero segundo)
  (cons (append (car primero) (cdr (car segundo))) (cdr segundo)))

; firma: (natural natural -> (par-de entero natural)) entero entero natural natural natural -> (par-de (lista-de entero) natural)
(define (terreno-y-semilla desplazamiento a b rango niveles semilla)
  (if (= niveles 0)
      (cons (list a b) semilla)
      (let* ((medio (desplazamiento semilla rango))
             (m (+ (quotient (+ a b) 2) (car medio)))
             (mitad (lambda (x y s)
                      (terreno-y-semilla desplazamiento x y
                                         (quotient rango 2)
                                         (- niveles 1)
                                         s)))
             (izquierda (mitad a m (cdr medio))))
        (juntados izquierda (mitad m b (cdr izquierda))))))

; firma: entero entero natural natural natural -> (lista-de entero)
(define (terreno a b rango niveles semilla)
  (car (terreno-y-semilla desplazamiento-al-azar a b rango niveles semilla)))
;;; pruebas
(probar "A: un par" (pair? (desplazamiento-al-azar 7 3)) #t)
(probar "A: con rango 0 no desplaza" (car (desplazamiento-al-azar 12345 0)) 0)
(probar "A: la semilla siguiente es la de aleatorio"
        (cdr (desplazamiento-al-azar 7 3))
        (cdr (aleatorio 7 7)))
(probar "A: el desplazamiento es k - rango"
        (car (desplazamiento-al-azar 7 3))
        (- (car (aleatorio 7 7)) 3))
(probar "A: siempre entre -rango y rango"
        (let ((ds (map (lambda (s) (car (desplazamiento-al-azar s 4)))
                       '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16))))
          (and (<= -4 (apply min ds)) (<= (apply max ds) 4)))
        #t)
(probar "B: sin niveles"
        (terreno-y-semilla (lambda (s r) (cons 0 s)) 3 9 4 0 5)
        '((3 9) . 5))
(probar "B: sin desplazamiento, una recta"
        (terreno-y-semilla (lambda (s r) (cons 0 s)) 0 8 4 2 1)
        '((0 2 4 6 8) . 1))
(probar "B: promedio entero"
        (car (terreno-y-semilla (lambda (s r) (cons 0 s)) 0 5 0 1 1))
        '(0 2 5))
(probar "B: el desplazamiento es el rango, que se divide por 2"
        (car (terreno-y-semilla (lambda (s r) (cons r s)) 0 0 8 2 1))
        '(0 8 8 8 0))
(probar "B: un desplazamiento por punto medio"
        (cdr (terreno-y-semilla (lambda (s r) (cons 0 (+ s 1))) 0 0 8 3 100))
        107)
(probar "B: primero el medio, después la izquierda, después la derecha"
        (car (terreno-y-semilla (lambda (s r) (cons s (+ s 1))) 0 0 0 2 1))
        '(0 2 1 3 0))
(probar "B: el largo es 2 a la n, más 1"
        (map (lambda (n)
               (length (car (terreno-y-semilla (lambda (s r) (cons 1 s)) 0 0 5 n 1))))
             '(0 1 2 3 4 5))
        '(2 3 5 9 17 33))
(probar "C: los extremos no cambian"
        (let ((t (terreno 10 -10 16 4 2024)))
          (list (car t) (list-ref t 16)))
        '(10 -10))
(probar "C: 2 a la n, más 1 alturas" (length (terreno 0 0 32 5 99)) 33)
(probar "C: la misma semilla, el mismo terreno"
        (equal? (terreno 0 0 16 4 42) (terreno 0 0 16 4 42))
        #t)
(probar "C: otra semilla, otro terreno"
        (equal? (terreno 0 0 16 4 42) (terreno 0 0 16 4 43))
        #f)
(probar "C: un terreno de dos niveles" (terreno 0 0 8 2 7) '(0 -1 -5 -6 0))
(probar "C: sin rango, una recta" (terreno 0 16 0 3 5) '(0 2 4 6 8 10 12 14 16))
(probar-error "B: niveles con una función que no es de desplazamiento"
              (terreno-y-semilla (lambda (s r) s) 0 8 4 1 1))
