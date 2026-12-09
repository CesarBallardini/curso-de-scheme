; fuentes: ML-7.69
;;; contexto
; La sucesión de Fibonacci del ejemplo 6-2-una-sola-vez, con
; procedimientos sin argumentos en lugar de promesas.
(define (sumar-sin-memoria a b)
  (cons (+ (car a) (car b))
        (lambda () (sumar-sin-memoria ((cdr a)) ((cdr b))))))
(define fibonacci-sin-memoria
  (cons 0 (lambda ()
            (cons 1 (lambda ()
                      (sumar-sin-memoria fibonacci-sin-memoria
                                         ((cdr fibonacci-sin-memoria))))))))
(define (elemento-sin-memoria s n)
  (if (= n 0)
      (car s)
      (elemento-sin-memoria ((cdr s)) (- n 1))))
;;; predecir
(elemento-sin-memoria fibonacci-sin-memoria 6) ; ⇒ 8
; 0, 1, 1, 2, 3, 5, 8: el elemento 6, contando desde 0.
(car ((cdr fibonacci-sin-memoria)))     ; ⇒ 1
; Llamar al procedimiento del cdr del par 0 produce el par 1, cuyo car es 1. No hace ninguna suma.
;;; escribir
; ? Las sumas que hace producir el par 2.
1
; El par 2 sale de llamar al procedimiento del cdr del par 1, que hace (sumar-sin-memoria fibonacci-sin-memoria ((cdr fibonacci-sin-memoria))). Producir el par 1 no suma nada, y sumar-sin-memoria hace una suma para su car.
; ? Las sumas que hace producir el par 3.
2
; El procedimiento del cdr del par 2 recuerda a = el par 0 y b = el par 1. Llama a ((cdr a)), que produce de nuevo el par 1 (0 sumas), y a ((cdr b)), que produce de nuevo el par 2 (1 suma); y suma una vez: 0 + 1 + 1.
; ? Las sumas que hace producir el par 4.
4
; Desde el par 3 en adelante, producir el par k produce desde cero los pares k - 2 y k - 1, y suma una vez: 1 + 2 + 1.
; ? Las sumas que hace producir el par 5.
7
; 2 + 4 + 1.
; ? Las sumas que hace producir el par 6.
12
; 4 + 7 + 1. Sumando uno a cada cuenta salen 2, 3, 5, 8, 13: los números de Fibonacci. El costo crece como la sucesión que calcula.
; ? Las sumas que hace producir el par 10.
88
; Siguiendo la cuenta: 20, 33, 54, 88. Uno menos que 89, el elemento 11 de la sucesión.
; ? Las sumas que hace (elemento-sin-memoria fibonacci-sin-memoria 6), que produce los pares 1 a 6, uno tras otro.
26
; Cada paso del recorrido produce el par siguiente desde cero: 0 + 1 + 2 + 4 + 7 + 12.
; ? Las sumas que hace pedir el elemento 6 con promesas, la primera vez, como en (elemento fibonacci 6) del ejemplo.
5
; Cada par de la posición 2 en adelante se arma una sola vez, con una suma: los pares 2 a 6. Cuando un par pide los anteriores, sus promesas ya están cumplidas.
; ? Las sumas que hace pedir el elemento 6 con promesas por segunda vez.
0
; Todas las promesas que el recorrido fuerza ya guardan su valor.
