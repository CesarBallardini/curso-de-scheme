; fuentes: BB-3.15, TAPL-5.2-representacion, PLLC-4.8, PLLC-14.4, MIC-ej-repeticion-y-recursion
; Un numeral de Church es un repetidor: el dos recibe una función f y
; devuelve la función que aplica f dos veces; el tres, tres veces.

; firma: numeral
(define dos
  (lambda (f) (lambda (x) (f (f x)))))

; firma: numeral
(define tres
  (lambda (f) (lambda (x) (f (f (f x))))))

dos                                            ; ⇒ #<procedure>
((dos (lambda (k) (* k 10))) 7)                ; ⇒ 700
((tres (lambda (l) (cons 'eco l))) '())        ; ⇒ (eco eco eco)
((tres (lambda (s) (string-append s "!"))) "hola") ; ⇒ "hola!!!"

; Con la función que suma uno, a partir de 0, el numeral da el número
; de Scheme que representa: cuenta las veces que se aplicó.
((dos (lambda (k) (+ k 1))) 0)                 ; ⇒ 2
((tres (lambda (k) (+ k 1))) 0)                ; ⇒ 3

; La suma de m y n aplica f n veces y después m veces más: compone las
; dos repeticiones.
; firma: numeral -> (numeral -> numeral)
(define suma
  (lambda (m)
    (lambda (n)
      (lambda (f) (lambda (x) ((m f) ((n f) x)))))))

(define cinco ((suma dos) tres))
cinco                                          ; ⇒ #<procedure>
((cinco (lambda (k) (+ k 1))) 0)               ; ⇒ 5
((cinco (lambda (l) (cons 'eco l))) '())       ; ⇒ (eco eco eco eco eco)
((((suma tres) tres) (lambda (k) (+ k 1))) 0)  ; ⇒ 6

; El dos y la suma como términos.
'(λ f (λ x (f (f x))))                         ; ⇒ (λ f (λ x (f (f x))))
'(λ m (λ n (λ f (λ x ((m f) ((n f) x))))))     ; ⇒ (λ m (λ n (λ f (λ x ((m f) ((n f) x))))))
