; fuentes: UA-P05-E6
;;; propuesto
; Un truco de cartas con la baraja española de 48 cartas: una carta es
; un par (numero . palo). Un montón es una lista de cartas, y la carta de
; arriba es la primera. Repartir en n montones es dar las cartas de a
; una, la primera al montón 1, la segunda al 2, y así, volviendo al
; primero después del n-ésimo; las que se dan primero quedan arriba.
; A. colocadas: recibe una lista de montones y, después, cero o más
;    cartas, tantas como montones; pone cada carta encima del montón de
;    su posición. Sin cartas, los montones quedan igual (la coloca de la
;    fuente). Con ella, repartida: las cartas repartidas en n montones
;    (n divide la cantidad de cartas), como la reparte-cuatro de la
;    fuente, con la misma estructura recursiva: las n primeras cartas,
;    colocadas sobre el reparto del resto.
; B. elegidas: recibe una lista y, después, cero o más selectores
;    (primero, segundo…), y da la lista de lo que elige cada uno, en ese
;    orden (la escoge-en-orden de la fuente). Con ella,
;    montones-ordenados: recibe una baraja y uno o más selectores, la
;    reparte en tantos montones como selectores y da los montones en el
;    orden de los selectores.
; C. juntada: los montones juntos en una sola baraja, el primero arriba.
; D. par-del-monton: recibe una carta y una lista de montones, y da el
;    par (k . n): la carta está en el montón k, contando desde 1, de n.
;    Es lo que el espectador le dice al mago.
; (colocadas '((a) (b c)) 'x 'y)                 ; ⇒ ((x a) (y b c))
; (repartida 2 '(a b c d))                      ; ⇒ ((a c) (b d))
; (elegidas '(a b c d) tercero primero)         ; ⇒ (c a)
; (montones-ordenados '(a b c d e f) segundo primero tercero)
; ; ⇒ ((b e) (a d) (c f))
; (par-del-monton 'e '((b e) (a d) (c f)))      ; ⇒ (1 . 3)

; intervalo, de la sección 3.6, y primeros, de la 3.3.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Los selectores ordinales.
; firma: (lista-de a) -> a
(define primero car)
(define segundo cadr)
(define tercero caddr)
(define cuarto cadddr)

; La baraja, palo por palo, del 1 al 12.
(define baraja
  (apply append
         (map (lambda (palo) (map (lambda (n) (cons n palo)) (intervalo 1 12)))
              '(oros copas espadas bastos))))

; El mago: con los tres pares que dijo el espectador, en el orden de los
; repartos, la posición de la carta en la baraja juntada al final (la
; adivina de la fuente).
; firma: (lista-de carta) (par-de natural natural) (par-de natural natural) (par-de natural natural) -> carta
(define (adivinada baraja par1 par2 par3)
  (list-ref baraja
            (+ (* (- (car par3) 1) (cdr par2) (cdr par1))
               (* (- (car par2) 1) (cdr par1))
               (- (car par1) 1))))

; firma: (lista-de (lista-de a)) a ... -> (lista-de (lista-de a))
(define (colocadas montones . cartas)
  ...)

; firma: natural-positivo (lista-de a) -> (lista-de (lista-de a))
(define (repartida n cartas)
  ...)

; firma: a (a -> b) ... -> (lista-de b)
(define (elegidas lista . selectores)
  ...)

; firma: (lista-de a) ((lista-de (lista-de a)) -> (lista-de a)) ... -> (lista-de (lista-de a))
(define (montones-ordenados baraja . selectores)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (juntada montones)
  ...)

; firma: a (lista-de (lista-de a)) -> (par-de natural natural)
(define (par-del-monton carta montones)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de a) -> a
(define primero car)
(define segundo cadr)
(define tercero caddr)
(define cuarto cadddr)

(define baraja
  (apply append
         (map (lambda (palo) (map (lambda (n) (cons n palo)) (intervalo 1 12)))
              '(oros copas espadas bastos))))

; firma: (lista-de carta) (par-de natural natural) (par-de natural natural) (par-de natural natural) -> carta
(define (adivinada baraja par1 par2 par3)
  (list-ref baraja
            (+ (* (- (car par3) 1) (cdr par2) (cdr par1))
               (* (- (car par2) 1) (cdr par1))
               (- (car par1) 1))))

; Las cartas llegan en una lista, por el punto. map de dos listas pone
; cada carta sobre el montón de su posición; sin cartas, map recibiría
; listas de largos distintos, y por eso ese caso va aparte.
; firma: (lista-de (lista-de a)) a ... -> (lista-de (lista-de a))
(define (colocadas montones . cartas)
  (if (null? cartas)
      montones
      (map cons cartas montones)))

; Sin cartas, n montones vacíos. Si no, el reparto del resto, y las n
; primeras encima: apply pasa los montones y las n cartas como
; argumentos sueltos de colocadas.
; firma: natural-positivo (lista-de a) -> (lista-de (lista-de a))
(define (repartida n cartas)
  (if (null? cartas)
      (map (lambda (i) '()) (intervalo 1 n))
      (apply colocadas (repartida n (list-tail cartas n)) (primeros n cartas))))

; firma: a (a -> b) ... -> (lista-de b)
(define (elegidas lista . selectores)
  (map (lambda (selector) (selector lista)) selectores))

; Tantos montones como selectores; elegidas los reordena.
; firma: (lista-de a) ((lista-de (lista-de a)) -> (lista-de a)) ... -> (lista-de (lista-de a))
(define (montones-ordenados baraja . selectores)
  (apply elegidas (repartida (length selectores) baraja) selectores))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (juntada montones)
  (apply append montones))

; Se recorren los montones contando desde 1 hasta el que tiene la carta.
; firma: a (lista-de (lista-de a)) -> (par-de natural natural)
(define (par-del-monton carta montones)
  (let buscar ((resto montones) (k 1))
    (if (member carta (car resto))
        (cons k (length montones))
        (buscar (cdr resto) (+ k 1)))))
;;; alternativa con-construccion
; elegidas es una construcción de los selectores aplicada a la lista. El
; montón j de un reparto en n tiene las cartas j, j + n, j + 2n…: se
; arma cada montón por separado, salteando de a n, sin colocadas.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: (lista-de a) -> a
(define primero car)
(define segundo cadr)
(define tercero caddr)
(define cuarto cadddr)

(define baraja
  (apply append
         (map (lambda (palo) (map (lambda (n) (cons n palo)) (intervalo 1 12)))
              '(oros copas espadas bastos))))

; firma: (lista-de carta) (par-de natural natural) (par-de natural natural) (par-de natural natural) -> carta
(define (adivinada baraja par1 par2 par3)
  (list-ref baraja
            (+ (* (- (car par3) 1) (cdr par2) (cdr par1))
               (* (- (car par2) 1) (cdr par1))
               (- (car par1) 1))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (lista-de (lista-de a)) a ... -> (lista-de (lista-de a))
(define (colocadas montones . cartas)
  (if (null? cartas)
      montones
      (map cons cartas montones)))

; El primero, y después uno de cada n.
; firma: natural-positivo (lista-de a) -> (lista-de a)
(define (salteadas n l)
  (if (null? l)
      '()
      (cons (car l)
            (if (< (length l) n) '() (salteadas n (list-tail l n))))))

; firma: natural-positivo (lista-de a) -> (lista-de (lista-de a))
(define (repartida n cartas)
  (map (lambda (j) (if (< j (length cartas)) (salteadas n (list-tail cartas j)) '()))
       (intervalo 0 (- n 1))))

; firma: a (a -> b) ... -> (lista-de b)
(define (elegidas lista . selectores)
  ((apply construccion selectores) lista))

; firma: (lista-de a) ((lista-de (lista-de a)) -> (lista-de a)) ... -> (lista-de (lista-de a))
(define (montones-ordenados baraja . selectores)
  (apply elegidas (repartida (length selectores) baraja) selectores))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (juntada montones)
  (apply append montones))

; La posición del montón es la cantidad de montones antes del primero
; que tiene la carta, más uno.
; firma: a (lista-de (lista-de a)) -> (par-de natural natural)
(define (par-del-monton carta montones)
  (let contar ((resto montones))
    (if (member carta (car resto))
        (cons (+ 1 (- (length montones) (length resto))) (length montones))
        (contar (cdr resto)))))
;;; pruebas
; Un truco entero: tres repartos con los selectores dados, y el mago
; adivina con lo que dice el espectador.
(define (truco-acierta? carta orden-1 orden-2 orden-3)
  (let* ((t1 (apply montones-ordenados baraja orden-1))
         (p1 (par-del-monton carta t1))
         (t2 (apply montones-ordenados (juntada t1) orden-2))
         (p2 (par-del-monton carta t2))
         (t3 (apply montones-ordenados (juntada t2) orden-3))
         (p3 (par-del-monton carta t3)))
    (equal? carta (adivinada (juntada t3) p1 p2 p3))))

(define (quinto l) (car (cddddr l)))
(define (sexto l) (cadr (cddddr l)))

(probar "A: una carta en cada montón" (colocadas '(() () ()) 'x 'y 'z) '((x) (y) (z)))
(probar "A: encima de lo que había" (colocadas '((a) (b c)) 'x 'y) '((x a) (y b c)))
(probar "A: sin cartas, igual" (colocadas '((a b) (c))) '((a b) (c)))
(probar "A: sin montones" (colocadas '()) '())
(probar "A: repartir en dos" (repartida 2 '(a b c d)) '((a c) (b d)))
(probar "A: repartir en cuatro" (repartida 4 '(a b c d e f g h)) '((a e) (b f) (c g) (d h)))
(probar "A: seis cartas en tres"
        (repartida 3 (primeros 6 baraja))
        '(((1 . oros) (4 . oros)) ((2 . oros) (5 . oros)) ((3 . oros) (6 . oros))))
(probar "A: nada que repartir" (repartida 3 '()) '(() () ()))

(probar "B: el orden de los selectores" (elegidas '(a b c d) tercero segundo cuarto primero) '(c b d a))
(probar "B: sin selectores" (elegidas '(1 2 3)) '())
(probar "B: cualquier función de la lista" (elegidas '(5 6 7) length cdr) '(3 (6 7)))
(probar "B: montones ordenados"
        (montones-ordenados '(a b c d e f) segundo primero tercero)
        '((b e) (a d) (c f)))
(probar "B: cuatro montones"
        (montones-ordenados '(a b c d e f g h) cuarto segundo primero tercero)
        '((d h) (b f) (a e) (c g)))

(probar "C: juntar" (juntada '((d h) (b f) (a e))) '(d h b f a e))
(probar "C: montones vacíos" (juntada '(() (a) ())) '(a))

(probar "D: el montón de la carta" (par-del-monton 'e '((b e) (a d) (c f))) '(1 . 3))
(probar "D: en el último" (par-del-monton '(7 . copas) '(((1 . oros)) ((2 . oros)) ((7 . copas)) ((3 . oros))))
        '(3 . 4))

(probar "El truco, con 4, 3 y 4 montones"
        (map (lambda (carta)
               (truco-acierta? carta
                               (list primero cuarto segundo tercero)
                               (list segundo tercero primero)
                               (list cuarto segundo primero tercero)))
             baraja)
        (map (lambda (carta) #t) baraja))
(probar "El truco, con 3, 4 y 4 montones"
        (map (lambda (carta)
               (truco-acierta? carta
                               (list tercero primero segundo)
                               (list cuarto primero tercero segundo)
                               (list segundo cuarto tercero primero)))
             baraja)
        (map (lambda (carta) #t) baraja))
(probar "El truco, con 2, 4 y 6 montones"
        (map (lambda (carta)
               (truco-acierta? carta
                               (list segundo primero)
                               (list cuarto tercero segundo primero)
                               (list sexto quinto cuarto tercero segundo primero)))
             baraja)
        (map (lambda (carta) #t) baraja))
