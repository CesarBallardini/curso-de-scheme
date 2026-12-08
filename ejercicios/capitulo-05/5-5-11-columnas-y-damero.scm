; fuentes: CA-2.13, CA-2.14, CA-2.15, CA-3.3
;;; propuesto
; apilada y lado-a-lado, del ejemplo 5-5-colchas, ya están escritas.
; A. columna: n copias de la imagen, una debajo de otra (n desde 1).
; B. colcha: una colcha de ancho por alto copias de la imagen, con
;    columna y lado-a-lado.
; C. en-negativo: la imagen con cada # cambiado por . y cada . por #.
; D. damero: ancho por alto copias que alternan imagen e inversa en cada
;    fila y en cada columna; arriba a la izquierda va imagen.
; E. columna-de-cola, colcha-de-cola y damero-de-cola: los mismos
;    valores que columna, colcha y damero, con procesos iterativos.
; (colcha '("ab" "cd") 3 2)       ; ⇒ ("ababab" "cdcdcd" "ababab" "cdcdcd")
; (damero '("#") '(".") 3 2)      ; ⇒ ("#.#" ".#.")

; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define ele '("#.." "#.." "###"))

; firma: imagen natural-positivo -> imagen
(define (columna imagen n)
  ...)

; firma: imagen natural-positivo natural-positivo -> imagen
(define (colcha imagen ancho alto)
  ...)

; firma: imagen -> imagen
(define (en-negativo imagen)
  ...)

; firma: imagen imagen natural-positivo natural-positivo -> imagen
(define (damero imagen inversa ancho alto)
  ...)

; firma: imagen natural-positivo -> imagen
(define (columna-de-cola imagen n)
  ...)

; firma: imagen natural-positivo natural-positivo -> imagen
(define (colcha-de-cola imagen ancho alto)
  ...)

; firma: imagen imagen natural-positivo natural-positivo -> imagen
(define (damero-de-cola imagen inversa ancho alto)
  ...)
;;; solucion
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define ele '("#.." "#.." "###"))

; Una copia arriba, y debajo una columna de n - 1.
; firma: imagen natural-positivo -> imagen
(define (columna imagen n)
  (if (= n 1)
      imagen
      (apilada imagen (columna imagen (- n 1)))))

; Una columna a la izquierda, y a su derecha una colcha con una columna
; menos.
; firma: imagen natural-positivo natural-positivo -> imagen
(define (colcha imagen ancho alto)
  (if (= ancho 1)
      (columna imagen alto)
      (lado-a-lado (columna imagen alto)
                   (colcha imagen (- ancho 1) alto))))

; firma: caracter -> caracter
(define (caracter-en-negativo c)
  (cond ((char=? c #\#) #\.)
        ((char=? c #\.) #\#)
        (else c)))

; firma: imagen -> imagen
(define (en-negativo imagen)
  (map (lambda (renglon)
         (list->string (map caracter-en-negativo (string->list renglon))))
       imagen))

; Arriba imagen, y debajo una columna que empieza con la otra: los
; papeles se cambian en cada llamada.
; firma: imagen imagen natural-positivo -> imagen
(define (columna-alternada imagen otra n)
  (if (= n 1)
      imagen
      (apilada imagen (columna-alternada otra imagen (- n 1)))))

; La primera columna empieza con imagen; el resto del damero, con la
; inversa.
; firma: imagen imagen natural-positivo natural-positivo -> imagen
(define (damero imagen inversa ancho alto)
  (if (= ancho 1)
      (columna-alternada imagen inversa alto)
      (lado-a-lado (columna-alternada imagen inversa alto)
                   (damero inversa imagen (- ancho 1) alto))))

; hecha tiene siempre k copias.
; firma: imagen natural-positivo -> imagen
(define (columna-de-cola imagen n)
  (let copias ((k 1) (hecha imagen))
    (if (= k n)
        hecha
        (copias (+ k 1) (apilada imagen hecha)))))

; hecha tiene siempre k columnas.
; firma: imagen natural-positivo natural-positivo -> imagen
(define (colcha-de-cola imagen ancho alto)
  (let ((una (columna-de-cola imagen alto)))
    (let columnas ((k 1) (hecha una))
      (if (= k ancho)
          hecha
          (columnas (+ k 1) (lado-a-lado una hecha))))))

; Se arma de abajo hacia arriba: hecha tiene las piezas de la k + 1 a la
; n, y la pieza k es imagen si k es impar.
; firma: imagen imagen natural-positivo -> imagen
(define (columna-alternada-de-cola imagen otra n)
  (let piezas ((k (- n 1))
               (hecha (if (odd? n) imagen otra)))
    (if (= k 0)
        hecha
        (piezas (- k 1) (apilada (if (odd? k) imagen otra) hecha)))))

; De derecha a izquierda: hecha tiene las columnas de la j + 1 al ancho,
; y la columna j empieza con imagen si j es impar.
; firma: imagen imagen natural-positivo natural-positivo -> imagen
(define (damero-de-cola imagen inversa ancho alto)
  (let ((impar (columna-alternada-de-cola imagen inversa alto))
        (par (columna-alternada-de-cola inversa imagen alto)))
    (let columnas ((j (- ancho 1))
                   (hecha (if (odd? ancho) impar par)))
      (if (= j 0)
          hecha
          (columnas (- j 1) (lado-a-lado (if (odd? j) impar par) hecha))))))
;;; alternativa por-filas
; La colcha y el damero armados por filas: primero una fila de copias
; lado a lado, después una columna de filas.
; firma: imagen imagen -> imagen
(define (apilada arriba abajo)
  (append arriba abajo))

; firma: imagen imagen -> imagen
(define (lado-a-lado izquierda derecha)
  (map string-append izquierda derecha))

(define ele '("#.." "#.." "###"))

; firma: imagen natural-positivo -> imagen
(define (columna imagen n)
  (if (= n 1)
      imagen
      (apilada imagen (columna imagen (- n 1)))))

; firma: imagen natural-positivo -> imagen
(define (fila imagen n)
  (if (= n 1)
      imagen
      (lado-a-lado imagen (fila imagen (- n 1)))))

; firma: imagen natural-positivo natural-positivo -> imagen
(define (colcha imagen ancho alto)
  (columna (fila imagen ancho) alto))

; firma: caracter -> caracter
(define (caracter-en-negativo c)
  (cond ((char=? c #\#) #\.)
        ((char=? c #\.) #\#)
        (else c)))

; firma: imagen -> imagen
(define (en-negativo imagen)
  (map (lambda (renglon)
         (list->string (map caracter-en-negativo (string->list renglon))))
       imagen))

; firma: imagen imagen natural-positivo -> imagen
(define (fila-alternada imagen otra n)
  (if (= n 1)
      imagen
      (lado-a-lado imagen (fila-alternada otra imagen (- n 1)))))

; firma: imagen imagen natural-positivo natural-positivo -> imagen
(define (damero imagen inversa ancho alto)
  (if (= alto 1)
      (fila-alternada imagen inversa ancho)
      (apilada (fila-alternada imagen inversa ancho)
               (damero inversa imagen ancho (- alto 1)))))

; firma: imagen natural-positivo -> imagen
(define (columna-de-cola imagen n)
  (let copias ((k 1) (hecha imagen))
    (if (= k n)
        hecha
        (copias (+ k 1) (apilada imagen hecha)))))

; firma: imagen natural-positivo -> imagen
(define (fila-de-cola imagen n)
  (let copias ((k 1) (hecha imagen))
    (if (= k n)
        hecha
        (copias (+ k 1) (lado-a-lado imagen hecha)))))

; firma: imagen natural-positivo natural-positivo -> imagen
(define (colcha-de-cola imagen ancho alto)
  (columna-de-cola (fila-de-cola imagen ancho) alto))

; De abajo hacia arriba: hecha tiene las filas de la k + 1 al alto, y la
; fila k empieza con imagen si k es impar.
; firma: imagen imagen natural-positivo natural-positivo -> imagen
(define (damero-de-cola imagen inversa ancho alto)
  (let ((impar (fila-alternada imagen inversa ancho))
        (par (fila-alternada inversa imagen ancho)))
    (let filas ((k (- alto 1))
                (hecha (if (odd? alto) impar par)))
      (if (= k 0)
          hecha
          (filas (- k 1) (apilada (if (odd? k) impar par) hecha))))))
;;; pruebas
(probar "A: tres copias de un renglón" (columna '("ab") 3) '("ab" "ab" "ab"))
(probar "A: una sola copia" (columna ele 1) ele)
(probar "A: dos copias de dos renglones" (columna '("#." ".#") 2) '("#." ".#" "#." ".#"))

(probar "B: 3 de ancho por 2 de alto" (colcha '("ab" "cd") 3 2)
        '("ababab" "cdcdcd" "ababab" "cdcdcd"))
(probar "B: el ancho primero, después el alto"
        (list (colcha '("ab") 3 1) (colcha '("ab") 1 3))
        '(("ababab") ("ab" "ab" "ab")))
(probar "B: una sola copia" (colcha ele 1 1) ele)
(probar "B: 2 por 3 de una imagen angosta" (colcha '("a" "b") 2 3)
        '("aa" "bb" "aa" "bb" "aa" "bb"))

(probar "C: ele en negativo" (en-negativo ele) '(".##" ".##" "..."))
(probar "C: dos veces en negativo, la misma imagen" (en-negativo (en-negativo ele)) ele)
(probar "C: un renglón" (en-negativo '("#.#.")) '(".#.#"))

(probar "D: un tablero de 3 por 2" (damero '("#") '(".") 3 2) '("#.#" ".#."))
(probar "D: un tablero de 5 por 4" (damero '("#") '(".") 5 4)
        '("#.#.#" ".#.#." "#.#.#" ".#.#."))
(probar "D: con dos imágenes cualesquiera" (damero '("ab" "cd") '("xy" "zw") 3 2)
        '("abxyab" "cdzwcd" "xyabxy" "zwcdzw"))
(probar "D: ele y su negativo" (damero ele (en-negativo ele) 2 2)
        '("#...##" "#...##" "###..." ".###.." ".###.." "...###"))
(probar "D: una sola pieza" (damero '("a") '("b") 1 1) '("a"))
(probar "D: una sola columna" (damero '("a") '("b") 1 4) '("a" "b" "a" "b"))

(probar "E: columna-de-cola" (columna-de-cola '("ab") 3) '("ab" "ab" "ab"))
(probar "E: columna-de-cola de una copia" (columna-de-cola ele 1) ele)
(probar "E: colcha-de-cola" (colcha-de-cola '("ab" "cd") 3 2)
        '("ababab" "cdcdcd" "ababab" "cdcdcd"))
(probar "E: colcha-de-cola, el ancho primero"
        (list (colcha-de-cola '("ab") 3 1) (colcha-de-cola '("ab") 1 3))
        '(("ababab") ("ab" "ab" "ab")))
(probar "E: damero-de-cola de 5 por 4" (damero-de-cola '("#") '(".") 5 4)
        '("#.#.#" ".#.#." "#.#.#" ".#.#."))
(probar "E: damero-de-cola de 4 por 3" (damero-de-cola '("a") '("b") 4 3)
        '("abab" "baba" "abab"))
(probar "E: damero-de-cola con dos imágenes" (damero-de-cola '("ab" "cd") '("xy" "zw") 3 2)
        '("abxyab" "cdzwcd" "xyabxy" "zwcdzw"))
(probar "E: damero-de-cola de una pieza" (damero-de-cola '("a") '("b") 1 1) '("a"))
