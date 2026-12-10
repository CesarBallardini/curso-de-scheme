; fuentes: —
; Las reinas de la sección 5.9, con la lista de éxitos cambiada por un
; flujo de éxitos: pedir la primera solución calcula solo hasta ella.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

; De la sección 5.9: intervalo, filtrar, todos?, se-amenazan?, segura? y
; extendidas, sin cambios.
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

(define (se-amenazan? f g d)
  (or (= f g)
      (= (abs (- f g)) d)))

(define (segura? f colocacion)
  (todos? (lambda (par) (not (se-amenazan? f (car par) (cdr par))))
          (map cons colocacion (intervalo 1 (length colocacion)))))

(define (extendidas colocacion n)
  (map (lambda (f) (cons f colocacion)) (intervalo 1 n)))

; Un flujo de éxitos puede terminar: es '(), o un par cuya cola es la
; promesa de otro flujo de éxitos.
; firma: (lista-de a) -> (flujo-de a)
(define (flujo-de-lista l)
  (if (null? l)
      '()
      (cons (car l) (delay (flujo-de-lista (cdr l))))))

; concatenado-diferido: los elementos de s, y después los del flujo que
; promete p, que se fuerza recién cuando s se acaba.
; firma: (flujo-de a) (promesa-de (flujo-de a)) -> (flujo-de a)
(define (concatenado-diferido s p)
  (if (null? s)
      (force p)
      (cons (cabeza s) (delay (concatenado-diferido (cola s) p)))))

; mapeo-aplanado-flujo: el mapeo-aplanado de la sección 5.2, para flujos
; de éxitos. Lo de los elementos que siguen queda prometido.
; firma: (a -> (flujo-de b)) (flujo-de a) -> (flujo-de b)
(define (mapeo-aplanado-flujo f s)
  (if (null? s)
      '()
      (concatenado-diferido (f (cabeza s))
                            (delay (mapeo-aplanado-flujo f (cola s))))))

; colocaciones-perezosas: las colocaciones de la sección 5.9, como flujo.
; Para cada colocación de k - 1 columnas, sus extensiones seguras; las de
; las colocaciones siguientes, cuando hagan falta.
; firma: natural natural -> (flujo-de (lista-de natural-positivo))
(define (colocaciones-perezosas k n)
  (if (= k 0)
      (cons '() (delay '()))
      (mapeo-aplanado-flujo
       (lambda (c)
         (flujo-de-lista
          (filtrar (lambda (e) (segura? (car e) (cdr e)))
                   (extendidas c n))))
       (colocaciones-perezosas (- k 1) n))))

; firma: natural -> (flujo-de (lista-de natural-positivo))
(define (reinas-perezosas n)
  (colocaciones-perezosas n n))

(cabeza (reinas-perezosas 4))                   ; ⇒ (3 1 4 2)
(cabeza (cola (reinas-perezosas 4)))            ; ⇒ (2 4 1 3)
(cola (cola (reinas-perezosas 4)))              ; ⇒ ()
(reinas-perezosas 3)                            ; ⇒ ()

; La misma primera solución que (car (reinas 8)) de la sección 5.9, sin
; calcular las otras 91.
(cabeza (reinas-perezosas 8))                   ; ⇒ (4 2 7 3 6 8 5 1)
(cabeza (reinas-perezosas 10))                  ; ⇒ (7 4 2 9 5 10 8 6 3 1)
