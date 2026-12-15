; fuentes: ML-8.27, ROJ-P10, BB-ej-2.10, BB-ej-2.11, BB-3.17, BB-ej-3.3, TAPL-5.2.11
;;; propuesto
; par? llama a impar?, e impar? llama a par?, como en el ejemplo 1-8-par-impar:
; 0 es par, y n es par si n - 1 es impar. Escribir predicados-de-paridad,
; una lista de dos procedimientos: el primero dice si un natural es par y
; el segundo si es impar. Sin define, letrec ni let con nombre que se
; nombren a sí mismos, y sin even? ni odd?: la fábrica recibe la lista
; de los dos y se recibe a sí misma, como la del largo.
;    ((car predicados-de-paridad) 10)           ; ⇒ #t
;    ((cadr predicados-de-paridad) 10)          ; ⇒ #f

; firma: (lista-de (natural -> booleano))
(define predicados-de-paridad
  ...)
;;; solucion
; La fábrica, aplicada a sí misma, devuelve la lista de los dos
; predicados. Cada uno, cuando necesita al otro, vuelve a armar la lista
; con (fabrica fabrica) y toma el que le hace falta. La autoaplicación
; está dentro de las lambda de n: Scheme la calcula solo cuando se llama
; a un predicado, y por eso termina.
; firma: (lista-de (natural -> booleano))
(define predicados-de-paridad
  ((lambda (fabrica) (fabrica fabrica))
   (lambda (fabrica)
     (list (lambda (n)
             (if (= n 0)
                 #t
                 ((cadr (fabrica fabrica)) (- n 1))))
           (lambda (n)
             (if (= n 0)
                 #f
                 ((car (fabrica fabrica)) (- n 1))))))))
;;; alternativa punto-fijo-de-dos
; Un combinador para dos funciones, como el teorema del punto fijo
; múltiple: z2 recibe dos fábricas, cada una de las cuales recibe los dos
; predicados, y devuelve la lista de los dos puntos fijos. Las llamadas
; al otro van demoradas por expansión η, como en z.
; firma: (lista-de (natural -> booleano))
(define predicados-de-paridad
  ((lambda (z2)
     (z2 (lambda (par?)
           (lambda (impar?)
             (lambda (n) (if (= n 0) #t (impar? (- n 1))))))
         (lambda (par?)
           (lambda (impar?)
             (lambda (n) (if (= n 0) #f (par? (- n 1))))))))
   (lambda (f g)
     ((lambda (h) (h h))
      (lambda (h)
        (list ((f (lambda (x) ((car (h h)) x)))
               (lambda (x) ((cadr (h h)) x)))
              ((g (lambda (x) ((car (h h)) x)))
               (lambda (x) ((cadr (h h)) x)))))))))
;;; alternativa con-selector
; Un solo procedimiento que recibe un selector, #t para par? y #f para
; impar?, y se recibe a sí mismo: dos funciones mutuamente recursivas se
; vuelven una función recursiva común, con un argumento más.
; firma: (lista-de (natural -> booleano))
(define predicados-de-paridad
  ((lambda (paridad)
     (list (lambda (n) (paridad paridad #t n))
           (lambda (n) (paridad paridad #f n))))
   (lambda (propio quiero-par? n)
     (if (= n 0)
         quiero-par?
         (propio propio (not quiero-par?) (- n 1))))))
;;; pruebas
(probar "0 es par"
        ((car predicados-de-paridad) 0)
        #t)
(probar "0 no es impar"
        ((cadr predicados-de-paridad) 0)
        #f)
(probar "7 es impar"
        ((cadr predicados-de-paridad) 7)
        #t)
(probar "10 es par y no es impar"
        (list ((car predicados-de-paridad) 10) ((cadr predicados-de-paridad) 10))
        '(#t #f))
(probar "los dos predicados de 0 a 5"
        (map (lambda (n) (list ((car predicados-de-paridad) n) ((cadr predicados-de-paridad) n)))
             '(0 1 2 3 4 5))
        '((#t #f) (#f #t) (#t #f) (#f #t) (#t #f) (#f #t)))
(probar "un natural grande"
        ((car predicados-de-paridad) 1001)
        #f)
