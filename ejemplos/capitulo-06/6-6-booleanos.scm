; fuentes: ML-8-ej7, FRSF-lambda-extra, ROJ-3-booleanos, ROJ-3.1-conectivos, BB-2.10, BB-3.1, TAPL-5.2-booleanos, TAPL-5.2.6, PLLC-ej-relaciones-y-clausuras, PLLC-1.2, PLLC-ej-booleanos, MIC-ej-condicional, MIC-ej-not, MIC-ej-and, MIC-ej-lambda-en-scheme
; Un booleano sirve para elegir entre dos alternativas. Codificado, es
; la función que elige: verdadero se queda con la primera y falso con la
; segunda. Cada lambda tiene un solo parámetro, como una abstracción.

; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

((verdadero 'lluvia) 'sol)                     ; ⇒ lluvia
((falso 'lluvia) 'sol)                         ; ⇒ sol

; Para ver un booleano codificado se le hace elegir entre #t y #f.
; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

(como-booleano verdadero)                      ; ⇒ #t
(como-booleano falso)                          ; ⇒ #f
verdadero                                      ; ⇒ #<procedure>

; si recibe la condición y las dos ramas, y deja que la condición elija.
; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(((si verdadero) 'lluvia) 'sol)                ; ⇒ lluvia
(((si falso) 'lluvia) 'sol)                    ; ⇒ sol

; La negación elige al revés: si p es verdadero da falso, y si no,
; verdadero.
; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

(como-booleano (no verdadero))                 ; ⇒ #f
(como-booleano (no falso))                     ; ⇒ #t
(como-booleano (no (no verdadero)))            ; ⇒ #t

; La conjunción: si p es verdadero, el resultado es q; si no, falso.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

(como-booleano ((y verdadero) verdadero))      ; ⇒ #t
(como-booleano ((y verdadero) falso))          ; ⇒ #f
(como-booleano ((y falso) verdadero))          ; ⇒ #f

; La tabla de verdad entera: una fila por cada p y una columna por cada q.
(map (lambda (p)
       (map (lambda (q) (como-booleano ((y p) q)))
            (list verdadero falso)))
     (list verdadero falso))                   ; ⇒ ((#t #f) (#f #f))

; Los mismos booleanos como términos, en la notación de la cátedra:
; λx.λy.x, λx.λy.y, y la negación λp.((p λx.λy.y) λx.λy.x).
'(λ x (λ y x))                                 ; ⇒ (λ x (λ y x))
'(λ x (λ y y))                                 ; ⇒ (λ x (λ y y))
'(λ p ((p (λ x (λ y y))) (λ x (λ y x))))       ; ⇒ (λ p ((p (λ x (λ y y))) (λ x (λ y x))))

; Scheme calcula los argumentos antes de llamar (sección 6.1): si recibe
; sus dos ramas ya calculadas, y una rama que da error hace fallar todo,
; aunque no se la elija.
(((si verdadero) 1) (car '()))                 ; ⇒ error

; Con las ramas demoradas en una lambda sin parámetros, si elige una
; lambda, y solo esa se llama.
((((si verdadero) (lambda () 1)) (lambda () (car '())))) ; ⇒ 1
