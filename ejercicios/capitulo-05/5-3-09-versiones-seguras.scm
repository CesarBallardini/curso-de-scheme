; fuentes: 61A-L3.4, 61A-L3.5, UA06-C2-E5
;;; propuesto
; A. imagen-si: recibe un predicado p, una función f de un argumento y
;    un valor x, y devuelve (f x) si x cumple p, o #f si no lo cumple.
;    f se aplica solo si x cumple p.
; B. version-segura: recibe un predicado p y una función f de un
;    argumento, y devuelve la versión segura de f: la función de un
;    argumento que da lo mismo que f si el argumento cumple p, y #f si no
;    lo cumple, en lugar de un error.
; (imagen-si string? string-length "hola")         ; ⇒ 4
; (imagen-si pair? car '())                        ; ⇒ #f
; ((version-segura pair? car) '(a b))              ; ⇒ a
; ((version-segura pair? car) 'a)                  ; ⇒ #f

; firma: (a -> booleano) (a -> b) a -> (o-falso b)
(define (imagen-si p f x)
  ...)

; firma: (a -> booleano) (a -> b) -> (a -> (o-falso b))
(define (version-segura p f)
  ...)
;;; solucion
; firma: (a -> booleano) (a -> b) a -> (o-falso b)
(define (imagen-si p f x)
  (if (p x)
      (f x)
      #f))

; La versión segura recibe x y le pregunta a imagen-si, con el p y el f
; de la fábrica.
; firma: (a -> booleano) (a -> b) -> (a -> (o-falso b))
(define (version-segura p f)
  (lambda (x) (imagen-si p f x)))
;;; alternativa al-reves
; Primero la fábrica, con su propio if; imagen-si fabrica la versión
; segura y la aplica en el mismo paso.
; firma: (a -> booleano) (a -> b) -> (a -> (o-falso b))
(define (version-segura p f)
  (lambda (x)
    (if (p x)
        (f x)
        #f)))

; firma: (a -> booleano) (a -> b) a -> (o-falso b)
(define (imagen-si p f x)
  ((version-segura p f) x))
;;; alternativa con-and
; and devuelve #f en cuanto una expresión da #f, sin evaluar las
; demás; si ninguna da #f, devuelve el valor de la última.
; firma: (a -> booleano) (a -> b) a -> (o-falso b)
(define (imagen-si p f x)
  (and (p x) (f x)))

; firma: (a -> booleano) (a -> b) -> (a -> (o-falso b))
(define (version-segura p f)
  (lambda (x) (and (p x) (f x))))
;;; pruebas
; firma: a -> booleano
(define (numero-no-cero? x)
  (and (number? x) (not (= x 0))))

(probar "A: una cadena" (imagen-si string? string-length "hola") 4)
(probar "A: un símbolo no es una cadena" (imagen-si string? string-length 'hola) #f)
(probar "A: un par" (imagen-si pair? car '(a b)) 'a)
(probar "A: car no se aplica a la vacía" (imagen-si pair? car '()) #f)
(probar "A: con una lambda" (imagen-si even? (lambda (n) (/ n 2)) 10) 5)
(probar "A: un impar no se divide" (imagen-si even? (lambda (n) (/ n 2)) 7) #f)
(probar "B: una cadena" ((version-segura string? string-length) "mate") 4)
(probar "B: un símbolo" ((version-segura string? string-length) 'mate) #f)
(probar "B: car de la vacía" ((version-segura pair? car) '()) #f)
(probar "B: el inverso de 4" ((version-segura numero-no-cero? (lambda (x) (/ 1 x))) 4) 1/4)
(probar "B: el inverso de 0" ((version-segura numero-no-cero? (lambda (x) (/ 1 x))) 0) #f)
(probar "B: sobre una lista mezclada"
        (map (version-segura number? (lambda (x) (* x x))) '(3 a "b" -4))
        '(9 #f #f 16))
(probar "B: dos versiones a la vez"
        (let ((largo-seguro (version-segura string? string-length))
              (primero-seguro (version-segura pair? car)))
          (list (largo-seguro '(a)) (primero-seguro '(a))))
        '(#f a))
(probar-error "B: tan segura como su predicado"
              ((version-segura number? (lambda (x) (/ 1 x))) 0))
