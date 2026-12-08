; fuentes: CA-1.8, CA-1.9, CA-1.10
;;; propuesto
; Las dos primitivas de las colchas, componer y los dos bloques, del
; ejemplo 5-5-colchas. Con ellas, y sin string-append, map ni
; string->list:
; A. media-vuelta y girada-izquierda.
; B. lado-a-lado: la imagen izquierda y a su derecha la otra, las dos
;    del mismo alto.
; C. molinete: cuatro copias de una imagen cuadrada. Arriba a la
;    izquierda, la imagen; arriba a la derecha, girada a la derecha;
;    abajo a la derecha, media vuelta; abajo a la izquierda, girada a la
;    izquierda.
; (lado-a-lado '("ab" "cd") '("x" "y"))          ; ⇒ ("abx" "cdy")
; (molinete '("ab" "cd"))                        ; ⇒ ("abca" "cddb" "bddc" "acba")

; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen -> imagen
(define (girada-derecha imagen)
  (map list->string
       (apply map list (map string->list (reverse imagen)))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

(define ele '("#.." "#.." "###"))
(define diagonal '("#.." ".#." "..#"))

; firma: imagen -> imagen
(define (media-vuelta imagen)
  ...)

; firma: imagen -> imagen
(define (girada-izquierda imagen)
  ...)

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  ...)

; firma: imagen -> imagen
(define (molinete imagen)
  ...)
;;; solucion
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen -> imagen
(define (girada-derecha imagen)
  (map list->string
       (apply map list (map string->list (reverse imagen)))))

(define ele '("#.." "#.." "###"))
(define diagonal '("#.." ".#." "..#"))

; Dos cuartos de vuelta a la derecha.
; firma: imagen -> imagen
(define (media-vuelta imagen)
  (girada-derecha (girada-derecha imagen)))

; Tres cuartos a la derecha son uno a la izquierda.
; firma: imagen -> imagen
(define (girada-izquierda imagen)
  (girada-derecha (media-vuelta imagen)))

; Las dos giradas a la izquierda quedan una sobre otra; el cuarto de
; vuelta a la derecha lleva la de arriba a la derecha. Por eso arriba va
; la derecha.
; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (girada-derecha (apilada (girada-izquierda derecha)
                           (girada-izquierda izquierda))))

; firma: imagen -> imagen
(define (molinete imagen)
  (apilada (lado-a-lado imagen (girada-derecha imagen))
           (lado-a-lado (girada-izquierda imagen) (media-vuelta imagen))))
;;; alternativa con-componer
; Los giros sin nombrar la imagen, como en el ejemplo 5-5-colchas.
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen -> imagen
(define (girada-derecha imagen)
  (map list->string
       (apply map list (map string->list (reverse imagen)))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

(define ele '("#.." "#.." "###"))
(define diagonal '("#.." ".#." "..#"))

; firma: imagen -> imagen
(define media-vuelta (componer girada-derecha girada-derecha))

; firma: imagen -> imagen
(define girada-izquierda (componer girada-derecha media-vuelta))

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (girada-derecha (apilada (girada-izquierda derecha)
                           (girada-izquierda izquierda))))

; firma: imagen -> imagen
(define (molinete imagen)
  (apilada (lado-a-lado imagen (girada-derecha imagen))
           (lado-a-lado (girada-izquierda imagen) (media-vuelta imagen))))
;;; alternativa por-columnas
; El molinete armado por columnas: la de la izquierda tiene la imagen y,
; debajo, la girada a la izquierda; la de la derecha, la girada a la
; derecha y, debajo, la media vuelta.
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen -> imagen
(define (girada-derecha imagen)
  (map list->string
       (apply map list (map string->list (reverse imagen)))))

(define ele '("#.." "#.." "###"))
(define diagonal '("#.." ".#." "..#"))

; firma: imagen -> imagen
(define (media-vuelta imagen)
  (girada-derecha (girada-derecha imagen)))

; firma: imagen -> imagen
(define (girada-izquierda imagen)
  (girada-derecha (media-vuelta imagen)))

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (girada-derecha (apilada (girada-izquierda derecha)
                           (girada-izquierda izquierda))))

; firma: imagen -> imagen
(define (molinete imagen)
  (lado-a-lado (apilada imagen (girada-izquierda imagen))
               (apilada (girada-derecha imagen) (media-vuelta imagen))))
;;; pruebas
(probar "A: media vuelta de ele" (media-vuelta ele) '("###" "..#" "..#"))
(probar "A: media vuelta de una imagen de 2 por 3" (media-vuelta '("ab" "cd" "ef"))
        '("fe" "dc" "ba"))
(probar "A: un cuarto a la izquierda de ele" (girada-izquierda ele) '("..#" "..#" "###"))
(probar "A: un cuarto a la izquierda de una imagen de 3 por 2"
        (girada-izquierda '("abc" "def"))
        '("cf" "be" "ad"))
(probar "A: a la izquierda y después a la derecha, la misma imagen"
        (girada-derecha (girada-izquierda '("abc" "def")))
        '("abc" "def"))

(probar "B: ele y diagonal" (lado-a-lado ele diagonal) '("#..#.." "#...#." "###..#"))
(probar "B: en el otro orden" (lado-a-lado diagonal ele) '("#..#.." ".#.#.." "..####"))
(probar "B: anchos distintos" (lado-a-lado '("ab" "cd" "ef") '("x" "y" "z"))
        '("abx" "cdy" "efz"))
(probar "B: un solo renglón" (lado-a-lado '("sol") '("mar")) '("solmar"))

(probar "C: con letras se ve cada copia" (molinete '("ab" "cd"))
        '("abca" "cddb" "bddc" "acba"))
(probar "C: el molinete de ele"
        (molinete ele)
        '("#..###" "#..#.." "####.." "..####" "..#..#" "###..#"))
(probar "C: el molinete de diagonal es una cruz"
        (molinete diagonal)
        '("#....#" ".#..#." "..##.." "..##.." ".#..#." "#....#"))
(probar "C: el molinete aplicado dos veces"
        (molinete (molinete diagonal))
        '("#....##....#" ".#..#..#..#." "..##....##.." "..##....##.." ".#..#..#..#."
          "#....##....#" "#....##....#" ".#..#..#..#." "..##....##.." "..##....##.."
          ".#..#..#..#." "#....##....#"))
(probar "C: tres veces, 24 renglones de 24"
        (let ((colcha (molinete (molinete (molinete ele)))))
          (list (length colcha) (string-length (car colcha))))
        '(24 24))
;;; contexto
; Las primitivas y los bloques del ejemplo 5-5-colchas, y dos imágenes
; chicas: punta, de 2 por 2, y barra, de un renglón.
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen -> imagen
(define (girada-derecha imagen)
  (map list->string
       (apply map list (map string->list (reverse imagen)))))

(define ele '("#.." "#.." "###"))
(define diagonal '("#.." ".#." "..#"))
(define punta '("#." ".."))
(define barra '("###"))
;;; predecir
; Predecir cada imagen como la escribe el intérprete: una lista de
; cadenas. Si la expresión da error, la respuesta es error.
(girada-derecha punta)                         ; ⇒ (".#" "..")
; El cuadradito de arriba a la izquierda pasa a estar arriba a la derecha, como en un reloj.
(girada-derecha (girada-derecha punta))        ; ⇒ (".." ".#")
; Dos cuartos de vuelta: el cuadradito queda en la esquina opuesta.
(girada-derecha barra)                         ; ⇒ ("#" "#" "#")
; Un renglón de 3 girado es una columna de 3: tres renglones de un carácter.
(apilada barra barra)                          ; ⇒ ("###" "###")
; apilada junta los renglones: la de arriba primero.
(apilada punta (girada-derecha punta))         ; ⇒ ("#." ".." ".#" "..")
; Arriba punta, abajo punta girada: una imagen de 2 de ancho y 4 de alto.
(apilada (apilada punta punta) (apilada (girada-derecha punta) punta))
                                               ; ⇒ ("#." ".." "#." ".." ".#" ".." "#." "..")
; Las apiladas anidadas dan una sola columna de cuatro piezas; la tercera es la girada.
(girada-derecha (apilada punta punta))         ; ⇒ (".#.#" "....")
; La columna de 2 por 4 girada es una fila de 4 por 2: la columna de la izquierda, leída de abajo arriba, es el primer renglón.
(length (apilada ele diagonal))                ; ⇒ 6
; Dos imágenes de 3 renglones dan 6 renglones.
(equal? (girada-derecha (girada-derecha (girada-derecha (girada-derecha ele)))) ele)
                                               ; ⇒ #t
; Cuatro cuartos de vuelta son una vuelta entera.
(apilada ele)                                  ; ⇒ error
; apilada recibe dos imágenes.
(girada-derecha ele diagonal)                  ; ⇒ error
; girada-derecha recibe una sola imagen.
;;; escribir
; ? Solo con apilada, girada-derecha y punta, la imagen
;   ("#." ".." ".." "#."): punta y, debajo, punta girada a la izquierda.
(apilada punta (girada-derecha (girada-derecha (girada-derecha punta))))
; Girada a la izquierda es girada tres veces a la derecha.
; ? Como lista (ancho alto), el tamaño de la colcha que da el molinete
;   aplicado tres veces a ele (sin molinete: una cuenta).
(list (* 3 2 2 2) (* 3 2 2 2))
; Cada molinete duplica el ancho y el alto: 3, 6, 12, 24. Escribir (24 24) da el mismo valor.
