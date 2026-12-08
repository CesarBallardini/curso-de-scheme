; fuentes: CHI-EJ-3.1, PRE-3.2a, CHI-T10-3, UA-P05-E1b
;;; propuesto
; A. primero-que-cumple: el primer elemento de l que cumple p, o #f si
;    ninguno cumple. Con recursión, y sin mirar ningún elemento después
;    del que cumple.
; B. primer-multiplo-de: el primer múltiplo de k en la lista, o #f. En
;    una línea, con primero-que-cumple y una lambda.
; C. con-el-primero-al-frente: la lista con el primer elemento que cumple
;    p movido al principio, y los demás en su orden. Si ninguno cumple,
;    la lista tal como está.
; (primero-que-cumple even? '(3 7 8 5 10))           ; ⇒ 8
; (primer-multiplo-de 13 '(5 26 39 7))               ; ⇒ 26
; (con-el-primero-al-frente even? '(3 7 8 5 10))     ; ⇒ (8 3 7 5 10)

; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (primero-que-cumple p l)
  ...)

; firma: entero (lista-de entero) -> (o-falso entero)
(define (primer-multiplo-de k l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (con-el-primero-al-frente p l)
  ...)
;;; solucion
; Si el primero cumple, es la respuesta, y el resto no se mira.
; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (primero-que-cumple p l)
  (cond ((null? l) #f)
        ((p (car l)) (car l))
        (else (primero-que-cumple p (cdr l)))))

; La lambda ve k.
; firma: entero (lista-de entero) -> (o-falso entero)
(define (primer-multiplo-de k l)
  (primero-que-cumple (lambda (x) (= (remainder x k) 0)) l))

; Si el primero cumple, ya está al frente. Si no, se lleva al frente en
; el resto; si allí quedó adelante uno que cumple, pasa delante del
; primero.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (con-el-primero-al-frente p l)
  (cond ((null? l) '())
        ((p (car l)) l)
        (else
         (let ((resto (con-el-primero-al-frente p (cdr l))))
           (if (and (pair? resto) (p (car resto)))
               (cons (car resto) (cons (car l) (cdr resto)))
               l)))))
;;; alternativa con-quitado-segun
; C con las piezas ya escritas: se busca el primero que cumple y se lo
; quita de su lugar con quitado-segun, del ejercicio 5-1-10, que quita
; solo la primera aparición.
; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (primero-que-cumple p l)
  (cond ((null? l) #f)
        ((p (car l)) (car l))
        (else (primero-que-cumple p (cdr l)))))

; firma: entero (lista-de entero) -> (o-falso entero)
(define (primer-multiplo-de k l)
  (primero-que-cumple (lambda (x) (= (remainder x k) 0)) l))

; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (quitado-segun prueba x l)
  (cond ((null? l) '())
        ((prueba (car l) x) (cdr l))
        (else (cons (car l) (quitado-segun prueba x (cdr l))))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (con-el-primero-al-frente p l)
  (let ((elegido (primero-que-cumple p l)))
    (if elegido
        (cons elegido (quitado-segun equal? elegido l))
        l)))
;;; pruebas
(probar "A: el primer par" (primero-que-cumple even? '(3 7 8 5 10)) 8)
(probar "A: ninguno cumple" (primero-que-cumple negative? '(3 7 8)) #f)
(probar "A: la vacía" (primero-que-cumple even? '()) #f)
(probar "A: cadenas"
        (primero-que-cumple (lambda (s) (> (string-length s) 4)) '("sol" "mate" "termo" "bombilla"))
        "termo")
(probar "A: el primer símbolo" (primero-que-cumple symbol? '(1 "a" b c)) 'b)
(probar "A: no mira después del que cumple"
        (primero-que-cumple (lambda (x) (> (/ 10 x) 1)) '(5 0))
        5)
(probar-error "A: el 0 antes sí se mira"
              (primero-que-cumple (lambda (x) (> (/ 10 x) 1)) '(20 0 5)))

(probar "B: múltiplo de 13" (primer-multiplo-de 13 '(5 26 39 7)) 26)
(probar "B: ninguno" (primer-multiplo-de 13 '(1 2 3)) #f)
(probar "B: la vacía" (primer-multiplo-de 13 '()) #f)
(probar "B: múltiplo de 7" (primer-multiplo-de 7 '(10 21 14)) 21)
(probar "B: el 0 es múltiplo de todos" (primer-multiplo-de 13 '(4 0 13)) 0)
(probar "B: un negativo" (primer-multiplo-de 13 '(-26 5)) -26)

(probar "C: el primer par al frente" (con-el-primero-al-frente even? '(3 7 8 5 10)) '(8 3 7 5 10))
(probar "C: ninguno cumple" (con-el-primero-al-frente negative? '(3 7 8)) '(3 7 8))
(probar "C: la vacía" (con-el-primero-al-frente even? '()) '())
(probar "C: ya está al frente" (con-el-primero-al-frente odd? '(1 2 3)) '(1 2 3))
(probar "C: solo el primero de los que cumplen"
        (con-el-primero-al-frente (lambda (x) (eq? x 'c)) '(a b c d c))
        '(c a b d c))
(probar "C: el último"
        (con-el-primero-al-frente (lambda (s) (string=? s "luna")) '("sol" "mar" "luna"))
        '("luna" "sol" "mar"))
(probar "C: el largo no cambia"
        (length (con-el-primero-al-frente (lambda (x) (> x 5)) '(1 9 2 8 3)))
        5)
