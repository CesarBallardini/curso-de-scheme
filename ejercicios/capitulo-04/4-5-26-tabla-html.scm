; fuentes: HtDP2e-ej-234
;;; propuesto
; Una cancion es el registro (cancion titulo interprete), con dos
; cadenas.
; firma: cadena cadena -> cancion
(define (crea-cancion titulo interprete)
  (list 'cancion titulo interprete))

; firma: cancion -> cadena
(define (cancion-titulo c)
  (cadr c))

; firma: cancion -> cadena
(define (cancion-interprete c)
  (caddr c))

; Las canciones más escuchadas de la semana, de la primera a la última.
(define ranking
  (list (crea-cancion "Alfonsina y el mar" "Mercedes Sosa")
        (crea-cancion "Muchacha ojos de papel" "Almendra")
        (crea-cancion "Zamba de mi esperanza" "Jorge Cafrune")))

; celda: la celda (td texto) de una tabla HTML.
; (celda "Almendra") ; ⇒ (td "Almendra")
; firma: cadena -> elemento
(define (celda texto)
  ...)

; fila-de-cancion: la fila de la canción c, que está en el puesto dado.
; (fila-de-cancion 2 (crea-cancion "Muchacha ojos de papel" "Almendra"))
; ⇒ (tr (td "2") (td "Almendra") (td "Muchacha ojos de papel"))
; firma: natural cancion -> elemento
(define (fila-de-cancion puesto c)
  ...)

; filas-de-canciones: las filas de las canciones, numeradas desde puesto.
; firma: (lista-de cancion) natural -> (lista-de elemento)
(define (filas-de-canciones canciones puesto)
  ...)

; tabla-de-ranking: la tabla entera, con borde, una fila de títulos y
; una fila por canción, numeradas desde 1:
; (table ((border "1"))
;        (tr (th "Puesto") (th "Intérprete") (th "Canción"))
;        (tr (td "1") (td "Mercedes Sosa") (td "Alfonsina y el mar"))
;        ...)
; firma: (lista-de cancion) -> elemento
(define (tabla-de-ranking canciones)
  ...)
;;; solucion
; firma: cadena cadena -> cancion
(define (crea-cancion titulo interprete)
  (list 'cancion titulo interprete))

; firma: cancion -> cadena
(define (cancion-titulo c)
  (cadr c))

; firma: cancion -> cadena
(define (cancion-interprete c)
  (caddr c))

(define ranking
  (list (crea-cancion "Alfonsina y el mar" "Mercedes Sosa")
        (crea-cancion "Muchacha ojos de papel" "Almendra")
        (crea-cancion "Zamba de mi esperanza" "Jorge Cafrune")))

; firma: cadena -> elemento
(define (celda texto)
  (list 'td texto))

; El puesto es un número: en la celda va como cadena.
; firma: natural cancion -> elemento
(define (fila-de-cancion puesto c)
  (list 'tr
        (celda (number->string puesto))
        (celda (cancion-interprete c))
        (celda (cancion-titulo c))))

; La plantilla de una lista, con un parámetro que cuenta el puesto.
; firma: (lista-de cancion) natural -> (lista-de elemento)
(define (filas-de-canciones canciones puesto)
  (if (null? canciones)
      '()
      (cons (fila-de-cancion puesto (car canciones))
            (filas-de-canciones (cdr canciones) (+ puesto 1)))))

; Las filas se agregan con cons delante de la lista de filas: quedan
; sueltas en la tabla, no adentro de otra lista.
; firma: (lista-de cancion) -> elemento
(define (tabla-de-ranking canciones)
  (cons 'table
        (cons '((border "1"))
              (cons '(tr (th "Puesto") (th "Intérprete") (th "Canción"))
                    (filas-de-canciones canciones 1)))))
;;; alternativa con-cuasicita
; firma: cadena cadena -> cancion
(define (crea-cancion titulo interprete)
  (list 'cancion titulo interprete))

; firma: cancion -> cadena
(define (cancion-titulo c)
  (cadr c))

; firma: cancion -> cadena
(define (cancion-interprete c)
  (caddr c))

(define ranking
  (list (crea-cancion "Alfonsina y el mar" "Mercedes Sosa")
        (crea-cancion "Muchacha ojos de papel" "Almendra")
        (crea-cancion "Zamba de mi esperanza" "Jorge Cafrune")))

; firma: cadena -> elemento
(define (celda texto)
  `(td ,texto))

; La cuasicita de la sección 1.4 escribe el molde de la fila, y la coma
; marca los huecos.
; firma: natural cancion -> elemento
(define (fila-de-cancion puesto c)
  `(tr ,(celda (number->string puesto))
       ,(celda (cancion-interprete c))
       ,(celda (cancion-titulo c))))

; firma: (lista-de cancion) natural -> (lista-de elemento)
(define (filas-de-canciones canciones puesto)
  (if (null? canciones)
      '()
      (cons (fila-de-cancion puesto (car canciones))
            (filas-de-canciones (cdr canciones) (+ puesto 1)))))

; ,@ pega los elementos de la lista de filas, sin sus paréntesis.
; firma: (lista-de cancion) -> elemento
(define (tabla-de-ranking canciones)
  `(table ((border "1"))
          (tr (th "Puesto") (th "Intérprete") (th "Canción"))
          ,@(filas-de-canciones canciones 1)))
;;; pruebas
(probar "una celda" (celda "Almendra") '(td "Almendra"))
(probar "una celda vacía" (celda "") '(td ""))
(probar "una fila"
        (fila-de-cancion 2 (crea-cancion "Muchacha ojos de papel" "Almendra"))
        '(tr (td "2") (td "Almendra") (td "Muchacha ojos de papel")))
(probar "una fila con un puesto de dos cifras"
        (fila-de-cancion 10 (crea-cancion "Pipo" "Los Abuelos"))
        '(tr (td "10") (td "Los Abuelos") (td "Pipo")))
(probar "sin canciones no hay filas" (filas-de-canciones '() 1) '())
(probar "las filas desde el puesto 5"
        (filas-de-canciones (list (crea-cancion "A" "X") (crea-cancion "B" "Y")) 5)
        '((tr (td "5") (td "X") (td "A")) (tr (td "6") (td "Y") (td "B"))))
(probar "la tabla sin canciones"
        (tabla-de-ranking '())
        '(table ((border "1")) (tr (th "Puesto") (th "Intérprete") (th "Canción"))))
(probar "la tabla de una canción"
        (tabla-de-ranking (list (crea-cancion "Pipo" "Los Abuelos")))
        '(table ((border "1"))
                (tr (th "Puesto") (th "Intérprete") (th "Canción"))
                (tr (td "1") (td "Los Abuelos") (td "Pipo"))))
(probar "la tabla del ranking"
        (tabla-de-ranking (list (crea-cancion "Alfonsina y el mar" "Mercedes Sosa")
                                (crea-cancion "Muchacha ojos de papel" "Almendra")
                                (crea-cancion "Zamba de mi esperanza" "Jorge Cafrune")))
        '(table ((border "1"))
                (tr (th "Puesto") (th "Intérprete") (th "Canción"))
                (tr (td "1") (td "Mercedes Sosa") (td "Alfonsina y el mar"))
                (tr (td "2") (td "Almendra") (td "Muchacha ojos de papel"))
                (tr (td "3") (td "Jorge Cafrune") (td "Zamba de mi esperanza"))))
(probar "la tabla tiene una fila más que canciones"
        (length (tabla-de-ranking (list (crea-cancion "A" "X") (crea-cancion "B" "Y"))))
        5)
(define (crea-cancion titulo interprete)
  (list 'tema interprete titulo))
(define (cancion-titulo c)
  (caddr c))
(define (cancion-interprete c)
  (cadr c))
(probar "con otra representación: la canción se escribe distinto"
        (crea-cancion "Pipo" "Los Abuelos")
        '(tema "Los Abuelos" "Pipo"))
(probar "con otra representación: una fila"
        (fila-de-cancion 4 (crea-cancion "Pipo" "Los Abuelos"))
        '(tr (td "4") (td "Los Abuelos") (td "Pipo")))
(probar "con otra representación: la tabla"
        (tabla-de-ranking (list (crea-cancion "A" "X")))
        '(table ((border "1"))
                (tr (th "Puesto") (th "Intérprete") (th "Canción"))
                (tr (td "1") (td "X") (td "A"))))
