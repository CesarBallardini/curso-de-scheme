; fuentes: CS2500-S23-Lab6-mp1
;;; propuesto
; no-prefijos: las cadenas de cortas que no son prefijo de ninguna cadena de
; largas, en el orden en que están. a es prefijo de b si b empieza con a.
; Escribir antes prefijo? y prefijo-de-alguna?, con substring y
; string-length.
; (prefijo? "par" "paradigma") ; ⇒ #t
; (no-prefijos '("pa" "lo" "ra") '("paso" "rama")) ; ⇒ ("lo")

; firma: cadena cadena -> booleano
(define (prefijo? a b)
  ...)

; firma: cadena (lista-de cadena) -> booleano
(define (prefijo-de-alguna? a largas)
  ...)

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de cadena)
(define (no-prefijos cortas largas)
  ...)
;;; solucion
; firma: cadena cadena -> booleano
(define (prefijo? a b)
  (and (<= (string-length a) (string-length b))
       (string=? a (substring b 0 (string-length a)))))

; firma: cadena (lista-de cadena) -> booleano
(define (prefijo-de-alguna? a largas)
  (cond ((null? largas) #f)
        ((prefijo? a (car largas)) #t)
        (else (prefijo-de-alguna? a (cdr largas)))))

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de cadena)
(define (no-prefijos cortas largas)
  (cond ((null? cortas) '())
        ((prefijo-de-alguna? (car cortas) largas) (no-prefijos (cdr cortas) largas))
        (else (cons (car cortas) (no-prefijos (cdr cortas) largas)))))
;;; pruebas
(probar "prefijo: sí" (prefijo? "par" "paradigma") #t)
(probar "prefijo: no" (prefijo? "dig" "paradigma") #f)
(probar "prefijo: más larga que la otra" (prefijo? "paradigmas" "paradigma") #f)
(probar "prefijo: la vacía lo es de todas" (prefijo? "" "mate") #t)
(probar "prefijo: de sí misma" (prefijo? "mate" "mate") #t)
(probar "de alguna: de la segunda" (prefijo-de-alguna? "ra" '("paso" "rama")) #t)
(probar "de alguna: de ninguna" (prefijo-de-alguna? "lo" '("paso" "rama")) #f)
(probar "de alguna: lista vacía" (prefijo-de-alguna? "a" '()) #f)
(probar "no-prefijos" (no-prefijos '("pa" "lo" "ra") '("paso" "rama")) '("lo"))
(probar "no-prefijos: todas lo son" (no-prefijos '("p" "ram") '("paso" "rama")) '())
(probar "no-prefijos: sin largas" (no-prefijos '("a" "b") '()) '("a" "b"))
(probar "no-prefijos: el orden se conserva"
        (no-prefijos '("zeta" "pa" "alfa") '("pan"))
        '("zeta" "alfa"))
