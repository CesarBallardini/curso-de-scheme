; fuentes: HtDP2e-ej-196, HtDP2e-ej-197, HtDP2e-ej-198
;;; propuesto
; Un diccionario es una lista de palabras: cadenas en minúscula, no
; vacías. Una letra es un carácter.
; inicial: la primera letra de una palabra.
; cuenta-por-letra: la tabla que asocia a cada letra la cantidad de
; palabras del diccionario que empiezan con ella (solo las letras que
; aparecen, en cualquier orden).
; inicial-predominante: el par (letra . cantidad) de la letra con la que
; empiezan más palabras; si empatan, el de la letra anterior en el
; alfabeto. El diccionario no es vacío.
; palabras-por-letra: la tabla que asocia a cada letra la lista de las
; palabras que empiezan con ella, en el orden del diccionario.
; inicial-predominante-por-grupos: lo mismo que inicial-predominante,
; calculado con palabras-por-letra.
; (cuenta-por-letra '("pan" "queso" "pera")) ; ⇒ ((#\q . 1) (#\p . 2)), en algún orden
; (inicial-predominante '("pan" "queso" "pera")) ; ⇒ (#\p . 2)
; (palabras-por-letra '("pan" "queso" "pera")) ; ⇒ ((#\q "queso") (#\p "pan" "pera")), en algún orden

; valor-de, sobrescrita, anotada y frecuencias, del texto, ya están
; escritas.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

(define verduras
  '("arroz" "batata" "acelga" "cebolla" "choclo"
    "ajo" "berenjena" "zapallo" "calabaza" "apio"))

; firma: cadena -> caracter
(define (inicial palabra)
  ...)

; firma: (lista-de cadena) -> (tabla-de caracter natural)
(define (cuenta-por-letra diccionario)
  ...)

; firma: (lista-de cadena) -> (par-de caracter natural)
(define (inicial-predominante diccionario)
  ...)

; firma: (lista-de cadena) -> (tabla-de caracter (lista-de cadena))
(define (palabras-por-letra diccionario)
  ...)

; firma: (lista-de cadena) -> (par-de caracter natural)
(define (inicial-predominante-por-grupos diccionario)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

(define verduras
  '("arroz" "batata" "acelga" "cebolla" "choclo"
    "ajo" "berenjena" "zapallo" "calabaza" "apio"))

; firma: cadena -> caracter
(define (inicial palabra)
  (string-ref palabra 0))

; Contar las palabras por inicial es contar las iniciales: las
; frecuencias de la lista de iniciales.
; firma: (lista-de cadena) -> (tabla-de caracter natural)
(define (cuenta-por-letra diccionario)
  (frecuencias (map inicial diccionario)))

; preferido: de dos pares (letra . cantidad), el de cantidad mayor; si
; empatan, el de la letra anterior.
; firma: (par-de caracter natural) (par-de caracter natural) -> (par-de caracter natural)
(define (preferido a b)
  (if (or (> (cdr a) (cdr b))
          (and (= (cdr a) (cdr b)) (char<? (car a) (car b))))
      a
      b))

; El molde «máximo»: el preferido entre el primero y el máximo del resto.
; firma: (tabla-de caracter natural) -> (par-de caracter natural)
(define (par-preferido tabla)
  (if (null? (cdr tabla))
      (car tabla)
      (preferido (car tabla) (par-preferido (cdr tabla)))))

; firma: (lista-de cadena) -> (par-de caracter natural)
(define (inicial-predominante diccionario)
  (par-preferido (cuenta-por-letra diccionario)))

; agregada: la tabla con la palabra delante de las de su inicial.
; firma: cadena (tabla-de caracter (lista-de cadena)) -> (tabla-de caracter (lista-de cadena))
(define (agregada palabra tabla)
  (sobrescrita (inicial palabra)
               (cons palabra (valor-de (inicial palabra) tabla '()))
               tabla))

; El método de diferencias, como frecuencias: la tabla del resto, con la
; primera palabra agregada. Como va delante de las del resto, cada grupo
; queda en el orden del diccionario.
; firma: (lista-de cadena) -> (tabla-de caracter (lista-de cadena))
(define (palabras-por-letra diccionario)
  (if (null? diccionario)
      '()
      (agregada (car diccionario) (palabras-por-letra (cdr diccionario)))))

; largos-de-grupos: cada grupo reemplazado por su largo.
; firma: (tabla-de caracter (lista-de cadena)) -> (tabla-de caracter natural)
(define (largos-de-grupos grupos)
  (if (null? grupos)
      '()
      (cons (cons (car (car grupos)) (length (cdr (car grupos))))
            (largos-de-grupos (cdr grupos)))))

; firma: (lista-de cadena) -> (par-de caracter natural)
(define (inicial-predominante-por-grupos diccionario)
  (par-preferido (largos-de-grupos (palabras-por-letra diccionario))))
;;; alternativa ordenando
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

(define verduras
  '("arroz" "batata" "acelga" "cebolla" "choclo"
    "ajo" "berenjena" "zapallo" "calabaza" "apio"))

; firma: cadena -> caracter
(define (inicial palabra)
  (string-ref palabra 0))

; firma: (lista-de cadena) -> (tabla-de caracter natural)
(define (cuenta-por-letra diccionario)
  (frecuencias (map inicial diccionario)))

; La otra elección de HtDP: ordenar la tabla, de la cantidad mayor a la
; menor y con el desempate por letra, y tomar el primero. Como
; antes-por-cuenta? del texto, con char<? en lugar de palabra-anterior?.
; firma: (par-de caracter natural) (par-de caracter natural) -> booleano
(define (antes-por-cantidad? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (char<? (car a) (car b)))))

; firma: (lista-de cadena) -> (par-de caracter natural)
(define (inicial-predominante diccionario)
  (car (sort (cuenta-por-letra diccionario) antes-por-cantidad?)))

; firma: cadena (tabla-de caracter (lista-de cadena)) -> (tabla-de caracter (lista-de cadena))
(define (agregada palabra tabla)
  (sobrescrita (inicial palabra)
               (cons palabra (valor-de (inicial palabra) tabla '()))
               tabla))

; firma: (lista-de cadena) -> (tabla-de caracter (lista-de cadena))
(define (palabras-por-letra diccionario)
  (if (null? diccionario)
      '()
      (agregada (car diccionario) (palabras-por-letra (cdr diccionario)))))

; firma: (tabla-de caracter (lista-de cadena)) -> (tabla-de caracter natural)
(define (largos-de-grupos grupos)
  (if (null? grupos)
      '()
      (cons (cons (car (car grupos)) (length (cdr (car grupos))))
            (largos-de-grupos (cdr grupos)))))

; firma: (lista-de cadena) -> (par-de caracter natural)
(define (inicial-predominante-por-grupos diccionario)
  (car (sort (largos-de-grupos (palabras-por-letra diccionario)) antes-por-cantidad?)))
;;; pruebas
; Las tablas no tienen un orden fijo: se ordenan por letra antes de
; compararlas. Las claves no se repiten, así que el orden es total.
(define (letra-anterior? a b)
  (char<? (car a) (car b)))
(probar "la inicial" (inicial "zapallo") #\z)
(probar "la cuenta por letra"
        (sort (cuenta-por-letra verduras) letra-anterior?)
        '((#\a . 4) (#\b . 2) (#\c . 3) (#\z . 1)))
(probar "la cuenta de un diccionario vacío" (cuenta-por-letra '()) '())
(probar "la cuenta de una sola palabra" (cuenta-por-letra '("te")) '((#\t . 1)))
(probar "la inicial predominante" (inicial-predominante verduras) '(#\a . 4))
(probar "un empate: la letra anterior"
        (inicial-predominante '("te" "trigo" "mate" "miel"))
        '(#\m . 2))
(probar "un empate en el otro orden"
        (inicial-predominante '("mate" "miel" "te" "trigo"))
        '(#\m . 2))
(probar "la predominante al final"
        (inicial-predominante '("uva" "kiwi" "lima" "lechuga"))
        '(#\l . 2))
(probar "las palabras por letra"
        (sort (palabras-por-letra verduras) letra-anterior?)
        '((#\a "arroz" "acelga" "ajo" "apio")
          (#\b "batata" "berenjena")
          (#\c "cebolla" "choclo" "calabaza")
          (#\z "zapallo")))
(probar "las palabras de un diccionario vacío" (palabras-por-letra '()) '())
(probar "por grupos" (inicial-predominante-por-grupos verduras) '(#\a . 4))
(probar "por grupos, con empate"
        (inicial-predominante-por-grupos '("te" "trigo" "mate" "miel"))
        '(#\m . 2))
(probar "las dos dan lo mismo"
        (equal? (inicial-predominante '("uva" "kiwi" "lima" "lechuga" "kaki" "kale"))
                (inicial-predominante-por-grupos '("uva" "kiwi" "lima" "lechuga" "kaki" "kale")))
        #t)
