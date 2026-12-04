; fuentes: UA06-C3-E4, CS2500-S23-HW9-2, DP-4.1-5
;;; propuesto
; cambios-desde: cuántos cambios de signo hay en l, sin contar los ceros,
; sumados a cuenta. signo es el signo del último número distinto de cero
; ya recorrido: 1, -1, o 0 si todavía no hubo ninguno. La llamada recursiva
; tiene que estar en posición de cola.
; cambios-de-signo: los cambios de signo de una lista de números, saltando
; los ceros, con cambios-desde.
; paridad-desde: si s aparece en l una cantidad par de veces, sabiendo si
; ya apareció una cantidad par de veces en lo recorrido (par?). Sin
; contar: el booleano cambia en cada aparición.
; aparece-par-de-veces?: si la cadena s aparece en l una cantidad par de
; veces (cero es par), con paridad-desde.
; (cambios-de-signo '(3 -1 0 -2 4 0 5 -6)) ; ⇒ 3
; (aparece-par-de-veces? "sol" '("sol" "mar" "sol")) ; ⇒ #t

; firma: (lista-de numero) entero natural -> natural
(define (cambios-desde l signo cuenta)
  ...)

; firma: (lista-de numero) -> natural
(define (cambios-de-signo l)
  ...)

; firma: cadena (lista-de cadena) booleano -> booleano
(define (paridad-desde s l par?)
  ...)

; firma: cadena (lista-de cadena) -> booleano
(define (aparece-par-de-veces? s l)
  ...)
;;; solucion
; signo-de: 1, -1 o 0.
; firma: numero -> entero
(define (signo-de x)
  (cond ((> x 0) 1)
        ((< x 0) -1)
        (else 0)))

; Invariante: cuenta son los cambios de signo de lo ya recorrido, y signo
; es el del último número distinto de cero (0 si no hubo ninguno).
; firma: (lista-de numero) entero natural -> natural
(define (cambios-desde l signo cuenta)
  (if (null? l)
      cuenta
      (let ((nuevo (signo-de (car l))))
        (cond ((= nuevo 0) (cambios-desde (cdr l) signo cuenta))
              ((= signo (- nuevo)) (cambios-desde (cdr l) nuevo (+ cuenta 1)))
              (else (cambios-desde (cdr l) nuevo cuenta))))))

; firma: (lista-de numero) -> natural
(define (cambios-de-signo l)
  (cambios-desde l 0 0))

; Invariante: par? dice si s apareció una cantidad par de veces en lo ya
; recorrido.
; firma: cadena (lista-de cadena) booleano -> booleano
(define (paridad-desde s l par?)
  (cond ((null? l) par?)
        ((string=? (car l) s) (paridad-desde s (cdr l) (not par?)))
        (else (paridad-desde s (cdr l) par?))))

; firma: cadena (lista-de cadena) -> booleano
(define (aparece-par-de-veces? s l)
  (paridad-desde s l #t))
;;; alternativa con-producto
; Hay un cambio entre dos números distintos de cero cuando su producto es
; negativo. El acumulador guarda el último número distinto de cero, o 0.
; firma: (lista-de numero) numero natural -> natural
(define (cambios-desde l anterior cuenta)
  (cond ((null? l) cuenta)
        ((= (car l) 0) (cambios-desde (cdr l) anterior cuenta))
        ((< (* anterior (car l)) 0) (cambios-desde (cdr l) (car l) (+ cuenta 1)))
        (else (cambios-desde (cdr l) (car l) cuenta))))

; firma: (lista-de numero) -> natural
(define (cambios-de-signo l)
  (cambios-desde l 0 0))

; firma: cadena (lista-de cadena) booleano -> booleano
(define (paridad-desde s l par?)
  (cond ((null? l) par?)
        ((string=? (car l) s) (paridad-desde s (cdr l) (not par?)))
        (else (paridad-desde s (cdr l) par?))))

; firma: cadena (lista-de cadena) -> booleano
(define (aparece-par-de-veces? s l)
  (paridad-desde s l #t))
;;; pruebas
(probar "tres cambios" (cambios-de-signo '(3 -1 0 -2 4 0 5 -6)) 3)
(probar "sin cambios" (cambios-de-signo '(1 2 3)) 0)
(probar "la vacía" (cambios-de-signo '()) 0)
(probar "solo ceros" (cambios-de-signo '(0 0 0)) 0)
(probar "ceros en medio de un cambio" (cambios-de-signo '(-2 0 0 7)) 1)
(probar "ceros al principio" (cambios-de-signo '(0 -1 1 -1)) 2)
(probar "con inexactos" (cambios-de-signo '(0.5 -0.25)) 1)
(probar "cambios-desde con un signo previo" (cambios-desde '(-4 5) 1 10) 12)
(probar "dos veces" (aparece-par-de-veces? "sol" '("sol" "mar" "sol")) #t)
(probar "una vez" (aparece-par-de-veces? "mar" '("sol" "mar" "sol")) #f)
(probar "ninguna vez" (aparece-par-de-veces? "luna" '("sol" "mar")) #t)
(probar "la vacía es par" (aparece-par-de-veces? "sol" '()) #t)
(probar "tres veces" (aparece-par-de-veces? "a" '("a" "b" "a" "a")) #f)
(probar "paridad-desde con impar" (paridad-desde "x" '("x") #f) #t)
