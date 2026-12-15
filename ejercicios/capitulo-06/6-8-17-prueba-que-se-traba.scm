; fuentes: CA-2.3
; Intentar demostrar, por inducción completa sobre n, que para todo
; natural n
;   (cuadrado-de-dos-en-dos n) = (* n n),
; encontrar el paso donde la demostración se traba y la entrada que hace
; fallar la función.
;;; contexto
; cuadrado-de-dos-en-dos: el cuadrado de n a partir del cuadrado de n − 2,
; porque (n − 2)² + 4n − 4 = n².
; firma: natural -> natural
(define (cuadrado-de-dos-en-dos n)
  (if (= n 0)
      0
      (+ (cuadrado-de-dos-en-dos (- n 2)) (- (* 4 n) 4))))

; El testigo de las filas «escribir»: el paso con n = 6.
(define n 6)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; El paso con n mayor o igual que 2. La función baja de a dos, así que la
; inducción es completa: la hipótesis supone la propiedad para todos los
; naturales menores que n, y en particular para n − 2, que es natural:
;   (cuadrado-de-dos-en-dos (- n 2)) = (* (- n 2) (- n 2)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cuadrado-de-dos-en-dos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cuadrado-de-dos-en-dos n) = (+ (cuadrado-de-dos-en-dos (- n 1)) (- (* 2 n) 1))" ; ⇒ no vale
; Es la definición de cuadrado-por-sumas, del ejemplo 6-8-naturales, no la de esta función: aquí la llamada es con n − 2 y se suma 4n − 4.
"(cuadrado-de-dos-en-dos n) = (+ (cuadrado-de-dos-en-dos (- n 2)) (- (* 4 n) 4))" ; ⇒ definición de cuadrado-de-dos-en-dos
; La segunda rama del if, porque n no es 0.
"(+ (cuadrado-de-dos-en-dos (- n 2)) (- (* 4 n) 4)) = (+ (* (- n 2) (- n 2)) (- (* 4 n) 4))" ; ⇒ hipótesis inductiva
; n − 2 es un natural menor que n, porque n >= 2: la hipótesis lo cubre.
"(+ (* (- n 2) (- n 2)) (- (* 4 n) 4)) = (+ (- (* n n) (* 4 n)) 4 (- (* 4 n) 4))" ; ⇒ aritmética
; El cuadrado de un binomio: (n − 2)² = n² − 4n + 4.
"(+ (- (* n n) (* 4 n)) 4 (- (* 4 n) 4)) = (* n n)"                        ; ⇒ aritmética
; Los −4n y +4n se cancelan, y los +4 y −4 también.
;;; clasificar
; El paso con n = 1. Es el único natural mayor que 0 que la tabla
; anterior no cubre. Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de cuadrado-de-dos-en-dos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cuadrado-de-dos-en-dos 1) = (+ (cuadrado-de-dos-en-dos -1) (- (* 4 1) 4))" ; ⇒ definición de cuadrado-de-dos-en-dos
; La segunda rama del if, porque 1 no es 0: la llamada es con 1 − 2 = −1.
"(+ (cuadrado-de-dos-en-dos -1) (- (* 4 1) 4)) = (+ (* -1 -1) (- (* 4 1) 4))" ; ⇒ no vale
; Aquí se traba la demostración. La hipótesis habla de los naturales menores que 1, que es solo 0; −1 no es natural, y nada dice cuánto vale la función allí. De hecho, (cuadrado-de-dos-en-dos -1) no termina.
"(+ (* -1 -1) (- (* 4 1) 4)) = (* 1 1)"                                    ; ⇒ aritmética
; La cuenta es correcta: 1 + 0 = 1. El álgebra de la función no tiene error; lo que falla es que la recursión se sale de los naturales.
;;; clasificar
; Cuatro cambios a la función. Elegir qué pasa con cada uno.
; opciones: da el cuadrado de todo natural, no termina con algún natural, termina pero da mal con algún natural
"Agregar, antes de la recursión, la cláusula (= n 1) con valor 1."        ; ⇒ da el cuadrado de todo natural
; Con dos casos base, 0 y 1, cada natural llega bajando de a dos a uno de ellos: los pares a 0 y los impares a 1. La demostración necesita entonces dos casos base, y el paso con n >= 2 de la primera tabla.
"Cambiar la condición del if por (< n 1), con el mismo valor 0."         ; ⇒ termina pero da mal con algún natural
; Con 1, la llamada es con −1, que da 0, y queda 0 + 0 = 0 en lugar de 1. Termina con todo natural, pero los impares dan mal: 3 da 8.
"Cambiar la condición del if por (< n 2), con valor n."                  ; ⇒ da el cuadrado de todo natural
; Con 0 da 0 y con 1 da 1, que son sus cuadrados: es la cláusula de la primera fila, escrita de otra manera.
"Cambiar el caso base por (= n 1), con valor 1, sin el caso del 0."      ; ⇒ no termina con algún natural
; Ahora los impares terminan, y los pares bajan a 0, −2, −4… sin parar.
;;; escribir
; Con el testigo del contexto, n = 6.
; ? Lo que queda de (+ (cuadrado-de-dos-en-dos (- n 2)) (- (* 4 n) 4))
;   después de aplicar la hipótesis inductiva.
(+ (* (- n 2) (- n 2)) (- (* 4 n) 4))
; 16 + 20 = 36. Una respuesta con (* (- n 1) (- n 1)) usa la hipótesis de la inducción de a uno y da 45.
; ? La parte B: la menor entrada natural con la que cuadrado-de-dos-en-dos
;   no da su cuadrado.
1
; El 0 funciona: es el caso base. Con 1, la llamada es con −1, y de ahí −3, −5…: no termina. Lo mismo pasa con todo impar, que baja de a dos hasta 1 y de ahí a −1.
;;; predecir
; Probar antes de demostrar: dos naturales, un impar, y los pares de 0 a 200.
(cuadrado-de-dos-en-dos 6)                                                ; ⇒ 36
; 0 + 4 + 12 + 20 = 36, con las llamadas en 4, 2 y 0.
(cuadrado-de-dos-en-dos 3)                                                ; ⇒ no-termina
; 3 llama a 1, que llama a −1, y la cuenta sigue bajando sin llegar nunca a 0.
(vale-hasta? (lambda (k) (= (cuadrado-de-dos-en-dos (* 2 k)) (* (* 2 k) (* 2 k)))) 100) ; ⇒ #t
; En los pares vale: allí la demostración de la primera tabla, con el caso base 0, funciona. Ciento un pares no dicen nada de los impares, y por eso probar solo con pares no habría encontrado el error.
