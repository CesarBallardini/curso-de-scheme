; fuentes: NAV-9.7, UA-P03-E6
;;; propuesto
; la-de-mayor-largo: el par (cadena . largo) de la cadena más larga de una
; lista no vacía de cadenas; si varias empatan, la primera de ellas.
; las-de-mayor-largo: la lista de todas las cadenas más largas, en el orden
; en que aparecen.
; (la-de-mayor-largo '("ombu" "jacaranda" "tala")) ; ⇒ ("jacaranda" . 9)
; (las-de-mayor-largo '("pino" "ceibo" "tala" "sauce")) ; ⇒ ("ceibo" "sauce")

; firma: (lista-no-vacia-de cadena) -> (par-de cadena numero)
(define (la-de-mayor-largo l)
  ...)

; firma: (lista-no-vacia-de cadena) -> (lista-de cadena)
(define (las-de-mayor-largo l)
  ...)
;;; solucion
; firma: (lista-no-vacia-de cadena) -> (par-de cadena numero)
(define (la-de-mayor-largo l)
  (let ((primera (cons (car l) (string-length (car l)))))
    (if (null? (cdr l))
        primera
        (let ((del-resto (la-de-mayor-largo (cdr l))))
          (if (>= (cdr primera) (cdr del-resto))
              primera
              del-resto)))))

; las-de-largo: las cadenas de l que tienen n caracteres.
; firma: numero (lista-de cadena) -> (lista-de cadena)
(define (las-de-largo n l)
  (cond ((null? l) '())
        ((= (string-length (car l)) n)
         (cons (car l) (las-de-largo n (cdr l))))
        (else (las-de-largo n (cdr l)))))

; firma: (lista-no-vacia-de cadena) -> (lista-de cadena)
(define (las-de-mayor-largo l)
  (las-de-largo (cdr (la-de-mayor-largo l)) l))
;;; alternativa en-una-pasada
; firma: (lista-no-vacia-de cadena) -> (par-de cadena numero)
(define (la-de-mayor-largo l)
  (let ((primera (cons (car l) (string-length (car l)))))
    (if (null? (cdr l))
        primera
        (let ((del-resto (la-de-mayor-largo (cdr l))))
          (if (>= (cdr primera) (cdr del-resto))
              primera
              del-resto)))))

; Las más largas del resto se comparan con la primera: si la primera es
; más larga, queda sola; si empata, se suma adelante; si es más corta, no
; entra.
; firma: (lista-no-vacia-de cadena) -> (lista-de cadena)
(define (las-de-mayor-largo l)
  (if (null? (cdr l))
      (list (car l))
      (let ((del-resto (las-de-mayor-largo (cdr l)))
            (largo (string-length (car l))))
        (let ((largo-del-resto (string-length (car del-resto))))
          (cond ((> largo largo-del-resto) (list (car l)))
                ((= largo largo-del-resto) (cons (car l) del-resto))
                (else del-resto))))))
;;; pruebas
(probar "la más larga" (la-de-mayor-largo '("ombu" "jacaranda" "tala")) '("jacaranda" . 9))
(probar "empate: la primera" (la-de-mayor-largo '("pino" "ceibo" "tala" "sauce")) '("ceibo" . 5))
(probar "una sola" (la-de-mayor-largo '("algarrobo")) '("algarrobo" . 9))
(probar "con la cadena vacía" (la-de-mayor-largo '("" "a")) '("a" . 1))
(probar "todas las más largas" (las-de-mayor-largo '("pino" "ceibo" "tala" "sauce")) '("ceibo" "sauce"))
(probar "una sola más larga" (las-de-mayor-largo '("ombu" "jacaranda" "tala")) '("jacaranda"))
(probar "todas iguales" (las-de-mayor-largo '("sol" "mar" "pan")) '("sol" "mar" "pan"))
(probar "una sola cadena" (las-de-mayor-largo '("tala")) '("tala"))
