; fuentes: CA-7.11
;;; propuesto
; barajados-hasta-volver: cuántos barajados perfectos hacen falta para que
; un mazo de n cartas, numeradas de 1 a n, vuelva a su orden. n es par y
; mayor que 0.
; barajada (de la sección 3.3) e intervalo ya están escritas.
; (barajados-hasta-volver 8) ; ⇒ 3

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (intercalada a b)
  (if (null? a)
      '()
      (cons (car a) (cons (car b) (intercalada (cdr a) (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (barajada mazo)
  (let ((mitad (quotient (length mazo) 2)))
    (intercalada (primeros mitad mazo) (sin-los-primeros mitad mazo))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: natural -> natural
(define (barajados-hasta-volver n)
  ...)
;;; solucion
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (intercalada a b)
  (if (null? a)
      '()
      (cons (car a) (cons (car b) (intercalada (cdr a) (cdr b))))))

; firma: (lista-de a) -> (lista-de a)
(define (barajada mazo)
  (let ((mitad (quotient (length mazo) 2)))
    (intercalada (primeros mitad mazo) (sin-los-primeros mitad mazo))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; barajados-necesarios: cuántos barajados más hacen falta para que mazo
; vuelva a ser original, si ya se hicieron k.
; firma: (lista-de a) (lista-de a) natural -> natural
(define (barajados-necesarios original mazo k)
  (if (equal? mazo original)
      k
      (barajados-necesarios original (barajada mazo) (+ k 1))))

; Se cuenta desde el primer barajado: el mazo de partida ya está en orden,
; y compararlo antes de barajar daría 0.
; firma: natural -> natural
(define (barajados-hasta-volver n)
  (let ((mazo (intervalo 1 n)))
    (barajados-necesarios mazo (barajada mazo) 1)))
;;; pruebas
(probar "ocho cartas" (barajados-hasta-volver 8) 3)
(probar "dos cartas" (barajados-hasta-volver 2) 1)
(probar "cuatro cartas" (barajados-hasta-volver 4) 2)
(probar "diez cartas" (barajados-hasta-volver 10) 6)
(probar "cincuenta y dos cartas" (barajados-hasta-volver 52) 8)
(probar "sesenta y cuatro cartas" (barajados-hasta-volver 64) 6)
