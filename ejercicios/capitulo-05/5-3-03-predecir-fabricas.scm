; fuentes: CA-5.18, CA-5.20, Q1-4, MITP-ps1-11
;;; contexto
; escalada: de un factor y una función f, la función que da factor
; veces f(x).
; firma: numero (numero -> numero) -> (numero -> numero)
(define (escalada factor f)
  (lambda (x) (* factor (f x))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

(define cinco-veces-el-siguiente (escalada 5 sucesor))

; recta: de la pendiente m y la ordenada b, la función x ↦ m·x + b.
; firma: numero numero -> (numero -> numero)
(define (recta m b)
  (lambda (x) (+ (* m x) b)))

(define h (recta 2 5))
;;; predecir
(cinco-veces-el-siguiente 2)                   ; ⇒ 15
; cinco-veces-el-siguiente es (lambda (x) (* 5 (sucesor x))): el siguiente de 2 es 3, y 5 veces 3 es 15.
((escalada 2 (escalada 5 sucesor)) 2)          ; ⇒ 30
; La de adentro es cinco-veces-el-siguiente, que en 2 vale 15; la de afuera multiplica ese valor por 2.
((escalada 5 (escalada 2 sucesor)) 2)          ; ⇒ 30
; Las escalas cambiaron de lugar: 2 veces 3 es 6, y 5 veces 6 es 30. Escalar por 2 y por 5 es escalar por 10, en cualquier orden.
((escalada -1 (escalada 3 abs)) -4)            ; ⇒ -12
; abs de -4 es 4, el triple es 12, y escalar por -1 le cambia el signo.
(escalada 2 5)                                 ; ⇒ procedimiento
; escalada no mira sus argumentos: arma la lambda con factor 2 y f igual a 5, y la devuelve. El 5 no se aplica todavía.
((escalada 2 5) 1)                             ; ⇒ error
; Ahora sí: el cuerpo calcula (5 1), y un número no se puede aplicar. El error aparece al usar lo fabricado, no al fabricarlo.
recta                                          ; ⇒ procedimiento
; El nombre de una función definida vale el procedimiento.
h                                              ; ⇒ procedimiento
; h es lo que devolvió (recta 2 5): la lambda con m igual a 2 y b igual a 5.
(* (recta 2 5) 4)                              ; ⇒ error
; (recta 2 5) es un procedimiento, y * multiplica números: falta aplicarlo a un número antes de multiplicar.
(h 3)                                          ; ⇒ 11
; 2·3 + 5.
(recta 3)                                      ; ⇒ error
; recta recibe dos argumentos, la pendiente y la ordenada: con uno solo, la llamada falla antes de fabricar nada.
((recta -1 10) 4)                              ; ⇒ 6
; La recta de pendiente -1 y ordenada 10, en 4: -4 + 10.
((lambda (x) (lambda (y) (- x y))) 6)          ; ⇒ procedimiento
; Una lambda currificada aplicada a un argumento: x vale 6 y el valor es la lambda de adentro, que todavía espera y.
(((lambda (x) (lambda (y) (- x y))) 6) 2)      ; ⇒ 4
; La lambda de adentro, aplicada a 2: 6 - 2.
((lambda (x) (lambda (y) (- x y))) 6 2)        ; ⇒ error
; La lambda de afuera recibe un solo argumento: los dos de una vez no entran. Los argumentos de una función currificada llegan de a uno.
;;; clasificar
; ¿Cuántos argumentos espera cada procedimiento?
; opciones: ninguno, uno, dos, tres
recta                                          ; ⇒ dos
; La pendiente y la ordenada.
h                                              ; ⇒ uno
; La x de la lambda que fabricó recta.
(recta 0 1)                                    ; ⇒ uno
; Todo lo que recta fabrica espera un solo argumento, sean cuales sean m y b.
escalada                                       ; ⇒ dos
; El factor y la función.
(escalada 3 h)                                 ; ⇒ uno
; Lo que fabrica escalada es otra función de un argumento: recibe la x y se la pasa a h.
((lambda (x) (lambda (y) (- x y))) 6)          ; ⇒ uno
; La lambda de adentro, con x igual a 6: espera y.
;;; escribir
; Las firmas, como listas citadas: una función de un argumento es
; (t -> u), y una que devuelve otra, (t -> (u -> v)).
; Para contar las aplicaciones de procedimientos se cuenta cada vez que
; un procedimiento se aplica a sus argumentos: los del contexto, las
; lambda (también las fabricadas) y los primitivos, como + y *. Las
; formas especiales, como lambda o define, no son aplicaciones. Cada
; cuenta se escribe como un número.
; ? La firma de (lambda (x) (lambda (y) (- x y))), con números.
'(numero -> (numero -> numero))
; Recibe un número y devuelve una función de números en números: los dos argumentos llegan de a uno.
; ? La firma de ((lambda (x) (lambda (y) (- x y))) 6), con números.
'(numero -> numero)
; Es la lambda de adentro: lo que queda después de dar el primer argumento.
; ? Cuántas aplicaciones hace (h 3).
3
; h se aplica a 3 (una); su cuerpo, (+ (* m x) b), aplica * (dos) y + (tres).
; ? Cuántas aplicaciones hace ((recta 2 5) 3).
4
; Una más que (h 3): primero se aplica recta a 2 y 5, que fabrica la lambda; después, las tres de (h 3).
; ? Cuántas aplicaciones hace (cinco-veces-el-siguiente 2).
4
; La fabricada (una), sucesor (dos), el + de sucesor (tres) y el * de la fabricada (cuatro). La aplicación de escalada que la fabricó ya se hizo en el define, y no se repite.
; ? Cuántas aplicaciones hace ((escalada 2 (escalada 5 sucesor)) 2).
8
; Las dos de escalada (dos); la fabricada de afuera, aplicada a 2 (tres); la de adentro, aplicada a 2 (cuatro); sucesor y su + (seis); el * de la de adentro (siete) y el de la de afuera (ocho).
; ? Cuántas aplicaciones hace (((lambda (x) (lambda (y) (- x y))) 6) 2).
3
; La lambda de afuera, la de adentro y la resta.
