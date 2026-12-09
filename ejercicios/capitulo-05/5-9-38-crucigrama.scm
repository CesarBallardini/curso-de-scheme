; fuentes: L99-P99
;;; propuesto
; Una grilla de crucigrama es una lista de cadenas del mismo largo, una
; por fila: #\. es una casilla para una letra y #\# una casilla negra.
; Un lugar es una tira de dos o más casillas blancas seguidas, en una
; fila o en una columna, y se escribe como la lista de sus casillas
; (fila . columna). lugares, ya escrita, da los lugares de la grilla:
; primero los de las filas y después los de las columnas. Las letras
; ubicadas hasta ahora son una tabla de la sección 3.9 que lleva cada
; casilla a su letra. Escribir:
; A. letras-ajustadas: la tabla con la palabra ubicada en el lugar, del
;    mismo largo; #f si choca con una letra ya ubicada en alguna casilla.
; B. grilla-llena: la grilla con la letra de cada casilla de la tabla;
;    las casillas que no están en la tabla quedan como estaban.
; C. crucigramas: la lista de éxitos, las grillas llenas que usan cada
;    palabra una vez, todas, y llenan todos los lugares. Para cada lugar,
;    en el orden de lugares, se prueba cada palabra que queda, del mismo
;    largo y que no choque con las letras ya ubicadas.
; Las grillas de las pruebas tienen hasta 6 lugares y 7 palabras.
; (crucigramas '("..." ".##" ".##") '("sol" "mar")) ; ⇒ ()

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 3.2: l sin la primera aparición de x.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; De la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; con-tramo: los tramos hechos, con el actual (que está al revés)
; agregado si tiene dos casillas o más.
; firma: (lista-de casilla) (lista-de (lista-de casilla)) -> (lista-de (lista-de casilla))
(define (con-tramo actual hechos)
  (if (>= (length actual) 2)
      (cons (reverse actual) hechos)
      hechos))

; tramos-libres: las tiras de casillas libres seguidas de una línea, de
; dos o más.
; firma: (lista-de casilla) (casilla -> booleano) -> (lista-de (lista-de casilla))
(define (tramos-libres casillas libre?)
  (let juntar ((resto casillas) (actual '()) (hechos '()))
    (cond ((null? resto) (reverse (con-tramo actual hechos)))
          ((libre? (car resto)) (juntar (cdr resto) (cons (car resto) actual) hechos))
          (else (juntar (cdr resto) '() (con-tramo actual hechos))))))

; firma: (lista-de cadena) -> (lista-de (lista-de casilla))
(define (lugares grilla)
  (let ((filas (intervalo 0 (- (length grilla) 1)))
        (columnas (intervalo 0 (- (string-length (car grilla)) 1)))
        (libre? (lambda (c)
                  (char=? (string-ref (list-ref grilla (car c)) (cdr c)) #\.))))
    (append (mapeo-aplanado (lambda (f)
                              (tramos-libres (map (lambda (c) (cons f c)) columnas) libre?))
                            filas)
            (mapeo-aplanado (lambda (c)
                              (tramos-libres (map (lambda (f) (cons f c)) filas) libre?))
                            columnas))))

(define grilla
  '("#...."
    "..#.#"
    "....."
    "#.#.#"))

; firma: cadena (lista-de casilla) (tabla-de casilla caracter) -> (o-falso (tabla-de casilla caracter))
(define (letras-ajustadas palabra lugar letras)
  ...)

; firma: (lista-de cadena) (tabla-de casilla caracter) -> (lista-de cadena)
(define (grilla-llena grilla letras)
  ...)

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (crucigramas grilla palabras)
  ...)
;;; solucion
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: (lista-de casilla) (lista-de (lista-de casilla)) -> (lista-de (lista-de casilla))
(define (con-tramo actual hechos)
  (if (>= (length actual) 2)
      (cons (reverse actual) hechos)
      hechos))

; firma: (lista-de casilla) (casilla -> booleano) -> (lista-de (lista-de casilla))
(define (tramos-libres casillas libre?)
  (let juntar ((resto casillas) (actual '()) (hechos '()))
    (cond ((null? resto) (reverse (con-tramo actual hechos)))
          ((libre? (car resto)) (juntar (cdr resto) (cons (car resto) actual) hechos))
          (else (juntar (cdr resto) '() (con-tramo actual hechos))))))

; firma: (lista-de cadena) -> (lista-de (lista-de casilla))
(define (lugares grilla)
  (let ((filas (intervalo 0 (- (length grilla) 1)))
        (columnas (intervalo 0 (- (string-length (car grilla)) 1)))
        (libre? (lambda (c)
                  (char=? (string-ref (list-ref grilla (car c)) (cdr c)) #\.))))
    (append (mapeo-aplanado (lambda (f)
                              (tramos-libres (map (lambda (c) (cons f c)) columnas) libre?))
                            filas)
            (mapeo-aplanado (lambda (c)
                              (tramos-libres (map (lambda (f) (cons f c)) filas) libre?))
                            columnas))))

(define grilla
  '("#...."
    "..#.#"
    "....."
    "#.#.#"))

; Letra por letra, como tabla-ajustada del ejercicio 5-9-24: una casilla
; sin letra la recibe; una con letra tiene que tener la misma.
; firma: cadena (lista-de casilla) (tabla-de casilla caracter) -> (o-falso (tabla-de casilla caracter))
(define (letras-ajustadas palabra lugar letras)
  (let ajustar ((cs (string->list palabra))
                (casillas lugar)
                (letras letras))
    (if (null? cs)
        letras
        (let ((anterior (valor-de (car casillas) letras #f)))
          (cond ((not anterior)
                 (ajustar (cdr cs) (cdr casillas) (extendida (car casillas) (car cs) letras)))
                ((char=? anterior (car cs)) (ajustar (cdr cs) (cdr casillas) letras))
                (else #f))))))

; Cada casilla toma su letra de la tabla, y si no tiene, el carácter
; que había: valor-de con ese carácter por omisión.
; firma: (lista-de cadena) (tabla-de casilla caracter) -> (lista-de cadena)
(define (grilla-llena grilla letras)
  (map (lambda (f)
         (list->string
          (map (lambda (c)
                 (valor-de (cons f c) letras (string-ref (list-ref grilla f) c)))
               (intervalo 0 (- (string-length (car grilla)) 1)))))
       (intervalo 0 (- (length grilla) 1))))

; buscar lleva los lugares que faltan, las palabras que quedan y las
; letras ubicadas. Sin lugares, hay éxito solo si no quedan palabras.
; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (crucigramas grilla palabras)
  (map (lambda (letras) (grilla-llena grilla letras))
       (let buscar ((faltan (lugares grilla))
                    (quedan palabras)
                    (letras '()))
         (if (null? faltan)
             (if (null? quedan) (list letras) '())
             (mapeo-aplanado
              (lambda (palabra)
                (let ((nuevas (and (= (string-length palabra) (length (car faltan)))
                                   (letras-ajustadas palabra (car faltan) letras))))
                  (if nuevas
                      (buscar (cdr faltan) (sin-primero palabra quedan) nuevas)
                      '())))
              quedan)))))
;;; alternativa generar-y-filtrar
; Sin podar: cada permutación de las palabras pone la primera en el
; primer lugar, la segunda en el segundo, y así; se quedan las que tienen
; los largos justos y no chocan. permutaciones es la del ejercicio 5-9-01.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

; firma: (lista-de casilla) (lista-de (lista-de casilla)) -> (lista-de (lista-de casilla))
(define (con-tramo actual hechos)
  (if (>= (length actual) 2)
      (cons (reverse actual) hechos)
      hechos))

; firma: (lista-de casilla) (casilla -> booleano) -> (lista-de (lista-de casilla))
(define (tramos-libres casillas libre?)
  (let juntar ((resto casillas) (actual '()) (hechos '()))
    (cond ((null? resto) (reverse (con-tramo actual hechos)))
          ((libre? (car resto)) (juntar (cdr resto) (cons (car resto) actual) hechos))
          (else (juntar (cdr resto) '() (con-tramo actual hechos))))))

; firma: (lista-de cadena) -> (lista-de (lista-de casilla))
(define (lugares grilla)
  (let ((filas (intervalo 0 (- (length grilla) 1)))
        (columnas (intervalo 0 (- (string-length (car grilla)) 1)))
        (libre? (lambda (c)
                  (char=? (string-ref (list-ref grilla (car c)) (cdr c)) #\.))))
    (append (mapeo-aplanado (lambda (f)
                              (tramos-libres (map (lambda (c) (cons f c)) columnas) libre?))
                            filas)
            (mapeo-aplanado (lambda (c)
                              (tramos-libres (map (lambda (f) (cons f c)) filas) libre?))
                            columnas))))

(define grilla
  '("#...."
    "..#.#"
    "....."
    "#.#.#"))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

; firma: cadena (lista-de casilla) (tabla-de casilla caracter) -> (o-falso (tabla-de casilla caracter))
(define (letras-ajustadas palabra lugar letras)
  (let ajustar ((cs (string->list palabra))
                (casillas lugar)
                (letras letras))
    (if (null? cs)
        letras
        (let ((anterior (valor-de (car casillas) letras #f)))
          (cond ((not anterior)
                 (ajustar (cdr cs) (cdr casillas) (extendida (car casillas) (car cs) letras)))
                ((char=? anterior (car cs)) (ajustar (cdr cs) (cdr casillas) letras))
                (else #f))))))

; firma: (lista-de cadena) (tabla-de casilla caracter) -> (lista-de cadena)
(define (grilla-llena grilla letras)
  (map (lambda (f)
         (list->string
          (map (lambda (c)
                 (valor-de (cons f c) letras (string-ref (list-ref grilla f) c)))
               (intervalo 0 (- (string-length (car grilla)) 1)))))
       (intervalo 0 (- (length grilla) 1))))

; letras-de-la-eleccion: las letras de poner cada palabra en su lugar, o
; #f si un largo no coincide o hay un choque.
; firma: (lista-de cadena) (lista-de (lista-de casilla)) -> (o-falso (tabla-de casilla caracter))
(define (letras-de-la-eleccion palabras lugares)
  (let poner ((ps palabras) (ls lugares) (letras '()))
    (cond ((not letras) #f)
          ((null? ps) letras)
          ((= (string-length (car ps)) (length (car ls)))
           (poner (cdr ps) (cdr ls) (letras-ajustadas (car ps) (car ls) letras)))
          (else #f))))

; firma: (lista-de cadena) (lista-de cadena) -> (lista-de (lista-de cadena))
(define (crucigramas grilla palabras)
  (let ((ls (lugares grilla)))
    (if (= (length ls) (length palabras))
        (map (lambda (letras) (grilla-llena grilla letras))
             (let elegir ((perms (permutaciones palabras)))
               (cond ((null? perms) '())
                     ((letras-de-la-eleccion (car perms) ls)
                      (cons (letras-de-la-eleccion (car perms) ls) (elegir (cdr perms))))
                     (else (elegir (cdr perms))))))
        '())))
;;; pruebas
(probar "ajustadas: en la tabla vacía"
        (let ((letras (letras-ajustadas "sol" '((0 . 0) (0 . 1) (0 . 2)) '())))
          (list (length letras)
                (cdr (assoc '(0 . 0) letras))
                (cdr (assoc '(0 . 2) letras))))
        '(3 #\s #\l))
(probar "ajustadas: cruzando una letra igual"
        (length (letras-ajustadas "sal" '((0 . 0) (1 . 0) (2 . 0))
                                  (list (cons '(0 . 0) #\s) (cons '(0 . 1) #\o))))
        4)
(probar "ajustadas: un choque"
        (letras-ajustadas "mar" '((0 . 0) (1 . 0) (2 . 0)) (list (cons '(0 . 0) #\s)))
        #f)
(probar "ajustadas: choque en la última letra"
        (letras-ajustadas "mar" '((0 . 0) (0 . 1) (0 . 2)) (list (cons '(0 . 2) #\l)))
        #f)
(probar "llena: con letras y sin letras"
        (grilla-llena '("..#" "#..") (list (cons '(0 . 0) #\a) (cons '(1 . 2) #\z)))
        '("a.#" "#.z"))
(probar "llena: sin letras queda igual" (grilla-llena grilla '()) grilla)
(probar "crucigramas: una sola solución"
        (crucigramas grilla '("mano" "mesa" "nido" "de" "do" "osado"))
        '(("#mano" "de#i#" "osado" "#a#o#")))
(probar "crucigramas: no importa el orden de las palabras"
        (crucigramas grilla '("osado" "do" "nido" "de" "mesa" "mano"))
        '(("#mano" "de#i#" "osado" "#a#o#")))
(probar "crucigramas: otra palabra que encaja"
        (crucigramas grilla '("mano" "mesa" "nada" "de" "do" "osado"))
        '(("#mano" "de#a#" "osado" "#a#a#")))
(probar "crucigramas: ninguna palabra de cinco encaja"
        (crucigramas grilla '("mano" "mesa" "nido" "de" "do" "usado"))
        '())
(probar "crucigramas: sobra una palabra"
        (crucigramas grilla '("mano" "mesa" "nido" "de" "do" "osado" "sol"))
        '())
(probar "crucigramas: dos lugares que se cruzan"
        (let ((cs (crucigramas '("..." ".##" ".##") '("sol" "sal"))))
          (list (length cs)
                (if (member '("sol" "a##" "l##") cs) #t #f)
                (if (member '("sal" "o##" "l##") cs) #t #f)))
        '(2 #t #t))
(probar "crucigramas: sin letra en común" (crucigramas '("..." ".##" ".##") '("sol" "mar")) '())
(probar "crucigramas: una grilla simétrica tiene la solución traspuesta"
        (let ((cs (crucigramas '("....#" ".#.#." "....." ".#.#." "#....")
                               '("casa" "cola" "salto" "lilas" "isla" "toma"))))
          (list (length cs)
                (if (member '("casa#" "o#a#i" "lilas" "a#t#l" "#toma") cs) #t #f)
                (if (member '("cola#" "a#i#t" "salto" "a#a#m" "#isla") cs) #t #f)))
        '(2 #t #t))
