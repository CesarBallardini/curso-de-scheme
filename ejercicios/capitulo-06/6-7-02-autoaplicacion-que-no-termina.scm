; fuentes: TLS-9.125-9.144, ML-12.13, BB-ej-5.2, TAPL-5.2.9, PLLC-ej-autoaplicacion, MIC-ej-pasarse-a-si-misma
;;; contexto
(define eternidad
  (lambda (x) ((lambda (f) (f f)) (lambda (f) (f f)))))
(define fabrica-de-largo
  (lambda (largo)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 (largo (cdr l)))))))
(define combinador-y
  (lambda (f)
    ((lambda (x) (f (x x)))
     (lambda (x) (f (x x))))))
(define z
  (lambda (f)
    ((lambda (g) (g g))
     (lambda (g) (f (lambda (x) ((g g) x)))))))
;;; predecir
((fabrica-de-largo eternidad) '())               ; ⇒ 0
; La fábrica aplicada a eternidad es largo-hasta-0: con la lista vacía no llama a nadie.
((fabrica-de-largo eternidad) '(a))              ; ⇒ no-termina
; Con un elemento hace falta el largo del resto, y el que recibió la fábrica es eternidad.
((fabrica-de-largo (fabrica-de-largo eternidad)) '(a))   ; ⇒ 1
; Dos fábricas sirven hasta un elemento: el resto, vacío, lo mide (fabrica-de-largo eternidad).
((fabrica-de-largo (fabrica-de-largo eternidad)) '(a b)) ; ⇒ no-termina
; Para el segundo elemento haría falta una tercera fábrica: la torre se acaba en eternidad.
((fabrica-de-largo fabrica-de-largo) '())        ; ⇒ 0
; La fábrica recibió una fábrica en lugar de un largo, pero con la lista vacía no la usa.
((fabrica-de-largo fabrica-de-largo) '(a))       ; ⇒ error
; Para el resto, vacío, llama a fabrica-de-largo con '(), que devuelve una función: la fábrica de largo con largo ligado a '(). (+ 1 <una función>) es un error de tipo. Por eso, en el ejemplo, la fábrica que se recibe a sí misma llama a (fabrica fabrica) y no a fabrica.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    (lambda (l)
      (if (null? l) 0 (+ 1 ((fabrica eternidad) (cdr l)))))))
 '(a))                                           ; ⇒ 1
; (fabrica eternidad) es largo-hasta-0, que mide el resto vacío.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    (lambda (l)
      (if (null? l) 0 (+ 1 ((fabrica eternidad) (cdr l)))))))
 '(a b))                                         ; ⇒ no-termina
; El resto, (b), no está vacío, y largo-hasta-0 llama a eternidad.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    (lambda (l)
      (if (null? l) 0 (+ 1 ((fabrica fabrica) (cdr l)))))))
 '(a b c))                                       ; ⇒ 3
; Con (fabrica fabrica), cada resto se mide con el largo completo, armado de nuevo cuando hace falta.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    ((lambda (largo)
       (lambda (l)
         (if (null? l) 0 (+ 1 (largo (cdr l))))))
     (fabrica fabrica))))
 '())                                            ; ⇒ no-termina
; Ni siquiera con la lista vacía: el operador no termina de calcularse antes de recibirla. La fábrica aplicada a sí misma calcula primero su argumento, (fabrica fabrica), que es otra vez la fábrica aplicada a sí misma, y así para siempre. Cada vuelta deja una llamada pendiente, y Hoot se queda sin pila.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    ((lambda (largo)
       (lambda (l)
         (if (null? l) 0 (+ 1 (largo (cdr l))))))
     (lambda (x) ((fabrica fabrica) x)))))
 '(a b))                                         ; ⇒ 2
; La expansión η demora la autoaplicación: (lambda (x) ...) ya es un valor, y la fábrica se aplica a sí misma recién cuando hay que medir un resto.
(combinador-y fabrica-de-largo)                  ; ⇒ no-termina
; Es la traza de MacLennan (ejercicio 12.13): Y aplicado a la fábrica pasa a ((λx.(F (x x))) (λx.(F (x x)))), y el orden aplicativo calcula el argumento de F, (x x), que vuelve a dar lo mismo. No hace falta ninguna lista para que no termine.
(z fabrica-de-largo)                             ; ⇒ procedimiento
; Con Z, el argumento de la fábrica es una lambda, que ya es un valor: el resultado es el largo, un procedimiento.
((z fabrica-de-largo) '(a b c d))                ; ⇒ 4
; El largo de siempre, sin ningún define que se nombre a sí mismo.
((z (lambda (largo) (lambda (l) 0))) '(a b c))   ; ⇒ 0
; La fábrica no usa su parámetro: z le pasa la versión demorada, que nadie llama. La recursión solo ocurre si la fábrica llama a lo que recibe.
