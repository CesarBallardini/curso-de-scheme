; fuentes: Q2-8, Q2-9, Q2-10, Q2-11, Q2-12
;;; contexto
; atomo?, de la sección 4.5: todo lo que no es un par, '() incluida.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; plegar-profundo: el plegado de una lista anidada, con las tres
; preguntas de la sección 4.5. hoja convierte cada átomo; combinar
; junta el resultado del primero con el del resto; inicial es el valor
; de la lista vacía.
; firma: (atomo -> b) (b b -> b) b (lista-de s-expresion) -> b
(define (plegar-profundo hoja combinar inicial l)
  (cond ((null? l) inicial)
        ((atomo? (car l))
         (combinar (hoja (car l))
                   (plegar-profundo hoja combinar inicial (cdr l))))
        (else (combinar (plegar-profundo hoja combinar inicial (car l))
                        (plegar-profundo hoja combinar inicial (cdr l))))))

(define l '(a (b c) ((d)) e))

; El árbol del ejercicio 4-2-08: una hoja es el valor mismo, y un nodo,
; la lista (valor izq der).
(define ejemplo '(5 (8 3 -2) 11))
;;; clasificar
; opciones: copia l, da un error, cuenta los átomos de l, invierte l en profundidad, invierte solo el primer nivel de l, aplana l, pone cada átomo de l en una lista, dice si todos los átomos de l son símbolos
(plegar-profundo (lambda (x) x) cons '() l) ; ⇒ copia l
; hoja deja cada átomo como está, y cons con la vacía rearma cada lista, también las de adentro: (a (b c) ((d)) e), igual a l. Es lo que hace (plegar-derecha cons '() l) con una lista plana, a todas las profundidades.
(plegar-profundo identidad cons '() l) ; ⇒ da un error
; identidad no está definida: la función que deja su argumento como está recién tiene nombre en la sección 5.7. Scheme evalúa los argumentos antes de llamar a plegar-profundo, y el error salta antes de empezar: variable no definida. Por eso aquí se escribe (lambda (x) x).
(plegar-profundo (lambda (x) 1) + 0 l) ; ⇒ cuenta los átomos de l
; Cada átomo vale 1, cada lista suma lo de su primero y lo de su resto, y la vacía vale 0: es cantidad-atomos de la sección 4.5, y da 5.
(plegar-profundo (lambda (x) x) (lambda (a r) (append r (list a))) '() l) ; ⇒ invierte l en profundidad
; combinar pone el resultado del primero detrás del resultado del resto, y eso pasa en cada lista, también en las de adentro, que se invierten antes de moverse: (e ((d)) (c b) a). La que invierte solo el primer nivel es (plegar-derecha (lambda (x r) (append r (list x))) '() l), que da (e ((d)) (b c) a): las sublistas no se tocan.
(plegar-profundo list append '() l) ; ⇒ aplana l
; Cada átomo se vuelve la lista de un elemento, y append pega los resultados en orden: (a b c d e), la aplanada de la sección 4.5.
(plegar-profundo list cons '() l) ; ⇒ pone cada átomo de l en una lista
; La forma de l se conserva, porque combinar es cons, pero cada átomo se cambió por la lista que lo tiene: ((a) ((b) (c)) (((d))) (e)).
(plegar-profundo symbol? (lambda (a r) (and a r)) #t l) ; ⇒ dice si todos los átomos de l son símbolos
; hoja pregunta por cada átomo, y combinar exige las dos respuestas, con and envuelto en una lambda porque and no es un procedimiento. La vacía responde #t, como (todos? p '()). Con l da #t.
;;; predecir
(plegar-profundo (lambda (x) 1) + 0 l)         ; ⇒ 5
(plegar-profundo (lambda (x) 1) + 0 '(a () (b))) ; ⇒ 3
; La lista vacía de adentro es un átomo para atomo?, como en la sección 4.5: cuenta. La del final de cada lista, en cambio, es el caso de la vacía, y vale 0.
(plegar-profundo list append '() '(sol () (mar))) ; ⇒ (sol () mar)
; La vacía de adentro es un átomo: hoja la pone en una lista, (()), y queda en el resultado, como en la aplanada de la sección 4.5.
(plegar-profundo (lambda (x) x) (lambda (a r) (append r (list a))) '() '(1 (2 3))) ; ⇒ ((3 2) 1)
(plegar-profundo identidad cons '() l)         ; ⇒ error
;;; escribir
; ? La suma de todos los valores de ejemplo, la suma-total del ejercicio 4-2-08, con plegar-profundo.
(plegar-profundo (lambda (x) x) + 0 ejemplo)
; Los valores de los nodos son átomos de la lista, igual que las hojas: 5 + 8 + 3 + (-2) + 11 = 25.
; ? Si 3 es uno de los valores de ejemplo, el aparece? del ejercicio 4-2-08, con plegar-profundo.
(plegar-profundo (lambda (x) (equal? x 3)) (lambda (a r) (or a r)) #f ejemplo)
; Cada átomo responde si es 3, y alcanza con una respuesta verdadera: or, en una lambda, y #f para la vacía. Da #t.
; ? El mayor valor de ejemplo, el valor-maximo del ejercicio 4-2-08, con plegar-profundo y max, partiendo del valor de la raíz, (car ejemplo).
(plegar-profundo (lambda (x) x) max (car ejemplo) ejemplo)
; max necesita un valor para la vacía, y 0 no sirve si todos los valores son negativos. Un valor del árbol sí sirve: el de la raíz. Da 11.
; ? El árbol ejemplo, con la misma forma, y cada valor multiplicado por 10: el map del árbol, con plegar-profundo.
(plegar-profundo (lambda (x) (* 10 x)) cons '() ejemplo)
; Como la copia, con hoja haciendo la cuenta: (50 (80 30 -20) 110). Es el mapeo-profundo del ejercicio 5-2-16.
