; fuentes: FRBA-G1-E12
;;; propuesto
; cuadrado-perfecto? responde si un natural es el cuadrado de otro natural,
; sin sqrt ni números inexactos. Los cuadrados son sumas de impares
; consecutivos: 1 + 3 = 4, 1 + 3 + 5 = 9. Usar un auxiliar de dos
; parámetros: el siguiente impar y la suma de los impares ya sumados.
; (cuadrado-perfecto? 49) ; ⇒ #t
(define (sumando-desde impar suma n)
  ...)
(define (cuadrado-perfecto? n)
  ...)
;;; solucion
(define (sumando-desde impar suma n)
  (cond ((= suma n) #t)
        ((> suma n) #f)
        (else (sumando-desde (+ impar 2) (+ suma impar) n))))
(define (cuadrado-perfecto? n)
  (sumando-desde 1 0 n))
;;; alternativa con-let-con-nombre
(define (cuadrado-perfecto? n)
  (let probar ((impar 1) (suma 0))
    (cond ((= suma n) #t)
          ((> suma n) #f)
          (else (probar (+ impar 2) (+ suma impar))))))
;;; pruebas
(probar "(cuadrado-perfecto? 49)" (cuadrado-perfecto? 49) #t)
(probar "(cuadrado-perfecto? 50)" (cuadrado-perfecto? 50) #f)
(probar "(cuadrado-perfecto? 0)" (cuadrado-perfecto? 0) #t)
(probar "(cuadrado-perfecto? 1)" (cuadrado-perfecto? 1) #t)
(probar "(cuadrado-perfecto? 2)" (cuadrado-perfecto? 2) #f)
(probar "(cuadrado-perfecto? 10000)" (cuadrado-perfecto? 10000) #t)
(probar "(cuadrado-perfecto? 9999)" (cuadrado-perfecto? 9999) #f)
