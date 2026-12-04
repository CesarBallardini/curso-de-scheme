; fuentes: PY-fa22-disc11.if-program
;;; propuesto
; Tres expresiones, guardadas como datos:
(define condicion '(>= nota 6))
(define si-verdadero "aprobado")
(define si-falso "recupera")

; 1. Ligar a programa-if la expresión if armada con las tres:
;    (if (>= nota 6) "aprobado" "recupera"). Primero con list, después
;    con cuasicita.
(define programa-if-con-list ...)
(define programa-if-con-cuasicita ...)

; 2. Ligar a programa-invertido la expresión equivalente que niega la
;    condición con not e intercambia las ramas:
;    (if (not (>= nota 6)) "recupera" "aprobado").
(define programa-invertido ...)

; Las expresiones usan los tres nombres de arriba: tienen que seguir
; valiendo si se cambian sus valores.
;;; solucion
(define condicion '(>= nota 6))
(define si-verdadero "aprobado")
(define si-falso "recupera")

(define programa-if-con-list (list 'if condicion si-verdadero si-falso))
(define programa-if-con-cuasicita `(if ,condicion ,si-verdadero ,si-falso))

(define programa-invertido `(if (not ,condicion) ,si-falso ,si-verdadero))
;;; alternativa todo-con-list
(define condicion '(>= nota 6))
(define si-verdadero "aprobado")
(define si-falso "recupera")

(define programa-if-con-list (list 'if condicion si-verdadero si-falso))
(define programa-if-con-cuasicita `(if ,condicion ,si-verdadero ,si-falso))

(define programa-invertido (list 'if (list 'not condicion) si-falso si-verdadero))
;;; pruebas
(probar "1: con list, la expresión if" programa-if-con-list (list 'if condicion si-verdadero si-falso))
(probar "1: con cuasicita, la expresión if" programa-if-con-cuasicita (list 'if condicion si-verdadero si-falso))
(probar "1: el primer elemento es el símbolo if" (car programa-if-con-cuasicita) 'if)
(probar "2: la expresión invertida" programa-invertido (list 'if (list 'not condicion) si-falso si-verdadero))
(probar "2: la condición negada tiene dos elementos" (length (cadr programa-invertido)) 2)
