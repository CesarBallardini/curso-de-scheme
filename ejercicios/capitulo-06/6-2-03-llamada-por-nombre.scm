; fuentes: TSPL-12.7.5, MIC-ej-demorar
;;; propuesto
; Llamada por nombre, a mano: cada argumento llega como un procedimiento
; sin argumentos, y se llama solo cuando hace falta su valor.

; si-diferido: como (if c x y). condicion, consecuencia y alternativa
; son procedimientos sin argumentos.
; firma: (-> a) (-> b) (-> b) -> b
(define (si-diferido condicion consecuencia alternativa)
  ...)

; y-diferido: como (and p q). p y q son procedimientos sin argumentos.
; firma: (-> a) (-> b) -> (o-falso b)
(define (y-diferido p q)
  ...)

; Un factorial con si-diferido: termina, como el de if.
(define (factorial-diferido n)
  (si-diferido (lambda () (= n 0))
               (lambda () 1)
               (lambda () (* n (factorial-diferido (- n 1))))))
;;; solucion
(define (si-diferido condicion consecuencia alternativa)
  (if (condicion)
      (consecuencia)
      (alternativa)))

(define (y-diferido p q)
  (if (p)
      (q)
      #f))

(define (factorial-diferido n)
  (si-diferido (lambda () (= n 0))
               (lambda () 1)
               (lambda () (* n (factorial-diferido (- n 1))))))
;;; alternativa con-cond-y-and
(define (si-diferido condicion consecuencia alternativa)
  (cond ((condicion) (consecuencia))
        (else (alternativa))))

(define (y-diferido p q)
  (and (p) (q)))

(define (factorial-diferido n)
  (si-diferido (lambda () (= n 0))
               (lambda () 1)
               (lambda () (* n (factorial-diferido (- n 1))))))
;;; pruebas
(probar "si: consecuencia" (si-diferido (lambda () (> 2 1)) (lambda () 'mayor) (lambda () 'menor)) 'mayor)
(probar "si: alternativa" (si-diferido (lambda () (< 2 1)) (lambda () 'mayor) (lambda () 'menor)) 'menor)
(probar "si: la rama no elegida no se calcula" (si-diferido (lambda () #t) (lambda () 7) (lambda () (/ 1 0))) 7)
(probar "si: la consecuencia tampoco" (si-diferido (lambda () #f) (lambda () (car '())) (lambda () 'vacia)) 'vacia)
(probar "si: todo lo que no es #f es verdadero" (si-diferido (lambda () '()) (lambda () 'si) (lambda () 'no)) 'si)
(probar-error "si: la condición siempre se calcula" (si-diferido (lambda () (/ 1 0)) (lambda () 1) (lambda () 2)))
(probar "factorial-diferido termina" (factorial-diferido 5) 120)
(probar "y: falso, sin mirar el segundo" (y-diferido (lambda () #f) (lambda () (car '()))) #f)
(probar "y: el valor del segundo" (y-diferido (lambda () #t) (lambda () 7)) 7)
(probar "y: verdadero y falso" (y-diferido (lambda () 3) (lambda () #f)) #f)
(probar-error "y: el primero siempre se calcula" (y-diferido (lambda () (car '())) (lambda () #f)))
