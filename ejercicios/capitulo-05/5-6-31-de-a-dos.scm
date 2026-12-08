; fuentes: C211-24-lab15a
;;; propuesto
; Una lista «de a dos» guarda sus elementos de a pares: es la vacía, o
; dos elementos seguidos de otra lista de a dos. La barrera ya está
; escrita; las funciones pedidas la usan a ella, nunca car ni cdr.
; A. diferencias: la lista de (segundo - primero) de cada par, en orden,
;    con recursión y sin acumulador.
; B. suma-total: la suma de todos los elementos, con un acumulador:
;    ninguna cuenta queda pendiente.
; C. plegar-de-a-dos: el plegado propio de la estructura. f recibe los
;    dos elementos del primer par y el resultado de plegar el resto;
;    inicial es el valor de la vacía.
; D. Con C y sin recursión: pares-de, la lista de los pares (a . b) en
;    orden, y cantidad-de-pares.
; E. Con plegar-derecha y sin recursión: de-a-dos-desde-pares, la lista
;    de a dos con los pares de una lista de pares (a . b).
; (diferencias temperaturas)                     ; ⇒ (9 9 8)
; (suma-total temperaturas)                      ; ⇒ 76
; (plegar-de-a-dos (lambda (a b r) (cons (+ a b) r)) '() temperaturas) ; ⇒ (25 31 20)
; (pares-de temperaturas)                        ; ⇒ ((8 . 17) (11 . 20) (6 . 14))

; La barrera: solo estas definiciones saben cómo se guarda la lista.
(define de-a-dos-vacia '())

; firma: (de-a-dos-de a) -> booleano
(define (de-a-dos-vacia? d)
  (null? d))

; firma: a a (de-a-dos-de a) -> (de-a-dos-de a)
(define (crea-de-a-dos a b resto)
  (cons a (cons b resto)))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-primero d)
  (car d))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-segundo d)
  (cadr d))

; firma: (de-a-dos-de a) -> (de-a-dos-de a)
(define (de-a-dos-resto d)
  (cddr d))

; La mínima y la máxima de tres días.
(define temperaturas
  (crea-de-a-dos 8 17 (crea-de-a-dos 11 20 (crea-de-a-dos 6 14 de-a-dos-vacia))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (de-a-dos-de numero) -> (lista-de numero)
(define (diferencias d)
  ...)

; firma: (de-a-dos-de numero) -> numero
(define (suma-total d)
  ...)

; firma: (a a b -> b) b (de-a-dos-de a) -> b
(define (plegar-de-a-dos f inicial d)
  ...)

; firma: (de-a-dos-de a) -> (lista-de (par-de a a))
(define (pares-de d)
  ...)

; firma: (de-a-dos-de a) -> natural
(define (cantidad-de-pares d)
  ...)

; firma: (lista-de (par-de a a)) -> (de-a-dos-de a)
(define (de-a-dos-desde-pares l)
  ...)
;;; solucion
(define de-a-dos-vacia '())

; firma: (de-a-dos-de a) -> booleano
(define (de-a-dos-vacia? d)
  (null? d))

; firma: a a (de-a-dos-de a) -> (de-a-dos-de a)
(define (crea-de-a-dos a b resto)
  (cons a (cons b resto)))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-primero d)
  (car d))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-segundo d)
  (cadr d))

; firma: (de-a-dos-de a) -> (de-a-dos-de a)
(define (de-a-dos-resto d)
  (cddr d))

(define temperaturas
  (crea-de-a-dos 8 17 (crea-de-a-dos 11 20 (crea-de-a-dos 6 14 de-a-dos-vacia))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; La forma de la recursión sale de la forma del dato: la vacía, o un
; par y el resto.
; firma: (de-a-dos-de numero) -> (lista-de numero)
(define (diferencias d)
  (if (de-a-dos-vacia? d)
      '()
      (cons (- (de-a-dos-segundo d) (de-a-dos-primero d))
            (diferencias (de-a-dos-resto d)))))

; Como suma-desde de la sección 3.7: s es lo ya sumado.
; firma: (de-a-dos-de numero) -> numero
(define (suma-total d)
  (let sumada ((d d) (s 0))
    (if (de-a-dos-vacia? d)
        s
        (sumada (de-a-dos-resto d)
                (+ s (de-a-dos-primero d) (de-a-dos-segundo d))))))

; Lo que cambia entre las funciones de A pasa a ser argumento: el valor
; de la vacía y la cuenta con el par y el resultado del resto.
; firma: (a a b -> b) b (de-a-dos-de a) -> b
(define (plegar-de-a-dos f inicial d)
  (if (de-a-dos-vacia? d)
      inicial
      (f (de-a-dos-primero d)
         (de-a-dos-segundo d)
         (plegar-de-a-dos f inicial (de-a-dos-resto d)))))

; firma: (de-a-dos-de a) -> (lista-de (par-de a a))
(define (pares-de d)
  (plegar-de-a-dos (lambda (a b resto) (cons (cons a b) resto)) '() d))

; firma: (de-a-dos-de a) -> natural
(define (cantidad-de-pares d)
  (plegar-de-a-dos (lambda (a b n) (+ n 1)) 0 d))

; Cada par se pone adelante de la lista de a dos que dio el resto.
; firma: (lista-de (par-de a a)) -> (de-a-dos-de a)
(define (de-a-dos-desde-pares l)
  (plegar-derecha (lambda (par d) (crea-de-a-dos (car par) (cdr par) d))
                  de-a-dos-vacia
                  l))
;;; alternativa con-el-plegado-propio
; A y B también son plegados de la estructura. La suma se puede hacer en
; cualquier orden, y por eso da lo mismo que la del acumulador.
(define de-a-dos-vacia '())

; firma: (de-a-dos-de a) -> booleano
(define (de-a-dos-vacia? d)
  (null? d))

; firma: a a (de-a-dos-de a) -> (de-a-dos-de a)
(define (crea-de-a-dos a b resto)
  (cons a (cons b resto)))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-primero d)
  (car d))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-segundo d)
  (cadr d))

; firma: (de-a-dos-de a) -> (de-a-dos-de a)
(define (de-a-dos-resto d)
  (cddr d))

(define temperaturas
  (crea-de-a-dos 8 17 (crea-de-a-dos 11 20 (crea-de-a-dos 6 14 de-a-dos-vacia))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a b -> b) b (de-a-dos-de a) -> b
(define (plegar-de-a-dos f inicial d)
  (if (de-a-dos-vacia? d)
      inicial
      (f (de-a-dos-primero d)
         (de-a-dos-segundo d)
         (plegar-de-a-dos f inicial (de-a-dos-resto d)))))

; firma: (de-a-dos-de numero) -> (lista-de numero)
(define (diferencias d)
  (plegar-de-a-dos (lambda (a b resto) (cons (- b a) resto)) '() d))

; firma: (de-a-dos-de numero) -> numero
(define (suma-total d)
  (plegar-de-a-dos (lambda (a b suma) (+ a b suma)) 0 d))

; firma: (de-a-dos-de a) -> (lista-de (par-de a a))
(define (pares-de d)
  (plegar-de-a-dos (lambda (a b resto) (cons (cons a b) resto)) '() d))

; firma: (de-a-dos-de a) -> natural
(define (cantidad-de-pares d)
  (plegar-de-a-dos (lambda (a b n) (+ n 1)) 0 d))

; firma: (lista-de (par-de a a)) -> (de-a-dos-de a)
(define (de-a-dos-desde-pares l)
  (plegar-derecha (lambda (par d) (crea-de-a-dos (car par) (cdr par) d))
                  de-a-dos-vacia
                  l))
;;; alternativa otra-representacion
; La barrera cambia: la lista de a dos se guarda como una lista de
; pares (a . b). Todo lo demás es la solución, sin tocar una letra, y
; pasa las mismas pruebas: ninguna función mira la representación.
(define de-a-dos-vacia '())

; firma: (de-a-dos-de a) -> booleano
(define (de-a-dos-vacia? d)
  (null? d))

; firma: a a (de-a-dos-de a) -> (de-a-dos-de a)
(define (crea-de-a-dos a b resto)
  (cons (cons a b) resto))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-primero d)
  (car (car d)))

; firma: (de-a-dos-de a) -> a
(define (de-a-dos-segundo d)
  (cdr (car d)))

; firma: (de-a-dos-de a) -> (de-a-dos-de a)
(define (de-a-dos-resto d)
  (cdr d))

(define temperaturas
  (crea-de-a-dos 8 17 (crea-de-a-dos 11 20 (crea-de-a-dos 6 14 de-a-dos-vacia))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (de-a-dos-de numero) -> (lista-de numero)
(define (diferencias d)
  (if (de-a-dos-vacia? d)
      '()
      (cons (- (de-a-dos-segundo d) (de-a-dos-primero d))
            (diferencias (de-a-dos-resto d)))))

; firma: (de-a-dos-de numero) -> numero
(define (suma-total d)
  (let sumada ((d d) (s 0))
    (if (de-a-dos-vacia? d)
        s
        (sumada (de-a-dos-resto d)
                (+ s (de-a-dos-primero d) (de-a-dos-segundo d))))))

; firma: (a a b -> b) b (de-a-dos-de a) -> b
(define (plegar-de-a-dos f inicial d)
  (if (de-a-dos-vacia? d)
      inicial
      (f (de-a-dos-primero d)
         (de-a-dos-segundo d)
         (plegar-de-a-dos f inicial (de-a-dos-resto d)))))

; firma: (de-a-dos-de a) -> (lista-de (par-de a a))
(define (pares-de d)
  (plegar-de-a-dos (lambda (a b resto) (cons (cons a b) resto)) '() d))

; firma: (de-a-dos-de a) -> natural
(define (cantidad-de-pares d)
  (plegar-de-a-dos (lambda (a b n) (+ n 1)) 0 d))

; firma: (lista-de (par-de a a)) -> (de-a-dos-de a)
(define (de-a-dos-desde-pares l)
  (plegar-derecha (lambda (par d) (crea-de-a-dos (car par) (cdr par) d))
                  de-a-dos-vacia
                  l))
;;; pruebas
(probar "A: las temperaturas" (diferencias temperaturas) '(9 9 8))
(probar "A: la vacía" (diferencias de-a-dos-vacia) '())
(probar "A: un par" (diferencias (crea-de-a-dos 10 4 de-a-dos-vacia)) '(-6))
(probar "A: racionales" (diferencias (crea-de-a-dos 1/2 1 (crea-de-a-dos 0 1/3 de-a-dos-vacia))) '(1/2 1/3))

(probar "B: las temperaturas" (suma-total temperaturas) 76)
(probar "B: la vacía" (suma-total de-a-dos-vacia) 0)
(probar "B: un par" (suma-total (crea-de-a-dos 10 4 de-a-dos-vacia)) 14)
(probar "B: negativos" (suma-total (crea-de-a-dos -3 2 (crea-de-a-dos -1 -4 de-a-dos-vacia))) -6)

(probar "C: la suma de cada par"
        (plegar-de-a-dos (lambda (a b r) (cons (+ a b) r)) '() temperaturas)
        '(25 31 20))
(probar "C: la vacía da inicial" (plegar-de-a-dos (lambda (a b r) (+ a b r)) 7 de-a-dos-vacia) 7)
(probar "C: el mayor de los segundos"
        (plegar-de-a-dos (lambda (a b r) (max b r)) 0 temperaturas)
        20)
(probar "C: f recibe el par y el resultado del resto, en ese orden"
        (plegar-de-a-dos list 'fin (crea-de-a-dos 'a 'b (crea-de-a-dos 'c 'd de-a-dos-vacia)))
        '(a b (c d fin)))
(probar "C: símbolos" (plegar-de-a-dos (lambda (a b r) (cons b (cons a r))) '()
                                       (crea-de-a-dos 'x 'y (crea-de-a-dos 'z 'w de-a-dos-vacia)))
        '(y x w z))

(probar "D: los pares" (pares-de temperaturas) '((8 . 17) (11 . 20) (6 . 14)))
(probar "D: los pares de la vacía" (pares-de de-a-dos-vacia) '())
(probar "D: pares de símbolos" (pares-de (crea-de-a-dos 'a 'b de-a-dos-vacia)) '((a . b)))
(probar "D: cuántos pares" (cantidad-de-pares temperaturas) 3)
(probar "D: cuántos en la vacía" (cantidad-de-pares de-a-dos-vacia) 0)
(probar "D: uno" (cantidad-de-pares (crea-de-a-dos 1 1 de-a-dos-vacia)) 1)

(probar "E: ida y vuelta" (pares-de (de-a-dos-desde-pares '((1 . 2) (3 . 4)))) '((1 . 2) (3 . 4)))
(probar "E: la vacía" (de-a-dos-vacia? (de-a-dos-desde-pares '())) #t)
(probar "E: el primero" (de-a-dos-primero (de-a-dos-desde-pares '((5 . 9) (7 . 7)))) 5)
(probar "E: la suma" (suma-total (de-a-dos-desde-pares '((5 . 9) (7 . 7)))) 28)
(probar "E: el segundo del resto"
        (de-a-dos-segundo (de-a-dos-resto (de-a-dos-desde-pares '((a . b) (c . d)))))
        'd)
