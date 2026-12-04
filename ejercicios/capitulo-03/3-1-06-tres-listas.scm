; fuentes: HtDP2e-ej-129, HtDP2e-ej-131
;;; propuesto
; Tres ejemplos de cada definición de datos, distintos entre sí, y uno de
; ellos la lista vacía:
;   una lista de planetas es '() o (cons p l), con p un símbolo y l una
;   lista de planetas;
;   una lista de platos es '() o (cons p l), con p una cadena y l una lista
;   de platos;
;   una lista de colores es '() o (cons c l), con c un símbolo y l una lista
;   de colores.
(define ejemplos-de-planetas
  (list ...))

(define ejemplos-de-platos
  (list ...))

(define ejemplos-de-colores
  (list ...))

; Una lista de booleanos es '() o (cons b l), con b un booleano y l una
; lista de booleanos. lista-de-booleanos? responde si x lo es.
; (lista-de-booleanos? '(#t #f #f)) ; ⇒ #t
; (lista-de-booleanos? '(#t 0)) ; ⇒ #f
; firma: valor -> booleano
(define (lista-de-booleanos? x)
  ...)
;;; solucion
(define ejemplos-de-planetas
  (list '() '(marte) '(mercurio venus tierra)))

(define ejemplos-de-platos
  (list '() '("locro") '("empanadas" "humita")))

(define ejemplos-de-colores
  (list '() '(celeste) '(rojo verde azul)))

; firma: valor -> booleano
(define (lista-de-booleanos? x)
  (cond ((null? x) #t)
        ((pair? x) (and (boolean? (car x))
                        (lista-de-booleanos? (cdr x))))
        (else #f)))
;;; alternativa con-cons
(define ejemplos-de-planetas
  (list '()
        (cons 'jupiter '())
        (cons 'saturno (cons 'urano '()))))

(define ejemplos-de-platos
  (list '()
        (cons "guiso" '())
        (cons "milanesa" (cons "pure" '()))))

(define ejemplos-de-colores
  (list '()
        (cons 'negro '())
        (cons 'blanco (cons 'gris '()))))

; firma: valor -> booleano
(define (lista-de-booleanos? x)
  (or (null? x)
      (and (pair? x)
           (boolean? (car x))
           (lista-de-booleanos? (cdr x)))))
;;; pruebas
(define (todos-cumplen? cumple? l)
  (cond ((null? l) #t)
        ((cumple? (car l)) (todos-cumplen? cumple? (cdr l)))
        (else #f)))
(define (distintos-tres? e)
  (and (not (equal? (car e) (cadr e)))
       (not (equal? (car e) (caddr e)))
       (not (equal? (cadr e) (caddr e)))))
(probar "tres ejemplos de planetas" (length ejemplos-de-planetas) 3)
(probar "un ejemplo de planetas es vacío" (if (member '() ejemplos-de-planetas) #t #f) #t)
(probar "ejemplos de planetas distintos" (distintos-tres? ejemplos-de-planetas) #t)
(probar "listas de símbolos"
        (todos-cumplen? (lambda (l) (and (list? l) (todos-cumplen? symbol? l))) ejemplos-de-planetas)
        #t)
(probar "tres ejemplos de platos" (length ejemplos-de-platos) 3)
(probar "un ejemplo de platos es vacío" (if (member '() ejemplos-de-platos) #t #f) #t)
(probar "ejemplos de platos distintos" (distintos-tres? ejemplos-de-platos) #t)
(probar "listas de cadenas"
        (todos-cumplen? (lambda (l) (and (list? l) (todos-cumplen? string? l))) ejemplos-de-platos)
        #t)
(probar "tres ejemplos de colores" (length ejemplos-de-colores) 3)
(probar "un ejemplo de colores es vacío" (if (member '() ejemplos-de-colores) #t #f) #t)
(probar "ejemplos de colores distintos" (distintos-tres? ejemplos-de-colores) #t)
(probar "listas de símbolos, otra vez"
        (todos-cumplen? (lambda (l) (and (list? l) (todos-cumplen? symbol? l))) ejemplos-de-colores)
        #t)
(probar "(lista-de-booleanos? '(#t #f #f))" (lista-de-booleanos? '(#t #f #f)) #t)
(probar "la vacía es una lista de booleanos" (lista-de-booleanos? '()) #t)
(probar "con un número" (lista-de-booleanos? '(#t 0)) #f)
(probar "con un booleano escrito como símbolo" (lista-de-booleanos? '(#t verdadero)) #f)
(probar "un booleano solo no es una lista" (lista-de-booleanos? #t) #f)
(probar "un par con punto" (lista-de-booleanos? (cons #t #f)) #f)
