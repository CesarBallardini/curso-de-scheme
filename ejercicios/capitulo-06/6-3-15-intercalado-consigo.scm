; fuentes: 61A-F1.P11, 61A-F2.P6, 61A-F3.P11
;;; contexto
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
; Del ejercicio 6-3-07.
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))
; Del ejercicio 6-3-17: el primero de a, el primero de b, el segundo de
; a, el segundo de b, ...
(define (intercalar-flujos a b)
  (cons (cabeza a)
        (delay (intercalar-flujos b (cola a)))))
;;; predecir
(define impares
  (cons 1 (delay (mapa-flujo (lambda (x) (+ x 2)) impares))))
(primeros 5 impares)                    ; ⇒ (1 3 5 7 9)
; El primero es 1, y la cola es el mapa de «más 2» sobre el mismo flujo: cada elemento es el anterior más 2.
(define cuentas
  (cons '() (delay (mapa-flujo (lambda (l) (cons (length l) l)) cuentas))))
(primeros 4 cuentas)                    ; ⇒ (() (0) (1 0) (2 1 0))
; Cada elemento es el anterior con su largo delante: (), y el largo de () es 0; (0), cuyo largo es 1; (1 0), cuyo largo es 2.
(elemento cuentas 6)                    ; ⇒ (5 4 3 2 1 0)
; El elemento k es la lista de k - 1 hasta 0: tiene k elementos.
(define eco
  (cons 0 (delay (intercalar-flujos (naturales-desde 10) eco))))
(primeros 8 eco)                        ; ⇒ (0 10 0 11 10 12 0 13)
; Después del 0, se alternan los naturales desde 10 (en las posiciones 1, 3, 5, …) y el propio eco desde el principio (en las posiciones 2, 4, 6, …): 0, 10, 0, 11, 10, 12, 0, 13.
(elemento eco 15)                       ; ⇒ 17
; Las posiciones impares 1, 3, 5, … tienen 10, 11, 12, …: la posición 2k + 1 tiene 10 + k. Para 15, k es 7.
(elemento eco 14)                       ; ⇒ 0
; La posición 2k + 2 tiene el elemento k de eco. La 14 tiene el elemento 6, que es el 2 (6 = 2·2 + 2), que es el 0 (2 = 2·0 + 2), que es 0.
(define bits
  (cons 'x
        (delay (cons 'y
                     (delay (intercalar-flujos
                             bits
                             (filtrar-flujo (lambda (s) (eq? s 'x)) bits)))))))
(primeros 10 bits)                      ; ⇒ (x y x x y x x x x x)
; Después de x e y, se alternan bits desde el principio (x, y, x, x, y, …, en las posiciones 2, 4, 6, …) y las x de bits (en las posiciones 3, 5, 7, …, todas x).
(cdr bits)                              ; ⇒ promesa
; El cdr del primer par es la promesa del resto, aunque primeros ya la haya cumplido.
