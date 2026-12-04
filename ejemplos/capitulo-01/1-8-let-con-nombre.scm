; fuentes: TYS-6.2-ej2, TYS-6.2-ej1, TSPL-3.2-ej5
; La cuenta regresiva, devuelta como lista, con letrec.
(define (cuenta-regresiva n)
  (letrec ((bajar (lambda (k)
                    (if (= k 0)
                        '(despegue)
                        (cons k (bajar (- k 1)))))))
    (bajar n)))
(cuenta-regresiva 5)                          ; ⇒ (5 4 3 2 1 despegue)

; Con let con nombre: el nombre bajar y su primera llamada, en una sola forma.
(define (cuenta-regresiva-2 n)
  (let bajar ((k n))
    (if (= k 0)
        '(despegue)
        (cons k (bajar (- k 1))))))
(cuenta-regresiva-2 10)                       ; ⇒ (10 9 8 7 6 5 4 3 2 1 despegue)

; Con dos variables: la lista al revés, con una lista acumulada.
(define (reversa l)
  (let vuelta ((resto l) (acumulada '()))
    (if (null? resto)
        acumulada
        (vuelta (cdr resto) (cons (car resto) acumulada)))))
(reversa '(a b c d))                          ; ⇒ (d c b a)
(reversa '())                                 ; ⇒ ()
