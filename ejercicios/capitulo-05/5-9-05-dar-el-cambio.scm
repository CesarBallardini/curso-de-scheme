; fuentes: PY-sp18-proj04.list-change, CS3-fa05-mt2-P5
;;; propuesto
; A. maneras-de-dar: todas las maneras de dar monto (un natural) con
;    monedas de los valores de la lista monedas, que viene en orden
;    decreciente y sin repetidos; de cada valor se puede usar cuantas
;    monedas se quiera. Cada manera es la lista de sus monedas, en orden
;    decreciente. El orden de las maneras en el resultado no importa.
; B. montos-posibles: un monto por cada manera de elegir n monedas de
;    los valores de la lista, sin importar el orden. Completar los tres
;    huecos (...).
; (maneras-de-dar 7 '(5 2 1)) ; ⇒ ((5 2) (5 1 1) (2 2 2 1) (2 2 1 1 1) (2 1 1 1 1 1) (1 1 1 1 1 1 1))
; (montos-posibles 2 '(10 5 1)) ; ⇒ (20 15 11 10 6 2)

; firma: natural (lista-de natural-positivo) -> (lista-de (lista-de natural-positivo))
(define (maneras-de-dar monto monedas)
  ...)

; firma: natural (lista-de natural-positivo) -> (lista-de natural)
(define (montos-posibles n monedas)
  (cond ((= n 0) ...)
        ((null? monedas) ...)
        (else (append (map ... (montos-posibles (- n 1) monedas))
                      (montos-posibles n (cdr monedas))))))
;;; solucion
; Las de maneras-de-cambiar, del ejercicio 3-10-16: o se usa una moneda
; de la primera clase, y se sigue con lo que falta y las mismas clases,
; o no se usa ninguna. Monto 0: una manera, no dar nada.
; firma: natural (lista-de natural-positivo) -> (lista-de (lista-de natural-positivo))
(define (maneras-de-dar monto monedas)
  (cond ((= monto 0) (list '()))
        ((or (< monto 0) (null? monedas)) '())
        (else
         (append (map (lambda (manera) (cons (car monedas) manera))
                      (maneras-de-dar (- monto (car monedas)) monedas))
                 (maneras-de-dar monto (cdr monedas))))))

; Con 0 monedas, el único monto es 0; sin clases de monedas, ninguno.
; Si no, o una de las monedas es de la primera clase (su valor más el
; monto de las n - 1 restantes), o ninguna lo es.
; firma: natural (lista-de natural-positivo) -> (lista-de natural)
(define (montos-posibles n monedas)
  (cond ((= n 0) (list 0))
        ((null? monedas) '())
        (else (append (map (lambda (m) (+ (car monedas) m))
                           (montos-posibles (- n 1) monedas))
                      (montos-posibles n (cdr monedas))))))
;;; alternativa por-cantidad-de-la-primera
; Otra manera de partir: decidir de una vez cuántas monedas de la
; primera clase se dan, de 0 a las que entran en el monto, y seguir con
; las otras clases. mapeo-aplanado junta las maneras de cada cantidad.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: natural a -> (lista-de a)
(define (copias k x)
  (if (= k 0)
      '()
      (cons x (copias (- k 1) x))))

; firma: natural (lista-de natural-positivo) -> (lista-de (lista-de natural-positivo))
(define (maneras-de-dar monto monedas)
  (cond ((= monto 0) (list '()))
        ((null? monedas) '())
        (else
         (let ((c (car monedas)))
           (mapeo-aplanado
            (lambda (k)
              (map (lambda (manera) (append (copias k c) manera))
                   (maneras-de-dar (- monto (* k c)) (cdr monedas))))
            (intervalo 0 (quotient monto c)))))))

; firma: natural (lista-de natural-positivo) -> (lista-de natural)
(define (montos-posibles n monedas)
  (cond ((= n 0) (list 0))
        ((null? monedas) '())
        (else (append (map (lambda (m) (+ (car monedas) m))
                           (montos-posibles (- n 1) monedas))
                      (montos-posibles n (cdr monedas))))))
;;; pruebas
(probar "A: siete con 5, 2 y 1, en cualquier orden"
        (let ((r (maneras-de-dar 7 '(5 2 1))))
          (list (length r)
                (apply + (map (lambda (m) (if (member m r) 1 0))
                              '((5 2) (5 1 1) (2 2 2 1) (2 2 1 1 1)
                                (2 1 1 1 1 1) (1 1 1 1 1 1 1))))))
        '(6 6))
(probar "A: monto cero, una manera" (maneras-de-dar 0 '(5 2 1)) '(()))
(probar "A: sin manera" (maneras-de-dar 3 '(5 2)) '())
(probar "A: sin monedas, ninguna" (maneras-de-dar 4 '()) '())
(probar "A: cada manera suma el monto y es decreciente"
        (map (lambda (m)
               (list (apply + m)
                     (let decreciente? ((resto m))
                       (or (null? resto) (null? (cdr resto))
                           (and (>= (car resto) (cadr resto))
                                (decreciente? (cdr resto)))))))
             (maneras-de-dar 20 '(10 5 2)))
        '((20 #t) (20 #t) (20 #t) (20 #t) (20 #t) (20 #t)))
(probar "A: cuántas son: lo que cuenta maneras-de-cambiar"
        (length (maneras-de-dar 50 '(50 25 10 5 1)))
        50)
(probar "B: con dos monedas"
        (sort (montos-posibles 2 '(10 5 1)) <)
        '(2 6 10 11 15 20))
(probar "B: con cero monedas" (montos-posibles 0 '(10 5 1)) '(0))
(probar "B: con una moneda" (sort (montos-posibles 1 '(10 5 1)) <) '(1 5 10))
(probar "B: con tres monedas"
        (sort (montos-posibles 3 '(10 5 1)) <)
        '(3 7 11 12 15 16 20 21 25 30))
(probar "B: con cuatro monedas son 15"
        (length (montos-posibles 4 '(10 5 1)))
        15)
