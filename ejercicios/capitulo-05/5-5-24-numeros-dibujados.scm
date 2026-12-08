; fuentes: CA-2.23
;;; propuesto
; lado-a-lado, del ejemplo 5-5-colchas, y los dibujos de las diez
; cifras, de 3 de ancho por 5 de alto, ya están escritos.
; A. imagen-de-cifra: el dibujo de una cifra d, de 0 a 9, con un cond.
; B. imagen-de-numero: el dibujo de un natural n, cifra por cifra, con
;    quotient, remainder y lado-a-lado.
; C. imagen-espaciada: como imagen-de-numero, con una columna de
;    puntos entre cada cifra y la siguiente.
; (imagen-de-cifra 7)       ; ⇒ ("###" "..#" "..#" "..#" "..#")
; (imagen-espaciada 42)
; ⇒ ("#.#.###" "#.#...#" "###.###" "..#.#.." "..#.###")

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define dibujo-cero   '("###" "#.#" "#.#" "#.#" "###"))
(define dibujo-uno    '("..#" "..#" "..#" "..#" "..#"))
(define dibujo-dos    '("###" "..#" "###" "#.." "###"))
(define dibujo-tres   '("###" "..#" "###" "..#" "###"))
(define dibujo-cuatro '("#.#" "#.#" "###" "..#" "..#"))
(define dibujo-cinco  '("###" "#.." "###" "..#" "###"))
(define dibujo-seis   '("###" "#.." "###" "#.#" "###"))
(define dibujo-siete  '("###" "..#" "..#" "..#" "..#"))
(define dibujo-ocho   '("###" "#.#" "###" "#.#" "###"))
(define dibujo-nueve  '("###" "#.#" "###" "..#" "###"))

; firma: natural -> imagen
(define (imagen-de-cifra d)
  ...)

; firma: natural -> imagen
(define (imagen-de-numero n)
  ...)

; firma: natural -> imagen
(define (imagen-espaciada n)
  ...)
;;; solucion
; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define dibujo-cero   '("###" "#.#" "#.#" "#.#" "###"))
(define dibujo-uno    '("..#" "..#" "..#" "..#" "..#"))
(define dibujo-dos    '("###" "..#" "###" "#.." "###"))
(define dibujo-tres   '("###" "..#" "###" "..#" "###"))
(define dibujo-cuatro '("#.#" "#.#" "###" "..#" "..#"))
(define dibujo-cinco  '("###" "#.." "###" "..#" "###"))
(define dibujo-seis   '("###" "#.." "###" "#.#" "###"))
(define dibujo-siete  '("###" "..#" "..#" "..#" "..#"))
(define dibujo-ocho   '("###" "#.#" "###" "#.#" "###"))
(define dibujo-nueve  '("###" "#.#" "###" "..#" "###"))

; firma: natural -> imagen
(define (imagen-de-cifra d)
  (cond ((= d 0) dibujo-cero)
        ((= d 1) dibujo-uno)
        ((= d 2) dibujo-dos)
        ((= d 3) dibujo-tres)
        ((= d 4) dibujo-cuatro)
        ((= d 5) dibujo-cinco)
        ((= d 6) dibujo-seis)
        ((= d 7) dibujo-siete)
        ((= d 8) dibujo-ocho)
        (else dibujo-nueve)))

; Un número de una cifra es su dibujo. Si no, el dibujo de todas las
; cifras menos la última (el cociente por 10) y, a su derecha, la última
; (el resto).
; firma: natural -> imagen
(define (imagen-de-numero n)
  (if (< n 10)
      (imagen-de-cifra n)
      (lado-a-lado (imagen-de-numero (quotient n 10))
                   (imagen-de-cifra (remainder n 10)))))

; Una columna de puntos, del alto de una cifra.
(define separador '("." "." "." "." "."))

; firma: natural -> imagen
(define (imagen-espaciada n)
  (if (< n 10)
      (imagen-de-cifra n)
      (lado-a-lado (lado-a-lado (imagen-espaciada (quotient n 10)) separador)
                   (imagen-de-cifra (remainder n 10)))))
;;; alternativa con-cadena
; Las cifras salen de la cadena del número, y map con varias listas
; junta todos los dibujos de una vez: el renglón k de la imagen es la
; unión de los renglones k de las cifras.
; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define dibujo-cero   '("###" "#.#" "#.#" "#.#" "###"))
(define dibujo-uno    '("..#" "..#" "..#" "..#" "..#"))
(define dibujo-dos    '("###" "..#" "###" "#.." "###"))
(define dibujo-tres   '("###" "..#" "###" "..#" "###"))
(define dibujo-cuatro '("#.#" "#.#" "###" "..#" "..#"))
(define dibujo-cinco  '("###" "#.." "###" "..#" "###"))
(define dibujo-seis   '("###" "#.." "###" "#.#" "###"))
(define dibujo-siete  '("###" "..#" "..#" "..#" "..#"))
(define dibujo-ocho   '("###" "#.#" "###" "#.#" "###"))
(define dibujo-nueve  '("###" "#.#" "###" "..#" "###"))

; La lista de los diez dibujos: el de d está en la posición d.
; firma: natural -> imagen
(define (imagen-de-cifra d)
  (list-ref (list dibujo-cero dibujo-uno dibujo-dos dibujo-tres dibujo-cuatro
                  dibujo-cinco dibujo-seis dibujo-siete dibujo-ocho dibujo-nueve)
            d))

; firma: natural -> (lista-de natural)
(define (cifras n)
  (map (lambda (c) (- (char->integer c) (char->integer #\0)))
       (string->list (number->string n))))

; firma: natural -> imagen
(define (imagen-de-numero n)
  (apply map string-append (map imagen-de-cifra (cifras n))))

(define separador '("." "." "." "." "."))

; Los elementos de l con s entre cada uno y el siguiente.
; firma: a (lista-no-vacia-de a) -> (lista-no-vacia-de a)
(define (intercalada s l)
  (if (null? (cdr l))
      l
      (cons (car l) (cons s (intercalada s (cdr l))))))

; firma: natural -> imagen
(define (imagen-espaciada n)
  (apply map string-append
         (intercalada separador (map imagen-de-cifra (cifras n)))))
;;; pruebas
(probar "A: el siete" (imagen-de-cifra 7) '("###" "..#" "..#" "..#" "..#"))
(probar "A: el cero" (imagen-de-cifra 0) '("###" "#.#" "#.#" "#.#" "###"))
(probar "A: las diez cifras"
        (map imagen-de-cifra '(0 1 2 3 4 5 6 7 8 9))
        (list dibujo-cero dibujo-uno dibujo-dos dibujo-tres dibujo-cuatro
              dibujo-cinco dibujo-seis dibujo-siete dibujo-ocho dibujo-nueve))

(probar "B: una sola cifra" (imagen-de-numero 4) dibujo-cuatro)
(probar "B: el cero" (imagen-de-numero 0) dibujo-cero)
(probar "B: 143"
        (imagen-de-numero 143)
        '("..##.####" "..##.#..#" "..#######" "..#..#..#" "..#..####"))
(probar "B: un cero al final" (imagen-de-numero 10)
        '("..####" "..##.#" "..##.#" "..##.#" "..####"))
(probar "B: ceros en el medio" (imagen-de-numero 100)
        '("..#######" "..##.##.#" "..##.##.#" "..##.##.#" "..#######"))
(probar "B: el ancho de un número de cuatro cifras"
        (string-length (car (imagen-de-numero 2026)))
        12)

(probar "C: una sola cifra, sin separador" (imagen-espaciada 8) dibujo-ocho)
(probar "C: 42" (imagen-espaciada 42)
        '("#.#.###" "#.#...#" "###.###" "..#.#.." "..#.###"))
(probar "C: 105" (imagen-espaciada 105)
        '("..#.###.###" "..#.#.#.#.." "..#.#.#.###" "..#.#.#...#" "..#.###.###"))
(probar "C: 2026"
        (imagen-espaciada 2026)
        '("###.###.###.###" "..#.#.#...#.#.." "###.#.#.###.###" "#...#.#.#...#.#"
          "###.###.###.###"))
