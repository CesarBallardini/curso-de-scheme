; fuentes: 61A-H4.6, PY-sp15-hw8.sub-all, PY-fa22-disc12.replace-helper
;;; propuesto
; sustituida-varios: l con cada átomo de viejos cambiado por el que está
; en el mismo lugar de nuevos, a cualquier profundidad. Los cambios se
; hacen todos a la vez: cada átomo de l se mira una sola vez. Si un átomo
; aparece dos veces en viejos, vale la primera. Los átomos se comparan
; con equal?, y un nuevo puede ser una lista.
; (sustituida-varios '(b a) '(a b) '(a (b))) ; ⇒ (b (a))
; reemplazo-de es una ayuda sugerida: lo que va en el lugar del átomo x.
; (reemplazo-de 'b '(b a) '(a b)) ; ⇒ a

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: atomo (lista-de s-expresion) (lista-de atomo) -> s-expresion
(define (reemplazo-de x nuevos viejos)
  ...)

; firma: (lista-de s-expresion) (lista-de atomo) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida-varios nuevos viejos l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las dos listas se recorren juntas: cuando x es el primero de viejos, la
; respuesta es el primero de nuevos. Si viejos se termina, x queda igual.
; firma: atomo (lista-de s-expresion) (lista-de atomo) -> s-expresion
(define (reemplazo-de x nuevos viejos)
  (cond ((null? viejos) x)
        ((equal? x (car viejos)) (car nuevos))
        (else (reemplazo-de x (cdr nuevos) (cdr viejos)))))

; La plantilla de tres preguntas: un átomo se cambia por su reemplazo, y
; una sublista se sustituye entera y vuelve a su lugar con cons.
; firma: (lista-de s-expresion) (lista-de atomo) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida-varios nuevos viejos l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cons (reemplazo-de (car l) nuevos viejos)
               (sustituida-varios nuevos viejos (cdr l))))
        (else (cons (sustituida-varios nuevos viejos (car l))
                    (sustituida-varios nuevos viejos (cdr l))))))
;;; alternativa con-tabla
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; valor-de, de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; La tabla de los cambios: un par (viejo . nuevo) por lugar.
; firma: (lista-de atomo) (lista-de s-expresion) -> (tabla-de atomo s-expresion)
(define (tabla-de-cambios viejos nuevos)
  (if (null? viejos)
      '()
      (cons (cons (car viejos) (car nuevos))
            (tabla-de-cambios (cdr viejos) (cdr nuevos)))))

; Un átomo que no está en la tabla es su propio valor por omisión.
; firma: (tabla-de atomo s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida-segun tabla l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cons (valor-de (car l) tabla (car l))
               (sustituida-segun tabla (cdr l))))
        (else (cons (sustituida-segun tabla (car l))
                    (sustituida-segun tabla (cdr l))))))

; firma: (lista-de s-expresion) (lista-de atomo) (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida-varios nuevos viejos l)
  (sustituida-segun (tabla-de-cambios viejos nuevos) l))
;;; alternativa sobre-pares
; firma: atomo (lista-de s-expresion) (lista-de atomo) -> s-expresion
(define (reemplazo-de x nuevos viejos)
  (cond ((null? viejos) x)
        ((equal? x (car viejos)) (car nuevos))
        (else (reemplazo-de x (cdr nuevos) (cdr viejos)))))

; Dos preguntas, sobre el dato entero: un par se recorre por el car y por
; el cdr; cualquier otra cosa, '() incluida, se cambia por su reemplazo.
; firma: (lista-de s-expresion) (lista-de atomo) s-expresion -> s-expresion
(define (sustituida-varios nuevos viejos s)
  (if (pair? s)
      (cons (sustituida-varios nuevos viejos (car s))
            (sustituida-varios nuevos viejos (cdr s)))
      (reemplazo-de s nuevos viejos)))
;;; pruebas
(probar "un intercambio" (sustituida-varios '(b a) '(a b) '(a b)) '(b a))
(probar "un intercambio en todos los niveles"
        (sustituida-varios '(noche dia) '(dia noche) '(dia (y noche (dia))))
        '(noche (y dia (noche))))
(probar "números por palabras"
        (sustituida-varios '(uno dos tres) '(1 2 3) '((3 gatos) (2 perros (1 loro))))
        '((tres gatos) (dos perros (uno loro))))
(probar "lo que no está en viejos queda igual"
        (sustituida-varios '(te) '(mate) '((mate cocido) (cafe (mate)) leche))
        '((te cocido) (cafe (te)) leche))
(probar "sin cambios" (sustituida-varios '() '() '(a (b c))) '(a (b c)))
(probar "la lista vacía" (sustituida-varios '(x) '(y) '()) '())
(probar "una expresión en lugar de un símbolo"
        (sustituida-varios '((+ a 1) 0) '(x y) '(* x (- y x)))
        '(* (+ a 1) (- 0 (+ a 1))))
(probar "un nuevo que es un viejo no se vuelve a cambiar"
        (sustituida-varios '(b c) '(a b) '(a b c))
        '(b c c))
(probar "un viejo repetido: vale el primero"
        (sustituida-varios '(sol luna) '(dia dia) '(dia (dia)))
        '(sol (sol)))
;;; contexto
(define (atomo? x)
  (not (pair? x)))

(define (sustituida nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((equal? (car l) viejo)
                (cons nuevo (sustituida nuevo viejo (cdr l))))
               (else (cons (car l) (sustituida nuevo viejo (cdr l))))))
        (else (cons (sustituida nuevo viejo (car l))
                    (sustituida nuevo viejo (cdr l))))))

; en-cadena hace un cambio por vez, con sustituida.
(define (en-cadena nuevos viejos l)
  (if (null? viejos)
      l
      (en-cadena (cdr nuevos)
                 (cdr viejos)
                 (sustituida (car nuevos) (car viejos) l))))

; cambiada recorre los pares, como sustituida-varios en la alternativa
; sobre-pares, y tiene un error.
(define (cambiada nuevo viejo s)
  (if (pair? s)
      (cons (cambiada nuevo viejo (car s))
            (cambiada nuevo viejo (cdr s)))
      (if (equal? s viejo) nuevo viejo)))
;;; predecir
; Parte A. Dos maneras de sustituir que no son la del ejercicio.
(en-cadena '(c d) '(a b) '(a (b)))         ; ⇒ (c (d))
; Primero a pasa a c y después b pasa a d: ningún cambio toca lo que dejó el otro.
(en-cadena '(b a) '(a b) '(a b))           ; ⇒ (a a)
; El primer cambio da (b b), y el segundo cambia las dos b por a, también la que antes era a: el intercambio se pierde.
(cambiada 'y 'x 'x)                        ; ⇒ y
; Un átomo igual a viejo se cambia bien.
(cambiada 'y 'x '(x))                      ; ⇒ (y . x)
; El cdr de (x) es (), un átomo distinto de viejo, y la rama del error devuelve viejo en lugar del átomo: la lista termina en x.
(cambiada 'y 'x '(+ x 1))                  ; ⇒ (x y x . x)
; Todo átomo distinto de x se vuelve x: el +, el 1 y la () del final.
;;; clasificar
; opciones: el último viejo por s, pair? por atomo?, equal? por eqv?, nada
"¿Qué cambio corrige cambiada?" ; ⇒ el último viejo por s
; Un átomo que no es viejo tiene que quedar como estaba, y ese átomo es s.
