; fuentes: TLS-rember-f
;;; propuesto
; quitado-segun: la lista l sin su primer elemento igual a x según la
; prueba, que recibe dos argumentos: primero el elemento de la lista y
; después x. Si ninguno es igual, l queda como está. Es sin-primero de
; la sección 3.2, con la comparación como argumento.
; (quitado-segun = 5 '(6 2 5 3))                 ; ⇒ (6 2 3)
; (quitado-segun eq? 'te '(mate te cafe te))     ; ⇒ (mate cafe te)
; (quitado-segun equal? '(a b) '(c (a b) (a b))) ; ⇒ (c (a b))

; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (quitado-segun prueba x l)
  ...)
;;; solucion
; Las tres cláusulas de sin-primero; la segunda pregunta con prueba en
; lugar de equal?.
; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (quitado-segun prueba x l)
  (cond ((null? l) '())
        ((prueba (car l) x) (cdr l))
        (else (cons (car l) (quitado-segun prueba x (cdr l))))))
;;; alternativa con-auxiliar
; prueba y x no cambian de una llamada a otra: un auxiliar interno los
; ve, y recibe solo la lista.
; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (quitado-segun prueba x l)
  (define (sin-el-primero l)
    (cond ((null? l) '())
          ((prueba (car l) x) (cdr l))
          (else (cons (car l) (sin-el-primero (cdr l))))))
  (sin-el-primero l))
;;; pruebas
(probar "con =" (quitado-segun = 5 '(6 2 5 3)) '(6 2 3))
(probar "con eq?, solo el primero" (quitado-segun eq? 'te '(mate te cafe te)) '(mate cafe te))
(probar "con equal?, listas" (quitado-segun equal? '(a b) '(c (a b) (a b))) '(c (a b)))
(probar "la lista vacía" (quitado-segun = 1 '()) '())
(probar "ninguno es igual" (quitado-segun eq? 'yerba '(mate te)) '(mate te))
(probar "el primero de la lista" (quitado-segun = 6 '(6 2 6)) '(2 6))
(probar "el último de la lista" (quitado-segun = 3 '(6 2 5 3)) '(6 2 5))
(probar "con =, 5.0 es igual a 5" (quitado-segun = 5 '(5.0 5)) '(5))
(probar "con equal?, 5.0 no es igual a 5" (quitado-segun equal? 5 '(5.0 5)) '(5.0))
(probar "con eq?, una lista nueva no es la misma"
        (quitado-segun eq? (list 'a) (list (list 'a) 'b))
        '((a) b))
(probar "con eq?, el mismo par sí"
        (let ((par (list 'a)))
          (quitado-segun eq? par (list 'b par)))
        '(b))
(probar "cadenas, con string=?" (quitado-segun string=? "te" '("mate" "te" "café")) '("mate" "café"))
(probar "el elemento va primero: el primero menor que 5" (quitado-segun < 5 '(7 9 1 2)) '(7 9 2))
(probar "una lambda" (quitado-segun (lambda (y x) (= y (* 2 x))) 4 '(3 8 5 8)) '(3 5 8))
(probar-error "= con símbolos" (quitado-segun = 'te '(mate te)))
;;; contexto
; pertenece-segun?: si algún elemento de l es igual a x según la prueba,
; que recibe primero el elemento y después x. Es pertenece? de la
; sección 3.2, con la comparación como argumento.
; firma: (a b -> booleano) b (lista-de a) -> booleano
(define (pertenece-segun? prueba x l)
  (cond ((null? l) #f)
        ((prueba (car l) x) #t)
        (else (pertenece-segun? prueba x (cdr l)))))
;;; predecir
(pertenece-segun? = 5 '(6 2 5 3))                        ; ⇒ #t
; = compara números: el tercer elemento es 5.
(pertenece-segun? = 5 '(6 2 5.0 3))                      ; ⇒ #t
; = compara el valor: 5.0 y 5 son el mismo número, uno inexacto y otro exacto.
(pertenece-segun? equal? 5 '(6 2 5.0 3))                 ; ⇒ #f
; equal? con números pregunta como eqv?, que distingue un exacto de un inexacto.
(pertenece-segun? = 'te '(mate te))                      ; ⇒ error
; = solo recibe números: (= 'mate 'te) es un error, antes de llegar a te.
(pertenece-segun? eq? 'te '(mate te cafe))               ; ⇒ #t
; Dos símbolos que se escriben igual son el mismo símbolo, y eq? los da por iguales.
(pertenece-segun? eq? (list 'a 'b) (list (list 'a 'b) 'c)) ; ⇒ #f
; Cada llamada a list arma pares nuevos: las dos listas (a b) son iguales, pero no la misma, y eq? pregunta si son la misma.
(pertenece-segun? equal? (list 'a 'b) (list (list 'a 'b) 'c)) ; ⇒ #t
; equal? compara elemento a elemento: las dos listas tienen los mismos símbolos.
(define par (list 'a 'b))
(pertenece-segun? eq? par (list 'c par))                 ; ⇒ #t
; Ahora la lista guarda el mismo par que vale par, no una copia: eq? da #t.
(pertenece-segun? equal? "mate" '("te" "mate"))          ; ⇒ #t
; equal? compara cadenas carácter a carácter.
(pertenece-segun? = 5 '())                               ; ⇒ #f
; En la lista vacía no hay nada igual a 5, con ninguna prueba.
(pertenece-segun? < 5 '(7 9 1))                          ; ⇒ #t
; La prueba no tiene por qué ser una igualdad: (< 1 5) es #t, y la pregunta es si hay algún elemento menor que 5.
(pertenece-segun? (lambda (y x) (= y (* 2 x))) 4 '(3 8 5)) ; ⇒ #t
; La lambda recibe el elemento y después 4: pregunta si algún elemento es el doble de 4, y 8 lo es.
