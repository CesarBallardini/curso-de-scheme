; fuentes: CS2500-F16-Ex2-3
;;; propuesto
; Una mariposa es el símbolo cuerpo, o una lista de tres elementos: el
; símbolo ala, una mariposa y el símbolo ala otra vez.
; A. pares-de-alas: cuántos pares de alas rodean el cuerpo de m.
; (pares-de-alas '(ala (ala cuerpo ala) ala)) ; ⇒ 2
; B. mariposa-con-alas: la mariposa de n pares de alas.
; (mariposa-con-alas 1) ; ⇒ (ala cuerpo ala)
; C. mariposa?: si un dato cualquiera es una mariposa.
; (mariposa? '(ala (ala cuerpo ala) ala)) ; ⇒ #t
; (mariposa? '(ala cuerpo)) ; ⇒ #f

; firma: mariposa -> natural
(define (pares-de-alas m)
  ...)

; firma: natural -> mariposa
(define (mariposa-con-alas n)
  ...)

; firma: a -> booleano
(define (mariposa? x)
  ...)
;;; solucion
; Una pregunta por cada forma de la mariposa: el cuerpo solo, o un par de
; alas alrededor de otra mariposa, que es el segundo elemento.
; firma: mariposa -> natural
(define (pares-de-alas m)
  (if (equal? m 'cuerpo)
      0
      (+ 1 (pares-de-alas (car (cdr m))))))

; Como envuelto, del ejercicio 3-6-16, con un ala a cada lado.
; firma: natural -> mariposa
(define (mariposa-con-alas n)
  (if (= n 0)
      'cuerpo
      (list 'ala (mariposa-con-alas (- n 1)) 'ala)))

; Cada frase de la definición, una pregunta. Los pair? van antes de cada
; car, para no pedir el car de algo que no es un par.
; firma: a -> booleano
(define (mariposa? x)
  (or (equal? x 'cuerpo)
      (and (pair? x)
           (equal? (car x) 'ala)
           (pair? (cdr x))
           (mariposa? (car (cdr x)))
           (pair? (cdr (cdr x)))
           (equal? (car (cdr (cdr x))) 'ala)
           (null? (cdr (cdr (cdr x)))))))
;;; alternativa con-profundidad
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> natural
(define (profundidad l)
  (cond ((null? l) 1)
        ((atomo? (car l)) (profundidad (cdr l)))
        (else (max (+ 1 (profundidad (car l)))
                   (profundidad (cdr l))))))

; Cada par de alas es un par de paréntesis: los pares de alas de una
; mariposa que es una lista son su profundidad.
; firma: mariposa -> natural
(define (pares-de-alas m)
  (if (atomo? m)
      0
      (profundidad m)))

; firma: natural -> mariposa
(define (mariposa-con-alas n)
  (if (= n 0)
      'cuerpo
      (list 'ala (mariposa-con-alas (- n 1)) 'ala)))

; Con length se pide de una vez que la lista tenga tres elementos.
; firma: a -> booleano
(define (mariposa? x)
  (or (equal? x 'cuerpo)
      (and (list? x)
           (= (length x) 3)
           (equal? (car x) 'ala)
           (mariposa? (cadr x))
           (equal? (caddr x) 'ala))))
;;; pruebas
(probar "A: solo el cuerpo" (pares-de-alas 'cuerpo) 0)
(probar "A: un par" (pares-de-alas '(ala cuerpo ala)) 1)
(probar "A: dos pares" (pares-de-alas '(ala (ala cuerpo ala) ala)) 2)
(probar "A: cuatro pares"
        (pares-de-alas '(ala (ala (ala (ala cuerpo ala) ala) ala) ala))
        4)
(probar "B: ningún par" (mariposa-con-alas 0) 'cuerpo)
(probar "B: un par" (mariposa-con-alas 1) '(ala cuerpo ala))
(probar "B: tres pares"
        (mariposa-con-alas 3)
        '(ala (ala (ala cuerpo ala) ala) ala))
(probar "B: ida y vuelta" (pares-de-alas (mariposa-con-alas 7)) 7)
(probar "C: el cuerpo solo" (mariposa? 'cuerpo) #t)
(probar "C: dos pares" (mariposa? '(ala (ala cuerpo ala) ala)) #t)
(probar "C: la que arma B" (mariposa? (mariposa-con-alas 5)) #t)
(probar "C: le falta un ala" (mariposa? '(ala cuerpo)) #f)
(probar "C: un ala de más" (mariposa? '(ala cuerpo ala ala)) #f)
(probar "C: las alas sin paréntesis" (mariposa? '(ala ala cuerpo ala ala)) #f)
(probar "C: el cuerpo entre paréntesis" (mariposa? '(ala (cuerpo) ala)) #f)
(probar "C: un ala sola" (mariposa? 'ala) #f)
(probar "C: la lista vacía" (mariposa? '()) #f)
(probar "C: otro símbolo adentro" (mariposa? '(ala (ala cola ala) ala)) #f)
