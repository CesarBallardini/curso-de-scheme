; fuentes: HtDP2e-ej-267, HtDP2e-ej-285, HtDP2e-ej-489, HtDP2e-ej-281, CS2500-F14-Ex2-5c, CS017-F17-HW6-1, UCO13-P4-E16, MK-L-1..14, FRM-examen
;;; propuesto
; Cada función se escribe con map y, si hace falta, una lambda: sin
; recursión (ninguna se llama a sí misma).
; A. en-dolares: cada monto en pesos, pasado a dólares con la cotización
;    (pesos por dólar).
; B. en-celsius: cada temperatura en grados Fahrenheit, pasada a Celsius:
;    C = (F - 32) × 5/9.
; C. como-pares: cada punto (el registro de la sección 4.1) como el par
;    (x . y).
; D. sumado-a-cada: n sumado a cada número de l.
; E. con-descuento: cada artículo (nombre . precio) con el precio
;    rebajado en el porcentaje dado.
; F. corregidas: cada palabra de la lista, cambiada por su corrección si
;    está en la tabla de correcciones (pares (mal . bien), sección 3.9).
; G. signos: -1, 0 o 1 por cada entero, según sea negativo, cero o
;    positivo.
; H. envueltos: cada elemento de l dentro de una lista de un elemento.
; I. tabla-de-valores: el par (x . f(x)) por cada x de l.
; J. truncados: cada texto con sus primeros n caracteres, o entero si
;    tiene n o menos.
; K. promedios: por cada alumno (nombre nota1 nota2), el par
;    (nombre . promedio).
; (en-dolares 1250 '(2500 6250)) ; ⇒ (2 5)
; (tabla-de-valores cuadrado '(1 2 3)) ; ⇒ ((1 . 1) (2 . 4) (3 . 9))

; El punto de la sección 4.1: (punto x y).
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (en-dolares cotizacion montos)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (en-celsius temperaturas)
  ...)

; firma: (lista-de punto) -> (lista-de (par-de numero numero))
(define (como-pares puntos)
  ...)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumado-a-cada n l)
  ...)

; firma: numero (lista-de (par-de cadena numero)) -> (lista-de (par-de cadena numero))
(define (con-descuento porcentaje articulos)
  ...)

; firma: (tabla-de cadena cadena) (lista-de cadena) -> (lista-de cadena)
(define (corregidas correcciones palabras)
  ...)

; firma: (lista-de entero) -> (lista-de entero)
(define (signos enteros)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (envueltos l)
  ...)

; firma: (a -> b) (lista-de a) -> (lista-de (par-de a b))
(define (tabla-de-valores f l)
  ...)

; firma: natural (lista-de cadena) -> (lista-de cadena)
(define (truncados n textos)
  ...)

; firma: (lista-de alumno) -> (lista-de (par-de simbolo numero))
(define (promedios alumnos)
  ...)
;;; solucion
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (en-dolares cotizacion montos)
  (map (lambda (pesos) (/ pesos cotizacion)) montos))

; firma: (lista-de numero) -> (lista-de numero)
(define (en-celsius temperaturas)
  (map (lambda (f) (* (- f 32) 5/9)) temperaturas))

; firma: (lista-de punto) -> (lista-de (par-de numero numero))
(define (como-pares puntos)
  (map (lambda (p) (cons (punto-x p) (punto-y p))) puntos))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumado-a-cada n l)
  (map (lambda (x) (+ x n)) l))

; firma: numero (lista-de (par-de cadena numero)) -> (lista-de (par-de cadena numero))
(define (con-descuento porcentaje articulos)
  (map (lambda (a)
         (cons (car a) (* (cdr a) (- 100 porcentaje) 1/100)))
       articulos))

; assoc devuelve el par de la palabra, o #f si no está en la tabla.
; firma: (tabla-de cadena cadena) (lista-de cadena) -> (lista-de cadena)
(define (corregidas correcciones palabras)
  (map (lambda (p)
         (let ((par (assoc p correcciones)))
           (if par (cdr par) p)))
       palabras))

; firma: (lista-de entero) -> (lista-de entero)
(define (signos enteros)
  (map (lambda (n)
         (cond ((< n 0) -1)
               ((= n 0) 0)
               (else 1)))
       enteros))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (envueltos l)
  (map list l))

; firma: (a -> b) (lista-de a) -> (lista-de (par-de a b))
(define (tabla-de-valores f l)
  (map (lambda (x) (cons x (f x))) l))

; firma: natural (lista-de cadena) -> (lista-de cadena)
(define (truncados n textos)
  (map (lambda (t) (substring t 0 (min n (string-length t)))) textos))

; firma: (lista-de alumno) -> (lista-de (par-de simbolo numero))
(define (promedios alumnos)
  (map (lambda (a) (cons (car a) (/ (+ (cadr a) (caddr a)) 2))) alumnos))
;;; alternativa con-nombres
; Las mismas funciones, con la cuenta de cada elemento como una definición
; interna con nombre en lugar de una lambda. Las definiciones internas ven
; los parámetros de la función que las contiene (cotizacion, n,
; porcentaje, correcciones, f).
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (en-dolares cotizacion montos)
  (define (en-dolar pesos)
    (/ pesos cotizacion))
  (map en-dolar montos))

; firma: numero -> numero
(define (celsius f)
  (* (- f 32) 5/9))

; firma: (lista-de numero) -> (lista-de numero)
(define (en-celsius temperaturas)
  (map celsius temperaturas))

; firma: punto -> (par-de numero numero)
(define (punto-como-par p)
  (cons (punto-x p) (punto-y p)))

; firma: (lista-de punto) -> (lista-de (par-de numero numero))
(define (como-pares puntos)
  (map punto-como-par puntos))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumado-a-cada n l)
  (define (mas-n x)
    (+ x n))
  (map mas-n l))

; firma: numero (lista-de (par-de cadena numero)) -> (lista-de (par-de cadena numero))
(define (con-descuento porcentaje articulos)
  (define (rebajado a)
    (cons (car a) (* (cdr a) (- 100 porcentaje) 1/100)))
  (map rebajado articulos))

; firma: (tabla-de cadena cadena) (lista-de cadena) -> (lista-de cadena)
(define (corregidas correcciones palabras)
  (define (corregida p)
    (let ((par (assoc p correcciones)))
      (if par (cdr par) p)))
  (map corregida palabras))

; firma: entero -> entero
(define (signo n)
  (cond ((< n 0) -1)
        ((= n 0) 0)
        (else 1)))

; firma: (lista-de entero) -> (lista-de entero)
(define (signos enteros)
  (map signo enteros))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (envueltos l)
  (map list l))

; firma: (a -> b) (lista-de a) -> (lista-de (par-de a b))
(define (tabla-de-valores f l)
  (define (con-imagen x)
    (cons x (f x)))
  (map con-imagen l))

; firma: natural (lista-de cadena) -> (lista-de cadena)
(define (truncados n textos)
  (define (truncado t)
    (substring t 0 (min n (string-length t))))
  (map truncado textos))

; firma: alumno -> (par-de simbolo numero)
(define (promedio-de a)
  (cons (car a) (/ (+ (cadr a) (caddr a)) 2)))

; firma: (lista-de alumno) -> (lista-de (par-de simbolo numero))
(define (promedios alumnos)
  (map promedio-de alumnos))
;;; pruebas
(probar "A: tres montos" (en-dolares 1250 '(2500 6250 1000)) '(2 5 4/5))
(probar "A: la vacía" (en-dolares 1250 '()) '())
(probar "A: otra cotización" (en-dolares 800 '(800 400)) '(1 1/2))
(probar "B: hervor, congelamiento y otros" (en-celsius '(212 32 50 41)) '(100 0 10 5))
(probar "B: un racional" (en-celsius '(100)) '(340/9))
(probar "B: la vacía" (en-celsius '()) '())
(probar "C: dos puntos" (como-pares (list (crea-punto 3 4) (crea-punto -1 0)))
        '((3 . 4) (-1 . 0)))
(probar "C: la vacía" (como-pares '()) '())
(probar "C: un punto" (como-pares (list (crea-punto 0 7))) '((0 . 7)))
(probar "D: sumar cinco" (sumado-a-cada 5 '(1 2 3)) '(6 7 8))
(probar "D: sumar un negativo" (sumado-a-cada -2 '(10 0)) '(8 -2))
(probar "D: la vacía" (sumado-a-cada 9 '()) '())
(probar "E: diez por ciento" (con-descuento 10 '(("yerba" . 2400) ("azucar" . 1300)))
        '(("yerba" . 2160) ("azucar" . 1170)))
(probar "E: sin descuento" (con-descuento 0 '(("pan" . 900))) '(("pan" . 900)))
(probar "E: un precio racional" (con-descuento 25 '(("te" . 3))) '(("te" . 9/4)))
(probar "E: la vacía" (con-descuento 50 '()) '())
(probar "F: dos correcciones"
        (corregidas '(("aserca" . "acerca") ("ojala" . "ojalá"))
                    '("ojala" "venga" "aserca" "ojala"))
        '("ojalá" "venga" "acerca" "ojalá"))
(probar "F: nada que corregir" (corregidas '(("aserca" . "acerca")) '("sol" "luna"))
        '("sol" "luna"))
(probar "F: tabla vacía" (corregidas '() '("aserca")) '("aserca"))
(probar "G: los tres casos" (signos '(-7 0 12 -1 3)) '(-1 0 1 -1 1))
(probar "G: la vacía" (signos '()) '())
(probar "G: solo ceros" (signos '(0 0)) '(0 0))
(probar "H: números" (envueltos '(1 2 3)) '((1) (2) (3)))
(probar "H: listas" (envueltos '((a) ())) '(((a)) (())))
(probar "H: la vacía" (envueltos '()) '())
(probar "I: con cuadrado" (tabla-de-valores cuadrado '(1 2 3)) '((1 . 1) (2 . 4) (3 . 9)))
(probar "I: con abs" (tabla-de-valores abs '(-4 5)) '((-4 . 4) (5 . 5)))
(probar "I: con una lambda" (tabla-de-valores (lambda (s) (string-length s)) '("ab" ""))
        '(("ab" . 2) ("" . 0)))
(probar "I: la vacía" (tabla-de-valores cuadrado '()) '())
(probar "J: cortos y largos" (truncados 5 '("hola" "buen día" "chau!"))
        '("hola" "buen " "chau!"))
(probar "J: cero caracteres" (truncados 0 '("abc" "")) '("" ""))
(probar "J: la vacía" (truncados 3 '()) '())
(probar "K: dos alumnos" (promedios '((ana 8 6) (beto 7 9))) '((ana . 7) (beto . 8)))
(probar "K: un promedio racional" (promedios '((carla 10 5))) '((carla . 15/2)))
(probar "K: la vacía" (promedios '()) '())
;;; contexto
(define articulos '(("yerba" . 2400) ("azucar" . 1300) ("cafe" . 5200)))
;;; escribir
; ? Con map y una lambda que decida si un número es menor que 10, la
;   respuesta para cada número de (3 10 25 9).
(map (lambda (x) (< x 10)) '(3 10 25 9))
; La lambda recibe un número y devuelve un booleano: map da una lista de booleanos del mismo largo.
; ? Con map de dos listas y una lambda que multiplique dos números y
;   devuelva el producto como cadena (con number->string), los productos
;   de (2 3 4) por (5 7 0), posición a posición.
(map (lambda (a b) (number->string (* a b))) '(2 3 4) '(5 7 0))
; Con dos listas, map aplica la lambda a los elementos de la misma posición: la lambda tiene dos parámetros (sección 1.8).
; ? Con map y una lambda que dé 0 para un natural par y 1 para uno
;   impar, el resultado para (4 7 10 13).
(map (lambda (n) (if (even? n) 0 1)) '(4 7 10 13))
; También vale (lambda (n) (remainder n 2)), que da lo mismo para los naturales.
; ? Una lambda que reciba dos artículos (nombre . precio) y decida si el
;   primero es más barato que el segundo, aplicada a los dos primeros de
;   articulos.
((lambda (a b) (< (cdr a) (cdr b))) (car articulos) (cadr articulos))
; La yerba cuesta 2400 y el azúcar 1300: la yerba no es más barata. Una lambda se puede aplicar en el lugar donde se escribe, como en el ★ 5-1-02.
