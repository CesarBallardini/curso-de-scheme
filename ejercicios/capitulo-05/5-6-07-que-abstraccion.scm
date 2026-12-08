; fuentes: CS2500-S23-Lab9-4, CS3-fa91-mt2-P1, CS3-sp92-f-P3a, CS3-sp92-f-P3b
;;; contexto
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define fechas '((marzo 2) (abril 1) (junio 2)))
(define mezcla '(a (1 2) () (b) "c" (d . e) (3) (f g)))
;;; clasificar
; Para cada tarea, la abstracción que la hace sola, con la función
; adecuada como argumento. ninguna: no hay una lista que recorrer
; elemento por elemento.
; opciones: map, filtrar, plegar, ninguna
"Los precios de una lista, cada uno con el 21 % agregado" ; ⇒ map
; Un resultado por elemento, en el mismo orden: map con (lambda (p) (* p 121/100)).
"Los alumnos de una lista que aprobaron"       ; ⇒ filtrar
; Algunos elementos quedan, sin cambiar, en su orden.
"El total de una factura: la suma de sus importes" ; ⇒ plegar
; Todos los elementos se juntan en un solo valor.
"El largo de cada palabra de una lista"        ; ⇒ map
; Una lista de números, del mismo largo que la de palabras.
"Las temperaturas bajo cero de una lista"      ; ⇒ filtrar
"La palabra más larga de una lista no vacía"   ; ⇒ plegar
; Un solo valor a partir de todos: un plegado sin valor inicial, con el primero de partida.
"Si todas las notas de una lista pasan de 4"   ; ⇒ plegar
; Un solo booleano: es todos?, que en la sección se escribe con un plegado y and.
"La lista de los enteros de 1 a n, dado n"     ; ⇒ ninguna
; El dato es un número, no una lista: hay que generar la lista, como intervalo de la sección 3.6.
"Los elementos de una lista en el orden inverso" ; ⇒ plegar
; El resultado es una lista, pero cada elemento cambia de lugar: ni map ni filtrar lo hacen. Un plegado por la izquierda con cons, sí.
"Las cifras de un número natural"              ; ⇒ ninguna
; Tampoco hay lista: las cifras salen de dividir por 10.
;;; clasificar
; Cada fila muestra cómo se desarma una llamada (H even? '(1 2 3)), o una
; con un plegado, en las cuentas que hace. ¿Qué abstracción la produce?
; ninguna: no es ninguna de las tres.
; opciones: map, filtrar, plegar, ninguna
"(list (even? 1) (even? 2) (even? 3))"         ; ⇒ map
; Una respuesta por elemento: (#f #t #f).
"(append (if (even? 1) (list 1) '()) (if (even? 2) (list 2) '()) (if (even? 3) (list 3) '()))" ; ⇒ filtrar
; Cada elemento aporta una lista de uno, si cumple, o la vacía: queda (2).
"(+ 1 (+ 2 (+ 3 0)))"                          ; ⇒ plegar
; Es (plegar-derecha + 0 '(1 2 3)): las sumas anidadas hacia la derecha, con el 0 al final.
"(cond ((even? 1) 1) ((even? 2) 2) ((even? 3) 3) (else #f))" ; ⇒ ninguna
; Se detiene en el primero que cumple: es primero-que-cumple, de la sección 5.4. No arma una lista ni junta todos los elementos.
"(+ (if (even? 1) 1 0) (+ (if (even? 2) 1 0) (+ (if (even? 3) 1 0) 0)))" ; ⇒ plegar
; Cada elemento suma 1 si cumple, y el resto, lo que dio el resto: cuenta los pares con un plegado.
"(list (if (even? 1) 1 #f) (if (even? 2) 2 #f) (if (even? 3) 3 #f))" ; ⇒ map
; Un valor por elemento, aunque el valor dependa de una pregunta: map con una lambda que pregunta.
;;; clasificar
; Un plegado con even?, que recibe un solo argumento, termina en un
; error. Antes, ¿en qué cuentas se desarma?
; opciones: (even? 1 (even? 2 (even? 3 #t))), (even? (even? (even? #t 1) 2) 3), (and (even? 1) (even? 2) (even? 3) #t), (list (even? 1) (even? 2) (even? 3))
"(plegar-derecha even? #t '(1 2 3))"           ; ⇒ (even? 1 (even? 2 (even? 3 #t)))
; Como cualquier plegado por la derecha: f entre cada elemento y el resultado del resto. La primera cuenta que se intenta, (even? 3 #t), ya da el error.
"(plegar-izquierda even? #t '(1 2 3))"         ; ⇒ (even? (even? (even? #t 1) 2) 3)
; Por la izquierda, el valor inicial va adentro de todo, a la izquierda. Aquí la primera cuenta es (even? #t 1).
;;; escribir
; ? Completar los dos huecos de (___ + 0 (___ cadr fechas)) para que dé
;   5, la suma de los días de fechas.
(plegar-derecha + 0 (map cadr fechas))
; map toma el segundo de cada fecha, (2 1 2), y el plegado los suma.
; ? Completar el hueco de (length (___ pair? mezcla)) para que dé 5: la
;   cantidad de elementos de mezcla que no son átomos.
(length (filtrar pair? mezcla))
; Los pares de mezcla son (1 2), (b), (d . e), (3) y (f g). La lista vacía es un átomo: no es un par.
; ? La misma cantidad, 5, con un solo plegado y sin length.
(plegar-derecha (lambda (x n) (if (pair? x) (+ n 1) n)) 0 mezcla)
; Contar sin filtrar: cada par suma 1 a lo que dio el resto.
