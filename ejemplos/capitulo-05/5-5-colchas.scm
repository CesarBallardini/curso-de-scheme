; fuentes: CA-ej-colchas
; Colchas de texto. Una imagen es una lista de cadenas del mismo largo,
; una por renglón, de arriba hacia abajo; cada carácter es un cuadradito.

; Las dos primitivas. apilada pone una imagen encima de otra del mismo
; ancho; girada-derecha da un cuarto de vuelta en el sentido de las
; agujas del reloj: la columna de la izquierda, leída de abajo hacia
; arriba, pasa a ser el primer renglón.
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen -> imagen
(define (girada-derecha imagen)
  (map list->string
       (apply map list (map string->list (reverse imagen)))))

; Dos bloques básicos de 3 por 3.
(define ele '("#.." "#.." "###"))
(define diagonal '("#.." ".#." "..#"))

(girada-derecha ele)                           ; ⇒ ("###" "#.." "#..")
(girada-derecha diagonal)                      ; ⇒ ("..#" ".#." "#..")
(apilada ele diagonal)
; ⇒ ("#.." "#.." "###" "#.." ".#." "..#")

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Media vuelta: girar a la derecha después de girar a la derecha.
; firma: imagen -> imagen
(define media-vuelta (componer girada-derecha girada-derecha))

; Un cuarto de vuelta a la izquierda son tres a la derecha.
; firma: imagen -> imagen
(define girada-izquierda (componer girada-derecha media-vuelta))

(media-vuelta ele)                             ; ⇒ ("###" "..#" "..#")
(girada-izquierda ele)                         ; ⇒ ("..#" "..#" "###")

; Dos medias vueltas dejan la imagen como estaba.
(equal? ((componer media-vuelta media-vuelta) ele) ele)
                                               ; ⇒ #t

; Lado a lado: cada renglón de la izquierda seguido del de la derecha.
; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(lado-a-lado ele diagonal)                     ; ⇒ ("#..#.." "#...#." "###..#")

; Un bloque de colcha con los dos motivos, en diagonal.
(define bloque
  (apilada (lado-a-lado ele diagonal)
           (lado-a-lado diagonal ele)))

bloque
; ⇒ ("#..#.." "#...#." "###..#" "#..#.." ".#.#.." "..####")

; Girar el bloque entero es lo mismo que girar las piezas y cambiarlas de
; lugar: en el bloque girado, la ele girada queda arriba a la derecha.
(girada-derecha bloque)
; ⇒ ("..####" ".#.#.." "#..#.." "###..#" "#...#." "#..#..")
