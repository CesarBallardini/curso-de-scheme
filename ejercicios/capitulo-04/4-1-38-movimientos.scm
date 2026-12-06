; fuentes: UA-P09-E4
;;; propuesto
; Un movimiento de una cuenta bancaria es de una de tres variantes: un
; depósito, (deposito monto); una extracción en el cajero, (extraccion
; monto); o el pago de una factura, (pago concepto monto), con el
; concepto como cadena. Los constructores, los predicados y los
; selectores ya están escritos. Escribir:
; - efecto: lo que el movimiento le suma al saldo (negativo si lo resta);
; - concepto: "depósito", "extracción", o el concepto del pago;
; - resumen: de una lista de movimientos, el par (saldo . conceptos):
;   el saldo final, empezando de 0, y la lista de los conceptos de los
;   movimientos, en el mismo orden.
; (efecto (crea-pago "luz" 7300)) ; ⇒ -7300
; (resumen (list (crea-deposito 50000) (crea-pago "gas" 4200)))
; ; ⇒ (45800 "depósito" "gas")

; firma: natural -> movimiento
(define (crea-deposito monto)
  (list 'deposito monto))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: movimiento -> natural
(define (deposito-monto m)
  (cadr m))

; firma: natural -> movimiento
(define (crea-extraccion monto)
  (list 'extraccion monto))

; firma: movimiento -> booleano
(define (extraccion? m)
  (eq? (car m) 'extraccion))

; firma: movimiento -> natural
(define (extraccion-monto m)
  (cadr m))

; firma: cadena natural -> movimiento
(define (crea-pago concepto monto)
  (list 'pago concepto monto))

; firma: movimiento -> booleano
(define (pago? m)
  (eq? (car m) 'pago))

; firma: movimiento -> cadena
(define (pago-concepto m)
  (cadr m))

; firma: movimiento -> natural
(define (pago-monto m)
  (caddr m))

; firma: movimiento -> entero
(define (efecto m)
  ...)

; firma: movimiento -> cadena
(define (concepto m)
  ...)

; firma: (lista-de movimiento) -> (par-de entero (lista-de cadena))
(define (resumen movimientos)
  ...)
;;; solucion
; firma: natural -> movimiento
(define (crea-deposito monto)
  (list 'deposito monto))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: movimiento -> natural
(define (deposito-monto m)
  (cadr m))

; firma: natural -> movimiento
(define (crea-extraccion monto)
  (list 'extraccion monto))

; firma: movimiento -> booleano
(define (extraccion? m)
  (eq? (car m) 'extraccion))

; firma: movimiento -> natural
(define (extraccion-monto m)
  (cadr m))

; firma: cadena natural -> movimiento
(define (crea-pago concepto monto)
  (list 'pago concepto monto))

; firma: movimiento -> booleano
(define (pago? m)
  (eq? (car m) 'pago))

; firma: movimiento -> cadena
(define (pago-concepto m)
  (cadr m))

; firma: movimiento -> natural
(define (pago-monto m)
  (caddr m))

; Una cláusula por variante, con los selectores de esa variante.
; firma: movimiento -> entero
(define (efecto m)
  (cond ((deposito? m) (deposito-monto m))
        ((extraccion? m) (- (extraccion-monto m)))
        ((pago? m) (- (pago-monto m)))))

; firma: movimiento -> cadena
(define (concepto m)
  (cond ((deposito? m) "depósito")
        ((extraccion? m) "extracción")
        ((pago? m) (pago-concepto m))))

; La recursión natural da el resumen del resto, un par; el primer
; movimiento suma su efecto al saldo y pone su concepto adelante.
; firma: (lista-de movimiento) -> (par-de entero (lista-de cadena))
(define (resumen movimientos)
  (if (null? movimientos)
      (cons 0 '())
      (let ((del-resto (resumen (cdr movimientos))))
        (cons (+ (efecto (car movimientos)) (car del-resto))
              (cons (concepto (car movimientos)) (cdr del-resto))))))
;;; alternativa con-acumuladores
; firma: natural -> movimiento
(define (crea-deposito monto)
  (list 'deposito monto))

; firma: movimiento -> booleano
(define (deposito? m)
  (eq? (car m) 'deposito))

; firma: movimiento -> natural
(define (deposito-monto m)
  (cadr m))

; firma: natural -> movimiento
(define (crea-extraccion monto)
  (list 'extraccion monto))

; firma: movimiento -> booleano
(define (extraccion? m)
  (eq? (car m) 'extraccion))

; firma: movimiento -> natural
(define (extraccion-monto m)
  (cadr m))

; firma: cadena natural -> movimiento
(define (crea-pago concepto monto)
  (list 'pago concepto monto))

; firma: movimiento -> booleano
(define (pago? m)
  (eq? (car m) 'pago))

; firma: movimiento -> cadena
(define (pago-concepto m)
  (cadr m))

; firma: movimiento -> natural
(define (pago-monto m)
  (caddr m))

; firma: movimiento -> entero
(define (efecto m)
  (cond ((deposito? m) (deposito-monto m))
        ((extraccion? m) (- (extraccion-monto m)))
        (else (- (pago-monto m)))))

; firma: movimiento -> cadena
(define (concepto m)
  (cond ((deposito? m) "depósito")
        ((extraccion? m) "extracción")
        (else (pago-concepto m))))

; Como en la cuenta del banco: el saldo se lleva de un movimiento al
; siguiente, y los conceptos se anotan al revés y se dan vuelta al final.
; firma: (lista-de movimiento) -> (par-de entero (lista-de cadena))
(define (resumen movimientos)
  (let recorrer ((resto movimientos) (saldo 0) (conceptos '()))
    (if (null? resto)
        (cons saldo (reverse conceptos))
        (recorrer (cdr resto)
                  (+ saldo (efecto (car resto)))
                  (cons (concepto (car resto)) conceptos)))))
;;; pruebas
(define sueldo (crea-deposito 850000))
(define cajero (crea-extraccion 60000))
(define luz (crea-pago "luz" 7300))
(define internet (crea-pago "internet" 21500))

(probar "el efecto de un depósito" (efecto sueldo) 850000)
(probar "el efecto de una extracción" (efecto cajero) -60000)
(probar "el efecto de un pago" (efecto luz) -7300)
(probar "el concepto de un depósito" (concepto sueldo) "depósito")
(probar "el concepto de una extracción" (concepto cajero) "extracción")
(probar "el concepto de un pago" (concepto internet) "internet")
(probar "el resumen de nada" (resumen '()) '(0))
(probar "el resumen de un depósito" (resumen (list sueldo)) '(850000 "depósito"))
(probar "un mes de movimientos"
        (resumen (list sueldo luz cajero internet))
        '(761200 "depósito" "luz" "extracción" "internet"))
(probar "el saldo puede quedar negativo"
        (car (resumen (list luz (crea-deposito 5000))))
        -2300)
(probar "los conceptos van en el orden de los movimientos"
        (cdr (resumen (list internet cajero cajero sueldo)))
        '("internet" "extracción" "extracción" "depósito"))
(probar "dos depósitos"
        (resumen (list (crea-deposito 100) (crea-deposito 250)))
        '(350 "depósito" "depósito"))
