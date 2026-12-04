; fuentes: CS3-fa00-f-P1g, CS3-fa03-mt2-P1.10, CS3-sp93-mt2-P2b, CS3-fa91-mt1-P3f
; Funciones con nombres que no dicen nada. Predecir unas llamadas, elegir
; el nombre que dice lo que devuelve cada una y escribir la firma de las
; dos auxiliares de la diferencia de alturas.
;;; contexto
(define (p? palabras)
  (cond ((null? palabras) #t)
        ((null? (cdr palabras)) #t)
        ((eq? (car palabras) (cadr palabras)) #f)
        (else (p? (cdr palabras)))))

(define (q? lista)
  (or (null? lista)
      (and (symbol? (car lista)) (q? (cdr lista)))))

; Las ciudades de una ruta, como pares (nombre . kilómetro); la base de la
; empresa está en el kilómetro 120.
(define kilometro-de-la-base 120)
(define (aux ciudad)
  (abs (- (cdr ciudad) kilometro-de-la-base)))

; Una altura es un par (metros . centímetros).
(define (en-centimetros altura)
  (+ (* 100 (car altura)) (cdr altura)))
(define (diferencia-de-alturas a b)
  (let ((ca (en-centimetros a))
        (cb (en-centimetros b)))
    (cond ((> ca cb) (cons 'primero (- ca cb)))
          ((< ca cb) (cons 'segundo (- cb ca)))
          (else (cons 'iguales 0)))))
;;; predecir
(p? '(sol luna sol))                           ; ⇒ #t
; Ninguna palabra es igual a la que la sigue; que sol aparezca dos veces no importa.
(p? '(sol sol luna))                           ; ⇒ #f
(q? '(sol luna 3))                             ; ⇒ #f
(q? '())                                       ; ⇒ #t
(aux (cons 'rafaela 95))                       ; ⇒ 25
(aux (cons 'tostado 210))                      ; ⇒ 90
(diferencia-de-alturas (cons 1 72) (cons 1 65)) ; ⇒ (primero . 7)
;;; clasificar
; Elegir el nombre que dice lo que devuelve cada función.
; opciones: sin-repetidas-seguidas?, repetidas?, todos-simbolos?, simbolo?, verificar-lista, distancia-a-la-base, calcular-distancia, ciudad
"p?"                                           ; ⇒ sin-repetidas-seguidas?
; Responde si ninguna palabra se repite enseguida. repetidas? diría lo contrario, y verificar-lista es una orden que no dice qué se verifica.
"q?"                                           ; ⇒ todos-simbolos?
; Responde si todos los elementos son símbolos. simbolo? sería un predicado sobre un solo valor.
"aux"                                          ; ⇒ distancia-a-la-base
; Devuelve una distancia: un sustantivo. calcular-distancia es una orden, y ciudad nombra lo que recibe, no lo que devuelve.
;;; escribir
; ? La firma de en-centimetros, como dato.
'((par-de numero numero) -> numero)
; Recibe una altura, un par de números, y devuelve un número de centímetros.
; ? La firma de diferencia-de-alturas.
'(((par-de numero numero) (par-de numero numero)) -> (par-de simbolo numero))
; Dos alturas entran; sale un par con quién es más alto (un símbolo) y por cuánto (un número).
