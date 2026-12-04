; fuentes: FRBA-G4-L3
;;; propuesto
; concatenacion-capicua?: si la concatenación de las listas de ll es capicúa.
; todas-capicuas?: si cada una de las listas de ll es capicúa.
; aplanada-un-nivel y capicua?, de los ejercicios 3-3-01 y 3-3-02, ya están
; escritas, con las primitivas append y reverse.
; (concatenacion-capicua? '((a b) (c) (b a))) ; ⇒ #t
; (todas-capicuas? '((a b) (c) (b a))) ; ⇒ #f

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (if (null? ll)
      '()
      (append (car ll) (aplanada-un-nivel (cdr ll)))))

; firma: (lista-de a) -> booleano
(define (capicua? l)
  (equal? l (reverse l)))

; firma: (lista-de (lista-de a)) -> booleano
(define (concatenacion-capicua? ll)
  ...)

; firma: (lista-de (lista-de a)) -> booleano
(define (todas-capicuas? ll)
  ...)
;;; solucion
; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (if (null? ll)
      '()
      (append (car ll) (aplanada-un-nivel (cdr ll)))))

; firma: (lista-de a) -> booleano
(define (capicua? l)
  (equal? l (reverse l)))

; firma: (lista-de (lista-de a)) -> booleano
(define (concatenacion-capicua? ll)
  (capicua? (aplanada-un-nivel ll)))

; firma: (lista-de (lista-de a)) -> booleano
(define (todas-capicuas? ll)
  (cond ((null? ll) #t)
        ((capicua? (car ll)) (todas-capicuas? (cdr ll)))
        (else #f)))
;;; pruebas
(probar "la concatenación lo es, las partes no"
        (concatenacion-capicua? '((a b) (c) (b a)))
        #t)
(probar "las partes no lo son" (todas-capicuas? '((a b) (c) (b a))) #f)
(probar "todas lo son, la concatenación no"
        (concatenacion-capicua? '((o s o) (a n a)))
        #f)
(probar "todas lo son" (todas-capicuas? '((o s o) (a n a))) #t)
(probar "ninguna lista" (concatenacion-capicua? '()) #t)
(probar "ninguna lista: todas lo son" (todas-capicuas? '()) #t)
(probar "listas vacías" (concatenacion-capicua? '(() ())) #t)
(probar "una que no lo es"
        (concatenacion-capicua? '((1 2) (3)))
        #f)
(probar "todas, con una que no lo es al final"
        (todas-capicuas? '((1) (2 2) (1 2)))
        #f)
;;; clasificar
; Para cualquier lista de listas ll: si todas sus listas son capicúas, ¿la
; concatenación también lo es? ¿Y al revés?
; opciones: siempre, a veces, nunca
"Si todas las listas de ll son capicúas, la concatenación es capicúa." ; ⇒ a veces
; ((o s o) (a n a)) da (o s o a n a), que no lo es; ((o s o) (o s o)) da (o s o o s o), que sí.
"Si la concatenación es capicúa, todas las listas de ll son capicúas." ; ⇒ a veces
; ((a b) (b a)) da (a b b a), capicúa, con dos listas que no lo son; ((x)) cumple las dos cosas.
"Si ll tiene una sola lista, las dos respuestas coinciden." ; ⇒ siempre
; La concatenación de una sola lista es esa lista.
