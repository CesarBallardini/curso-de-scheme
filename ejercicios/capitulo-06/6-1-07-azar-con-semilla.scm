; fuentes: 61A-MT1-3.P4
;;; predecir
(aleatorio 7 10)                                  ; ⇒ (6 . 134456)
; aleatorio, de la biblioteca del curso, es una función: con la misma semilla y el mismo n, el mismo par. El 6 es el número; 134456, la semilla siguiente.
(aleatorio 134456 10)                             ; ⇒ (2 . 112335152)
; Para el número siguiente se pasa la semilla que devolvió la llamada anterior.
(- (car (aleatorio 7 10)) (car (aleatorio 7 10))) ; ⇒ 0
; Las dos llamadas son la misma expresión, y valen lo mismo: la resta da 0, en cualquier orden.
(let ((primero (aleatorio 7 10)))
  (- (car primero)
     (car (aleatorio (cdr primero) 10))))         ; ⇒ 4
; El segundo número usa la semilla del primero: 6 - 2. El orden en que se calculan las dos llamadas está fijado por los datos (la segunda necesita (cdr primero)), no por el intérprete.
;;; clasificar
; Si el intérprete calculara los operandos en el otro orden (de derecha a
; izquierda en lugar de izquierda a derecha), ¿podría cambiar el valor?
; Las filas con random usan el random de otros dialectos, que guarda su
; semilla adentro y devuelve otro número en cada llamada.
; opciones: puede cambiar, no puede cambiar
"(- (random 10) (random 10))"                     ; ⇒ puede cambiar
; Si la primera llamada da 9 y la segunda 3, de izquierda a derecha la resta es 9 - 3 = 6; al revés, el 9 le toca al operando de la derecha, y da 3 - 9 = -6.
"(+ (random 10) (random 10))"                     ; ⇒ no puede cambiar
; Las dos llamadas dan los mismos dos números en cualquier orden, solo que intercambiados, y la suma es conmutativa.
"(list (random 10) (random 10))"                  ; ⇒ puede cambiar
; (9 3) o (3 9): la lista no es conmutativa.
"(* 0 (random 10))"                               ; ⇒ no puede cambiar
; Siempre 0, sea cual sea el número.
(- (car (aleatorio 7 10)) (car (aleatorio 7 10))) ; ⇒ no puede cambiar
; Sin estado escondido, cada llamada depende solo de sus argumentos.
(list (car (aleatorio 7 10)) (car (aleatorio 8 10))) ; ⇒ no puede cambiar
; Las dos semillas están escritas: los números son siempre los mismos, en el mismo lugar.
