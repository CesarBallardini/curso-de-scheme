; fuentes: HtDP2e-mp-25.1, HtDP2e-ej-421, HtDP2e-ej-422, HtDP2e-ej-423, HtDP2e-ej-433, HtDP2e-ej-454
;;; propuesto
; en-trozos: la lista l partida en sublistas de n elementos, en orden; la
; última puede tener menos. Usar primeros y sin-los-primeros, ya escritas.
; en-trozos-o-falso: lo mismo, pero #f si n es 0.
; cadena-en-trozos: una cadena partida en cadenas de n caracteres.
; matriz-de: la matriz de n filas de n números, a partir de la lista de
; sus n² números, fila por fila.
; (en-trozos '(a b c d e) 2) ; ⇒ ((a b) (c d) (e))
; (cadena-en-trozos "abcdefg" 3) ; ⇒ ("abc" "def" "g")
; (matriz-de 2 '(1 2 3 4)) ; ⇒ ((1 2) (3 4))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) numero -> (lista-de (lista-de a))
(define (en-trozos l n)
  ...)

; firma: (lista-de a) numero -> (lista-de (lista-de a)) o #f
(define (en-trozos-o-falso l n)
  ...)

; firma: cadena numero -> (lista-de cadena)
(define (cadena-en-trozos s n)
  ...)

; firma: numero (lista-de numero) -> matriz
(define (matriz-de n l)
  ...)
;;; solucion
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; La recursión no es sobre el cdr: es sobre la lista sin sus n primeros,
; que es más corta mientras n sea mayor que 0.
; firma: (lista-de a) numero -> (lista-de (lista-de a))
(define (en-trozos l n)
  (if (null? l)
      '()
      (cons (primeros n l)
            (en-trozos (sin-los-primeros n l) n))))

; firma: (lista-de a) numero -> (lista-de (lista-de a)) o #f
(define (en-trozos-o-falso l n)
  (if (= n 0)
      #f
      (en-trozos l n)))

; firma: cadena numero -> (lista-de cadena)
(define (cadena-en-trozos s n)
  (if (<= (string-length s) n)
      (if (= (string-length s) 0) '() (list s))
      (cons (substring s 0 n)
            (cadena-en-trozos (substring s n (string-length s)) n))))

; firma: numero (lista-de numero) -> matriz
(define (matriz-de n l)
  (en-trozos l n))
;;; pruebas
(probar "trozos de dos" (en-trozos '(a b c d e) 2) '((a b) (c d) (e)))
(probar "trozos justos" (en-trozos '(1 2 3 4 5 6) 3) '((1 2 3) (4 5 6)))
(probar "un trozo grande" (en-trozos '(1 2) 5) '((1 2)))
(probar "la vacía" (en-trozos '() 3) '())
(probar "o falso con cero" (en-trozos-o-falso '(1 2) 0) #f)
(probar "o falso con dos" (en-trozos-o-falso '(1 2 3) 2) '((1 2) (3)))
(probar "cadena" (cadena-en-trozos "abcdefg" 3) '("abc" "def" "g"))
(probar "cadena justa" (cadena-en-trozos "abcd" 2) '("ab" "cd"))
(probar "cadena vacía" (cadena-en-trozos "" 2) '())
(probar "matriz" (matriz-de 2 '(1 2 3 4)) '((1 2) (3 4)))
(probar "matriz de tres" (matriz-de 3 '(1 0 0 0 1 0 0 0 1)) '((1 0 0) (0 1 0) (0 0 1)))
;;; contexto
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

(define (en-trozos l n)
  (if (null? l)
      '()
      (cons (primeros n l)
            (en-trozos (sin-los-primeros n l) n))))
;;; predecir
(en-trozos '(a b c) 1)                         ; ⇒ ((a) (b) (c))
; Trozos de uno: cada elemento en su propia lista.
(en-trozos '() 0)                              ; ⇒ ()
; Con la vacía, la recursión no empieza: no importa n.
(en-trozos '(a b) 0)                           ; ⇒ no-termina
; Con n = 0, los primeros 0 son (), y sin los primeros 0 queda la misma lista: la llamada recursiva recibe otra vez (a b), y cada vuelta agrega un () pendiente.
