; fuentes: L4-ej5, PY-fa22-disc10.vir-fib, CA-ej-walk-count, TSPL-3.2.4, 6037-rec1b, SICP-ej-fibonacci-arbol
; Una recursión en árbol: cada llamada que no es un caso base hace dos
; llamadas más, y la cantidad de llamadas crece como los propios números
; de Fibonacci.

; fibonacci, de la sección 1.8.
; firma: natural -> natural
(define (fibonacci n)
  (if (< n 2)
      n
      (+ (fibonacci (- n 1)) (fibonacci (- n 2)))))

; llamadas-de-fibonacci: cuántas veces se llama a fibonacci para
; calcular (fibonacci n), contando la primera. Un caso base es una
; llamada; las demás son una más las de sus dos subproblemas.
; firma: natural -> natural
(define (llamadas-de-fibonacci n)
  (if (< n 2)
      1
      (+ 1 (llamadas-de-fibonacci (- n 1)) (llamadas-de-fibonacci (- n 2)))))

(fibonacci 4)                                  ; ⇒ 3
(llamadas-de-fibonacci 4)                      ; ⇒ 9
(map llamadas-de-fibonacci '(0 1 2 3 4 5 6 7 8 9 10)) ; ⇒ (1 1 3 5 9 15 25 41 67 109 177)
(map fibonacci '(1 2 3 4 5 6 7 8 9 10 11))     ; ⇒ (1 1 2 3 5 8 13 21 34 55 89)

; Las llamadas para n son el doble del Fibonacci de n + 1, menos 1.
; fibonacci-de-cola, de la sección 3.7, calcula ese número enseguida.
; firma: natural natural natural -> natural
(define (fibonacci-desde a b faltan)
  (if (= faltan 0)
      a
      (fibonacci-desde b (+ a b) (- faltan 1))))

; firma: natural -> natural
(define (fibonacci-de-cola n)
  (fibonacci-desde 0 1 n))

(llamadas-de-fibonacci 20)                     ; ⇒ 21891
(- (* 2 (fibonacci-de-cola 21)) 1)             ; ⇒ 21891
(fibonacci-de-cola 40)                         ; ⇒ 102334155
(- (* 2 (fibonacci-de-cola 41)) 1)             ; ⇒ 331160281

; La versión de cola hace una llamada a fibonacci-desde por paso, y una
; más, la que devuelve a: faltan + 1. La cuenta solo depende de faltan.
; firma: natural -> natural
(define (llamadas-de-fibonacci-desde faltan)
  (if (= faltan 0)
      1
      (+ 1 (llamadas-de-fibonacci-desde (- faltan 1)))))

(llamadas-de-fibonacci-desde 20)               ; ⇒ 21
(llamadas-de-fibonacci-desde 40)               ; ⇒ 41

; maneras-de-cubrir: de cuántas maneras se cubre un sendero de n metros
; con baldosas de 1 y de 2 metros. La primera baldosa mide 1 o 2, y lo
; que queda es un sendero de n - 1 o de n - 2 metros.
; firma: natural -> natural
(define (maneras-de-cubrir n)
  (if (< n 2)
      1
      (+ (maneras-de-cubrir (- n 1)) (maneras-de-cubrir (- n 2)))))

(map maneras-de-cubrir '(0 1 2 3 4 5 6))       ; ⇒ (1 1 2 3 5 8 13)
(= (maneras-de-cubrir 12) (fibonacci-de-cola 13)) ; ⇒ #t

; antepuesto-a-cada-una, del ejercicio 3-6-20: x delante de cada lista.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (if (null? listas)
      '()
      (cons (cons x (car listas)) (antepuesto-a-cada-una x (cdr listas)))))

; coberturas: las maneras mismas, cada una como la lista de las baldosas
; en orden. Tiene el mismo árbol de llamadas que maneras-de-cubrir: cada
; hoja del árbol es una cobertura.
; firma: natural -> (lista-de (lista-de natural))
(define (coberturas n)
  (cond ((= n 0) '(()))
        ((= n 1) '((1)))
        (else (append (antepuesto-a-cada-una 1 (coberturas (- n 1)))
                      (antepuesto-a-cada-una 2 (coberturas (- n 2)))))))

(coberturas 3)                                 ; ⇒ ((1 1 1) (1 2) (2 1))
(coberturas 4)                                 ; ⇒ ((1 1 1 1) (1 1 2) (1 2 1) (2 1 1) (2 2))
(length (coberturas 10))                       ; ⇒ 89
