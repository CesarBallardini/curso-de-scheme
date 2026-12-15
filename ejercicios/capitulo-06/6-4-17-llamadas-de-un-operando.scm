; fuentes: PY-fa21-final.Q4a, PY-fa21-final.Q4c
;;; propuesto
; Las expresiones son datos de un lenguaje sin formas especiales: un
; átomo (un símbolo o un número), o una llamada, que es cualquier lista:
; el operador primero y después los operandos, al menos uno.
;
; A. llamada-currificada: la llamada del operador a los operandos de a
;    uno, cada llamada como operador de la siguiente. Sin operandos, el
;    operador solo.
;    (llamada-currificada 'f '(a b c))   ; ⇒ (((f a) b) c)
;    (llamada-currificada 'f '())        ; ⇒ f
; B. con-llamadas-de-un-operando: la misma expresión, con cada llamada,
;    a cualquier profundidad (también en el operador), escrita como
;    llamadas de un solo operando.
;    (con-llamadas-de-un-operando '(f (g a b) c))
;                                        ; ⇒ ((f ((g a) b)) c)

; firma: s-expresion (lista-de s-expresion) -> s-expresion
(define (llamada-currificada operador operandos)
  ...)

; firma: s-expresion -> s-expresion
(define (con-llamadas-de-un-operando e)
  ...)
;;; solucion
; El operador se aplica al primer operando, y esa llamada es el operador
; de los demás. Cuando no quedan operandos, lo armado es el resultado.
; firma: s-expresion (lista-de s-expresion) -> s-expresion
(define (llamada-currificada operador operandos)
  (if (null? operandos)
      operador
      (llamada-currificada (list operador (car operandos))
                           (cdr operandos))))

; Un átomo queda igual. Una llamada: se transforman su operador y sus
; operandos, y con eso se arma la llamada currificada.
; firma: s-expresion -> s-expresion
(define (con-llamadas-de-un-operando e)
  (if (pair? e)
      (llamada-currificada (con-llamadas-de-un-operando (car e))
                           (cada-una-con-llamadas-de-un-operando (cdr e)))
      e))

; La lista de expresiones, cada una transformada (como en 4.5, una
; recursión sobre la lista y otra sobre cada elemento).
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cada-una-con-llamadas-de-un-operando l)
  (if (null? l)
      '()
      (cons (con-llamadas-de-un-operando (car l))
            (cada-una-con-llamadas-de-un-operando (cdr l)))))
;;; alternativa orden-superior
; plegar-izquierda, del ejemplo 5-6-plegar-izquierda.
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; Plegar con list desde la izquierda: (list (list (list f a) b) c).
(define (llamada-currificada operador operandos)
  (plegar-izquierda list operador operandos))

; Los operandos se transforman con map.
(define (con-llamadas-de-un-operando e)
  (if (pair? e)
      (llamada-currificada (con-llamadas-de-un-operando (car e))
                           (map con-llamadas-de-un-operando (cdr e)))
      e))
;;; pruebas
(probar "tres operandos" (llamada-currificada 'f '(a b c)) '(((f a) b) c))
(probar "un operando" (llamada-currificada 'g '(1)) '(g 1))
(probar "sin operandos, el operador solo" (llamada-currificada 'h '()) 'h)
(probar "los operandos no se transforman por dentro"
        (llamada-currificada 'f '((g a b) c))
        '((f (g a b)) c))
(probar "un operador que es una llamada"
        (llamada-currificada '(compuesta f g) '(x y))
        '(((compuesta f g) x) y))
(probar "un símbolo queda igual" (con-llamadas-de-un-operando 'x) 'x)
(probar "un número queda igual" (con-llamadas-de-un-operando 42) 42)
(probar "una llamada de tres operandos"
        (con-llamadas-de-un-operando '(f a b c))
        '(((f a) b) c))
(probar "llamadas en los operandos"
        (con-llamadas-de-un-operando '(+ (* 2 3) (- 7 1 2)))
        '((+ ((* 2) 3)) (((- 7) 1) 2)))
(probar "una llamada en el operador"
        (con-llamadas-de-un-operando '((f a b) c d))
        '((((f a) b) c) d))
(probar "llamadas que ya tienen un operando quedan iguales"
        (con-llamadas-de-un-operando '(f (g (h x))))
        '(f (g (h x))))
(probar "a varias profundidades"
        (con-llamadas-de-un-operando '(max (min a b) (abs (- c d)) e))
        '(((max ((min a) b)) (abs ((- c) d))) e))
