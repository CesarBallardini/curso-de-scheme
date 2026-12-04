; fuentes: TYS-6.4-ej1, TYS-6.4-ej3, TSPL-2.8-ej7, CA-ej-map-builtin
; map aplica un procedimiento a cada elemento y junta los resultados.
(map (lambda (x) (* x x)) '(1 2 3 4 5))       ; ⇒ (1 4 9 16 25)
(map abs '(-3 4 -5))                          ; ⇒ (3 4 5)
(map string-length '("sol" "luna" "estrella")) ; ⇒ (3 4 8)
(map + '(1 2 3) '(10 20 30))                  ; ⇒ (11 22 33)
(map (lambda (nombre edad) (list nombre edad)) '(ana luis) '(31 25)) ; ⇒ ((ana 31) (luis 25))

; Los valores absolutos de una lista, con recursión y con map.
(define (valores-absolutos l)
  (if (null? l)
      '()
      (cons (abs (car l)) (valores-absolutos (cdr l)))))
(valores-absolutos '(-3 4 -5))                ; ⇒ (3 4 5)

; map es esa recursión, con el procedimiento como parámetro.
(define (mapear procedimiento l)
  (if (null? l)
      '()
      (cons (procedimiento (car l)) (mapear procedimiento (cdr l)))))
(mapear abs '(-3 4 -5))                       ; ⇒ (3 4 5)
(mapear (lambda (x) (* x x)) '(1 2 3))        ; ⇒ (1 4 9)
