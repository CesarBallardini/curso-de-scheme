; fuentes: C211-24-Lec4, C211-24-lab2, C211-24-Lec5, COMP210-S03-Lab01, PRE-4.1, L7-ej2, DP-ej-programar-por-numeros, DP-Q5.2-2
; La receta: 1. firma, 2. propósito, 3. ejemplos, 4. definición.

; firma: numero -> numero
; propósito: el cubo de x, x por x por x.
(define (cubo x)
  (* x x x))
(probar "el cubo de 2" (cubo 2) 8)
(probar "el cubo de 0" (cubo 0) 0)
(probar "el cubo de un negativo" (cubo -3) -27)
(probar "el cubo de una fracción" (cubo 1/2) 1/8)

; De una tabla de ejemplos a la fórmula. Fósforos para n cuadrados en fila:
;   n          1   2   3   4
;   fósforos   4   7  10  13
; Cada cuadrado nuevo agrega 3 fósforos, y el primero lleva uno más: 3n + 1.
; firma: numero -> numero
; propósito: los fósforos que hacen falta para n cuadrados en fila.
; precondición: n es un natural.
(define (fosforos n)
  (+ (* 3 n) 1))
(probar "un cuadrado" (fosforos 1) 4)
(probar "dos cuadrados" (fosforos 2) 7)
(probar "cuatro cuadrados" (fosforos 4) 13)
(probar "ningún cuadrado" (fosforos 0) 1)
(fosforos 10)                                  ; ⇒ 31

; Con la plantilla de una lista.
; firma: (lista-de a) -> (lista-de a)
; propósito: la lista con cada elemento repetido dos veces seguidas.
; termina: cada llamada recibe el cdr, una lista más corta.
(define (duplicados lista)
  (if (null? lista)
      '()
      (cons (car lista)
            (cons (car lista)
                  (duplicados (cdr lista))))))
(probar "la lista vacía" (duplicados '()) '())
(probar "un elemento" (duplicados '(sol)) '(sol sol))
(probar "tres elementos" (duplicados '(1 2 3)) '(1 1 2 2 3 3))

; Fuera del dominio: una versión que lo comprueba y devuelve #f.
; firma: numero -> numero o #f
; propósito: los fósforos para n cuadrados, o #f si n no es un natural.
(define (fosforos-verificados n)
  (if (and (integer? n) (>= n 0))
      (fosforos n)
      #f))
(fosforos-verificados 4)                       ; ⇒ 13
(fosforos-verificados -2)                      ; ⇒ #f
(fosforos-verificados 5/2)                     ; ⇒ #f
(fosforos 5/2)                                 ; ⇒ 17/2
