; fuentes: PRE-3.3b, TFP-ej-filtrar-guardas
;;; propuesto
; filtrar y todos?, de la sección 5.4, empieza-con, del ejemplo
; 5-3-currificar, e igual-a, del 5-3-fabricas, ya están escritas.
; A. complemento: recibe un predicado p y devuelve el predicado
;    contrario: el que responde #t donde p responde #f, y #f donde p
;    responde cualquier otro valor.
; B. rechazados, del ejercicio 5-4-01: los elementos de l que no cumplen
;    p, en una línea, con filtrar y complemento.
; C. ninguno-empieza-con?: si ninguna cadena de una lista empieza con el
;    prefijo, con todos?, complemento y empieza-con.
; D. sin-apariciones: la lista l sin los elementos iguales (equal?) a x,
;    sin lambda: con filtrar, complemento e igual-a.
; ((complemento even?) 3)                          ; ⇒ #t
; (rechazados even? '(1 2 3 4))                    ; ⇒ (1 3)
; (ninguno-empieza-con? "Z" '("Ana" "Beto"))       ; ⇒ #t
; (sin-apariciones 'te '(te mate te cafe))         ; ⇒ (mate cafe)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento p)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  ...)

; firma: cadena (lista-de cadena) -> booleano
(define (ninguno-empieza-con? prefijo nombres)
  ...)

; firma: a (lista-de a) -> (lista-de a)
(define (sin-apariciones x l)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; La pregunta contraria recibe x, le hace a x la pregunta p y niega la
; respuesta.
; firma: (a -> booleano) -> (a -> booleano)
(define (complemento p)
  (lambda (x) (not (p x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (complemento p) l))

; Ninguno empieza con el prefijo: todos cumplen «no empieza con él».
; firma: cadena (lista-de cadena) -> booleano
(define (ninguno-empieza-con? prefijo nombres)
  (todos? (complemento (empieza-con prefijo)) nombres))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-apariciones x l)
  (filtrar (complemento (igual-a x)) l))
;;; alternativa con-componer
; El complemento es not después de p: una composición.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento p)
  (componer not p))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (complemento p) l))

; firma: cadena (lista-de cadena) -> booleano
(define (ninguno-empieza-con? prefijo nombres)
  (todos? (complemento (empieza-con prefijo)) nombres))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-apariciones x l)
  (filtrar (complemento (igual-a x)) l))
;;; alternativa con-guardas
; Sin filtrar: la recursión con una guarda por caso, como la presenta
; Turner. El complemento aparece en la guarda de los que se quitan.
; firma: (a -> booleano) -> (a -> booleano)
(define (complemento p)
  (lambda (x) (if (p x) #f #t)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (cond ((null? l) '())
        ((p (car l)) (rechazados p (cdr l)))
        (else (cons (car l) (rechazados p (cdr l))))))

; firma: cadena (lista-de cadena) -> booleano
(define (ninguno-empieza-con? prefijo nombres)
  (cond ((null? nombres) #t)
        ((and (<= (string-length prefijo) (string-length (car nombres)))
              (string=? prefijo
                        (substring (car nombres) 0 (string-length prefijo))))
         #f)
        (else (ninguno-empieza-con? prefijo (cdr nombres)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-apariciones x l)
  (rechazados (lambda (y) (equal? x y)) l))
;;; pruebas
(probar "A: el contrario de even?" ((complemento even?) 3) #t)
(probar "A: el contrario de even? con un par" ((complemento even?) 4) #f)
(probar "A: con una lambda" ((complemento (lambda (x) (> x 10))) 7) #t)
(probar "A: con map" (map (complemento null?) '(() (a) ())) '(#f #t #f))
(probar "A: responde #f si p da un valor que no es #f"
        ((complemento (lambda (x) (member x '(a b)))) 'a)
        #f)
(probar "A: responde #t si p da #f"
        ((complemento (lambda (x) (member x '(a b)))) 'c)
        #t)
(probar "A: el complemento del complemento"
        (map (complemento (complemento odd?)) '(1 2 3))
        '(#t #f #t))
(probar "A: dos complementos a la vez"
        (let ((no-par (complemento even?)) (no-vacia (complemento null?)))
          (list (no-par 2) (no-vacia '(1))))
        '(#f #t))
(probar "A: da un procedimiento" (procedure? (complemento even?)) #t)
(probar-error "A: recibe solo el predicado" (complemento even? 3))
(probar "B: los impares" (rechazados even? '(1 2 3 4)) '(1 3))
(probar "B: los no negativos" (rechazados negative? '(-2 0 5 -1)) '(0 5))
(probar "B: la vacía" (rechazados even? '()) '())
(probar "B: ninguno se rechaza" (rechazados symbol? '(1 "a" (b))) '(1 "a" (b)))
(probar "B: todos se rechazan" (rechazados string? '("sol" "mar")) '())
(probar "C: ninguno empieza con Z" (ninguno-empieza-con? "Z" '("Ana" "Beto")) #t)
(probar "C: uno empieza con Be" (ninguno-empieza-con? "Be" '("Ana" "Beto")) #f)
(probar "C: la lista vacía" (ninguno-empieza-con? "A" '()) #t)
(probar "C: un nombre más corto que el prefijo"
        (ninguno-empieza-con? "Mar" '("Ma" "Omar"))
        #t)
(probar "C: distingue mayúsculas" (ninguno-empieza-con? "ana" '("Ana")) #t)
(probar "D: sin el te" (sin-apariciones 'te '(te mate te cafe)) '(mate cafe))
(probar "D: con listas" (sin-apariciones '(1) '((1) 2 (1 2) (1))) '(2 (1 2)))
(probar "D: no está" (sin-apariciones 'pan '(queso vino)) '(queso vino))
(probar "D: la vacía" (sin-apariciones 0 '()) '())
(probar "D: equal? distingue 0 de 0.0" (sin-apariciones 0 '(0 1 0.0)) '(1 0.0))
;;; contexto
; complemento, de la parte A, y filtrar, de la sección 5.4.
; firma: (a -> booleano) -> (a -> booleano)
(define (complemento p)
  (lambda (x) (not (p x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))
;;; predecir
((complemento odd?) 7)                         ; ⇒ #f
; 7 es impar: odd? da #t, y el complemento, #f.
(complemento odd?)                             ; ⇒ procedimiento
; complemento devuelve el predicado, sin preguntar nada todavía.
((complemento (lambda (x) x)) 0)               ; ⇒ #f
; La pregunta es el valor mismo, y 0 no es #f: es verdadero, y el complemento da #f.
((complemento car) '(#f a))                    ; ⇒ #t
; car da #f, y not de #f es #t.
(filtrar (complemento pair?) '(a (b) () 3))    ; ⇒ (a () 3)
; Los que no son pares: la lista vacía no es un par.
(filtrar (complemento (complemento pair?)) '(a (b) () 3))
                                               ; ⇒ ((b))
; El complemento del complemento hace la misma pregunta que pair?.
((complemento 5) 3)                            ; ⇒ error
; complemento acepta el 5 sin aplicarlo, pero la función que devuelve intenta (5 3).
(complemento even? 4)                          ; ⇒ error
; complemento recibe un argumento, el predicado; el valor va después, a lo que devuelve.
