; fuentes: PY-fa17-hw11.has-cycle
;;; propuesto
; Un flujo es cíclico en la memoria cuando, avanzando por las colas, se
; vuelve a un par ya visitado: el mismo par, según eq?, no uno con los
; mismos elementos. Para no seguir sin fin en un flujo que no lo es, se
; mira hasta un tope.
; A. ciclico?: si alguno de los primeros tope pares de s es uno de los
;    anteriores. Recuerda los pares visitados.
; B. ciclico-con-dos-punteros?: lo mismo, sin recordar los pares: un
;    puntero avanza de a un par y otro de a dos, y el flujo es cíclico si
;    se encuentran en el mismo par antes de tope pasos.
;    (define dos (cons 1 (delay (cons 2 (delay dos)))))
;    (ciclico? dos 10)                    ; ⇒ #t
;    (ciclico? (ciclo '(1 2)) 10)         ; ⇒ #f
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

; ciclo, del ejemplo 6-3-turnos.
(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; firma: (flujo-de a) natural -> booleano
(define (ciclico? s tope)
  ...)

; firma: (flujo-de a) natural -> booleano
(define (ciclico-con-dos-punteros? s tope)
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

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; vistos: los pares ya visitados. memq compara con eq?.
(define (ciclico? s tope)
  (let recorrido ((s s) (vistos '()) (k 0))
    (cond ((= k tope) #f)
          ((memq s vistos) #t)
          (else (recorrido (cola s) (cons s vistos) (+ k 1))))))

; El lento avanza un par y el rápido dos. En un ciclo, el rápido alcanza
; al lento; si no hay ciclo, nunca están en el mismo par.
(define (ciclico-con-dos-punteros? s tope)
  (let carrera ((lento s) (rapido s) (k 0))
    (if (= k tope)
        #f
        (let ((lento (cola lento))
              (rapido (cola (cola rapido))))
          (if (eq? lento rapido)
              #t
              (carrera lento rapido (+ k 1)))))))
;;; alternativa brent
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

(define (ciclo l)
  (let vuelta ((resto l))
    (if (null? resto)
        (vuelta l)
        (cons (car resto) (delay (vuelta (cdr resto)))))))

; La búsqueda en los vistos, escrita con eq?.
(define (ciclico? s tope)
  (let recorrido ((s s) (vistos '()) (k 0))
    (cond ((= k tope) #f)
          ((let visto? ((l vistos))
             (cond ((null? l) #f)
                   ((eq? (car l) s) #t)
                   (else (visto? (cdr l)))))
           #t)
          (else (recorrido (cola s) (cons s vistos) (+ k 1))))))

; Brent: el puntero quieto espera al que avanza, y salta a él cada vez
; que el que avanza da una cantidad de pasos que es potencia de 2.
(define (ciclico-con-dos-punteros? s tope)
  (let busqueda ((quieto s) (movil (cola s)) (potencia 1) (pasos 1) (k 0))
    (cond ((= k tope) #f)
          ((eq? quieto movil) #t)
          ((= pasos potencia)
           (busqueda movil (cola movil) (* 2 potencia) 1 (+ k 1)))
          (else
           (busqueda quieto (cola movil) potencia (+ pasos 1) (+ k 1))))))
;;; pruebas
(probar "los unos, que vuelven a su propio par"
        (letrec ((unos (cons 1 (delay unos))))
          (ciclico? unos 10))
        #t)
(probar "un ciclo de dos pares"
        (letrec ((dos (cons 1 (delay (cons 2 (delay dos))))))
          (ciclico? dos 10))
        #t)
(probar "un ciclo después de dos pares que no están en él"
        (letrec ((tres (cons 7 (delay (cons 8 (delay (cons 9 (delay tres))))))))
          (ciclico? (cons 1 (delay (cons 2 (delay tres)))) 20))
        #t)
(probar "los naturales no son cíclicos"
        (ciclico? (let desde ((n 0)) (cons n (delay (desde (+ n 1))))) 100)
        #f)
(probar "un ciclo hecho con pares nuevos en cada vuelta no es cíclico en la memoria"
        (ciclico? (let vuelta ((resto '(1 2)))
                    (if (null? resto)
                        (vuelta '(1 2))
                        (cons (car resto) (delay (vuelta (cdr resto))))))
                  100)
        #f)
(probar "un ciclo de cinco pares, con un tope de tres"
        (letrec ((cinco (cons 1 (delay (cons 2 (delay (cons 3 (delay (cons 4 (delay (cons 5 (delay cinco))))))))))))
          (ciclico? cinco 3))
        #f)
(probar "dos punteros: los unos"
        (letrec ((unos (cons 1 (delay unos))))
          (ciclico-con-dos-punteros? unos 10))
        #t)
(probar "dos punteros: un ciclo después de dos pares"
        (letrec ((tres (cons 7 (delay (cons 8 (delay (cons 9 (delay tres))))))))
          (ciclico-con-dos-punteros? (cons 1 (delay (cons 2 (delay tres)))) 20))
        #t)
(probar "dos punteros: los naturales"
        (ciclico-con-dos-punteros? (let desde ((n 0)) (cons n (delay (desde (+ n 1))))) 100)
        #f)
(probar "dos punteros: un ciclo de pares nuevos"
        (ciclico-con-dos-punteros?
         (let vuelta ((resto '(a)))
           (if (null? resto)
               (vuelta '(a))
               (cons (car resto) (delay (vuelta (cdr resto))))))
         100)
        #f)
(probar "dos punteros: un ciclo de cinco pares, con un tope de tres"
        (letrec ((cinco (cons 1 (delay (cons 2 (delay (cons 3 (delay (cons 4 (delay (cons 5 (delay cinco))))))))))))
          (ciclico-con-dos-punteros? cinco 3))
        #f)
