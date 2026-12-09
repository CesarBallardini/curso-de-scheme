; fuentes: 61A-H1.1, UA06-C1-E5, CS017-F18-HW2-6, ST98-PS1-T4, L2-ej6, CA-10.34, CS3-fa00-f-P1i, CS3-fa03-mt2-P1.1, TAPL-3.5.18, DP-ej-si-por-componentes, MIC-ej-aplicativo-consistente
;;; contexto
; Un si escrito como procedimiento, con cond.
(define (nuevo-si condicion consecuencia alternativa)
  (cond (condicion consecuencia)
        (else alternativa)))
; El factorial, con if y con nuevo-si.
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
(define (factorial-con-si n)
  (nuevo-si (= n 0)
            1
            (* n (factorial-con-si (- n 1)))))
; eterna, de la sección 1.8.
(define (eterna x)
  (eterna x))
;;; predecir
(nuevo-si (> 2 1) 'mayor 'menor)        ; ⇒ mayor
; Con ramas que tienen valor, nuevo-si da lo mismo que if: los tres argumentos se calculan, y cond elige.
(nuevo-si (= 1 2) 0 5)                  ; ⇒ 5
; La condición es #f: la cláusula else da la alternativa.
(nuevo-si #t 1 (/ 1 0))                 ; ⇒ error
; nuevo-si es un procedimiento: antes de entrar, Scheme calcula sus tres argumentos, y la división por cero se detiene. El cond de adentro elegiría el 1, pero no llega a ejecutarse.
(if #t 1 (/ 1 0))                       ; ⇒ 1
; if es una forma especial: calcula la condición y solo la rama que elige.
(factorial 4)                           ; ⇒ 24
; El factorial de siempre.
(factorial-con-si 4)                    ; ⇒ no-termina
; Para llamar a nuevo-si hay que calcular sus tres argumentos, también (* 4 (factorial-con-si 3)). Esa llamada pide (factorial-con-si 2), y así hasta (factorial-con-si 0), que también calcula su tercer argumento: (* 0 (factorial-con-si -1)). Desde ahí los números bajan para siempre, y el caso base, que estaba en el primer argumento, no detiene nada.
(if '(= 1 2) 'distintos (/ 1 0))        ; ⇒ distintos
; La condición está citada: vale la lista (= 1 2), que no es #f, y por lo tanto cuenta como verdadera. La comparación no se hace, y la rama de la división no se calcula.
(if #f (eterna 0) 'listo)               ; ⇒ listo
; La rama elegida es la alternativa: la consecuencia, que no terminaría, no se calcula nunca.
;;; clasificar
; ¿Con nuevo-si en lugar de if, el resultado es el mismo?
; opciones: da lo mismo que if, cambia el resultado
(nuevo-si (> 3 2) (* 3 3) (* 2 2))      ; ⇒ da lo mismo que if
; Las dos ramas tienen valor: calcular una de más gasta trabajo, pero no cambia el valor, 9.
(nuevo-si (pair? '()) (car '()) 'vacia) ; ⇒ cambia el resultado
; Con if da vacia; con nuevo-si se calcula (car '()) antes de elegir, y da error. Es la pregunta que protege a la otra, como en empieza-con? de la sección.
(nuevo-si (< -3 0) (- -3) -3)           ; ⇒ da lo mismo que if
; El valor absoluto: las dos ramas son cuentas que terminan, y el resultado es 3 de las dos maneras.
(nuevo-si (= 0 0) 1 (factorial-con-si -1)) ; ⇒ cambia el resultado
; Con if da 1; con nuevo-si se calcula la rama recursiva, que no termina.
