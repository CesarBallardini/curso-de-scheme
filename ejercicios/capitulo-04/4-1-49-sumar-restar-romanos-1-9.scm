; fuentes: DP-4.2-3
;;; propuesto
; Los números romanos del 1 al 9 son un tipo enumerado: los símbolos
; i, ii, iii, iv, v, vi, vii, viii e ix, cada uno un valor, sin partes.
; Un valor más, fuera-de-rango, es el resultado de una cuenta que se sale
; del rango de 1 a 9.
; - siguiente-romano: el romano que sigue a r (el de ix está fuera de
;   rango);
; - anterior-romano: el romano anterior a r (el de i está fuera de rango).
; Las dos dan fuera-de-rango si reciben fuera-de-rango.
; - suma-romana y resta-romana: a + b y a - b, usando solo la sucesión
;   (siguiente-romano y anterior-romano) y el símbolo de la unidad, i:
;   nada de números de Scheme. Si a o b están fuera de rango, o el
;   resultado no va del 1 al 9, dan fuera-de-rango.
; (siguiente-romano 'iv) ; ⇒ v
; (suma-romana 'iii 'iv) ; ⇒ vii
; (resta-romana 'v 'iv) ; ⇒ i
; (resta-romana 'iv 'iv) ; ⇒ fuera-de-rango

; firma: romano -> romano
(define (siguiente-romano r)
  ...)

; firma: romano -> romano
(define (anterior-romano r)
  ...)

; firma: romano romano -> romano
(define (suma-romana a b)
  ...)

; firma: romano romano -> romano
(define (resta-romana a b)
  ...)
;;; solucion
; Una cláusula por valor del tipo: la sucesión es una tabla.
; firma: romano -> romano
(define (siguiente-romano r)
  (case r
    ((i) 'ii)
    ((ii) 'iii)
    ((iii) 'iv)
    ((iv) 'v)
    ((v) 'vi)
    ((vi) 'vii)
    ((vii) 'viii)
    ((viii) 'ix)
    (else 'fuera-de-rango)))

; firma: romano -> romano
(define (anterior-romano r)
  (case r
    ((ii) 'i)
    ((iii) 'ii)
    ((iv) 'iii)
    ((v) 'iv)
    ((vi) 'v)
    ((vii) 'vi)
    ((viii) 'vii)
    ((ix) 'viii)
    (else 'fuera-de-rango)))

; suma-romana: a + i es el siguiente de a; a + b es (a + 1) + (b - 1).
; firma: romano romano -> romano
(define (suma-romana a b)
  (cond ((eq? b 'fuera-de-rango) 'fuera-de-rango)
        ((eq? b 'i) (siguiente-romano a))
        (else (suma-romana (siguiente-romano a) (anterior-romano b)))))

; resta-romana: a - i es el anterior de a; a - b es (a - 1) - (b - 1).
; firma: romano romano -> romano
(define (resta-romana a b)
  (cond ((eq? b 'fuera-de-rango) 'fuera-de-rango)
        ((eq? b 'i) (anterior-romano a))
        (else (resta-romana (anterior-romano a) (anterior-romano b)))))
;;; alternativa con-palotes
; firma: romano -> romano
(define (siguiente-romano r)
  (case r
    ((i) 'ii)
    ((ii) 'iii)
    ((iii) 'iv)
    ((iv) 'v)
    ((v) 'vi)
    ((vi) 'vii)
    ((vii) 'viii)
    ((viii) 'ix)
    (else 'fuera-de-rango)))

; firma: romano -> romano
(define (anterior-romano r)
  (case r
    ((ii) 'i)
    ((iii) 'ii)
    ((iv) 'iii)
    ((v) 'iv)
    ((vi) 'v)
    ((vii) 'vi)
    ((viii) 'vii)
    ((ix) 'viii)
    (else 'fuera-de-rango)))

; palotes: el romano escrito solo con la unidad: iv es (i i i i).
; firma: romano -> (lista-de simbolo)
(define (palotes r)
  (if (eq? r 'i)
      '(i)
      (cons 'i (palotes (anterior-romano r)))))

; romano-de-palotes: el romano de una lista de palotes, contando desde i
; con la sucesión; la lista vacía es el cero, que está fuera de rango.
; firma: (lista-de simbolo) -> romano
(define (romano-de-palotes l)
  (cond ((null? l) 'fuera-de-rango)
        ((null? (cdr l)) 'i)
        (else (siguiente-romano (romano-de-palotes (cdr l))))))

; palotes-restantes: los palotes de l que quedan después de tachar uno
; por cada palote de m.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (palotes-restantes l m)
  (cond ((null? m) l)
        ((null? l) '())
        (else (palotes-restantes (cdr l) (cdr m)))))

; fuera?: si alguno de los dos está fuera de rango.
; firma: romano romano -> booleano
(define (fuera? a b)
  (or (eq? a 'fuera-de-rango) (eq? b 'fuera-de-rango)))

; Sumar es juntar los palotes.
; firma: romano romano -> romano
(define (suma-romana a b)
  (if (fuera? a b)
      'fuera-de-rango
      (romano-de-palotes (append (palotes a) (palotes b)))))

; Restar es tachar los palotes de b en los de a.
; firma: romano romano -> romano
(define (resta-romana a b)
  (if (fuera? a b)
      'fuera-de-rango
      (romano-de-palotes (palotes-restantes (palotes a) (palotes b)))))
;;; pruebas
(probar "el siguiente" (siguiente-romano 'iv) 'v)
(probar "el siguiente de viii" (siguiente-romano 'viii) 'ix)
(probar "el siguiente de ix" (siguiente-romano 'ix) 'fuera-de-rango)
(probar "el siguiente fuera de rango" (siguiente-romano 'fuera-de-rango) 'fuera-de-rango)
(probar "el anterior" (anterior-romano 'v) 'iv)
(probar "el anterior de ii" (anterior-romano 'ii) 'i)
(probar "el anterior de i" (anterior-romano 'i) 'fuera-de-rango)
(probar "el anterior fuera de rango" (anterior-romano 'fuera-de-rango) 'fuera-de-rango)
(probar "tres más cuatro" (suma-romana 'iii 'iv) 'vii)
(probar "uno más uno" (suma-romana 'i 'i) 'ii)
(probar "cuatro más cinco" (suma-romana 'iv 'v) 'ix)
(probar "dos más siete" (suma-romana 'ii 'vii) 'ix)
(probar "cinco más cinco se pasa" (suma-romana 'v 'v) 'fuera-de-rango)
(probar "uno más nueve se pasa" (suma-romana 'i 'ix) 'fuera-de-rango)
(probar "nueve más uno se pasa" (suma-romana 'ix 'i) 'fuera-de-rango)
(probar "la suma conmuta" (list (suma-romana 'vi 'ii) (suma-romana 'ii 'vi)) '(viii viii))
(probar "nueve menos cuatro" (resta-romana 'ix 'iv) 'v)
(probar "ocho menos uno" (resta-romana 'viii 'i) 'vii)
(probar "cinco menos cuatro" (resta-romana 'v 'iv) 'i)
(probar "cuatro menos cuatro es cero" (resta-romana 'iv 'iv) 'fuera-de-rango)
(probar "tres menos cinco es negativo" (resta-romana 'iii 'v) 'fuera-de-rango)
(probar "sumar y restar" (resta-romana (suma-romana 'iii 'v) 'v) 'iii)
(probar "sumar fuera de rango" (list (suma-romana 'fuera-de-rango 'ii) (suma-romana 'ii 'fuera-de-rango))
        '(fuera-de-rango fuera-de-rango))
(probar "restar fuera de rango" (list (resta-romana 'fuera-de-rango 'i) (resta-romana 'v 'fuera-de-rango))
        '(fuera-de-rango fuera-de-rango))
