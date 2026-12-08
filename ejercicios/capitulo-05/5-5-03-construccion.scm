; fuentes: ML-6.59, CA-7.42, FRBA-G4-OSL10/11, FRSF-guia2-ej38, MK-PL
;;; propuesto
; Ninguna de estas funciones se llama a sí misma: se escriben con map,
; apply y lambda.
; A. construccion: recibe cualquier cantidad de funciones de un
;    argumento y devuelve la función que las aplica todas a su argumento
;    y da la lista de los resultados, en el orden de las funciones.
; B. valores-en: los valores de una lista de funciones en un mismo
;    argumento x, en el orden de la lista.
; C. suma-de-valores-en: la suma de esos valores.
; D. valores-por-elemento: para cada elemento de l, la lista de los
;    valores de las funciones de fs en él; una lista por elemento.
; ((construccion abs -) -4)                          ; ⇒ (4 4)
; (valores-en (list abs - (lambda (x) (* 2 x))) -5)  ; ⇒ (5 5 -10)
; (suma-de-valores-en (list abs -) -5)               ; ⇒ 10
; (valores-por-elemento (list abs -) '(-1 2))        ; ⇒ ((1 1) (2 -2))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  ...)

; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  ...)

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  ...)

; firma: (lista-de (a -> b)) (lista-de a) -> (lista-de (lista-de b))
(define (valores-por-elemento fs l)
  ...)
;;; solucion
; El punto junta en fs las funciones recibidas. La lambda espera el
; argumento, y map le aplica cada función de fs.
; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; El map al revés: una función por elemento de la lista, y el mismo
; argumento para todas.
; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  (map (lambda (f) (f x)) fs))

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (apply + (valores-en fs x)))

; Para cada elemento x de l, los valores de fs en x.
; firma: (lista-de (a -> b)) (lista-de a) -> (lista-de (lista-de b))
(define (valores-por-elemento fs l)
  (map (lambda (x) (valores-en fs x)) l))
;;; alternativa con-construccion
; Las otras tres, a partir de construccion: apply le pasa a construccion
; las funciones de la lista como argumentos sueltos.
; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  ((apply construccion fs) x))

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (apply + ((apply construccion fs) x)))

; La misma construcción, aplicada a cada elemento con map: una tabla
; con una fila por elemento.
; firma: (lista-de (a -> b)) (lista-de a) -> (lista-de (lista-de b))
(define (valores-por-elemento fs l)
  (map (apply construccion fs) l))
;;; alternativa de-primer-orden
; Cada una con su recursión: sobre la lista de funciones, o sobre la de
; elementos.
; firma: (lista-de (a -> b)) a -> (lista-de b)
(define (valores-en fs x)
  (if (null? fs)
      '()
      (cons ((car fs) x) (valores-en (cdr fs) x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (valores-en fs x)))

; firma: (lista-de (a -> numero)) a -> numero
(define (suma-de-valores-en fs x)
  (if (null? fs)
      0
      (+ ((car fs) x) (suma-de-valores-en (cdr fs) x))))

; firma: (lista-de (a -> b)) (lista-de a) -> (lista-de (lista-de b))
(define (valores-por-elemento fs l)
  (if (null? l)
      '()
      (cons (valores-en fs (car l)) (valores-por-elemento fs (cdr l)))))
;;; pruebas
(probar "A: tres funciones" ((construccion abs - (lambda (x) (* x x))) -3) '(3 3 9))
(probar "A: selectores" ((construccion car cdr length) '(a b)) '(a (b) 2))
(probar "A: una sola función" ((construccion length) '(1 2 3)) '(3))
(probar "A: sin funciones" ((construccion) 5) '())
(probar "A: dos construcciones a la vez"
        (let ((f (construccion car)) (g (construccion length list?)))
          (list (f '(1 2)) (g '(1 2))))
        '((1) (2 #t)))

(probar "B: el ejemplo" (valores-en (list abs - (lambda (x) (* 2 x))) -5) '(5 5 -10))
(probar "B: resultados de tipos distintos"
        (valores-en (list string-length string->symbol string->list) "pan")
        '(3 pan (#\p #\a #\n)))
(probar "B: sin funciones" (valores-en '() 7) '())
(probar "B: el orden de las funciones"
        (valores-en (list cdr car) '(x y))
        '((y) x))

(probar "C: se anulan" (suma-de-valores-en (list abs - (lambda (x) (* 2 x))) -5) 0)
(probar "C: dos funciones" (suma-de-valores-en (list (lambda (x) (* x x)) (lambda (x) (+ x 1))) 3) 13)
(probar "C: sin funciones" (suma-de-valores-en '() 4) 0)
(probar "C: una sola" (suma-de-valores-en (list length) '(a b c)) 3)
(probar-error "C: un valor que no es número"
              (suma-de-valores-en (list string-length string->symbol) "pan"))

(probar "D: una lista por elemento" (valores-por-elemento (list abs -) '(-1 2)) '((1 1) (2 -2)))
(probar "D: selectores" (valores-por-elemento (list car cdr) '((a b) (c))) '((a (b)) (c ())))
(probar "D: sin funciones" (valores-por-elemento '() '(1 2)) '(() ()))
(probar "D: sin elementos" (valores-por-elemento (list abs) '()) '())
(probar "D: una tabla de potencias"
        (valores-por-elemento (list (lambda (x) x) (lambda (x) (* x x)) (lambda (x) (* x x x)))
                              '(1 2 3))
        '((1 1 1) (2 4 8) (3 9 27)))
