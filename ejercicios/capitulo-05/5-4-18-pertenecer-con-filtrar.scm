; fuentes: ML-6.40
;;; propuesto
; pertenece?, de la sección 3.2: si x es uno de los elementos de l,
; comparando con equal?. Esta vez sin recursión: x pertenece a l si la
; lista de los elementos de l iguales a x no es vacía.
; (pertenece? 'tala '(ceibo tala ombu))         ; ⇒ #t
; (pertenece? 'pino '(ceibo tala ombu))         ; ⇒ #f

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Los elementos de l iguales a x, y la pregunta de si hay alguno.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (not (null? (filtrar (lambda (y) (equal? y x)) l))))
;;; alternativa con-igual-a
; La pregunta «igual a x», fabricada por igual-a, del ejemplo
; 5-3-fabricas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (pair? (filtrar (igual-a x) l)))
;;; alternativa con-alguno
; alguno?, de la sección 5.4, se detiene en el primer elemento igual a
; x, en lugar de recorrer la lista entera.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (alguno? (lambda (y) (equal? y x)) l))
;;; pruebas
(probar "una cadena que está" (pertenece? "Carla" '("Ana" "Bruno" "Carla" "Dario")) #t)
(probar "una cadena que no está" (pertenece? "Elena" '("Ana" "Bruno" "Carla" "Dario")) #f)
(probar "la lista vacía" (pertenece? "Ana" '()) #f)
(probar "una lista como elemento" (pertenece? '(1 2) '((0 0) (1 2))) #t)
(probar "un símbolo que está" (pertenece? 'tala '(ceibo tala ombu)) #t)
(probar "un símbolo que no está" (pertenece? 'pino '(ceibo tala ombu)) #f)
(probar "una lista no es su elemento" (pertenece? '(tala) '(ceibo tala ombu)) #f)
(probar "el primero" (pertenece? 'ceibo '(ceibo tala ombu)) #t)
(probar "el último" (pertenece? 'ombu '(ceibo tala ombu)) #t)
(probar "repetido: #t, no la lista" (pertenece? 3 '(3 1 3)) #t)
(probar "equal? distingue 2.0 de 2" (pertenece? 2 '(1 2.0)) #f)
(probar "una lista nueva es igual" (pertenece? (list 'a) (list 'b (list 'a))) #t)
;;; contexto
; pertenece?, la de la sección 3.2, con recursión.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Quiénes vinieron al taller cada día.
(define lunes '(ana bruno carla dario))
(define martes '(carla eva ana fabian))
;;; escribir
; Cada respuesta es un filtro de un día, cuya pregunta es la pertenencia
; al otro.
; ? Los que vinieron los dos días, en el orden del lunes: la intersección.
(filtrar (lambda (x) (pertenece? x martes)) lunes)
; MacLennan: la intersección de S y T es filtrar T con la pregunta «pertenece a S». Da (ana carla).
; ? Los que vinieron el lunes y no el martes: la diferencia.
(filtrar (lambda (x) (not (pertenece? x martes))) lunes)
; La misma pregunta, negada: (bruno dario). Con rechazados, del ejercicio 5-4-01, no hace falta el not.
; ? Los que vinieron el martes y no el lunes.
(filtrar (lambda (x) (not (pertenece? x lunes))) martes)
; La diferencia no es conmutativa: con los días cambiados, (eva fabian).
; ? Cuántos vinieron solo un día.
(+ (length (filtrar (lambda (x) (not (pertenece? x martes))) lunes))
   (length (filtrar (lambda (x) (not (pertenece? x lunes))) martes)))
; Las dos diferencias no tienen a nadie en común: 2 + 2.
