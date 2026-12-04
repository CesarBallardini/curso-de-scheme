; fuentes: CS2500-F17-Ex1-4, CS017-F07-HW4-2
;;; propuesto
; 1. Un comercio cobra precio * cantidad, con 10 % de descuento desde 5
;    unidades y 20 % desde 10. total-con-errores tiene dos errores. Para
;    cada uno, escribir una entrada (precio cantidad) en la que
;    total-con-errores da otro valor que el correcto, y escribir después
;    total-con-descuento, corregida.

(define (total-con-errores precio cantidad)
  (cond ((> cantidad 5) (* precio cantidad 9/10))
        ((>= cantidad 10) (* precio cantidad 8/10))
        (else (* precio cantidad))))

; Una entrada que delata el error del orden de las cláusulas.
(define entrada-que-delata-el-orden
  (list ... ...))
; Una entrada que delata el error del borde.
(define entrada-que-delata-el-borde
  (list ... ...))

; firma: numero numero -> numero
(define (total-con-descuento precio cantidad)
  ...)

; 2. regresiva-de-a-dos recibe n y devuelve la lista n, n - 2, n - 4, ...,
;    que termina en 1 o en 0; si n no es un natural, devuelve #f. La
;    versión de abajo tiene dos errores y no controla el dominio.
;    Cuidado: con un n impar no termina (usar Detener).
(define (regresiva-con-errores n)
  (if (= n 0)
      '()
      (cons n (regresiva-con-errores (- n 2)))))

; firma: a -> (lista-de numero) o #f
(define (regresiva-de-a-dos n)
  ...)
;;; solucion
(define (total-con-errores precio cantidad)
  (cond ((> cantidad 5) (* precio cantidad 9/10))
        ((>= cantidad 10) (* precio cantidad 8/10))
        (else (* precio cantidad))))

(define entrada-que-delata-el-orden
  (list 100 10))
(define entrada-que-delata-el-borde
  (list 100 5))

; firma: numero numero -> numero
; propósito: el total de cantidad unidades a precio cada una, con el descuento que corresponde.
(define (total-con-descuento precio cantidad)
  (cond ((>= cantidad 10) (* precio cantidad 8/10))
        ((>= cantidad 5) (* precio cantidad 9/10))
        (else (* precio cantidad))))

; firma: a -> (lista-de numero) o #f
; propósito: n, n - 2, ..., hasta 1 o 0; #f si n no es un natural.
(define (regresiva-de-a-dos n)
  (if (and (integer? n) (exact? n) (>= n 0))
      (regresiva n)
      #f))

; firma: numero -> (lista-de numero)
; precondición: n es un natural.
; termina: n baja de a dos y se detiene en 0 o en 1.
(define (regresiva n)
  (if (< n 2)
      (list n)
      (cons n (regresiva (- n 2)))))
;;; pruebas
(define (total-esperado precio cantidad)
  (cond ((>= cantidad 10) (* precio cantidad 8/10))
        ((>= cantidad 5) (* precio cantidad 9/10))
        (else (* precio cantidad))))
(define (total-equivocado precio cantidad)
  (cond ((> cantidad 5) (* precio cantidad 9/10))
        ((>= cantidad 10) (* precio cantidad 8/10))
        (else (* precio cantidad))))
(define (delata? entrada)
  (not (= (total-esperado (car entrada) (cadr entrada))
          (total-equivocado (car entrada) (cadr entrada)))))

(probar "la entrada del orden da otro valor con la versión con errores"
        (delata? entrada-que-delata-el-orden)
        #t)
(probar "la entrada del orden tiene 10 unidades o más"
        (>= (cadr entrada-que-delata-el-orden) 10)
        #t)
(probar "la entrada del borde da otro valor con la versión con errores"
        (delata? entrada-que-delata-el-borde)
        #t)
(probar "la entrada del borde tiene justo 5 unidades"
        (= (cadr entrada-que-delata-el-borde) 5)
        #t)
(probar "sin descuento" (total-con-descuento 100 4) 400)
(probar "10 % con 5 unidades" (total-con-descuento 100 5) 450)
(probar "10 % con 9 unidades" (total-con-descuento 100 9) 810)
(probar "20 % con 10 unidades" (total-con-descuento 100 10) 800)
(probar "20 % con 12 unidades" (total-con-descuento 50 12) 480)
(probar "(regresiva-de-a-dos 6)" (regresiva-de-a-dos 6) '(6 4 2 0))
(probar "(regresiva-de-a-dos 7)" (regresiva-de-a-dos 7) '(7 5 3 1))
(probar "(regresiva-de-a-dos 0)" (regresiva-de-a-dos 0) '(0))
(probar "(regresiva-de-a-dos 1)" (regresiva-de-a-dos 1) '(1))
(probar "un negativo" (regresiva-de-a-dos -4) #f)
(probar "una fracción" (regresiva-de-a-dos 7/2) #f)
(probar "una cadena" (regresiva-de-a-dos "6") #f)
