; fuentes: UA-P02-E6a, UA-P02-E6b
;;; propuesto
; Una carta de la baraja española es un símbolo de dos caracteres: el
; palo (o oros, c copas, e espadas, b bastos) y el valor (1 a 7, s sota, c
; caballo, r rey). 'e7 es el siete de espadas y 'cs la sota de copas.
; - palo: el palo, como símbolo: oros, copas, espadas o bastos;
; - valor: el valor, como número: 1 a 7, la sota 10, el caballo 11 y el
;   rey 12;
; - par-de-la-carta: el par (valor . palo);
; - jugada: para una mano de tres cartas, (trio v) si las tres tienen el
;   valor v, (pareja v) si exactamente dos lo tienen, y (nada) si no.
; Los caracteres del símbolo se obtienen con symbol->string y string-ref.
; (par-de-la-carta 'e7) ; ⇒ (7 . espadas)

; firma: simbolo -> simbolo
(define (palo carta)
  ...)

; firma: simbolo -> numero
(define (valor carta)
  ...)

; firma: simbolo -> (par-de numero simbolo)
(define (par-de-la-carta carta)
  ...)

(define (jugada c1 c2 c3)
  ...)
;;; solucion
; firma: simbolo -> simbolo
(define (palo carta)
  (case (string-ref (symbol->string carta) 0)
    ((#\o) 'oros)
    ((#\c) 'copas)
    ((#\e) 'espadas)
    ((#\b) 'bastos)))

; firma: simbolo -> numero
(define (valor carta)
  (let ((caracter (string-ref (symbol->string carta) 1)))
    (case caracter
      ((#\s) 10)
      ((#\c) 11)
      ((#\r) 12)
      (else (- (char->integer caracter) (char->integer #\0))))))

; firma: simbolo -> (par-de numero simbolo)
(define (par-de-la-carta carta)
  (cons (valor carta) (palo carta)))

(define (jugada c1 c2 c3)
  (let ((v1 (valor c1)) (v2 (valor c2)) (v3 (valor c3)))
    (cond ((and (= v1 v2) (= v2 v3)) (list 'trio v1))
          ((or (= v1 v2) (= v1 v3)) (list 'pareja v1))
          ((= v2 v3) (list 'pareja v2))
          (else (list 'nada)))))
;;; pruebas
(probar "(palo 'e7)" (palo 'e7) 'espadas)
(probar "(palo 'cs)" (palo 'cs) 'copas)
(probar "(valor 'e7)" (valor 'e7) 7)
(probar "las figuras" (map valor '(os oc or)) '(10 11 12))
(probar "el caballo de copas" (par-de-la-carta 'cc) '(11 . copas))
(probar "(par-de-la-carta 'e7)" (par-de-la-carta 'e7) '(7 . espadas))
(probar "el as de bastos" (par-de-la-carta 'b1) '(1 . bastos))
(probar "un trío" (jugada 'o3 'c3 'e3) '(trio 3))
(probar "una pareja en las dos primeras" (jugada 'br 'or 'e5) '(pareja 12))
(probar "una pareja en la primera y la última" (jugada 'b4 'os 'c4) '(pareja 4))
(probar "una pareja en las dos últimas" (jugada 'e1 'oc 'bc) '(pareja 11))
(probar "nada" (jugada 'o1 'c2 'e3) '(nada))
