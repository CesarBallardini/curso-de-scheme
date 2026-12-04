; fuentes: DP-3.3-5
;;; propuesto
; Piedra, papel o tijera, entre dos personas y la computadora. Cada ronda
; es una lista (jugada-de-ana jugada-de-beto jugada-de-la-computadora), y
; una partida es una lista de rondas. La piedra le gana a la tijera, la
; tijera al papel y el papel a la piedra; dos jugadas iguales empatan.
; En cada ronda, Ana y Beto juegan cada uno contra la computadora: ganar
; suma un punto, perder resta uno y empatar no cambia nada.
; resultado: 1 si la jugada a le gana a b, -1 si pierde, 0 si empatan.
; puntajes: el par (puntaje-de-ana . puntaje-de-beto) de una partida.
; le-gana?, ya escrita, dice si la jugada a le gana a b.
; (resultado 'papel 'piedra) ; ⇒ 1
; (puntajes partida) ; ⇒ (2 . -1)

(define partida
  '((piedra papel tijera)
    (papel papel piedra)
    (tijera piedra piedra)
    (tijera piedra papel)))

; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (or (and (eq? a 'piedra) (eq? b 'tijera))
      (and (eq? a 'tijera) (eq? b 'papel))
      (and (eq? a 'papel) (eq? b 'piedra))))

; firma: simbolo simbolo -> numero
(define (resultado a b)
  ...)

; firma: (lista-de ronda) -> (par-de numero numero)
(define (puntajes rondas)
  ...)
;;; solucion
(define partida
  '((piedra papel tijera)
    (papel papel piedra)
    (tijera piedra piedra)
    (tijera piedra papel)))

; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (or (and (eq? a 'piedra) (eq? b 'tijera))
      (and (eq? a 'tijera) (eq? b 'papel))
      (and (eq? a 'papel) (eq? b 'piedra))))

; firma: simbolo simbolo -> numero
(define (resultado a b)
  (cond ((le-gana? a b) 1)
        ((le-gana? b a) -1)
        (else 0)))

; Cada ronda suma a cada lado del par lo que esa persona sacó contra la
; computadora: el molde de sumas-pares-e-impares, de la sección.
; firma: (lista-de ronda) -> (par-de numero numero)
(define (puntajes rondas)
  (if (null? rondas)
      (cons 0 0)
      (let ((ana (car (car rondas)))
            (beto (car (cdr (car rondas))))
            (computadora (car (cdr (cdr (car rondas)))))
            (del-resto (puntajes (cdr rondas))))
        (cons (+ (resultado ana computadora) (car del-resto))
              (+ (resultado beto computadora) (cdr del-resto))))))
;;; pruebas
(probar "papel gana" (resultado 'papel 'piedra) 1)
(probar "tijera pierde" (resultado 'tijera 'piedra) -1)
(probar "empate" (resultado 'papel 'papel) 0)
(probar "la partida" (puntajes partida) '(2 . -1))
(probar "una ronda en la que los dos ganan" (puntajes '((papel papel piedra))) '(1 . 1))
(probar "una ronda de empates" (puntajes '((tijera tijera tijera))) '(0 . 0))
(probar "sin rondas" (puntajes '()) '(0 . 0))
