; fuentes: ML-6-ej10, PY-sp21-hw08.accumulate-tail, DP-ej-plegar-por-ambos-lados
; suma-desde, de la sección 3.7: s es lo que ya se sumó, y cada llamada
; le agrega el elemento siguiente.
; firma: (lista-de numero) numero -> numero
(define (suma-desde l s)
  (if (null? l)
      s
      (suma-desde (cdr l) (+ s (car l)))))

(suma-desde '(5 2 7) 0)                        ; ⇒ 14

; La operación y el valor de partida pasan a ser parámetros. f junta lo
; acumulado hasta ahí con el elemento siguiente, en ese orden.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

(plegar-izquierda + 0 '(5 2 7))                ; ⇒ 14
(plegar-izquierda * 1 '(5 2 7))                ; ⇒ 70

; La traza no crece: nada queda pendiente, y cada renglón es una sola
; llamada, con lo acumulado en el segundo argumento.
(plegar-izquierda + 5 '(2 7))                  ; ⇒ 14
(plegar-izquierda + 7 '(7))                    ; ⇒ 14
(plegar-izquierda + 14 '())                    ; ⇒ 14

; La cuenta que se hizo está anidada hacia la izquierda.
(+ (+ (+ 0 5) 2) 7)                            ; ⇒ 14

; plegar-derecha, de la sección, para comparar.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; Con la resta, la dirección cambia el resultado.
(plegar-derecha - 0 '(10 4 3))                 ; ⇒ 9
(- 10 (- 4 (- 3 0)))                           ; ⇒ 9
(plegar-izquierda - 0 '(10 4 3))               ; ⇒ -17
(- (- (- 0 10) 4) 3)                           ; ⇒ -17

; Con + y *, que son asociativas y tienen neutro, las dos direcciones
; dan lo mismo.
(plegar-derecha + 0 '(1/2 1/3 1/6))            ; ⇒ 1
(plegar-izquierda + 0 '(1/2 1/3 1/6))          ; ⇒ 1

; Con inexactos, cada suma redondea, y el orden de las sumas cambia la
; última cifra.
(plegar-derecha + 0 '(0.1 0.2 0.3))            ; ⇒ 0.6
(plegar-izquierda + 0 '(0.1 0.2 0.3))          ; ⇒ 0.6000000000000001
(+ 0.1 (+ 0.2 0.3))                            ; ⇒ 0.6
(+ (+ 0.1 0.2) 0.3)                            ; ⇒ 0.6000000000000001

; Restarle a 10 los demás: el primero como valor de partida.
(plegar-izquierda - 10 '(4 3))                 ; ⇒ 3

; Las cifras de un número, de la más alta a la más baja: cada cifra
; nueva corre a la izquierda lo ya leído.
(plegar-izquierda (lambda (n c) (+ (* 10 n) c)) 0 '(1 7 5)) ; ⇒ 175
(plegar-derecha (lambda (c n) (+ (* 10 n) c)) 0 '(1 7 5)) ; ⇒ 571

; La reversa, como invertida-sobre de la sección 3.7: cada elemento va
; adelante de los ya pasados. f recibe lo acumulado primero, y por eso
; la lambda da vuelta los argumentos de cons.
(plegar-izquierda (lambda (hechos x) (cons x hechos)) '() '(a b c)) ; ⇒ (c b a)

; Con cons sin dar vuelta, salen los pares mal armados de 3-7-al-reves.
(plegar-izquierda cons '() '(a b c))           ; ⇒ (((() . a) . b) . c)

; Un archivo maestro (MacLennan): una tabla de la sección 3.9, del
; número de legajo al registro (nombre sueldo). Las novedades son pares
; (numero . registro), en el orden en que llegaron.
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(define maestro
  '((101 rosa 800) (102 tomas 650) (103 elsa 720)))

(define novedades
  '((102 tomas 700) (104 nahuel 600) (102 tomas 710)))

; Cada novedad se aplica sobre la tabla que dejó la anterior: es un
; plegado por la izquierda, con el maestro como valor de partida.
; firma: (tabla-de c v) (lista-de (c . v)) -> (tabla-de c v)
(define (maestro-actualizado tabla cambios)
  (plegar-izquierda (lambda (t novedad)
                      (sobrescrita (car novedad) (cdr novedad) t))
                    tabla
                    cambios))

(maestro-actualizado maestro novedades)        ; ⇒ ((101 rosa 800) (102 tomas 710) (103 elsa 720) (104 nahuel 600))

; Sin novedades, el maestro queda igual.
(maestro-actualizado maestro '())              ; ⇒ ((101 rosa 800) (102 tomas 650) (103 elsa 720))

; Por la derecha, las novedades se aplican de la última a la primera, y
; el legajo 102 se queda con la novedad vieja.
(plegar-derecha (lambda (novedad t)
                  (sobrescrita (car novedad) (cdr novedad) t))
                maestro
                novedades)                     ; ⇒ ((101 rosa 800) (102 tomas 700) (103 elsa 720) (104 nahuel 600))
