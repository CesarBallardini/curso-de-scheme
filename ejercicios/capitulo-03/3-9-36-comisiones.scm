; fuentes: FRSF-varios-ej1, FRSF-guia2-ej42
;;; propuesto
; Una casa de electrodomésticos paga a sus vendedores una comisión por
; cada venta. La tabla articulos asocia cada artículo con la lista
; (precio porcentaje): el precio de una unidad, en pesos, y el porcentaje
; de comisión. Cada venta es una lista (vendedor articulo cantidad).
; comision-de-venta: la comisión de una venta, el porcentaje del precio
; de todas las unidades vendidas.
; comisiones: la tabla vendedor -> comisión total, con un par por
; vendedor que aparece en las ventas, en cualquier orden.
; valor-de y sobrescrita, de la sección, y los selectores de una venta ya
; están escritos.
; (comision-de-venta '(lucia heladera 2) articulos) ; ⇒ 85000
; (comisiones ventas articulos)
; ; ⇒ una tabla con (lucia . 134400), (mateo . 79400) y (sofia . 42500)

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: venta -> simbolo
(define (venta-vendedor venta)
  (car venta))

; firma: venta -> simbolo
(define (venta-articulo venta)
  (car (cdr venta)))

; firma: venta -> natural
(define (venta-cantidad venta)
  (car (cdr (cdr venta))))

(define articulos
  '((heladera 850000 5)
    (lavarropas 620000 4)
    (cocina 410000 3)))

(define ventas
  '((lucia heladera 2)
    (mateo cocina 3)
    (lucia lavarropas 1)
    (sofia heladera 1)
    (mateo heladera 1)
    (lucia cocina 2)))

; firma: venta (tabla-de simbolo (lista numero numero)) -> numero
(define (comision-de-venta venta articulos)
  ...)

; firma: (lista-de venta) (tabla-de simbolo (lista numero numero))
;        -> (tabla-de simbolo numero)
(define (comisiones ventas articulos)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: venta -> simbolo
(define (venta-vendedor venta)
  (car venta))

; firma: venta -> simbolo
(define (venta-articulo venta)
  (car (cdr venta)))

; firma: venta -> natural
(define (venta-cantidad venta)
  (car (cdr (cdr venta))))

(define articulos
  '((heladera 850000 5)
    (lavarropas 620000 4)
    (cocina 410000 3)))

(define ventas
  '((lucia heladera 2)
    (mateo cocina 3)
    (lucia lavarropas 1)
    (sofia heladera 1)
    (mateo heladera 1)
    (lucia cocina 2)))

; El valor del artículo en la tabla es la lista (precio porcentaje).
; firma: venta (tabla-de simbolo (lista numero numero)) -> numero
(define (comision-de-venta venta articulos)
  (let ((datos (valor-de (venta-articulo venta) articulos '(0 0))))
    (/ (* (venta-cantidad venta) (car datos) (car (cdr datos)))
       100)))

; sumada: la tabla con monto sumado al valor de la clave; una clave
; nueva empieza en 0. Es anotada, de la sección, con un monto en lugar
; de un 1.
; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; Si ya se tienen las comisiones del resto de las ventas, la primera
; suma la suya a su vendedor.
; firma: (lista-de venta) (tabla-de simbolo (lista numero numero))
;        -> (tabla-de simbolo numero)
(define (comisiones ventas articulos)
  (if (null? ventas)
      '()
      (sumada (venta-vendedor (car ventas))
              (comision-de-venta (car ventas) articulos)
              (comisiones (cdr ventas) articulos))))
;;; alternativa por-vendedor
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: venta -> simbolo
(define (venta-vendedor venta)
  (car venta))

; firma: venta -> simbolo
(define (venta-articulo venta)
  (car (cdr venta)))

; firma: venta -> natural
(define (venta-cantidad venta)
  (car (cdr (cdr venta))))

(define articulos
  '((heladera 850000 5)
    (lavarropas 620000 4)
    (cocina 410000 3)))

(define ventas
  '((lucia heladera 2)
    (mateo cocina 3)
    (lucia lavarropas 1)
    (sofia heladera 1)
    (mateo heladera 1)
    (lucia cocina 2)))

; firma: venta (tabla-de simbolo (lista numero numero)) -> numero
(define (comision-de-venta venta articulos)
  (let ((datos (valor-de (venta-articulo venta) articulos '(0 0))))
    (/ (* (venta-cantidad venta) (car datos) (car (cdr datos)))
       100)))

; primeros-de-cada-una (sección 3.5), sin-todos (3.5) y sin-repetidos
; (3-8-01).
; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; comision-total: la suma de las comisiones de las ventas del vendedor.
; firma: simbolo (lista-de venta) (tabla-de simbolo (lista numero numero)) -> numero
(define (comision-total vendedor ventas articulos)
  (cond ((null? ventas) 0)
        ((equal? (venta-vendedor (car ventas)) vendedor)
         (+ (comision-de-venta (car ventas) articulos)
            (comision-total vendedor (cdr ventas) articulos)))
        (else (comision-total vendedor (cdr ventas) articulos))))

; firma: (conjunto-de simbolo) (lista-de venta) (tabla-de simbolo (lista numero numero))
;        -> (tabla-de simbolo numero)
(define (totales vendedores ventas articulos)
  (if (null? vendedores)
      '()
      (cons (cons (car vendedores)
                  (comision-total (car vendedores) ventas articulos))
            (totales (cdr vendedores) ventas articulos))))

; Primero los vendedores, sin repetir; después el total de cada uno.
; firma: (lista-de venta) (tabla-de simbolo (lista numero numero))
;        -> (tabla-de simbolo numero)
(define (comisiones ventas articulos)
  (totales (sin-repetidos (primeros-de-cada-una ventas)) ventas articulos))
;;; pruebas
(define (vendedor-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))
(probar "una venta de heladeras" (comision-de-venta '(lucia heladera 2) articulos) 85000)
(probar "una venta de cocinas" (comision-de-venta '(mateo cocina 3) articulos) 36900)
(probar "una sola unidad" (comision-de-venta '(sofia lavarropas 1) articulos) 24800)
(probar "la tabla, ordenada por vendedor"
        (sort (comisiones ventas articulos) vendedor-anterior?)
        '((lucia . 134400) (mateo . 79400) (sofia . 42500)))
(probar "un vendedor, una sola vez" (length (comisiones ventas articulos)) 3)
(probar "el total de un vendedor" (valor-de 'mateo (comisiones ventas articulos) 0) 79400)
(probar "sin ventas" (comisiones '() articulos) '())
(probar "una sola venta" (comisiones '((sofia lavarropas 2)) articulos) '((sofia . 49600)))
(probar "un vendedor con varias ventas"
        (comisiones '((tomas cocina 1) (tomas cocina 1)) articulos)
        '((tomas . 24600)))
