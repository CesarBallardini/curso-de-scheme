; fuentes: 61A-H11.1f
;;; propuesto
; A. limite-con-tolerancia: el primer elemento de s, desde el segundo,
;    que difiere del anterior en menos que la tolerancia (en valor
;    absoluto). Se supone que alguno lo cumple.
;    (limite-con-tolerancia 1/100 (iterado (lambda (x) (/ (+ x (/ 2 x)) 2)) 1))
;                                         ; ⇒ 577/408
; B. pares-intercalados: el flujo de los pares (si . tj) con i <= j, en
;    este orden: el par de las dos cabezas, y después, intercalados con
;    intercalar-flujos, los pares de la cabeza de s con cada elemento de
;    la cola de t, y los pares-intercalados de las dos colas.
;    (primeros 5 (pares-intercalados (naturales-desde 1) (naturales-desde 1)))
;                                         ; ⇒ ((1 . 1) (1 . 2) (2 . 2) (1 . 3) (2 . 3))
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

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; iterado, del ejercicio 6-3-01.
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; intercalar-flujos, del ejercicio 6-3-17.
(define (intercalar-flujos a b)
  (cons (cabeza a) (delay (intercalar-flujos b (cola a)))))

; firma: numero (flujo-de numero) -> numero
(define (limite-con-tolerancia tolerancia s)
  ...)

; firma: (flujo-de a) (flujo-de b) -> (flujo-de (par-de a b))
(define (pares-intercalados s t)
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

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (intercalar-flujos a b)
  (cons (cabeza a) (delay (intercalar-flujos b (cola a)))))

; Se compara la cabeza con el siguiente: si están cerca, el siguiente
; es el límite; si no, se busca en la cola.
(define (limite-con-tolerancia tolerancia s)
  (let ((siguiente (cabeza (cola s))))
    (if (< (abs (- siguiente (cabeza s))) tolerancia)
        siguiente
        (limite-con-tolerancia tolerancia (cola s)))))

; El primer par está armado; el resto, prometido: la fila de la cabeza
; de s, intercalada con los pares de las colas.
(define (pares-intercalados s t)
  (cons (cons (cabeza s) (cabeza t))
        (delay (intercalar-flujos
                (mapa-flujo (lambda (x) (cons (cabeza s) x)) (cola t))
                (pares-intercalados (cola s) (cola t))))))
;;; alternativa con-anterior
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

(define (intercalar-flujos a b)
  (cons (cabeza a) (delay (intercalar-flujos b (cola a)))))

; Un recorrido que lleva el anterior y lo que falta, en lugar de mirar
; dos elementos del mismo flujo.
(define (limite-con-tolerancia tolerancia s)
  (let buscado ((anterior (cabeza s)) (resto (cola s)))
    (if (< (abs (- (cabeza resto) anterior)) tolerancia)
        (cabeza resto)
        (buscado (cabeza resto) (cola resto)))))

; La fila de la cabeza de s, con un generador propio en lugar de
; mapa-flujo.
(define (pares-intercalados s t)
  (cons (cons (cabeza s) (cabeza t))
        (delay (intercalar-flujos
                (let fila ((u (cola t)))
                  (cons (cons (cabeza s) (cabeza u)) (delay (fila (cola u)))))
                (pares-intercalados (cola s) (cola t))))))
;;; pruebas
(probar "A: la raíz de 2 por Newton, con tolerancia 1/100"
        (limite-con-tolerancia 1/100 (let desde ((x 1)) (cons x (delay (desde (/ (+ x (/ 2 x)) 2))))))
        577/408)
(probar "A: la raíz de 2 por Newton, con tolerancia una millonésima"
        (limite-con-tolerancia 1/1000000 (let desde ((x 1)) (cons x (delay (desde (/ (+ x (/ 2 x)) 2))))))
        886731088897/627013566048)
(probar "A: las sumas de 1 + 1/2 + 1/4 + ..."
        (limite-con-tolerancia 1/1000 (let desde ((suma 1) (termino 1/2))
                                        (cons suma (delay (desde (+ suma termino) (/ termino 2))))))
        2047/1024)
(probar "A: una diferencia igual a la tolerancia no alcanza"
        (limite-con-tolerancia 1/10 (cons 0 (delay (cons 1/10 (delay (cons 3/20 (delay (/ 1 0))))))))
        3/20)
(probar "A: no mira más allá del que devuelve"
        (limite-con-tolerancia 1/2 (cons 1 (delay (cons 1 (delay (/ 1 0))))))
        1)
(probar "B: los primeros pares"
        (primeros 10 (pares-intercalados (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))
                                         (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))))
        '((1 . 1) (1 . 2) (2 . 2) (1 . 3) (2 . 3) (1 . 4) (3 . 3) (1 . 5) (2 . 4) (1 . 6)))
(probar "B: con flujos distintos"
        (primeros 4 (pares-intercalados (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))
                                        (let desde ((n 10)) (cons n (delay (desde (+ n 10)))))))
        '((0 . 10) (0 . 20) (1 . 20) (0 . 30)))
(probar "B: el par (1 . 100) está en la posición 197"
        (elemento (pares-intercalados (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))
                                      (let desde ((n 1)) (cons n (delay (desde (+ n 1))))))
                  197)
        '(1 . 100))
(probar "B: el par (5 . 5) está en la posición 30"
        (elemento (pares-intercalados (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))
                                      (let desde ((n 1)) (cons n (delay (desde (+ n 1))))))
                  30)
        '(5 . 5))
(probar "B: el primer par no fuerza ninguna cola"
        (cabeza (pares-intercalados (cons 'a (delay (/ 1 0))) (cons 'b (delay (/ 1 0)))))
        '(a . b))
;;; contexto
(define (cabeza s)
  (car s))
(define (cola s)
  (force (cdr s)))
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))
(define (intercalar-flujos a b)
  (cons (cabeza a) (delay (intercalar-flujos b (cola a)))))
; Una versión más corta de los pares: sin armar el primero a mano.
(define (pares-sin-demora s t)
  (intercalar-flujos
   (mapa-flujo (lambda (x) (cons (cabeza s) x)) t)
   (pares-sin-demora (cola s) (cola t))))
;;; predecir
(primeros 5 (intercalar-flujos (naturales-desde 1) (naturales-desde 100))) ; ⇒ (1 100 2 101 3)
; Uno de cada flujo, por turno: la cola de cada par alterna los dos flujos.
(cabeza (pares-sin-demora (naturales-desde 1) (naturales-desde 1))) ; ⇒ no-termina
; intercalar-flujos es un procedimiento: antes de armar su primer par calcula sus dos argumentos, y el segundo es otra llamada a pares-sin-demora, que calcula los suyos, y así sin fin. Ningún delay corta la cadena, y ni el primer par llega a armarse.
;;; escribir
; ? Cuántos pares hay antes de (1 . 100) en (pares-intercalados (naturales-desde 1) (naturales-desde 1)).
197
; Los pares de la fila de 1 ocupan una posición de cada dos desde la 1: (1 . 2) en la 1, (1 . 3) en la 3, (1 . j) en la 2j - 3.
; ? Cuántos pares hay antes de (5 . 5).
30
; (1 . 1) está en la posición 0, (2 . 2) en la 2, (3 . 3) en la 6: cada uno al doble del anterior más 2, es decir, (i . i) en la 2^i - 2.
; ? Cuántos pares hay antes de (100 . 100).
(- (expt 2 100) 2)
; 2^100 - 2, un número de 31 cifras: ningún programa llega hasta él recorriendo el flujo.
; ? Cuántos pares hay antes de (99 . 100).
(- (* 3 (expt 2 98)) 2)
; Los pares desde la fila i son (i . i) y, intercalados, la fila i y los pares desde la fila i + 1: el lugar m de los pares desde la fila i + 1 es el lugar 2m + 2 de los pares desde la fila i. Volviendo hasta la fila 1, el lugar m de los pares desde la fila i es el 2^(i-1) (m + 2) - 2 del flujo entero. (99 . 100) está en el lugar 1 de los pares desde la fila 99: 2^98 · 3 - 2.
