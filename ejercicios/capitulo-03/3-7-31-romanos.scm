; fuentes: UA06-C3-E5
;;; propuesto
; Un número romano se da como lista de símbolos en minúscula: (m c m x c i v)
; es 1994. Cada símbolo suma su valor, salvo que el que le sigue valga más:
; entonces lo resta (c antes de m: 900).
; valor-de-simbolo, ya escrita, da el valor de un símbolo.
; romano-desde: total más el valor de los símbolos de l. La llamada
; recursiva tiene que estar en posición de cola.
; valor-romano: el valor de un número romano, con romano-desde.
; En el contexto de la tabla está valor-romano-recursivo, que hace lo
; mismo dejando sumas pendientes.
; (valor-romano '(m c m x c i v)) ; ⇒ 1994

; firma: simbolo -> natural
(define (valor-de-simbolo s)
  (case s
    ((i) 1)
    ((v) 5)
    ((x) 10)
    ((l) 50)
    ((c) 100)
    ((d) 500)
    ((m) 1000)
    (else 0)))

; firma: (lista-de simbolo) entero -> entero
(define (romano-desde l total)
  ...)

; firma: (lista-de simbolo) -> natural
(define (valor-romano l)
  ...)
;;; solucion
; firma: simbolo -> natural
(define (valor-de-simbolo s)
  (case s
    ((i) 1)
    ((v) 5)
    ((x) 10)
    ((l) 50)
    ((c) 100)
    ((d) 500)
    ((m) 1000)
    (else 0)))

; Invariante: total es el valor de los símbolos ya recorridos.
; firma: (lista-de simbolo) entero -> entero
(define (romano-desde l total)
  (cond ((null? l) total)
        ((and (not (null? (cdr l)))
              (< (valor-de-simbolo (car l)) (valor-de-simbolo (car (cdr l)))))
         (romano-desde (cdr l) (- total (valor-de-simbolo (car l)))))
        (else (romano-desde (cdr l) (+ total (valor-de-simbolo (car l)))))))

; firma: (lista-de simbolo) -> natural
(define (valor-romano l)
  (romano-desde l 0))
;;; pruebas
(probar "1994" (valor-romano '(m c m x c i v)) 1994)
(probar "uno" (valor-romano '(i)) 1)
(probar "cuatro" (valor-romano '(i v)) 4)
(probar "nueve" (valor-romano '(i x)) 9)
(probar "sin restas" (valor-romano '(m m x x v i i)) 2027)
(probar "cuarenta y nueve" (valor-romano '(x l i x)) 49)
(probar "la vacía" (valor-romano '()) 0)
(probar "romano-desde suma el total" (romano-desde '(x i) 100) 111)
(probar "3888" (valor-romano '(m m m d c c c l x x x v i i i)) 3888)
;;; contexto
(define (valor-de-simbolo s)
  (case s
    ((i) 1)
    ((v) 5)
    ((x) 10)
    ((l) 50)
    ((c) 100)
    ((d) 500)
    ((m) 1000)
    (else 0)))

(define (valor-romano-recursivo l)
  (cond ((null? l) 0)
        ((and (not (null? (cdr l)))
              (< (valor-de-simbolo (car l)) (valor-de-simbolo (car (cdr l)))))
         (- (valor-romano-recursivo (cdr l)) (valor-de-simbolo (car l))))
        (else (+ (valor-de-simbolo (car l)) (valor-romano-recursivo (cdr l))))))
;;; predecir
(valor-romano-recursivo '(x l))                ; ⇒ 40
; x vale menos que l, así que se resta: 50 - 10.
(valor-romano-recursivo '(x x i v))            ; ⇒ 24
; 10 + 10 + (5 - 1).
(valor-romano-recursivo '(i i i i))            ; ⇒ 4
; La función no comprueba que el número esté bien escrito: suma cuatro unos.
(valor-romano-recursivo '(i c))                ; ⇒ 99
; Tampoco que la resta sea una de las permitidas (i solo va antes de v y x): resta 1 a 100.
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera valor-romano-recursivo?"  ; ⇒ recursivo
; Las dos llamadas recursivas son operandos de una resta o de una suma: cada símbolo deja una operación pendiente.
"¿Qué proceso genera valor-romano, con romano-desde?" ; ⇒ iterativo
; Las llamadas a romano-desde son el valor de su cláusula: la suma o la resta se hacen antes, sobre el total.
