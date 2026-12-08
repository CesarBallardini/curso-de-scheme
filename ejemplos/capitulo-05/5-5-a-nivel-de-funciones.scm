; fuentes: ML-6-ej8, PLLC-ej-polimorfismo-de-let
; Definir una función sin nombrar sus datos: armarla con otras funciones.

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; El promedio a nivel de los datos: nombra la lista l.
; firma: (lista-no-vacia-de numero) -> numero
(define (promedio l)
  (/ (apply + l) (length l)))

; A nivel de funciones: la suma y el largo, construidos, y después el
; cociente de los dos. No aparece ninguna lista.
; firma: (lista-de numero) -> numero
(define suma (seccion-izquierda apply +))

; firma: (lista-no-vacia-de numero) -> numero
(define promedio-sin-datos
  (componer (seccion-izquierda apply /) (construccion suma length)))

((construccion suma length) '(4 8 9))          ; ⇒ (21 3)
(promedio '(4 8 9))                            ; ⇒ 7
(promedio-sin-datos '(4 8 9))                  ; ⇒ 7
(promedio-sin-datos '(1 2))                    ; ⇒ 3/2

; Funciones de varios niveles: la división llevada a las funciones. El
; cociente de f y g es la función que en x vale f(x) / g(x).
; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (cociente-de f g)
  (lambda (x) (/ (f x) (g x))))

; «El promedio es la suma dividida por el largo».
; firma: (lista-no-vacia-de numero) -> numero
(define promedio-de-funciones (cociente-de suma length))

(promedio-de-funciones '(4 8 9))               ; ⇒ 7

; El sueldo, con el empleado de la sección 4.1:
; (empleado nombre apellido tarifa horas).
; firma: cadena cadena numero numero -> empleado
(define (crea-empleado nombre apellido tarifa horas)
  (list 'empleado nombre apellido tarifa horas))

; firma: empleado -> numero
(define (empleado-tarifa e)
  (cadddr e))

; firma: empleado -> numero
(define (empleado-horas e)
  (car (cddddr e)))

; Las primeras 160 horas del mes se pagan a la tarifa; las que pasan de
; 160, a una vez y media.
; firma: numero -> numero
(define (horas-pagas h)
  (+ (min h 160) (* 3/2 (max (- h 160) 0))))

; firma: empleado -> numero
(define (sueldo-con-extras e)
  (* (empleado-tarifa e) (horas-pagas (empleado-horas e))))

(define ana (crea-empleado "Ana" "Paz" 2500 160))
(define bruno (crea-empleado "Bruno" "Sosa" 2000 180))

(horas-pagas 180)                              ; ⇒ 190
(sueldo-con-extras ana)                        ; ⇒ 400000
(sueldo-con-extras bruno)                      ; ⇒ 380000

; El mismo sueldo, a nivel de funciones: el producto de la tarifa y de
; las horas pagas después de las horas.
; firma: (a -> numero) (a -> numero) -> (a -> numero)
(define (producto-de f g)
  (lambda (x) (* (f x) (g x))))

; firma: empleado -> numero
(define sueldo-sin-datos
  (producto-de empleado-tarifa (componer horas-pagas empleado-horas)))

(sueldo-sin-datos bruno)                       ; ⇒ 380000

; También horas-pagas se puede escribir sin nombrar h. Es correcta, pero
; cuesta más leerla que la versión con h.
; firma: numero -> numero
(define horas-pagas-sin-datos
  (componer (seccion-izquierda apply +)
            (construccion (seccion-derecha min 160)
                          (componer (seccion-izquierda * 3/2)
                                    (componer (seccion-derecha max 0)
                                              (seccion-derecha - 160))))))

(map horas-pagas-sin-datos '(90 160 180 200))  ; ⇒ (90 160 190 220)
(map horas-pagas '(90 160 180 200))            ; ⇒ (90 160 190 220)

; Una sola componer sirve para funciones de cualquier tipo, en el mismo
; programa: números, listas, cadenas y símbolos.
((componer string-length symbol->string) 'colcha)
                                               ; ⇒ 6
