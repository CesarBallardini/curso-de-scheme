; fuentes: TLS-Y, L26-ej8, L26-ej9, L26-ej10, ML-8-ej11, ML-12-ej3, ROJ-4-Y, BB-2.12, BB-3.11, BB-4.24, TAPL-5.2-fix, DP-Q4.2-3, PLLC-ej-sacar-autoaplicacion, PLLC-ej-combinador-y, PLLC-ej-yv, PLLC-ej-normalizacion, PLLC-ej-fix, MIC-ej-reduccion-eta, MIC-ej-orden-aplicativo, MIC-ej-funcion-recursiva, MIC-ej-lambda-en-ml
; El largo que se recibe a sí mismo, del ejemplo 6-7-largo-sin-nombre,
; con la autoaplicación (fabrica fabrica) demorada en una lambda de un
; argumento: (lambda (x) ((fabrica fabrica) x)) hace lo mismo que
; (fabrica fabrica) cuando se la llama, pero ya es un valor. Es la
; expansión η. La lambda de largo, adentro, tiene la forma de siempre.
; firma: (lista-de a) -> natural
(define largo-demorado
  ((lambda (fabrica) (fabrica fabrica))
   (lambda (fabrica)
     ((lambda (largo)
        (lambda (l)
          (if (null? l)
              0
              (+ 1 (largo (cdr l))))))
      (lambda (x) ((fabrica fabrica) x))))))

(largo-demorado '(sol luna estrella))          ; ⇒ 3

; La lambda de largo es la fábrica del ejemplo anterior. Sacada como
; parámetro f, queda el combinador z: recibe una fábrica y devuelve la
; función recursiva que esa fábrica describe.
; firma: ((a -> b) -> (a -> b)) -> (a -> b)
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))

; firma: ((lista-de a) -> natural) -> ((lista-de a) -> natural)
(define fabrica-de-largo
  (lambda (largo)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 (largo (cdr l)))))))

((z fabrica-de-largo) '(sol luna estrella))    ; ⇒ 3

; Sirve con cualquier fábrica. El funcional del factorial recibe «el
; factorial» y lo usa para el caso recursivo.
; firma: (natural -> natural) -> (natural -> natural)
(define funcional-del-factorial
  (lambda (fact)
    (lambda (n)
      (if (= n 0)
          1
          (* n (fact (- n 1)))))))

; firma: natural -> natural
(define factorial
  (z funcional-del-factorial))

(factorial 5)                                  ; ⇒ 120
(map factorial '(0 1 2 3 4 5 6))               ; ⇒ (1 1 2 6 24 120 720)

; El factorial es un punto fijo del funcional: el funcional aplicado al
; factorial da otra vez el factorial.
((funcional-del-factorial factorial) 6)        ; ⇒ 720
; Otra función no lo es: el funcional aplicado a la que siempre da 1
; calcula n · 1.
((funcional-del-factorial (lambda (n) 1)) 6)   ; ⇒ 6

; z da funciones de un argumento. Una de dos argumentos se currifica: la
; potencia recibe la base y devuelve la función del exponente.
; firma: numero -> (natural -> numero)
(define potencia
  (z (lambda (pot)
       (lambda (b)
         (lambda (e)
           (if (= e 0)
               1
               (* b ((pot b) (- e 1)))))))))

((potencia 2) 10)                              ; ⇒ 1024

; Y y Z como términos, en la notación de la cátedra:
; Y = λf.(λx.(f (x x)) λx.(f (x x)))
; Z = λf.(λx.(f λv.((x x) v)) λx.(f λv.((x x) v)))
'(λ f ((λ x (f (x x))) (λ x (f (x x)))))       ; ⇒ (λ f ((λ x (f (x x))) (λ x (f (x x)))))
'(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v))))))   ; ⇒ (λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v))))))
