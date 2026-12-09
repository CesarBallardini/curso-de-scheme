; fuentes: TFP-ej-bucle
;;; contexto
; Una definición que parece una ecuación: el valor en n es uno más que el
; valor en n.
(define (mayor-que-si-misma n)
  (+ (mayor-que-si-misma n) 1))
;;; predecir
mayor-que-si-misma                         ; ⇒ procedimiento
; Definirla no calcula nada: el nombre vale un procedimiento, como cualquier otro.
(mayor-que-si-misma 0)                     ; ⇒ no-termina
; Para sumar 1 hace falta el valor de (mayor-que-si-misma 0), que pide otra vez lo mismo, con un + más pendiente en cada vuelta.
((lambda (f) 0) mayor-que-si-misma)        ; ⇒ 0
; El argumento es el procedimiento, que tiene valor; nadie lo aplica.
;;; clasificar
; Cada frase es un paso de un razonamiento sobre mayor-que-si-misma.
; ¿Vale, o no vale?
; opciones: vale, no vale
"(mayor-que-si-misma 0) = (+ (mayor-que-si-misma 0) 1), por la definición." ; ⇒ vale
; Es la regla de aplicación del modelo de sustitución: el cuerpo, con 0 en lugar de n.
"Restando (mayor-que-si-misma 0) de los dos lados, queda 0 = 1."             ; ⇒ no vale
; Restar de los dos lados vale para números, y (mayor-que-si-misma 0) no es un número: no tiene valor. Es ⊥.
"(mayor-que-si-misma 0) es ⊥, y ⊥ + 1 también es ⊥: la ecuación dice ⊥ = ⊥." ; ⇒ vale
; La suma es estricta: con un argumento sin valor, no tiene valor. Con ⊥ la ecuación se cumple, sin contradicción.
"En Scheme, (* 0 (mayor-que-si-misma 5)) vale 0, porque cero por cualquier número es cero." ; ⇒ no vale
; * es un procedimiento, estricto: calcula su segundo argumento antes de multiplicar, y ese cálculo no termina.
"En orden normal, ((lambda (x) 0) (mayor-que-si-misma 5)) vale 0."           ; ⇒ vale
; El cuerpo no usa x, y el argumento no se calcula nunca.
