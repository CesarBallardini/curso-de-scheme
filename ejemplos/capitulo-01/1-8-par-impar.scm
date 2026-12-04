; fuentes: TYS-6-ej2, TSPL-3.5-ej2, TSPL-2.8.6, COMP210-S03-Lab07
; Recursión mutua: cada predicado se define con el otro.
(define (par? n)
  (if (= n 0)
      #t
      (impar? (- n 1))))
(define (impar? n)
  (if (= n 0)
      #f
      (par? (- n 1))))
(par? 0)                                      ; ⇒ #t
(par? 4)                                      ; ⇒ #t
(impar? 4)                                    ; ⇒ #f
(impar? 7)                                    ; ⇒ #t
(map par? '(0 1 2 3))                         ; ⇒ (#t #f #t #f)

; Lo mismo, con los dos predicados como definiciones internas.
(define (paridad n)
  (define (mi-par? k)
    (if (= k 0) #t (mi-impar? (- k 1))))
  (define (mi-impar? k)
    (if (= k 0) #f (mi-par? (- k 1))))
  (if (mi-par? n) 'par 'impar))
(paridad 10)                                  ; ⇒ par
(paridad 7)                                   ; ⇒ impar
