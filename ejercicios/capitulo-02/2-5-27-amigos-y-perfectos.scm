; fuentes: UCO13-P3-E8, FRSF-ejemplos-perfecto
;;; propuesto
; 1. suma-de-divisores-hasta: la suma de los divisores de n que están entre
;    1 y d, con la plantilla de un natural sobre d.
; 2. suma-de-divisores: la suma de los divisores propios de n (los menores
;    que n), con la anterior.
; 3. amigos?: dos números son amigos si cada uno es la suma de los
;    divisores propios del otro, como 220 y 284.
; 4. perfecto?: un número es perfecto si es igual a la suma de sus
;    divisores propios, como 6 = 1 + 2 + 3. Por composición: es amigo de
;    sí mismo.
; (suma-de-divisores 220) ; ⇒ 284

; firma: numero numero -> numero
(define (suma-de-divisores-hasta n d)
  ...)

; firma: numero -> numero
(define (suma-de-divisores n)
  ...)

; firma: numero numero -> booleano
(define (amigos? a b)
  ...)

; firma: numero -> booleano
(define (perfecto? n)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (suma-de-divisores-hasta n d)
  (cond ((zero? d) 0)
        ((= (remainder n d) 0) (+ d (suma-de-divisores-hasta n (- d 1))))
        (else (suma-de-divisores-hasta n (- d 1)))))

; firma: numero -> numero
(define (suma-de-divisores n)
  (suma-de-divisores-hasta n (- n 1)))

; firma: numero numero -> booleano
(define (amigos? a b)
  (and (= (suma-de-divisores a) b)
       (= (suma-de-divisores b) a)))

; firma: numero -> booleano
(define (perfecto? n)
  (amigos? n n))
;;; pruebas
(probar "(suma-de-divisores 220)" (suma-de-divisores 220) 284)
(probar "(suma-de-divisores 284)" (suma-de-divisores 284) 220)
(probar "un primo" (suma-de-divisores 13) 1)
(probar "(suma-de-divisores 1)" (suma-de-divisores 1) 0)
(probar "(suma-de-divisores-hasta 12 4)" (suma-de-divisores-hasta 12 4) 10)
(probar "(amigos? 220 284)" (amigos? 220 284) #t)
(probar "(amigos? 1184 1210)" (amigos? 1184 1210) #t)
(probar "(amigos? 220 221)" (amigos? 220 221) #f)
(probar "(perfecto? 6)" (perfecto? 6) #t)
(probar "(perfecto? 28)" (perfecto? 28) #t)
(probar "(perfecto? 496)" (perfecto? 496) #t)
(probar "(perfecto? 12)" (perfecto? 12) #f)
(probar "(perfecto? 1)" (perfecto? 1) #f)
