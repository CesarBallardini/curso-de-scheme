; fuentes: CS017-F17-HW3-3, CS017-F17-HW3-4, CS017-F18-HW2-8
;;; propuesto
; desde-cuando: l1 y l2 tienen los valores de dos funciones para
; n = 1, 2, 3, …, en orden. La posición (desde 1) a partir de la cual
; cada elemento de l1 es mayor que el de l2 en la misma posición, hasta
; el final. Si el último de l1 no es mayor, el largo más 1.
; (desde-cuando '(2 4 8 16 32 64) '(1 4 9 16 25 36)) ; ⇒ 5

; Ya están escritas.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; firma: numero -> numero
(define (cubo n)
  (* n n n))

; firma: numero -> numero
(define (cien-veces n)
  (* 100 n))

; firma: natural -> natural
(define (potencia-de-dos n)
  (expt 2 n))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: (lista-de numero) (lista-de numero) -> natural
(define (desde-cuando l1 l2)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; firma: numero -> numero
(define (cubo n)
  (* n n n))

; firma: numero -> numero
(define (cien-veces n)
  (* 100 n))

; firma: natural -> natural
(define (potencia-de-dos n)
  (expt 2 n))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; La respuesta para el resto se cuenta desde su primer elemento: sumada
; a 1, es una posición de la lista entera. Si en el resto gana l1 desde
; su primera posición, y también aquí, gana desde la 1.
; firma: (lista-de numero) (lista-de numero) -> natural
(define (desde-cuando l1 l2)
  (if (null? l1)
      1
      (let ((en-el-resto (desde-cuando (cdr l1) (cdr l2))))
        (if (and (= en-el-resto 1) (> (car l1) (car l2)))
            1
            (+ en-el-resto 1)))))
;;; alternativa de-izquierda-a-derecha
; Recorre de izquierda a derecha con la posición y una candidata: cada vez
; que l1 no supera a l2, la candidata pasa a la posición siguiente.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; firma: numero -> numero
(define (cubo n)
  (* n n n))

; firma: numero -> numero
(define (cien-veces n)
  (* 100 n))

; firma: natural -> natural
(define (potencia-de-dos n)
  (expt 2 n))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: (lista-de numero) (lista-de numero) natural natural -> natural
(define (desde-cuando-desde l1 l2 posicion candidata)
  (cond ((null? l1) candidata)
        ((> (car l1) (car l2))
         (desde-cuando-desde (cdr l1) (cdr l2) (+ posicion 1) candidata))
        (else (desde-cuando-desde (cdr l1) (cdr l2) (+ posicion 1) (+ posicion 1)))))

; firma: (lista-de numero) (lista-de numero) -> natural
(define (desde-cuando l1 l2)
  (desde-cuando-desde l1 l2 1 1))
;;; pruebas
(define (de-uno-a n) (intervalo 1 n))
(probar "el ejemplo" (desde-cuando '(2 4 8 16 32 64) '(1 4 9 16 25 36)) 5)
(probar "2^n y n^2"
        (desde-cuando (map potencia-de-dos (de-uno-a 30)) (map cuadrado (de-uno-a 30)))
        5)
(probar "n^2 y 100 n"
        (desde-cuando (map cuadrado (de-uno-a 300)) (map cien-veces (de-uno-a 300)))
        101)
(probar "2^n y n^3"
        (desde-cuando (map potencia-de-dos (de-uno-a 40)) (map cubo (de-uno-a 40)))
        10)
(probar "n! y 2^n"
        (desde-cuando (map factorial (de-uno-a 20)) (map potencia-de-dos (de-uno-a 20)))
        4)
(probar "n^3 y 10 n^2: empatan en 10"
        (desde-cuando '(1 8 27 64 125 216 343 512 729 1000 1331 1728)
                      '(10 40 90 160 250 360 490 640 810 1000 1210 1440))
        11)
(probar "gana siempre" (desde-cuando '(5 6 7) '(1 2 3)) 1)
(probar "nunca gana" (desde-cuando '(1 2 3) '(5 6 7)) 4)
(probar "iguales" (desde-cuando '(4 4 4) '(4 4 4)) 4)
(probar "listas vacías" (desde-cuando '() '()) 1)
(probar "pierde solo al final" (desde-cuando '(9 9 9 1) '(1 1 1 5)) 5)
;;; clasificar
; ¿En qué orden está cada cantidad de pasos, salvo constantes?
; opciones: constante, logarítmico, lineal, n log n, cuadrático, cúbico, exponencial
"3n² + 50n + 7" ; ⇒ cuadrático
; Desde n = 50, 50n ≤ n², y 7 ≤ n²: queda entre 3n² y 5n².
"1000" ; ⇒ constante
; No depende de n, por grande que sea la constante.
"n + log₂ n" ; ⇒ lineal
; log₂ n ≤ n: queda entre n y 2n.
"log₂ (n³)" ; ⇒ logarítmico
; Es 3 log₂ n: una constante por el logaritmo.
"n (n - 1) / 2" ; ⇒ cuadrático
; (n² - n) / 2: entre n²/4 y n²/2 desde n = 2.
"2ⁿ⁺¹" ; ⇒ exponencial
; Es 2 · 2ⁿ: una constante por 2ⁿ, el mismo orden.
"n log₂ n + 100n" ; ⇒ n log n
; Desde n = 2¹⁰⁰, 100n ≤ n log₂ n. Mucho más adelante que en cualquier tabla, pero llega.
"n² + n³ / 1000" ; ⇒ cúbico
; El cubo manda desde n = 1000, aunque esté dividido por mil.
"log₁₀ n" ; ⇒ logarítmico
; La base no importa: log₁₀ n = log₂ n / log₂ 10.
