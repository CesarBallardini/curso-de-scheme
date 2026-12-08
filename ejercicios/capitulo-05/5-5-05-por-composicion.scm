; fuentes: FRBA-G2-E6/E7, FRBA-G2-E8..E10, FRBA-M2, FRBA-G3-E6/E7, MK-PAP
;;; propuesto
; componer, las dos secciones, cuadrado, doble, conversor (del ejercicio
; 5-3-10) y version-segura (del 5-3-09) ya están escritas. Donde se
; pueda, con componer y secciones, sin nombrar el dato.
; A. multiplo-de: recibe b y devuelve el predicado «es múltiplo de b».
;    bisiesto?: si un año es bisiesto (múltiplo de 4 y no de 100, o
;    múltiplo de 400), con multiplo-de.
; B. inversa-de-la-raiz: x ↦ 1/√x. sumado-al-cuadrado: recibe m y
;    devuelve n ↦ m + n². potencia-par?: si n elevado a m es par.
; C. persona-mayor?: si una persona (nombre . edad) tiene 18 años o más.
;    costo-de-estacionamiento: de los minutos a lo que se paga, 900 por
;    hora o fracción. paso-de-collatz: la mitad de un entero par, y el
;    triple más uno de un impar. par-siguiente: el paso de Collatz de
;    cada componente de un par de enteros.
; D. pizzas-necesarias: cuántas pizzas enteras hacen falta para p
;    personas, si cada una come 3 porciones y una pizza tiene 8.
;    cuota-por-persona: lo que paga cada una de p personas, a 12000 la
;    pizza. alguno-de-tres?: si alguno de tres valores cumple p.
; E. escalada (del ejercicio 5-3-03): de un factor y f, x ↦ factor·f(x).
;    metros-de-millas: con dos conversores. segundo-seguro: el segundo
;    de una lista, o #f si no hay, con dos versiones seguras.
; ((multiplo-de 3) 12)                             ; ⇒ #t
; ((sumado-al-cuadrado 3) 4)                       ; ⇒ 19
; (costo-de-estacionamiento 61)                    ; ⇒ 1800
; (par-siguiente '(6 . 7))                         ; ⇒ (3 . 22)
; (segundo-seguro '(a))                            ; ⇒ #f

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; firma: numero numero -> (numero -> numero)
(define (conversor factor desplazamiento)
  (lambda (x) (+ (* factor x) desplazamiento)))

; firma: (a -> booleano) (a -> b) -> (a -> (o-falso b))
(define (version-segura p f)
  (lambda (x) (if (p x) (f x) #f)))

; firma: entero -> (entero -> booleano)
(define (multiplo-de b)
  ...)

; firma: entero -> booleano
(define (bisiesto? anio)
  ...)

; firma: numero -> numero
(define inversa-de-la-raiz
  ...)

; firma: numero -> (numero -> numero)
(define (sumado-al-cuadrado m)
  ...)

; firma: entero entero -> booleano
(define (potencia-par? n m)
  ...)

; firma: (par-de simbolo numero) -> booleano
(define persona-mayor?
  ...)

; firma: numero -> numero
(define costo-de-estacionamiento
  ...)

; firma: entero -> entero
(define (paso-de-collatz n)
  ...)

; firma: (par-de entero entero) -> (par-de entero entero)
(define (par-siguiente p)
  ...)

; firma: natural -> natural
(define pizzas-necesarias
  ...)

; firma: natural-positivo -> numero
(define (cuota-por-persona personas)
  ...)

; firma: (a -> b) a a a -> (o-falso b)
(define (alguno-de-tres? p a b c)
  ...)

; firma: numero (numero -> numero) -> (numero -> numero)
(define (escalada factor f)
  ...)

; firma: numero -> numero
(define metros-de-millas
  ...)

; firma: (lista-de a) -> (o-falso a)
(define segundo-seguro
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; firma: numero numero -> (numero -> numero)
(define (conversor factor desplazamiento)
  (lambda (x) (+ (* factor x) desplazamiento)))

; firma: (a -> booleano) (a -> b) -> (a -> (o-falso b))
(define (version-segura p f)
  (lambda (x) (if (p x) (f x) #f)))

; A. El resto de dividir por b, y si es cero.
; firma: entero -> (entero -> booleano)
(define (multiplo-de b)
  (componer zero? (seccion-derecha remainder b)))

; and y or son formas especiales: no se componen, y el año se nombra.
; «No múltiplo de 100» sí es una composición.
; firma: entero -> booleano
(define (bisiesto? anio)
  (or ((multiplo-de 400) anio)
      (and ((multiplo-de 4) anio)
           ((componer not (multiplo-de 100)) anio))))

; B. Primero la raíz, después 1 dividido por ella.
; firma: numero -> numero
(define inversa-de-la-raiz
  (componer (seccion-izquierda / 1) sqrt))

; firma: numero -> (numero -> numero)
(define (sumado-al-cuadrado m)
  (componer (seccion-izquierda + m) cuadrado))

; firma: entero entero -> booleano
(define (potencia-par? n m)
  ((componer even? (seccion-izquierda expt n)) m))

; C. La edad es el cdr.
; firma: (par-de simbolo numero) -> booleano
(define persona-mayor?
  (componer (seccion-derecha >= 18) cdr))

; De minutos a horas, la hora empezada cuenta entera, y por 900.
; firma: numero -> numero
(define costo-de-estacionamiento
  (componer (seccion-izquierda * 900)
            (componer ceiling (seccion-derecha / 60))))

; El if elige la función, y la función elegida se aplica a n.
; firma: entero -> entero
(define (paso-de-collatz n)
  ((if (even? n)
       (seccion-derecha / 2)
       (componer (seccion-izquierda + 1) (seccion-izquierda * 3)))
   n))

; firma: (par-de entero entero) -> (par-de entero entero)
(define (par-siguiente p)
  (cons ((componer paso-de-collatz car) p)
        ((componer paso-de-collatz cdr) p)))

; D. Porciones, pizzas (con fracción), pizzas enteras.
; firma: natural -> natural
(define pizzas-necesarias
  (componer ceiling
            (componer (seccion-derecha / 8) (seccion-izquierda * 3))))

; Las personas aparecen dos veces: se nombran.
; firma: natural-positivo -> numero
(define (cuota-por-persona personas)
  (/ ((componer (seccion-izquierda * 12000) pizzas-necesarias) personas)
     personas))

; or devuelve la primera respuesta que no es #f.
; firma: (a -> b) a a a -> (o-falso b)
(define (alguno-de-tres? p a b c)
  (or (p a) (p b) (p c)))

; E. Primero f, después la sección que multiplica por el factor.
; firma: numero (numero -> numero) -> (numero -> numero)
(define (escalada factor f)
  (componer (seccion-izquierda * factor) f))

; Una milla mide 1.609344 km, que como racional exacto es 201168/125.
; firma: numero -> numero
(define metros-de-millas
  (componer (conversor 1000 0) (conversor 201168/125 0)))

; Si cdr no puede, da #f, y #f no es un par: el car seguro también da #f.
; firma: (lista-de a) -> (o-falso a)
(define segundo-seguro
  (componer (version-segura pair? car) (version-segura pair? cdr)))
;;; alternativa nombrando-los-datos
; Cada función con su dato nombrado y sin componer: la versión de primer
; orden.

; firma: entero -> (entero -> booleano)
(define (multiplo-de b)
  (lambda (a) (= (remainder a b) 0)))

; firma: entero -> booleano
(define (bisiesto? anio)
  (cond ((= (remainder anio 400) 0) #t)
        ((= (remainder anio 100) 0) #f)
        (else (= (remainder anio 4) 0))))

; firma: numero -> numero
(define (inversa-de-la-raiz x)
  (/ 1 (sqrt x)))

; firma: numero -> (numero -> numero)
(define (sumado-al-cuadrado m)
  (lambda (n) (+ m (* n n))))

; firma: entero entero -> booleano
(define (potencia-par? n m)
  (even? (expt n m)))

; firma: (par-de simbolo numero) -> booleano
(define (persona-mayor? persona)
  (>= (cdr persona) 18))

; firma: numero -> numero
(define (costo-de-estacionamiento minutos)
  (* 900 (ceiling (/ minutos 60))))

; firma: entero -> entero
(define (paso-de-collatz n)
  (if (even? n)
      (/ n 2)
      (+ (* 3 n) 1)))

; firma: (par-de entero entero) -> (par-de entero entero)
(define (par-siguiente p)
  (cons (paso-de-collatz (car p)) (paso-de-collatz (cdr p))))

; firma: natural -> natural
(define (pizzas-necesarias personas)
  (ceiling (/ (* 3 personas) 8)))

; firma: natural-positivo -> numero
(define (cuota-por-persona personas)
  (/ (* 12000 (pizzas-necesarias personas)) personas))

; firma: (a -> b) a a a -> (o-falso b)
(define (alguno-de-tres? p a b c)
  (or (p a) (p b) (p c)))

; firma: numero (numero -> numero) -> (numero -> numero)
(define (escalada factor f)
  (lambda (x) (* factor (f x))))

; firma: numero -> numero
(define (metros-de-millas millas)
  (* 1000 (* 201168/125 millas)))

; firma: (lista-de a) -> (o-falso a)
(define (segundo-seguro l)
  (if (and (pair? l) (pair? (cdr l)))
      (car (cdr l))
      #f))
;;; pruebas
(probar "A: 12 es múltiplo de 3" ((multiplo-de 3) 12) #t)
(probar "A: 10 no es múltiplo de 4" ((multiplo-de 4) 10) #f)
(probar "A: 0 es múltiplo de 7" ((multiplo-de 7) 0) #t)
(probar "A: -15 es múltiplo de 5" ((multiplo-de 5) -15) #t)
(probar "A: dos predicados a la vez"
        (let ((de-2 (multiplo-de 2)) (de-5 (multiplo-de 5)))
          (list (de-2 10) (de-5 10) (de-2 7) (de-5 7)))
        '(#t #t #f #f))
(probar "A: con map" (map (multiplo-de 3) '(1 3 6 8)) '(#f #t #t #f))
(probar "A: 2024 es bisiesto" (bisiesto? 2024) #t)
(probar "A: 2023 no es bisiesto" (bisiesto? 2023) #f)
(probar "A: 1900 no es bisiesto" (bisiesto? 1900) #f)
(probar "A: 2000 es bisiesto" (bisiesto? 2000) #t)
(probar-aprox "B: la inversa de la raíz de 2" (inversa-de-la-raiz 2) 0.7071067811865475 1e-9)
(probar-aprox "B: la inversa de la raíz de 10" (inversa-de-la-raiz 10) 0.31622776601683794 1e-9)
(probar-aprox "B: la inversa de la raíz de 0.25" (inversa-de-la-raiz 0.25) 2.0 1e-9)
(probar "B: 3 + 4²" ((sumado-al-cuadrado 3) 4) 19)
(probar "B: 0 + 5²" ((sumado-al-cuadrado 0) 5) 25)
(probar "B: -1 + (-2)²" ((sumado-al-cuadrado -1) -2) 3)
(probar "B: dos a la vez"
        (let ((f (sumado-al-cuadrado 1)) (g (sumado-al-cuadrado 100)))
          (list (f 3) (g 3)))
        '(10 109))
(probar "B: 2 a la 5 es par" (potencia-par? 2 5) #t)
(probar "B: 3 a la 4 no es par" (potencia-par? 3 4) #f)
(probar "B: 6 a la 0 es 1, no es par" (potencia-par? 6 0) #f)
(probar "B: 10 a la 1 es par" (potencia-par? 10 1) #t)
(probar "C: 18 años" (persona-mayor? '(ana . 18)) #t)
(probar "C: 17 años" (persona-mayor? '(beto . 17)) #f)
(probar "C: 40 años" (persona-mayor? '(carla . 40)) #t)
(probar "C: con map"
        (map persona-mayor? '((dora . 12) (eli . 30)))
        '(#f #t))
(probar "C: una hora justa" (costo-de-estacionamiento 60) 900)
(probar "C: un minuto de más" (costo-de-estacionamiento 61) 1800)
(probar "C: hora y media" (costo-de-estacionamiento 90) 1800)
(probar "C: diez minutos" (costo-de-estacionamiento 10) 900)
(probar "C: sin minutos no se paga" (costo-de-estacionamiento 0) 0)
(probar "C: el paso de un par" (paso-de-collatz 6) 3)
(probar "C: el paso de un impar" (paso-de-collatz 7) 22)
(probar "C: el paso de 1" (paso-de-collatz 1) 4)
(probar "C: par-siguiente" (par-siguiente '(6 . 7)) '(3 . 22))
(probar "C: par-siguiente, los dos pares" (par-siguiente '(10 . 4)) '(5 . 2))
(probar "C: par-siguiente, los dos impares" (par-siguiente '(1 . 5)) '(4 . 16))
(probar "D: una persona, una pizza" (pizzas-necesarias 1) 1)
(probar "D: ocho personas, tres pizzas justas" (pizzas-necesarias 8) 3)
(probar "D: cinco personas, dos pizzas" (pizzas-necesarias 5) 2)
(probar "D: seis personas, tres pizzas" (pizzas-necesarias 6) 3)
(probar "D: cinco personas pagan 4800" (cuota-por-persona 5) 4800)
(probar "D: ocho personas pagan 4500" (cuota-por-persona 8) 4500)
(probar "D: siete personas, un racional" (cuota-por-persona 7) 36000/7)
(probar "D: alguno par" (alguno-de-tres? even? 3 5 8) #t)
(probar "D: ninguno par" (alguno-de-tres? even? 3 5 7) #f)
(probar "D: devuelve lo que devuelve p"
        (alguno-de-tres? (lambda (l) (and (pair? l) (car l))) '() '(9 1) '(2))
        9)
(probar "D: con otra pregunta"
        (alguno-de-tres? (lambda (x) (> x 10)) 1 2 30)
        #t)
(probar "E: escalada" ((escalada 5 (lambda (x) (+ x 1))) 3) 20)
(probar "E: escalada con abs" ((escalada -2 abs) -7) -14)
(probar "E: dos a la vez"
        (let ((f (escalada 10 (lambda (x) (* x x)))) (g (escalada 1/2 -)))
          (list (f 3) (g 3)))
        '(90 -3/2))
(probar "E: una milla" (metros-de-millas 1) 1609344)
(probar "E: cinco millas" (metros-de-millas 5) 8046720)
(probar "E: media milla" (metros-de-millas 1/2) 804672)
(probar "E: el segundo" (segundo-seguro '(a b c)) 'b)
(probar "E: de uno, #f" (segundo-seguro '(a)) #f)
(probar "E: de la vacía, #f" (segundo-seguro '()) #f)
(probar "E: de un símbolo, #f" (segundo-seguro 'x) #f)
(probar "E: el segundo es una lista" (segundo-seguro '(1 (2 3))) '(2 3))
;;; contexto
; componer, las secciones y doble, como en el bloque, y una lista.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

(define compras '(pan yerba queso))
;;; escribir
; Cada pedido, con componer y secciones, sin lambda.
; ? El cuádruple de 7, como el doble del doble.
((componer doble doble) 7)
; doble después de doble: 7, 14, 28.
; ? Si "yerba" tiene una cantidad par de letras.
((componer even? string-length) "yerba")
; string-length da 5, y even?, #f.
; ? El doble del largo de compras.
((componer doble length) compras)
; length da 3, y doble, 6. Al revés, (componer length doble), sería un error: doble no recibe listas.
; ? El triple de 5 más 4.
((componer (seccion-izquierda + 4) (seccion-izquierda * 3)) 5)
; Primero el triple, 15, y después la sección que suma 4: 19.
; ? Si alguien de 17 años es mayor de edad.
((seccion-derecha >= 18) 17)
; Una sola sección alcanza: (>= 17 18) es #f.
; ? (map (lambda (x) (* 2 (+ x 1))) '(0 1 5)), sin lambda.
(map (componer (seccion-izquierda * 2) (seccion-izquierda + 1)) '(0 1 5))
; x está dentro de otra llamada: primero la sección que suma 1, y después la que duplica.
; ? (map (lambda (p) (+ (car p) 1)) '((3 . a) (0 . b))), sin lambda.
(map (componer (seccion-izquierda + 1) car) '((3 . a) (0 . b)))
; Primero car, que da el número, y después la sección que suma 1.
