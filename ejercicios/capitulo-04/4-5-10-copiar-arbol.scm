; fuentes: TSPL-2.8-ej6, TSPL-2.8.1
;;; propuesto
; Un árbol de pares es un átomo o un par cuyo car y cuyo cdr son árboles
; de pares. Toda lista es un árbol de pares, y también lo son los pares
; con punto, como (a . b) o ((a . b) . c).
;
; copia: un árbol de pares igual a x, armado con pares nuevos. Un átomo
; queda como está.
; (copia '((a . b) c)) ; ⇒ ((a . b) c)
; (copia 'sol) ; ⇒ sol

; firma: arbol-de-pares -> arbol-de-pares
(define (copia x)
  ...)
;;; solucion
; Dos preguntas: x es un par o no lo es. Un par se rearma con cons, con
; la copia de su car y la de su cdr; cualquier otra cosa, '() incluida,
; queda igual.
; firma: arbol-de-pares -> arbol-de-pares
(define (copia x)
  (if (pair? x)
      (cons (copia (car x))
            (copia (cdr x)))
      x))
;;; pruebas
(probar "una lista plana" (copia '(sol luna mar)) '(sol luna mar))
(probar "una lista anidada" (copia '((a b) c (d (e f)))) '((a b) c (d (e f))))
(probar "un par con punto" (copia '(a . b)) '(a . b))
(probar "pares con punto anidados" (copia '((1 . 2) (3 . 4) . 5)) '((1 . 2) (3 . 4) . 5))
(probar "un átomo" (copia 'sol) 'sol)
(probar "la lista vacía" (copia '()) '())
(probar "la copia de un par es otro par"
        (let ((x '((a . b) c)))
          (eq? x (copia x)))
        #f)
(probar "también los pares de adentro son nuevos"
        (let ((x '((a . b) c)))
          (eq? (car x) (car (copia x))))
        #f)
;;; contexto
; misterio es copia con los dos argumentos de cons intercambiados.
; firma: arbol-de-pares -> arbol-de-pares
(define (misterio x)
  (if (pair? x)
      (cons (misterio (cdr x))
            (misterio (car x)))
      x))
;;; predecir
(misterio '(a . b))                    ; ⇒ (b . a)
; El par se rearma con el cdr en el car y el car en el cdr: b queda adelante.
(misterio '((a . b) . c))              ; ⇒ (c b . a)
; Afuera, c pasa al car y el par (a . b), dado vuelta, al cdr: (c . (b . a)), que el intérprete escribe (c b . a).
(misterio '(a b))                      ; ⇒ ((() . b) . a)
; La lista (a b) es (a . (b . ())). Cada par se da vuelta: (b . ()) pasa a ser (() . b), y el de afuera, ((() . b) . a). Ya no es una lista: es el espejo del árbol de pares.
(misterio (misterio '((a . b) c)))     ; ⇒ ((a . b) c)
; Dar vuelta dos veces cada par deja todo como estaba: misterio de misterio es una copia.
