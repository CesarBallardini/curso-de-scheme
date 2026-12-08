; fuentes: ML-6-ej7, UA-T2-5.6, MIC-ej-lisp-funcall
; Una lista de funciones aplicadas todas al mismo argumento. Una función
; que llega en una lista se aplica como cualquier otra: (f 9).

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

(map (lambda (f) (f 9)) (list abs - cuadrado sucesor))
                                               ; ⇒ (9 -9 81 10)
(map (lambda (f) (f -4)) (list abs - cuadrado sucesor))
                                               ; ⇒ (4 4 16 -3)

; La construcción: recibe varias funciones y devuelve la que aplica
; todas al mismo argumento y junta los resultados en una lista. El punto
; en (construccion . fs) junta los argumentos en una lista, como en la
; sección 1.5.
; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

((construccion abs - cuadrado sucesor) 9)      ; ⇒ (9 -9 81 10)
((construccion car cdr length) '(a b c))       ; ⇒ (a (b c) 3)

; Con map, una construcción arma una tabla: una fila por argumento.
(map (construccion (lambda (x) x) cuadrado (lambda (x) (* x x x)))
     '(1 2 3 4))
; ⇒ ((1 1 1) (2 4 8) (3 9 27) (4 16 64))

; La tabla de MacLennan: un ángulo en radianes, su seno, su coseno y su
; tangente. Los valores son inexactos.
(map (construccion (lambda (x) x) sin cos tan) '(0.5 1.0))
; ⇒ ((0.5 0.479425538604203 0.8775825618903728 0.5463024898437905) (1.0 0.8414709848078965 0.5403023058681398 1.5574077246549023))

; Una consulta sobre registros: de cada alumno (nombre nota nota nota),
; el nombre y la mejor nota. El nombre es car; la mejor nota, el máximo
; del cdr.
(define alumnos '((lucia 7 9 6) (mateo 4 5 8) (sofia 10 8 9)))

(map (construccion car (lambda (a) (apply max (cdr a)))) alumnos)
; ⇒ ((lucia 9) (mateo 8) (sofia 10))

; Las funciones de una construcción reciben todas el mismo argumento,
; pero sus resultados pueden ser de tipos distintos.
((construccion string-length string->list string->symbol) "sol")
                                               ; ⇒ (3 (#\s #\o #\l) sol)
