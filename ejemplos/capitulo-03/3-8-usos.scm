; fuentes: ML-4-ej2, ML-4.60
; Un texto como lista de símbolos. Su vocabulario es el conjunto de sus
; palabras, en el orden del diccionario, y las palabras que dos textos
; comparten son la intersección de sus vocabularios.

; palabra<?: si la palabra a va antes que b en el diccionario. Compara
; las cadenas de los dos símbolos.
; firma: simbolo simbolo -> booleano
(define (palabra<? a b)
  (string<? (symbol->string a) (symbol->string b)))

(palabra<? 'gato 'perro)                       ; ⇒ #t
(palabra<? 'perro 'gato)                       ; ⇒ #f
(palabra<? 'come 'comen)                       ; ⇒ #t

(define cuento '(el gato duerme y el perro come y el gato come))
(define fabula '(la hormiga come y la cigarra canta y duerme))

; sort, de la biblioteca del curso, ordena con palabra<?: las palabras
; iguales quedan juntas.
(sort cuento palabra<?)                        ; ⇒ (come come duerme el el el gato gato perro y y)

; sin-repetidos-consecutivos, del ejercicio 3-5-02. En una lista
; ordenada, los repetidos están juntos, y quitar los consecutivos los
; quita todos.
; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos-consecutivos l)
  (cond ((null? l) '())
        ((null? (cdr l)) l)
        ((equal? (car l) (car (cdr l)))
         (sin-repetidos-consecutivos (cdr l)))
        (else (cons (car l) (sin-repetidos-consecutivos (cdr l))))))

; vocabulario: las palabras distintas de un texto, en el orden del
; diccionario.
; firma: (lista-de simbolo) -> (conjunto-de simbolo)
(define (vocabulario texto)
  (sin-repetidos-consecutivos (sort texto palabra<?)))

(vocabulario cuento)                           ; ⇒ (come duerme el gato perro y)
(length cuento)                                ; ⇒ 11
(length (vocabulario cuento))                  ; ⇒ 6
(vocabulario fabula)                           ; ⇒ (canta cigarra come duerme hormiga la y)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; palabras-comunes: las palabras que aparecen en los dos textos. La
; intersección conserva el orden del primer vocabulario, que ya está
; ordenado.
; firma: (lista-de simbolo) (lista-de simbolo) -> (conjunto-de simbolo)
(define (palabras-comunes t1 t2)
  (interseccion (vocabulario t1) (vocabulario t2)))

(palabras-comunes cuento fabula)               ; ⇒ (come duerme y)
(palabras-comunes fabula cuento)               ; ⇒ (come duerme y)
(palabras-comunes cuento '(la luna))           ; ⇒ ()
