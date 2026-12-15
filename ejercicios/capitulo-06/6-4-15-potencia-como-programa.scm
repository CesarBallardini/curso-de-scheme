; fuentes: PY-fa22-disc11.pow-expr
;;; propuesto
; expresion-de-potencia: la expresión de Scheme, como lista y sin
; calcularla, que eleva n a la p con los pasos de potencia-rapida (2.6):
; - si p es 0, el número 1;
; - si p es par, el cuadrado de la expresión para p/2, escrito con un
;   let que la nombra m: (let ((m expresion-para-p/2)) (* m m));
; - si p es impar, (* n expresion-para-p-1).
; n es un número o un símbolo.
; (expresion-de-potencia 3 1)   ; ⇒ (* 3 1)
; (expresion-de-potencia 3 2)   ; ⇒ (let ((m (* 3 1))) (* m m))
; (expresion-de-potencia 'x 3)  ; ⇒ (* x (let ((m (* x 1))) (* m m)))

; firma: (numero o simbolo) natural -> s-expresion
(define (expresion-de-potencia n p)
  ...)
;;; solucion
; Una cláusula por cada cláusula de potencia-rapida: donde aquella
; calcula, esta arma la lista que calcularía. La cuasicita deja la forma
; fija a la vista y marca con una coma lo que se calcula ahora.
; firma: (numero o simbolo) natural -> s-expresion
(define (expresion-de-potencia n p)
  (cond ((zero? p) 1)
        ((even? p)
         `(let ((m ,(expresion-de-potencia n (quotient p 2))))
            (* m m)))
        (else `(* ,n ,(expresion-de-potencia n (- p 1))))))
;;; alternativa con-list
; La misma lista, armada con list en lugar de cuasicita.
; firma: (numero o simbolo) natural -> s-expresion
(define (expresion-de-potencia n p)
  (cond ((zero? p) 1)
        ((even? p)
         (list 'let
               (list (list 'm (expresion-de-potencia n (quotient p 2))))
               '(* m m)))
        (else (list '* n (expresion-de-potencia n (- p 1))))))
;;; pruebas
(probar "exponente 0" (expresion-de-potencia 7 0) 1)
(probar "exponente 1" (expresion-de-potencia 7 1) '(* 7 1))
(probar "exponente 2: el cuadrado con un let"
        (expresion-de-potencia 7 2)
        '(let ((m (* 7 1))) (* m m)))
(probar "exponente 5, con una base simbólica"
        (expresion-de-potencia 'x 5)
        '(* x (let ((m (let ((m (* x 1))) (* m m)))) (* m m))))
(probar "exponente 6"
        (expresion-de-potencia 2 6)
        '(let ((m (* 2 (let ((m (* 2 1))) (* m m))))) (* m m)))
(probar "el valor, para los exponentes de 0 a 12"
        (letrec ((valor
                  (lambda (e entorno)
                    (cond ((number? e) e)
                          ((symbol? e) (cdr (assq e entorno)))
                          ((eq? (car e) '*)
                           (* (valor (cadr e) entorno) (valor (caddr e) entorno)))
                          (else
                           (let ((ligadura (car (cadr e))))
                             (valor (caddr e)
                                    (cons (cons (car ligadura)
                                                (valor (cadr ligadura) entorno))
                                          entorno))))))))
          (map (lambda (p) (valor (expresion-de-potencia 3 p) '()))
               '(0 1 2 3 4 5 6 7 8 9 10 11 12)))
        '(1 3 9 27 81 243 729 2187 6561 19683 59049 177147 531441))
(probar "una base que se llama m no queda capturada"
        (letrec ((valor
                  (lambda (e entorno)
                    (cond ((number? e) e)
                          ((symbol? e) (cdr (assq e entorno)))
                          ((eq? (car e) '*)
                           (* (valor (cadr e) entorno) (valor (caddr e) entorno)))
                          (else
                           (let ((ligadura (car (cadr e))))
                             (valor (caddr e)
                                    (cons (cons (car ligadura)
                                                (valor (cadr ligadura) entorno))
                                          entorno))))))))
          (map (lambda (p) (valor (expresion-de-potencia 'm p) '((m . 2))))
               '(3 5 7 10)))
        '(8 32 128 1024))
(probar "con exponente 1000 hay 15 multiplicaciones, no 1000"
        (letrec ((multiplicaciones
                  (lambda (e)
                    (cond ((eq? e '*) 1)
                          ((pair? e) (+ (multiplicaciones (car e))
                                        (multiplicaciones (cdr e))))
                          (else 0)))))
          (multiplicaciones (expresion-de-potencia 2 1000)))
        15)
