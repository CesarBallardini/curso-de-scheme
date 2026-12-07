; fuentes: 61A-L2.3, 61A-L2.4, UA06-C2-E2, CS3-sp01-mt1-P2b, CS3-sp92-f-P2, CS3-fa02-f-P1g
;;; propuesto
; A. g no tiene parámetros, y ((g) 1) vale 3.
(define (g)
  ...)

; B. Con un solo f, cada una de estas cinco expresiones tiene un valor,
;    sin error: f, (f), (f 3), ((f)), (((f)) 3).
(define f
  ...)

; C. (uno uno), ((dos dos) dos) y (((tres) tres) tres) valen el símbolo
;    eco.
(define (uno x)
  ...)

(define (dos x)
  ...)

(define (tres)
  ...)
;;; solucion
; A. (g) tiene que ser una función de un argumento que en 1 da 3.
(define (g)
  (lambda (x) (+ x 2)))

; B. Sin argumentos, f se devuelve a sí misma; con uno, devuelve ese.
(define f
  (lambda argumentos
    (if (null? argumentos)
        f
        (car argumentos))))

; C. uno devuelve eco con cualquier argumento; dos devuelve uno, y tres,
;    sin argumentos, devuelve dos.
(define (uno x)
  'eco)

(define (dos x)
  uno)

(define (tres)
  dos)
;;; alternativa con-lambdas
; A. Una función constante: vale 3 con cualquier argumento.
(define (g)
  (lambda (x) 3))

; B. f se devuelve a sí misma, con cualquier cantidad de argumentos.
(define f
  (lambda argumentos f))

; C. Cada procedimiento arma con lambda las funciones que hacen falta,
;    sin nombrar a los otros.
(define (uno x)
  'eco)

(define (dos x)
  (lambda (y) 'eco))

(define (tres)
  (lambda (x)
    (lambda (y) 'eco)))
;;; pruebas
(probar "A: ((g) 1) vale 3" ((g) 1) 3)
(probar "A: (g) es un procedimiento" (procedure? (g)) #t)
(probar-error "A: g no recibe argumentos" (g 1))
(probar "B: f es un procedimiento" (procedure? f) #t)
(probar "B: (f) es un procedimiento" (procedure? (f)) #t)
(probar "B: (f 3) tiene un valor" (pair? (list (f 3))) #t)
(probar "B: ((f)) es un procedimiento" (procedure? ((f))) #t)
(probar "B: (((f)) 3) tiene un valor" (pair? (list (((f)) 3))) #t)
(probar "C: (uno uno)" (uno uno) 'eco)
(probar "C: ((dos dos) dos)" ((dos dos) dos) 'eco)
(probar "C: (((tres) tres) tres)" (((tres) tres) tres) 'eco)
(probar "C: (dos dos) es un procedimiento" (procedure? (dos dos)) #t)
;;; contexto
; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> (numero -> numero)
(define (sumador n)
  (lambda (m) (+ n m)))
;;; escribir
; Cada fila da unas palabras en orden. Hay que agregarles paréntesis, y
; un número donde la fila lo dice, sin cambiar el orden ni agregar otros
; nombres, para que la expresión tenga el valor pedido.
; ? Solo paréntesis: dos-veces sucesor 0. Que valga 2.
((dos-veces sucesor) 0)
; (dos-veces sucesor) es la función que suma dos, y se aplica a 0.
; ? Solo paréntesis: dos-veces cdr '(a b c). Que valga (c).
((dos-veces cdr) '(a b c))
; El cdr del cdr. (dos-veces (cdr '(a b c))) sería un error: dos-veces recibiría una lista y no una función.
; ? Paréntesis y un número al final: dos-veces dos-veces sucesor. Que
;   valga 4.
(((dos-veces dos-veces) sucesor) 0)
; (dos-veces dos-veces) aplica cuatro veces lo que reciba: con sucesor, suma cuatro, y falta el número de partida, 0.
; ? Solo paréntesis: dos-veces dos-veces sumador 3 1. Que valga 13.
(((dos-veces dos-veces) (sumador 3)) 1)
; (sumador 3) es la función que suma 3, y (dos-veces dos-veces) la aplica cuatro veces: 1 + 12 = 13. También vale ((dos-veces (dos-veces (sumador 3))) 1), que suma 3 dos veces dos veces.
