; fuentes: CHI-C1-1
;;; propuesto
; Reescribir misterio, con el mismo nombre y el mismo valor, de modo que
; cada llamada recursiva se haga una sola vez: con un let que nombre los
; dos valores que se comparan, y con una función auxiliar, mayor, que
; elija el más grande de dos números.
; (misterio '((sol) luna mar)) ; ⇒ 2
(define (misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (misterio (cdr l)))
        ((> (misterio (cdr l)) (+ 1 (misterio (car l))))
         (misterio (cdr l)))
        (else (+ 1 (misterio (car l))))))
;;; solucion
(define (mayor a b)
  (if (> a b) a b))

(define (misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (misterio (cdr l)))
        (else (let ((resto (misterio (cdr l)))
                    (primero (+ 1 (misterio (car l)))))
                (mayor resto primero)))))
;;; alternativa con-max
(define (misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (misterio (cdr l)))
        (else (max (misterio (cdr l))
                   (+ 1 (misterio (car l)))))))
;;; pruebas
(probar "(misterio '((sol) luna mar))" (misterio '((sol) luna mar)) 2)
(probar "una lista vacía" (misterio '()) 1)
(probar "una lista plana" (misterio '(sol luna mar)) 1)
(probar "lo más profundo al final" (misterio '(sol (luna ((mar))))) 4)
(probar "lo más profundo al principio" (misterio '(((sol)) luna (mar))) 3)
(probar "el resto más profundo que el primero" (misterio '((sol) ((luna)) (((mar))))) 4)
(probar "una lista vacía adentro cuenta como un átomo" (misterio '(() luna)) 1)
;;; contexto
(define (misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (misterio (cdr l)))
        ((> (misterio (cdr l)) (+ 1 (misterio (car l))))
         (misterio (cdr l)))
        (else (+ 1 (misterio (car l))))))
;;; predecir
(misterio '(sol luna mar))                     ; ⇒ 1
; Ningún elemento es un par: la segunda cláusula recorre la lista hasta '(), que vale 1.
(misterio '((sol) luna mar))                   ; ⇒ 2
; El primer elemento es un par: el resto vale 1, y 1 más (misterio '(sol)) vale 2. Como 1 no es mayor que 2, gana el else.
(misterio '(sol (luna ((mar)))))               ; ⇒ 4
; Cada par que se abre suma 1: (luna ((mar))) está en el nivel 2, ((mar)) en el 3 y (mar) en el 4.
;;; escribir
; ? Un símbolo citado que nombre lo que devuelve misterio, en una palabra.
'profundidad
; Lo que devuelve es la profundidad de anidamiento de la lista: 1 si es plana, y uno más por cada nivel de paréntesis.
