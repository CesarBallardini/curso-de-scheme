; fuentes: TLS-member-star, CS3-sp92-f-P5d, C311-F15-a1-11
;;; propuesto
; A. pertenece-profundo?: si el átomo x aparece en l, a cualquier
; profundidad. Compara con equal?. Con or, sin if.
; (pertenece-profundo? 'mate '((te) (cafe (mate)))) ; ⇒ #t
; (pertenece-profundo? 'mate '((te) (cafe))) ; ⇒ #f
; C. tiene-marca?: si l tiene el símbolo ?, a cualquier profundidad.
; (tiene-marca? '((a ((?)) ((c) b c)))) ; ⇒ #t
; D. palabra-en?: si una palabra (una lista no vacía de símbolos de una
; letra) es una de las palabras de una estructura de palabras (una lista
; cuyos elementos son palabras o estructuras de palabras). palabra? ya
; está escrita.
; (palabra-en? '(m a r) '((s o l) ((m a r)) (r i o))) ; ⇒ #t
; (palabra-en? '(a r) '((s o l) ((m a r)) (r i o))) ; ⇒ #f

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion (lista-de s-expresion) -> booleano
(define (pertenece-profundo? x l)
  ...)

; firma: (lista-de s-expresion) -> booleano
(define (tiene-marca? l)
  ...)

; palabra?: si un elemento de una estructura de palabras es una palabra.
; Los dos son listas no vacías: una palabra empieza con un átomo.
; firma: (lista-de s-expresion) -> booleano
(define (palabra? x)
  (atomo? (car x)))

; firma: palabra estructura-de-palabras -> booleano
(define (palabra-en? palabra estructura)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las tres preguntas de la sección. Con un átomo primero, x está si es
; ese átomo o si está en el resto; con una lista primero, si está en
; ella o en el resto.
; firma: s-expresion (lista-de s-expresion) -> booleano
(define (pertenece-profundo? x l)
  (cond ((null? l) #f)
        ((atomo? (car l))
         (or (equal? (car l) x)
             (pertenece-profundo? x (cdr l))))
        (else (or (pertenece-profundo? x (car l))
                  (pertenece-profundo? x (cdr l))))))

; La marca es un átomo como cualquier otro: alcanza con fijar x.
; firma: (lista-de s-expresion) -> booleano
(define (tiene-marca? l)
  (pertenece-profundo? '? l))

; firma: (lista-de s-expresion) -> booleano
(define (palabra? x)
  (atomo? (car x)))

; Las mismas tres preguntas, con la del átomo cambiada por la de la
; palabra: una palabra se compara entera, con equal?, y no se abre.
; firma: palabra estructura-de-palabras -> booleano
(define (palabra-en? palabra estructura)
  (cond ((null? estructura) #f)
        ((palabra? (car estructura))
         (or (equal? (car estructura) palabra)
             (palabra-en? palabra (cdr estructura))))
        (else (or (palabra-en? palabra (car estructura))
                  (palabra-en? palabra (cdr estructura))))))
;;; alternativa or-afuera
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Las dos últimas cláusulas terminan con la misma llamada sobre el cdr:
; se la saca afuera, y un if decide qué se pregunta del car.
; firma: s-expresion (lista-de s-expresion) -> booleano
(define (pertenece-profundo? x l)
  (and (not (null? l))
       (or (if (atomo? (car l))
               (equal? (car l) x)
               (pertenece-profundo? x (car l)))
           (pertenece-profundo? x (cdr l)))))

; firma: (lista-de s-expresion) -> booleano
(define (tiene-marca? l)
  (pertenece-profundo? '? l))

; firma: (lista-de s-expresion) -> booleano
(define (palabra? x)
  (atomo? (car x)))

; firma: palabra estructura-de-palabras -> booleano
(define (palabra-en? palabra estructura)
  (and (not (null? estructura))
       (or (if (palabra? (car estructura))
               (equal? (car estructura) palabra)
               (palabra-en? palabra (car estructura)))
           (palabra-en? palabra (cdr estructura)))))
;;; pruebas
(probar "A: dos niveles adentro"
        (pertenece-profundo? 'mate '((te) (cafe (mate))))
        #t)
(probar "A: un átomo que no está" (pertenece-profundo? 'mate '((te) (cafe))) #f)
(probar "A: la lista vacía" (pertenece-profundo? 'mate '()) #f)
(probar "A: en el primer nivel" (pertenece-profundo? 'c '(a b c)) #t)
(probar "A: un número" (pertenece-profundo? 7 '(1 (2 (3 (7))) 4)) #t)
(probar "A: la lista vacía interior es un átomo"
        (pertenece-profundo? '() '(a () b))
        #t)
(probar "A: una sublista se abre y no se compara"
        (pertenece-profundo? '(b) '(a (b) c))
        #f)
(probar "C: sin marca" (tiene-marca? '(a b c)) #f)
(probar "C: en el primer nivel" (tiene-marca? '(a ? c)) #t)
(probar "C: muy adentro" (tiene-marca? '((a ((?)) ((c) b c)))) #t)
(probar "C: la lista vacía" (tiene-marca? '()) #f)
(probar "D: una palabra adentro de una estructura"
        (palabra-en? '(m a r) '((s o l) ((m a r)) (r i o)))
        #t)
(probar "D: un pedazo de palabra no es una palabra"
        (palabra-en? '(a r) '((s o l) ((m a r)) (r i o)))
        #f)
(probar "D: una palabra más larga"
        (palabra-en? '(s o l e s) '((s o l) ((m a r)) (r i o)))
        #f)
(probar "D: la última del primer nivel"
        (palabra-en? '(r i o) '((s o l) ((m a r)) (r i o)))
        #t)
(probar "D: la estructura vacía" (palabra-en? '(s o l) '()) #f)
(probar "D: tres niveles adentro"
        (palabra-en? '(l u z) '((s o l) (((l u z)) (m a r))))
        #t)
;;; clasificar
; Parte B. La solución de A pregunta primero por el car: su última
; cláusula es (or (pertenece-profundo? x (car l)) (pertenece-profundo? x (cdr l))).
; Con x = mate, ¿qué aparición de mate hace responder #t?
; opciones: la primera escrita, la menos profunda, la última escrita, ninguna
"En (((mate)) te mate)"                    ; ⇒ la primera escrita
; El or prueba primero el car, ((mate)), y lo recorre entero antes de mirar el resto. Encuentra el mate de más a la izquierda, que además es el más profundo: no busca el más cercano a la superficie.
"En (te (cafe (mate)) mate)"               ; ⇒ la primera escrita
; te no es mate; después, el car de lo que queda es (cafe (mate)), y adentro de él está el primer mate escrito. El del final no se llega a mirar.
"En (te (cafe) leche)"                     ; ⇒ ninguna
; No hay ningún mate: todas las ramas terminan en la lista vacía, que responde #f.
"En (((mate)) te mate), con el or de la última cláusula al revés: primero el cdr"  ; ⇒ la última escrita
; Ahora la primera pregunta es por el resto, (te mate), y allí está el mate del final. El primero, adentro de ((mate)), no se llega a mirar.
"En (mate (mate)), con el or de la última cláusula al revés"  ; ⇒ la primera escrita
; El primer mate es un átomo, y la cláusula del átomo no cambió: su or pregunta primero si el átomo es x. Dar vuelta la última cláusula solo cambia el orden cuando el car es una lista.
