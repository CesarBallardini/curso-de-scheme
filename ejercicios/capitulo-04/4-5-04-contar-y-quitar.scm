; fuentes: TLS-occur-star, UCO13-P4-E10, TLS-rember-star, UCO13-P4-E11, SS-ej-apariciones-profundas
;;; propuesto
; sin-todos-profunda: la lista l sin ninguna aparición de x, a cualquier
; profundidad, con la misma forma: las sublistas quedan en su lugar,
; aunque se vacíen. Compara con equal?, como sin-todos de la sección 3.5.
; (sin-todos-profunda 'mate '((mate cocido) (te (mate)) mate)) ; ⇒ ((cocido) (te ()))
; (sin-todos-profunda 'b '(a (b c) b)) ; ⇒ (a (c))

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-todos-profunda x l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres preguntas de la sección, con la del átomo partida en dos, como
; en sustituida. Solo cambia la cláusula del átomo igual a x: en lugar
; de poner nuevo adelante, no pone nada.
; firma: s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-todos-profunda x l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((equal? (car l) x) (sin-todos-profunda x (cdr l)))
               (else (cons (car l) (sin-todos-profunda x (cdr l))))))
        (else (cons (sin-todos-profunda x (car l))
                    (sin-todos-profunda x (cdr l))))))
;;; alternativa cuatro-clausulas
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las preguntas en un solo cond: primero si el car es una lista; si no,
; es un átomo, y queda preguntar si es x.
; firma: s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sin-todos-profunda x l)
  (cond ((null? l) '())
        ((pair? (car l))
         (cons (sin-todos-profunda x (car l))
               (sin-todos-profunda x (cdr l))))
        ((equal? (car l) x) (sin-todos-profunda x (cdr l)))
        (else (cons (car l) (sin-todos-profunda x (cdr l))))))
;;; pruebas
(probar "el pedido sin mate"
        (sin-todos-profunda 'mate '((mate cocido) (te (mate)) mate))
        '((cocido) (te ())))
(probar "un átomo que no está"
        (sin-todos-profunda 'cafe '((mate cocido) (te (mate)) mate))
        '((mate cocido) (te (mate)) mate))
(probar "la lista vacía" (sin-todos-profunda 'a '()) '())
(probar "una lista plana, como sin-todos"
        (sin-todos-profunda 'a '(a b a c))
        '(b c))
(probar "las sublistas quedan, aunque se vacíen"
        (sin-todos-profunda 'a '(a (a) ((a))))
        '(() (())))
(probar "números a varias profundidades"
        (sin-todos-profunda 3 '(1 (3 (2 3)) 3))
        '(1 ((2))))
(probar "el resultado no tiene ninguna x"
        (sin-todos-profunda 'b '((b a) (c (b (b d))) b))
        '((a) (c ((d)))))
;;; contexto
; misterio: una función ya escrita, con un nombre provisorio.
; firma: s-expresion (lista-de s-expresion) -> natural
(define (misterio x l)
  (cond ((null? l) 0)
        ((pair? (car l))
         (+ (misterio x (car l)) (misterio x (cdr l))))
        ((equal? (car l) x) (+ 1 (misterio x (cdr l))))
        (else (misterio x (cdr l)))))
;;; predecir
; Parte A. Predecir el valor de cada fila.
(misterio 'a '(a (b a) ((a))))             ; ⇒ 3
; Una a en el primer nivel, otra adentro de (b a) y otra dos niveles adentro: misterio las cuenta todas.
(misterio 'b '((a) c))                     ; ⇒ 0
; No hay ninguna b: cada cláusula que llega a un átomo distinto de b no suma.
(misterio 'mate '((mate cocido) (te (mate)) mate)) ; ⇒ 3
; Es el pedido del ejemplo 4-5-s-expresiones: dos mate en sublistas y uno afuera.
(misterio 'a '())                          ; ⇒ 0
; La lista vacía no tiene ninguna aparición.
(misterio '() '(a () b))                   ; ⇒ 1
; La lista vacía no es un par: la segunda pregunta no la abre, y la tercera la compara con equal? y la cuenta.
(misterio '(b) '(a (b) c))                 ; ⇒ 0
; La lista (b) es un par, así que la segunda pregunta la abre y cuenta las apariciones de (b) adentro de ella, donde solo hay átomos. Una lista nunca llega a compararse: misterio cuenta átomos.
;;; clasificar
; Parte B. Para cada nombre propuesto para misterio, decidir si es bueno
; o qué tiene de malo.
; opciones: bueno, es una orden, ya nombra otra función, dice otra cosa, no es castellano
"apariciones-profundas"                    ; ⇒ bueno
; Nombra lo que devuelve, la cantidad de apariciones, y el sufijo dice que cuenta a cualquier profundidad. Es el nombre del ejemplo 4-5-s-expresiones, que calcula lo mismo con las preguntas en otro orden.
"apariciones"                              ; ⇒ ya nombra otra función
; apariciones, de la sección 3.4, cuenta en un solo nivel. Con el mismo nombre no se podrían usar las dos en un mismo programa.
"contar-apariciones"                       ; ⇒ es una orden
; Un verbo en infinitivo dice qué hacer, no qué se obtiene. El curso nombra las funciones por su valor.
"cantidad-de-listas"                       ; ⇒ dice otra cosa
; misterio cuenta átomos iguales a x, no listas: la última fila de la parte A muestra que una lista nunca se cuenta.
"occur*"                                   ; ⇒ no es castellano
; Es el nombre de The Little Schemer. Las funciones que escriben los estudiantes llevan nombres en castellano, y la estrella no dice nada a quien no conoce el libro.
