; fuentes: ML-7.71, L21-ej18
;;; propuesto
; filtrar-flujo: el flujo de los elementos de s que cumplen p, en el
; mismo orden. Salta los que no cumplen, como sin-multiplos del ejemplo
; 6-3-criba. Se supone que infinitos elementos de s cumplen p.
;    (primeros 4 (filtrar-flujo odd? (naturales-desde 0)))  ; ⇒ (1 3 5 7)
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

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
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

; Si la cabeza cumple, queda, y el resto del filtro se promete; si no,
; se filtra la cola en seguida, sin armar ningún par.
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))
;;; alternativa desde-el-que-cumple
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

; En dos pasos: primero se busca el flujo que empieza en el primer
; elemento que cumple; después se arma el par con él, y se promete el
; filtro de su cola.
(define (filtrar-flujo p s)
  (define (desde-el-que-cumple s)
    (if (p (cabeza s))
        s
        (desde-el-que-cumple (cola s))))
  (let ((t (desde-el-que-cumple s)))
    (cons (cabeza t) (delay (filtrar-flujo p (cola t))))))
;;; pruebas
(probar "los impares"
        (primeros 5 (filtrar-flujo odd? (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
        '(1 3 5 7 9))
(probar "los múltiplos de 7"
        (primeros 4 (filtrar-flujo (lambda (n) (= 0 (remainder n 7)))
                                   (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))))
        '(7 14 21 28))
(probar "el elemento 100 de los múltiplos de 3"
        (elemento (filtrar-flujo (lambda (n) (= 0 (remainder n 3)))
                                 (let desde ((n 0)) (cons n (delay (desde (+ n 1))))))
                  100)
        300)
(probar "filtrar símbolos de un flujo que se repite"
        (letrec ((s (cons 'a (delay (cons 'b (delay (cons 'c (delay s))))))))
          (primeros 5 (filtrar-flujo (lambda (x) (not (eq? x 'b))) s)))
        '(a c a c a))
(probar "un filtro sobre otro filtro"
        (primeros 5 (filtrar-flujo (lambda (n) (> n 10))
                                   (filtrar-flujo odd? (let desde ((n 0)) (cons n (delay (desde (+ n 1))))))))
        '(11 13 15 17 19))
(probar "el primero que cumple, sin mirar lo que sigue"
        (cabeza (filtrar-flujo even? (cons 3 (delay (cons 8 (delay (/ 1 0)))))))
        8)
(probar "si la cabeza cumple, no se fuerza ninguna cola"
        (cabeza (filtrar-flujo odd? (cons 5 (delay (/ 1 0)))))
        5)
;;; contexto
; Los selectores, del ejemplo 6-3-flujos, y sin-multiplos, del ejemplo
; 6-3-criba: un filtro concreto.
(define (cabeza s)
  (car s))
(define (cola s)
  (force (cdr s)))
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))
(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))
(define (sin-multiplos p s)
  (if (= 0 (remainder (cabeza s) p))
      (sin-multiplos p (cola s))
      (cons (cabeza s) (delay (sin-multiplos p (cola s))))))
; Tres números, un par cuya cabeza divide por cero, y otra vez el
; principio.
(define datos
  (cons 4 (delay (cons 9 (delay (cons 6 (delay (cons (/ 1 0) (delay datos)))))))))
;;; predecir
(cabeza (sin-multiplos 3 datos))        ; ⇒ 4
; 4 no es múltiplo de 3: sin-multiplos arma un par con él y promete el resto. No forzó ninguna cola.
(cabeza (sin-multiplos 2 datos))        ; ⇒ 9
; 4 es múltiplo de 2 y se salta, forzando la primera cola; 9 no lo es, y queda. El par de la división no se armó.
(cdr (sin-multiplos 2 datos))           ; ⇒ promesa
; El resto del filtro está prometido.
(primeros 1 (sin-multiplos 2 datos))    ; ⇒ error
; primeros 1 pide la cola del filtro antes de llamarse con 0. Para armarla, sin-multiplos salta el 6 y fuerza la cola siguiente, que es el par de la división.
(elemento (sin-multiplos 7 datos) 2)    ; ⇒ 6
; Ninguno de los tres es múltiplo de 7: el filtro arma los pares 4, 9 y 6, y para el elemento 2 no hace falta más.
(elemento (sin-multiplos 7 datos) 3)    ; ⇒ error
; El elemento 3 del filtro tiene que salir del par de la división.
(primeros 1 (sin-multiplos 3 datos))    ; ⇒ error
; El primero es 4, pero para armar la cola el filtro salta el 9 y el 6, que son múltiplos de 3, y llega al par de la división. Saltar también fuerza colas.
(cabeza (cola (sin-multiplos 2 (naturales-desde 1000001)))) ; ⇒ 1000003
; El segundo impar desde un millón y uno: el filtro mira 1000001, 1000002 y 1000003, nada más. Con una lista común de los números hasta dos millones, habría que armar la lista entera antes de filtrarla.
