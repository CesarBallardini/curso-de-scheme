; fuentes: CA-2.21
; Una imagen de texto es una lista de renglones, y su altura es su largo.
; Demostrar:
;   A. sin inducción, que apilar una imagen sobre sí misma duplica su
;      altura: (largo (apilada-sobre-si-misma imagen)) = (* 2 (largo imagen));
;   B. por inducción sobre n, que apilarla así n veces la hace 2ⁿ veces más
;      alta: (largo (apilada-n-veces imagen n)) = (* (expt 2 n) (largo imagen));
;   C. por inducción sobre n, la forma cerrada de x(n) = 2 x(n − 1) + c:
;      (termino-de-recurrencia x0 c n) = (- (* (expt 2 n) (+ x0 c)) c).
;;; contexto
; apilada, del ejemplo 5-5-colchas: una imagen encima de otra del mismo
; ancho. largo, de la sección 3.1.
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; apilada-sobre-si-misma: la imagen, encima de una copia de sí misma.
; firma: imagen -> imagen
(define (apilada-sobre-si-misma imagen)
  (apilada imagen imagen))

; apilada-n-veces: la imagen apilada sobre sí misma, y el resultado sobre
; sí mismo, n veces.
; firma: imagen natural -> imagen
(define (apilada-n-veces imagen n)
  (if (= n 0)
      imagen
      (apilada-sobre-si-misma (apilada-n-veces imagen (- n 1)))))

; termino-de-recurrencia: el término n de la sucesión que empieza en x0 y
; en la que cada término es el doble del anterior más c.
; firma: numero numero natural -> numero
(define (termino-de-recurrencia x0 c n)
  (if (= n 0)
      x0
      (+ (* 2 (termino-de-recurrencia x0 c (- n 1))) c)))

; Los testigos de las filas «escribir».
(define imagen '("#.#" ".#." "#.#"))
(define n 3)
(define x0 5)
(define c 3)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; A, sin inducción, para una imagen cualquiera. Elegir lo que justifica
; cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de apilada, definición de largo, definición de apilada-sobre-si-misma, definición de apilada-n-veces, definición de termino-de-recurrencia, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (apilada-sobre-si-misma imagen)) = (largo (apilada imagen imagen))" ; ⇒ definición de apilada-sobre-si-misma
; El cuerpo de apilada-sobre-si-misma, con su argumento.
"(largo (apilada imagen imagen)) = (largo (append imagen imagen))"       ; ⇒ definición de apilada
; El cuerpo de apilada: apilar es concatenar las listas de renglones.
"(largo (apilada imagen imagen)) = (* (largo imagen) (largo imagen))"   ; ⇒ no vale
; Apilar suma las alturas, no las multiplica: con la imagen del contexto, de 3 renglones, 6 y no 9. Con una de 2 renglones, 2 + 2 y 2 · 2 coinciden por casualidad: por eso el testigo tiene 3.
"(largo (append imagen imagen)) = (+ (largo imagen) (largo imagen))"     ; ⇒ propiedad ya probada
; El largo de una concatenación es la suma de los largos: el ★ 6-8-01, con append, que es la concatenada de la sección 3.3.
"(+ (largo imagen) (largo imagen)) = (* 2 (largo imagen))"               ; ⇒ aritmética
; Un número más sí mismo es su doble.
;;; clasificar
; B, paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (largo (apilada-n-veces imagen (- n 1))) = (* (expt 2 (- n 1)) (largo imagen)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de apilada, definición de largo, definición de apilada-sobre-si-misma, definición de apilada-n-veces, definición de termino-de-recurrencia, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(largo (apilada-n-veces imagen n)) = (largo (apilada-sobre-si-misma (apilada-n-veces imagen (- n 1))))" ; ⇒ definición de apilada-n-veces
; La segunda rama del if, porque n no es 0.
"(largo (apilada-sobre-si-misma (apilada-n-veces imagen (- n 1)))) = (* 2 (largo (apilada-n-veces imagen (- n 1))))" ; ⇒ propiedad ya probada
; A, la tabla anterior, con (apilada-n-veces imagen (- n 1)) en el lugar de imagen: A vale para cualquier imagen.
"(* 2 (largo (apilada-n-veces imagen (- n 1)))) = (* 2 (* (expt 2 (- n 1)) (largo imagen)))" ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por lo que la hipótesis dice que vale.
"(* 2 (* (expt 2 (- n 1)) (largo imagen))) = (* (expt 2 n) (largo imagen))" ; ⇒ aritmética
; 2 · 2ⁿ⁻¹ es 2ⁿ.
"(largo (apilada-n-veces imagen n)) = (* 2 n (largo imagen))"            ; ⇒ no vale
; Cada apilada duplica lo que ya hay, no suma una copia de la original: la altura crece como 2ⁿ, no como 2n. Con n = 3 y 3 renglones, 24 y no 18.
;;; clasificar
; C, caso base: n = 0. Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de apilada, definición de largo, definición de apilada-sobre-si-misma, definición de apilada-n-veces, definición de termino-de-recurrencia, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(termino-de-recurrencia x0 c 0) = x0"                                   ; ⇒ definición de termino-de-recurrencia
; La primera rama del if: el término 0 es el inicial.
"(termino-de-recurrencia x0 c 0) = (+ x0 c)"                             ; ⇒ no vale
; El término 0 no suma c: c se suma en cada paso, y con n = 0 no hay ninguno.
"x0 = (- (* (expt 2 0) (+ x0 c)) c)"                                     ; ⇒ aritmética
; 2⁰ es 1, y x0 + c − c es x0.
;;; clasificar
; C, paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (termino-de-recurrencia x0 c (- n 1)) = (- (* (expt 2 (- n 1)) (+ x0 c)) c).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de apilada, definición de largo, definición de apilada-sobre-si-misma, definición de apilada-n-veces, definición de termino-de-recurrencia, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(termino-de-recurrencia x0 c n) = (+ (* 2 (termino-de-recurrencia x0 c (- n 1))) c)" ; ⇒ definición de termino-de-recurrencia
; La segunda rama del if.
"(+ (* 2 (termino-de-recurrencia x0 c (- n 1))) c) = (+ (* 2 (- (* (expt 2 (- n 1)) (+ x0 c)) c)) c)" ; ⇒ hipótesis inductiva
; El término n − 1, reemplazado por su forma cerrada.
"(+ (* 2 (- (* (expt 2 (- n 1)) (+ x0 c)) c)) c) = (+ (- (* (expt 2 n) (+ x0 c)) c) c)" ; ⇒ no vale
; El 2 multiplica toda la resta, también el c: 2(A − c) es 2A − 2c, no 2A − c. Con los testigos, 64 y no 61.
"(+ (* 2 (- (* (expt 2 (- n 1)) (+ x0 c)) c)) c) = (+ (- (* (expt 2 n) (+ x0 c)) (* 2 c)) c)" ; ⇒ aritmética
; Se distribuye el 2, y 2 · 2ⁿ⁻¹ es 2ⁿ.
"(+ (- (* (expt 2 n) (+ x0 c)) (* 2 c)) c) = (- (* (expt 2 n) (+ x0 c)) c)" ; ⇒ aritmética
; −2c + c es −c.
;;; escribir
; Con los testigos del contexto: imagen es ("#.#" ".#." "#.#"), n = 3, x0 = 5
; y c = 3.
; ? La altura de (apilada-n-veces imagen n), escrita con expt y la altura
;   de imagen.
(* (expt 2 n) (largo imagen))
; 2³ · 3 = 24 renglones. Una respuesta con (* 2 n (largo imagen)) da 18.
; ? Lo que queda de (+ (* 2 (termino-de-recurrencia x0 c (- n 1))) c)
;   después de aplicar la hipótesis inductiva de C.
(+ (* 2 (- (* (expt 2 (- n 1)) (+ x0 c)) c)) c)
; El término 2 es 4 · 8 − 3 = 29, y el 3 es 2 · 29 + 3 = 61, que es 8 · 8 − 3.
; ? La cantidad de marcas de una regla de nivel n, del ejercicio 3-10-21,
;   escrita con termino-de-recurrencia.
(termino-de-recurrencia 0 1 n)
; La regla de nivel 0 no tiene marcas, y cada nivel duplica las del anterior y agrega la del medio: x0 = 0 y c = 1. La forma cerrada da 2ⁿ · 1 − 1 = 7.
; ? La altura de (apilada-n-veces imagen n), escrita con
;   termino-de-recurrencia.
(termino-de-recurrencia (largo imagen) 0 n)
; La altura empieza en la de la imagen y se duplica en cada paso, sin sumar nada: x0 es 3 y c es 0. La forma cerrada da 2ⁿ · 3 − 0 = 24, la de B.
;;; predecir
; B, con la imagen del contexto y n de 0 a 10.
(vale-hasta? (lambda (k) (= (largo (apilada-n-veces imagen k)) (* (expt 2 k) (largo imagen)))) 10) ; ⇒ #t
; Once casos; con n = 10 la imagen ya tiene 3072 renglones. La demostración vale para todo n y toda imagen.
; C, con los testigos y n de 0 a 100, y con n = 10 y cada x0 y c de -5 a 5.
(vale-hasta? (lambda (k) (= (termino-de-recurrencia x0 c k) (- (* (expt 2 k) (+ x0 c)) c))) 100) ; ⇒ #t
; Ciento un términos, con enteros exactos de hasta 32 cifras.
(vale-hasta? (lambda (i) (vale-hasta? (lambda (j) (= (termino-de-recurrencia (- i 5) (- j 5) 10) (- (* (expt 2 10) (+ (- i 5) (- j 5))) (- j 5)))) 10)) 10) ; ⇒ #t
; Ciento veintiún pares de x0 y c, negativos incluidos: probar con muchos datos no reemplaza la demostración, que vale para cualquier número.
