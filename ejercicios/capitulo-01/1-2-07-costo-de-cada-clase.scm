; fuentes: CS2500-S23-HW1-1
;;; propuesto
; Los gastos de un cuatrimestre, en pesos.
(define arancel 1200000)
(define alojamiento 450000)
(define comida 300000)
(define otros-gastos 50000)
; Cada materia tiene 32 clases en el cuatrimestre, y se cursan 5.
(define clases-por-materia 32)
(define materias 5)

; Parte A. Cuánto cuesta cada clase a la que se asiste.
(define costo-por-clase ...)

; Parte B. Cuánto costaría cada clase si se cursaran 4 materias.
(define costo-con-cuatro-materias ...)
;;; solucion
(define arancel 1200000)
(define alojamiento 450000)
(define comida 300000)
(define otros-gastos 50000)
(define clases-por-materia 32)
(define materias 5)

(define costo-por-clase
  (/ (+ arancel alojamiento comida otros-gastos)
     (* clases-por-materia materias)))

(define costo-con-cuatro-materias
  (/ (+ arancel alojamiento comida otros-gastos)
     (* clases-por-materia 4)))
;;; alternativa por-pasos
(define arancel 1200000)
(define alojamiento 450000)
(define comida 300000)
(define otros-gastos 50000)
(define clases-por-materia 32)
(define materias 5)

(define gasto-total (+ arancel alojamiento comida otros-gastos))
(define costo-por-clase (/ gasto-total (* clases-por-materia materias)))
(define costo-con-cuatro-materias (/ gasto-total (* clases-por-materia 4)))
;;; pruebas
(probar "A: costo-por-clase es un número" (number? costo-por-clase) #t)
(probar "A: reparte todos los gastos entre todas las clases"
        (= costo-por-clase
           (/ (+ arancel alojamiento comida otros-gastos)
              (* clases-por-materia materias)))
        #t)
(probar "B: con 4 materias, cada clase cuesta más" (> costo-con-cuatro-materias costo-por-clase) #t)
(probar "B: reparte los gastos entre las clases de 4 materias"
        (= costo-con-cuatro-materias
           (/ (+ arancel alojamiento comida otros-gastos)
              (* clases-por-materia 4)))
        #t)
