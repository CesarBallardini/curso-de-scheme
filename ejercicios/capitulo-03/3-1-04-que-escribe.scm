; fuentes: 61A-MT1-1.P1b, 61A-MT1-3.P1b, 61A-MT2-1.P1, 61A-MT2-2.P1, 61A-MT2-3.P1, FT96-PS5-T
; Qué escribe el intérprete para cada expresión. La solución dibuja los
; resultados con estructura como diagramas de cajas y punteros.
;;; predecir
(cons '(1 2) '(3 . 4))                         ; ⇒ ((1 2) 3 . 4)
; El car es la lista (1 2); el cdr, el par (3 . 4). Se escribe como una lista que termina con punto.
(cddr '(sol))                                  ; ⇒ error
; (cdr '(sol)) es la vacía, y la vacía no tiene cdr.
(cadadr '(a (b c) d))                          ; ⇒ c
; Se lee de derecha a izquierda: cdr da ((b c) d), car da (b c), cdr da (c), car da c.
(cddadr '(a (b c d e) f))                      ; ⇒ (d e)
; cdr da ((b c d e) f), car da (b c d e), y dos cdr quitan b y c.
(cdadar '((x (y z)) w))                        ; ⇒ (z)
; car da (x (y z)), cdr da ((y z)), car da (y z), cdr da (z).
(list (cons 1 2))                              ; ⇒ ((1 . 2))
; Una lista propia de un elemento, que es un par con punto.
(list 1 (cons 2 3))                            ; ⇒ (1 (2 . 3))
; list arma siempre una lista propia; el par con punto es su segundo elemento.
(append '() '(a b))                            ; ⇒ (a b)
; La vacía no agrega nada.
(append '(a b) '())                            ; ⇒ (a b)
; Tampoco al final.
(append '(a) (cons 'b 'c))                     ; ⇒ (a b . c)
; append copia los elementos de la primera y engancha la segunda tal cual, aunque sea un par con punto.
(append (cons 'a 'b) '(c))                     ; ⇒ error
; Todos los argumentos de append menos el último tienen que ser listas propias: (a . b) no lo es.
(cons (list 1 2) (list 3))                     ; ⇒ ((1 2) 3)
; El car es la lista entera (1 2), y el resto es (3).
(list (append '(1) '(2)) '(3))                 ; ⇒ ((1 2) (3))
; Primero append arma (1 2); después list junta dos listas como dos elementos.
(cdar '((1 2) 3))                              ; ⇒ (2)
; car da (1 2), cdr da (2).
(map car '((1 2) (3 4) (5 6)))                 ; ⇒ (1 3 5)
; map aplica car a cada sublista (sección 1.8): los primeros de cada una.
(map caddr '((1 2 3) (4 5)))                   ; ⇒ error
; La segunda sublista tiene solo dos elementos: caddr llega a la vacía.
(cons '() '())                                 ; ⇒ (())
; Una lista de un elemento, la vacía.
(append '(1) 2)                                ; ⇒ (1 . 2)
; El último argumento de append puede ser cualquier valor: queda como cdr del último par.
(cons 1 (cons 2 3))                            ; ⇒ (1 2 . 3)
; Dos pares encadenados por el cdr, y el último cdr no es la vacía.
(car (list (cons 'a 'b) 'c))                   ; ⇒ (a . b)
; El primer elemento de la lista es el par con punto.
(list (list 'yerba))                           ; ⇒ ((yerba))
; Dos list anidados: una lista de un elemento cuyo elemento es una lista de un elemento.
(cadr '((norte sur) (este oeste)))             ; ⇒ (este oeste)
; El segundo elemento es una lista.
(memq 'pera '((pera manzana) (uva)))           ; ⇒ #f
; memq mira los elementos de arriba: (pera manzana) es una lista, no el símbolo pera.
(memq 'pera '(uva pera manzana))               ; ⇒ (pera manzana)
; memq devuelve la cola que empieza en el elemento encontrado (sección 1.6).
