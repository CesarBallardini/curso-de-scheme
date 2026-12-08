; fuentes: 61A-H2.1e, 61A-L2.5, 61A-L2.6, CS2500-S23-Lab8-12, CS2500-S23-Lab8-13, MITP-ps2-1
;;; propuesto
; dos-veces, del ejemplo 5-1-dos-veces, y componer, del 5-5-componer, ya
; están escritas.
; A. tres-veces: recibe una función f de un argumento y devuelve la
;    función que aplica f tres veces seguidas.
; B. nueve-veces: recibe f y devuelve la función que la aplica nueve
;    veces, sin lambda: con tres-veces y componer o dos-veces.
; ((tres-veces (lambda (x) (* x 2))) 1)            ; ⇒ 8
; ((nueve-veces (lambda (x) (+ x 1))) 0)           ; ⇒ 9

; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> a) -> (a -> a)
(define (tres-veces f)
  ...)

; firma: (a -> a) -> (a -> a)
(define nueve-veces
  ...)
;;; solucion
; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Como dos-veces, con una aplicación más.
; firma: (a -> a) -> (a -> a)
(define (tres-veces f)
  (lambda (x) (f (f (f x)))))

; Tres veces la función que aplica f tres veces: tres-veces después de
; tres-veces.
; firma: (a -> a) -> (a -> a)
(define nueve-veces
  (componer tres-veces tres-veces))
;;; alternativa con-componer
; tres-veces es f después de f compuesta consigo misma; nueve-veces,
; tres-veces aplicada dos veces.
; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> a) -> (a -> a)
(define (tres-veces f)
  (componer f (componer f f)))

; firma: (a -> a) -> (a -> a)
(define nueve-veces
  (dos-veces tres-veces))
;;; alternativa con-dos-veces
; Tres veces es una vez después de dos veces.
; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> a) -> (a -> a)
(define (tres-veces f)
  (componer f (dos-veces f)))

; firma: (a -> a) -> (a -> a)
(define (nueve-veces f)
  (tres-veces (tres-veces f)))
;;; pruebas
(probar "A: el doble tres veces" ((tres-veces (lambda (x) (* x 2))) 1) 8)
(probar "A: el sucesor tres veces" ((tres-veces (lambda (x) (+ x 1))) 10) 13)
(probar "A: cdr tres veces" ((tres-veces cdr) '(a b c d e)) '(d e))
(probar "A: car tres veces" ((tres-veces car) '(((ombu)))) 'ombu)
(probar "A: cadenas" ((tres-veces (lambda (s) (string-append "a" s))) "h") "aaah")
(probar "A: dos a la vez"
        (let ((f (tres-veces (lambda (x) (+ x 1)))) (g (tres-veces (lambda (x) (* x 10)))))
          (list (f 0) (g 1)))
        '(3 1000))
(probar "A: da un procedimiento" (procedure? (tres-veces car)) #t)
(probar-error "A: recibe solo la función" (tres-veces car '(a)))
(probar "B: el sucesor nueve veces" ((nueve-veces (lambda (x) (+ x 1))) 0) 9)
(probar "B: el doble nueve veces" ((nueve-veces (lambda (x) (* x 2))) 1) 512)
(probar "B: una lista" ((nueve-veces (lambda (l) (cons 'x l))) '()) '(x x x x x x x x x))
(probar "B: dos a la vez"
        (let ((f (nueve-veces (lambda (x) (+ x 1)))) (g (nueve-veces (lambda (x) (- x 2)))))
          (list (f 0) (g 0)))
        '(9 -18))
;;; contexto
; dos-veces, del ejemplo 5-1-dos-veces; tres-veces, de la parte A; y un
; sucesor definido.
; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (a -> a) -> (a -> a)
(define (tres-veces f)
  (lambda (x) (f (f (f x)))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))
;;; predecir
((tres-veces sucesor) 0)                       ; ⇒ 3
; Tres veces el sucesor, desde 0.
((tres-veces (tres-veces sucesor)) 0)          ; ⇒ 9
; La función de adentro suma 3, y se aplica tres veces.
(((tres-veces tres-veces) sucesor) 0)          ; ⇒ 27
; tres-veces se aplica tres veces a sucesor: suma 3, después 9, después 27.
((tres-veces (lambda (x) (+ x 1))) 0)          ; ⇒ 3
; Una lambda sin nombre hace lo mismo que sucesor: tres-veces no sabe cómo se llama la función.
(((tres-veces tres-veces) (lambda (x) (+ x 1))) 0)
                                               ; ⇒ 27
; Lo mismo que con sucesor.
(((dos-veces dos-veces) sucesor) 0)            ; ⇒ 4
; dos-veces aplicada dos veces a sucesor: suma 2 y después 4.
(((dos-veces (dos-veces dos-veces)) sucesor) 5)
                                               ; ⇒ 21
; (dos-veces dos-veces) aplica una función 4 veces; aplicada dos veces, 4 · 4 = 16. Desde 5, 21.
(((dos-veces tres-veces) sucesor) 0)           ; ⇒ 9
; tres-veces dos veces: 3 · 3.
(((tres-veces dos-veces) sucesor) 0)           ; ⇒ 8
; dos-veces tres veces: 2 · 2 · 2.
((tres-veces (lambda (l) (cons 'x l))) '())    ; ⇒ (x x x)
; Tres veces anteponer x.
(tres-veces sucesor 0)                         ; ⇒ error
; tres-veces recibe un argumento, la función; el 0 va a lo que devuelve.
((tres-veces sucesor) '(1))                    ; ⇒ error
; El primer sucesor ya intenta sumarle 1 a una lista.
(((tres-veces (tres-veces tres-veces)) sucesor) 0)
                                               ; ⇒ 19683
; (tres-veces tres-veces) multiplica las veces por 27; aplicada tres veces, 27 · 27 · 27.
