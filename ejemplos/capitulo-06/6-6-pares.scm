; fuentes: ML-8-ej8, 61A-L4.6c, ROJ-3.3-predecesor, TAPL-5.2-pares, SICP-ej-pares-procedurales, PLLC-ej-pares, MIC-ej-seleccionar-primero, MIC-ej-seleccionar-segundo, MIC-ej-hacer-par, MIC-2.4
; Un par guarda dos valores y deja elegir uno. Codificado, es la función
; que recibe un selector y se lo aplica a las dos componentes. Los
; selectores son los booleanos codificados del ejemplo 6-6-booleanos.

; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

(define almuerzo ((par 'pan) 'queso))
almuerzo                                       ; ⇒ #<procedure>
(izquierda almuerzo)                           ; ⇒ pan
(derecha almuerzo)                             ; ⇒ queso

; Las componentes pueden ser cualquier valor, también otros pares.
(define punto ((par 3) ((par 4) 5)))
(izquierda punto)                              ; ⇒ 3
(izquierda (derecha punto))                    ; ⇒ 4
(derecha (derecha punto))                      ; ⇒ 5

; Una función de dos argumentos sin currificar recibe un par y saca las
; componentes con los selectores.
; firma: (par-codificado-de numero numero) -> numero
(define suma-de-cuadrados
  (lambda (p) (+ (* (izquierda p) (izquierda p))
                 (* (derecha p) (derecha p)))))

(suma-de-cuadrados ((par 3) 4))                ; ⇒ 25

; El par acepta cualquier selector de dos parámetros, no solo los
; booleanos: este resta la segunda componente de la primera.
(((par 10) 4) (lambda (a) (lambda (b) (- a b))))  ; ⇒ 6

; Los mismos, como términos: el par λa.λb.λs.((s a) b) y la izquierda
; λp.(p λx.λy.x).
'(λ a (λ b (λ s ((s a) b))))                   ; ⇒ (λ a (λ b (λ s ((s a) b))))
'(λ p (p (λ x (λ y x))))                       ; ⇒ (λ p (p (λ x (λ y x))))

; La misma idea con lambda de dos parámetros, como el cons de
; Structure and Interpretation of Computer Programs.
; firma: a b -> ((a b -> c) -> c)
(define (crea-par a b)
  (lambda (s) (s a b)))

; firma: ((a b -> a) -> a) -> a
(define (primera-componente p)
  (p (lambda (a b) a)))

; firma: ((a b -> b) -> b) -> b
(define (segunda-componente p)
  (p (lambda (a b) b)))

(primera-componente (crea-par 'pan 'queso))    ; ⇒ pan
(segunda-componente (crea-par 'pan 'queso))    ; ⇒ queso
