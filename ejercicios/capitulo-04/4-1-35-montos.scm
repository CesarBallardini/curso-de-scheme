; fuentes: CA-14.22, CS2500-S23-HW3-3
;;; propuesto
; Un monto de dinero tiene pesos y centavos, de 0 a 99, y no se modifica:
; sumar dos montos da un monto nuevo. Una acción de la bolsa tiene un
; nombre, un símbolo, y el precio mínimo y el máximo del día, que son
; montos.
; Parte A. Con la representación (monto pesos centavos), que ya está
; escrita, como la acción, escribir usando solo sus constructores y sus
; selectores:
; - suma-de-montos: la suma de dos montos;
; - texto-de-monto: la cadena que lo escribe, como "$12,05";
; - precio-medio: el promedio del mínimo y el máximo de una acción, como
;   monto, redondeado hacia abajo al centavo.
; Parte B. Otra representación guarda solo la cantidad total de
; centavos, un número. Escribir para ella el constructor y los
; selectores: crea-monto-b, monto-b-pesos y monto-b-centavos.
; Verificar prueba las funciones de A con las dos representaciones.
; (suma-de-montos (crea-monto 3 75) (crea-monto 1 50)) ; ⇒ (monto 5 25)
; (texto-de-monto (crea-monto 12 5)) ; ⇒ "$12,05"
; (crea-monto-b 12 5) ; ⇒ 1205

; Representación A.
; firma: natural natural -> monto
(define (crea-monto pesos centavos)
  (list 'monto pesos centavos))

; firma: monto -> natural
(define (monto-pesos m)
  (cadr m))

; firma: monto -> natural
(define (monto-centavos m)
  (caddr m))

; firma: cadena simbolo monto monto -> accion
(define (crea-accion nombre simbolo minimo maximo)
  (list 'accion nombre simbolo minimo maximo))

; firma: accion -> cadena
(define (accion-nombre a)
  (cadr a))

; firma: accion -> simbolo
(define (accion-simbolo a)
  (caddr a))

; firma: accion -> monto
(define (accion-minimo a)
  (cadddr a))

; firma: accion -> monto
(define (accion-maximo a)
  (car (cddddr a)))

; firma: monto monto -> monto
(define (suma-de-montos a b)
  ...)

; firma: monto -> cadena
(define (texto-de-monto m)
  ...)

; firma: accion -> monto
(define (precio-medio a)
  ...)

; Representación B: un monto es un natural, la cantidad de centavos.
; firma: natural natural -> natural
(define (crea-monto-b pesos centavos)
  ...)

; firma: natural -> natural
(define (monto-b-pesos n)
  ...)

; firma: natural -> natural
(define (monto-b-centavos n)
  ...)
;;; solucion
; firma: natural natural -> monto
(define (crea-monto pesos centavos)
  (list 'monto pesos centavos))

; firma: monto -> natural
(define (monto-pesos m)
  (cadr m))

; firma: monto -> natural
(define (monto-centavos m)
  (caddr m))

; firma: cadena simbolo monto monto -> accion
(define (crea-accion nombre simbolo minimo maximo)
  (list 'accion nombre simbolo minimo maximo))

; firma: accion -> cadena
(define (accion-nombre a)
  (cadr a))

; firma: accion -> simbolo
(define (accion-simbolo a)
  (caddr a))

; firma: accion -> monto
(define (accion-minimo a)
  (cadddr a))

; firma: accion -> monto
(define (accion-maximo a)
  (car (cddddr a)))

; centavos-de: el monto entero en centavos.
; firma: monto -> natural
(define (centavos-de m)
  (+ (* 100 (monto-pesos m)) (monto-centavos m)))

; monto-de-centavos: el monto de n centavos, armado con el constructor.
; firma: natural -> monto
(define (monto-de-centavos n)
  (crea-monto (quotient n 100) (remainder n 100)))

; Se pasa todo a centavos, se suma, y se vuelve a un monto: el acarreo
; lo hacen quotient y remainder.
; firma: monto monto -> monto
(define (suma-de-montos a b)
  (monto-de-centavos (+ (centavos-de a) (centavos-de b))))

; dos-cifras: los centavos con un cero adelante si hace falta.
; firma: natural -> cadena
(define (dos-cifras n)
  (if (< n 10)
      (string-append "0" (number->string n))
      (number->string n)))

; firma: monto -> cadena
(define (texto-de-monto m)
  (string-append "$" (number->string (monto-pesos m)) "," (dos-cifras (monto-centavos m))))

; quotient redondea hacia abajo: medio centavo se pierde.
; firma: accion -> monto
(define (precio-medio a)
  (monto-de-centavos
   (quotient (+ (centavos-de (accion-minimo a)) (centavos-de (accion-maximo a))) 2)))

; firma: natural natural -> natural
(define (crea-monto-b pesos centavos)
  (+ (* 100 pesos) centavos))

; firma: natural -> natural
(define (monto-b-pesos n)
  (quotient n 100))

; firma: natural -> natural
(define (monto-b-centavos n)
  (remainder n 100))
;;; alternativa por-campos
; firma: natural natural -> monto
(define (crea-monto pesos centavos)
  (list 'monto pesos centavos))

; firma: monto -> natural
(define (monto-pesos m)
  (cadr m))

; firma: monto -> natural
(define (monto-centavos m)
  (caddr m))

; firma: cadena simbolo monto monto -> accion
(define (crea-accion nombre simbolo minimo maximo)
  (list 'accion nombre simbolo minimo maximo))

; firma: accion -> cadena
(define (accion-nombre a)
  (cadr a))

; firma: accion -> simbolo
(define (accion-simbolo a)
  (caddr a))

; firma: accion -> monto
(define (accion-minimo a)
  (cadddr a))

; firma: accion -> monto
(define (accion-maximo a)
  (car (cddddr a)))

; Campo por campo, como se suma en papel: si los centavos llegan a 100,
; se lleva un peso.
; firma: monto monto -> monto
(define (suma-de-montos a b)
  (let ((centavos (+ (monto-centavos a) (monto-centavos b)))
        (pesos (+ (monto-pesos a) (monto-pesos b))))
    (if (>= centavos 100)
        (crea-monto (+ pesos 1) (- centavos 100))
        (crea-monto pesos centavos))))

; firma: natural -> cadena
(define (dos-cifras n)
  (if (< n 10)
      (string-append "0" (number->string n))
      (number->string n)))

; firma: monto -> cadena
(define (texto-de-monto m)
  (string-append "$" (number->string (monto-pesos m)) "," (dos-cifras (monto-centavos m))))

; mitad-de-monto: si los pesos son impares, el peso que sobra pasa a los
; centavos antes de dividirlos.
; firma: monto -> monto
(define (mitad-de-monto m)
  (crea-monto (quotient (monto-pesos m) 2)
              (quotient (+ (* 100 (remainder (monto-pesos m) 2)) (monto-centavos m)) 2)))

; firma: accion -> monto
(define (precio-medio a)
  (mitad-de-monto (suma-de-montos (accion-minimo a) (accion-maximo a))))

; firma: natural natural -> natural
(define (crea-monto-b pesos centavos)
  (+ (* 100 pesos) centavos))

; firma: natural -> natural
(define (monto-b-pesos n)
  (quotient n 100))

; firma: natural -> natural
(define (monto-b-centavos n)
  (remainder n 100))
;;; pruebas
(define yerbatera (crea-accion "Yerbatera del Litoral" 'yerl (crea-monto 152 40) (crea-monto 160 15)))
(define naviera (crea-accion "Naviera del Paraná" 'navp (crea-monto 8 90) (crea-monto 9 30)))
(define quieta (crea-accion "Molinos Quietos" 'molq (crea-monto 40 0) (crea-monto 40 0)))

(probar "la representación de una suma" (suma-de-montos (crea-monto 3 75) (crea-monto 1 50)) '(monto 5 25))
(probar "una suma sin acarreo" (suma-de-montos (crea-monto 3 20) (crea-monto 1 50)) (crea-monto 4 70))
(probar "una suma que llega justo a un peso" (suma-de-montos (crea-monto 0 60) (crea-monto 0 40)) (crea-monto 1 0))
(probar "sumar cero" (suma-de-montos (crea-monto 12 5) (crea-monto 0 0)) (crea-monto 12 5))
(probar "texto con centavos de una cifra" (texto-de-monto (crea-monto 12 5)) "$12,05")
(probar "texto con centavos de dos cifras" (texto-de-monto (crea-monto 1530 99)) "$1530,99")
(probar "texto de cero" (texto-de-monto (crea-monto 0 0)) "$0,00")
(probar "precio medio, redondeado hacia abajo" (precio-medio yerbatera) (crea-monto 156 27))
(probar "precio medio con acarreo" (precio-medio naviera) (crea-monto 9 10))
(probar "precio medio de un precio quieto" (precio-medio quieta) (crea-monto 40 0))
(probar "el texto del precio medio" (texto-de-monto (precio-medio yerbatera)) "$156,27")
(probar "los montos originales no cambian"
        (let ((a (crea-monto 3 75)))
          (list (texto-de-monto (suma-de-montos a a)) (texto-de-monto a)))
        '("$7,50" "$3,75"))

; La representación B, por sus propias leyes.
(probar "B: el número de $12,05" (crea-monto-b 12 5) 1205)
(probar "B: cero" (crea-monto-b 0 0) 0)
(probar "B: los pesos" (monto-b-pesos 1205) 12)
(probar "B: los centavos" (monto-b-centavos 1205) 5)
(probar "B: menos de un peso" (list (monto-b-pesos 99) (monto-b-centavos 99)) '(0 99))
(probar "B: construir y seleccionar"
        (let ((n (crea-monto-b 1530 99)))
          (list (monto-b-pesos n) (monto-b-centavos n)))
        '(1530 99))

; Las funciones de la parte A, sin cambiar una letra, sobre la
; representación B.
(define crea-monto crea-monto-b)
(define monto-pesos monto-b-pesos)
(define monto-centavos monto-b-centavos)

(define yerbatera-b (crea-accion "Yerbatera del Litoral" 'yerl (crea-monto 152 40) (crea-monto 160 15)))
(define naviera-b (crea-accion "Naviera del Paraná" 'navp (crea-monto 8 90) (crea-monto 9 30)))

(probar "con centavos: la representación cambió" (suma-de-montos (crea-monto 3 75) (crea-monto 1 50)) 525)
(probar "con centavos: una suma sin acarreo" (suma-de-montos (crea-monto 3 20) (crea-monto 1 50)) (crea-monto 4 70))
(probar "con centavos: una suma que llega justo a un peso" (suma-de-montos (crea-monto 0 60) (crea-monto 0 40)) (crea-monto 1 0))
(probar "con centavos: texto con centavos de una cifra" (texto-de-monto (crea-monto 12 5)) "$12,05")
(probar "con centavos: texto de cero" (texto-de-monto (crea-monto 0 0)) "$0,00")
(probar "con centavos: precio medio" (precio-medio yerbatera-b) (crea-monto 156 27))
(probar "con centavos: precio medio con acarreo" (precio-medio naviera-b) (crea-monto 9 10))
(probar "con centavos: el texto del precio medio" (texto-de-monto (precio-medio yerbatera-b)) "$156,27")
