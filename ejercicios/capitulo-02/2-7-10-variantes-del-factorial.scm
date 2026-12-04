; fuentes: CA-2.6
; Seis funciones con la misma forma que el factorial: cada una combina n
; con el resultado de la llamada sobre n - 1, en un orden o en el otro.
;;; contexto
(define (factorial n)
  (if (= n 0) 1 (* n (factorial (- n 1)))))
(define (factorial-invertido n)
  (if (= n 0) 1 (* (factorial-invertido (- n 1)) n)))
(define (suma-hasta n)
  (if (= n 0) 0 (+ n (suma-hasta (- n 1)))))
(define (suma-hasta-invertida n)
  (if (= n 0) 0 (+ (suma-hasta-invertida (- n 1)) n)))
(define (resta-en-cadena n)
  (if (= n 0) 0 (- (resta-en-cadena (- n 1)) n)))
(define (resta-en-cadena-invertida n)
  (if (= n 0) 0 (- n (resta-en-cadena-invertida (- n 1)))))
;;; predecir
(resta-en-cadena 4)                            ; ⇒ -10
; 0 − 1 − 2 − 3 − 4: cada llamada resta n a lo que dio la anterior.
(factorial-invertido 5)                        ; ⇒ 120
; El mismo valor que (factorial 5): el producto no cambia al dar vuelta los factores.
(suma-hasta-invertida 5)                       ; ⇒ 15
; Igual que (suma-hasta 5).
(resta-en-cadena-invertida 4)                  ; ⇒ 2
; 4 − (3 − (2 − (1 − 0))) = 4 − 3 + 2 − 1 = 2.
(resta-en-cadena-invertida 5)                  ; ⇒ 3
; 5 − 4 + 3 − 2 + 1 = 3.
;;; clasificar
; ¿Qué calcula cada una, para un natural n?
; opciones: el opuesto de la suma de 1 a n, la suma de 1 a n, la mitad de n redondeada hacia arriba, n
"resta-en-cadena"                              ; ⇒ el opuesto de la suma de 1 a n
; (resta-en-cadena n) = −(1 + 2 + … + n) = −n(n + 1)/2.
"resta-en-cadena-invertida"                    ; ⇒ la mitad de n redondeada hacia arriba
; Los términos se cancelan de a pares: n − (n − 1) es 1, y así sucesivamente. Con n par quedan n/2 unos; con n impar, (n − 1)/2 unos más el 1 del final.
;;; clasificar
; ¿Cambia el valor si se da vuelta el orden de los operandos de la
; combinación?
; opciones: no cambia, cambia
"el producto del factorial"                    ; ⇒ no cambia
; El producto es conmutativo: (* n r) = (* r n) para cualquier r, en particular para el resultado de la llamada recursiva.
"la suma de suma-hasta"                        ; ⇒ no cambia
; La suma también es conmutativa.
"la resta de resta-en-cadena"                  ; ⇒ cambia
; La resta no es conmutativa: (- r n) y (- n r) son opuestos, y el cambio se acumula llamada tras llamada.
