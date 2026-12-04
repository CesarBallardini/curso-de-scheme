; fuentes: CA-7.51, UA-P04-E4c
;;; propuesto
; En otra codificación por corridas, la lista es plana: un número mayor que
; 0 indica cuántas veces se repite el elemento que lo sigue, y un elemento
; sin número aparece una vez. Los elementos codificados no son números.
; expandida: la lista original, a partir de esa codificación.
; (expandida '(3 a b 2 c)) ; ⇒ (a a a b c c)

; firma: a numero -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (lista-de (numero o a)) -> (lista-de a)
(define (expandida l)
  ...)
;;; solucion
; firma: a numero -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; Un número y su elemento se consumen juntos: la recursión sigue con el
; cddr.
; firma: (lista-de (numero o a)) -> (lista-de a)
(define (expandida l)
  (cond ((null? l) '())
        ((number? (car l))
         (append (copias (car (cdr l)) (car l))
                 (expandida (cdr (cdr l)))))
        (else (cons (car l) (expandida (cdr l))))))
;;; alternativa descontando
; Sin copias: un número mayor que 1 deja su elemento adelante y vuelve a
; expandir la lista con el número descontado. Es la versión de la traza.
; firma: a numero -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (lista-de (numero o a)) -> (lista-de a)
(define (expandida l)
  (cond ((null? l) '())
        ((not (number? (car l))) (cons (car l) (expandida (cdr l))))
        ((= (car l) 1) (expandida (cdr l)))
        (else (cons (car (cdr l))
                    (expandida (cons (- (car l) 1) (cdr l)))))))
;;; pruebas
(probar "expandir" (expandida '(3 a b 2 c)) '(a a a b c c))
(probar "la vacía" (expandida '()) '())
(probar "sin números" (expandida '(x y)) '(x y))
(probar "un uno" (expandida '(1 x y)) '(x y))
(probar "cadenas" (expandida '(2 "ja")) '("ja" "ja"))
;;; contexto
; La versión que descuenta: un número mayor que 1 deja su elemento
; adelante y sigue con el número descontado.
(define (expandida-descontando l)
  (cond ((null? l) '())
        ((not (number? (car l))) (cons (car l) (expandida-descontando (cdr l))))
        ((= (car l) 1) (expandida-descontando (cdr l)))
        (else (cons (car (cdr l))
                    (expandida-descontando (cons (- (car l) 1) (cdr l)))))))
;;; predecir
(expandida-descontando '(2 a b))               ; ⇒ (a a b)
; El valor de toda la traza.
(cons 'a (expandida-descontando '(1 a b)))     ; ⇒ (a a b)
; Primer paso: 2 es mayor que 1; la a queda adelante y la lista sigue con (1 a b).
(cons 'a (expandida-descontando '(a b)))       ; ⇒ (a a b)
; Con 1, el número se descarta: el elemento que sigue aparece una vez más, como cualquier elemento sin número.
(cons 'a (cons 'a (expandida-descontando '(b)))) ; ⇒ (a a b)
; La a, sin número, va adelante.
(cons 'a (cons 'a (cons 'b (expandida-descontando '())))) ; ⇒ (a a b)
; La b también, y queda la vacía.
;;; clasificar
; opciones: recursivo, iterativo
"¿Qué proceso genera expandida-descontando?"   ; ⇒ recursivo
; Cada elemento que va adelante deja un cons pendiente, que se hace a la vuelta: los cons se acumulan en la traza. La sección 3.7 llama iterativo al proceso que no deja nada pendiente.
