; fuentes: 61A-N4b, 61A-L13.2a, 61A-L13.2b, 61A-L13.2c, 61A-F1.P10, CHI-T11-3/4
;;; propuesto
; MapReduce de juguete, sobre listas. Un mapeador recibe un dato y
; devuelve una lista de pares (clave . valor); las claves son todas
; números o todas símbolos.
; A. mapeo-reduccion: recibe un mapeador, un reductor, un valor inicial
;    y una lista de datos. Aplica el mapeador a cada dato y junta todos
;    los pares; agrupa los valores de cada clave, en el orden de los
;    datos; reduce cada grupo con plegar-derecha, el reductor y el valor
;    inicial, y devuelve la lista de los pares (clave . resultado),
;    ordenada con clave-anterior?. Sin recursión propia: plegados, map y
;    sort. (La tabla de abajo trae una versión con recursión propia.)
; B. cuentas-de-palabras: recibe una lista de líneas, cada una una lista
;    de palabras, y devuelve cuántas veces aparece cada palabra, en orden
;    alfabético, con mapeo-reduccion.
; C. mas-frecuente: el par (palabra . veces) de la palabra que más
;    aparece en las líneas (que tienen al menos una palabra); si empatan
;    varias, la primera en orden alfabético. Con reduccion-izquierda
;    sobre lo que da cuentas-de-palabras.
; D. palabras-unicas: las palabras que aparecen una sola vez, en orden
;    alfabético.
; (mapeo-reduccion (lambda (n) (list (cons (remainder n 3) n))) + 0 '(4 5 7 9))
; ; ⇒ ((0 . 9) (1 . 11) (2 . 5))
; (cuentas-de-palabras '((el sol) (el mar)))   ; ⇒ ((el . 2) (mar . 1) (sol . 1))

; plegar-derecha y plegar-izquierda, de la sección; filtrar, de la 5.4;
; valor-de y sobrescrita, de la 3.9; reduccion-izquierda, del ★ 5-6-02.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; reduccion-izquierda, del ejercicio ★ 5-6-02: pliega por la izquierda
; una lista no vacía, con el primero como valor de partida.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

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

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  ...)

; firma: (lista-de (lista-de simbolo)) -> (lista-de (par-de simbolo natural-positivo))
(define (cuentas-de-palabras lineas)
  ...)

; firma: (lista-de (lista-de simbolo)) -> (par-de simbolo natural-positivo)
(define (mas-frecuente lineas)
  ...)

; firma: (lista-de (lista-de simbolo)) -> (lista-de simbolo)
(define (palabras-unicas lineas)
  ...)
;;; solucion
; plegar-derecha y plegar-izquierda, de la sección; filtrar, de la 5.4;
; valor-de y sobrescrita, de la 3.9; reduccion-izquierda, del ★ 5-6-02.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; reduccion-izquierda, del ejercicio ★ 5-6-02: pliega por la izquierda
; una lista no vacía, con el primero como valor de partida.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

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

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; Tres etapas, cada una un plegado. Los pares de todos los datos, uno
; detrás de otro; la tabla clave -> valores, armada desde el último par,
; para que cada valor quede adelante de los que vienen después; y cada
; grupo reducido. Al final, en el orden de las claves.
; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (let* ((pares (plegar-derecha (lambda (dato resto) (append (mapeador dato) resto))
                                '()
                                datos))
         (grupos (plegar-derecha (lambda (par tabla)
                                   (sobrescrita (car par)
                                                (cons (cdr par) (valor-de (car par) tabla '()))
                                                tabla))
                                 '()
                                 pares)))
    (sort (map (lambda (grupo)
                 (cons (car grupo) (plegar-derecha reductor inicial (cdr grupo))))
               grupos)
          clave-anterior?)))

; Cada palabra de una línea es el par (palabra . 1), y el reductor suma
; los unos.
; firma: (lista-de (lista-de simbolo)) -> (lista-de (par-de simbolo natural-positivo))
(define (cuentas-de-palabras lineas)
  (mapeo-reduccion (lambda (linea) (map (lambda (palabra) (cons palabra 1)) linea))
                   +
                   0
                   lineas))

; La primera cuenta es el valor de partida; con > estricto, en un empate
; se queda la que ya estaba, que es la anterior en orden alfabético.
; firma: (lista-de (lista-de simbolo)) -> (par-de simbolo natural-positivo)
(define (mas-frecuente lineas)
  ((reduccion-izquierda (lambda (mejor par) (if (> (cdr par) (cdr mejor)) par mejor)))
   (cuentas-de-palabras lineas)))

; firma: (lista-de (lista-de simbolo)) -> (lista-de simbolo)
(define (palabras-unicas lineas)
  (map car (filtrar (lambda (par) (= (cdr par) 1))
                    (cuentas-de-palabras lineas))))
;;; alternativa de-primer-orden
; plegar-derecha y plegar-izquierda, de la sección; filtrar, de la 5.4;
; valor-de y sobrescrita, de la 3.9; reduccion-izquierda, del ★ 5-6-02.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; reduccion-izquierda, del ejercicio ★ 5-6-02: pliega por la izquierda
; una lista no vacía, con el primero como valor de partida.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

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

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; mapeo-reduccion con su propia recursión, en tres etapas.
; firma: (d -> (lista-de (par-de c v))) (lista-de d) -> (lista-de (par-de c v))
(define (pares-de mapeador datos)
  (if (null? datos)
      '()
      (append (mapeador (car datos)) (pares-de mapeador (cdr datos)))))

; firma: (lista-de (par-de c v)) -> (tabla-de c (lista-de v))
(define (agrupados pares)
  (if (null? pares)
      '()
      (let ((clave (car (car pares)))
            (tabla (agrupados (cdr pares))))
        (sobrescrita clave (cons (cdr (car pares)) (valor-de clave tabla '())) tabla))))

; firma: (v r -> r) r (lista-de v) -> r
(define (reducido reductor inicial valores)
  (if (null? valores)
      inicial
      (reductor (car valores) (reducido reductor inicial (cdr valores)))))

; firma: (v r -> r) r (tabla-de c (lista-de v)) -> (tabla-de c r)
(define (grupos-reducidos reductor inicial grupos)
  (if (null? grupos)
      '()
      (cons (cons (car (car grupos)) (reducido reductor inicial (cdr (car grupos))))
            (grupos-reducidos reductor inicial (cdr grupos)))))

; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (sort (grupos-reducidos reductor inicial (agrupados (pares-de mapeador datos)))
        clave-anterior?))

; Cada palabra de una línea es el par (palabra . 1), y el reductor suma
; los unos.
; firma: (lista-de (lista-de simbolo)) -> (lista-de (par-de simbolo natural-positivo))
(define (cuentas-de-palabras lineas)
  (mapeo-reduccion (lambda (linea) (map (lambda (palabra) (cons palabra 1)) linea))
                   +
                   0
                   lineas))

; La primera cuenta es el valor de partida; con > estricto, en un empate
; se queda la que ya estaba, que es la anterior en orden alfabético.
; firma: (lista-de (lista-de simbolo)) -> (par-de simbolo natural-positivo)
(define (mas-frecuente lineas)
  ((reduccion-izquierda (lambda (mejor par) (if (> (cdr par) (cdr mejor)) par mejor)))
   (cuentas-de-palabras lineas)))

; firma: (lista-de (lista-de simbolo)) -> (lista-de simbolo)
(define (palabras-unicas lineas)
  (map car (filtrar (lambda (par) (= (cdr par) 1))
                    (cuentas-de-palabras lineas))))
;;; alternativa ordenando-primero
; plegar-derecha y plegar-izquierda, de la sección; filtrar, de la 5.4;
; valor-de y sobrescrita, de la 3.9; reduccion-izquierda, del ★ 5-6-02.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; reduccion-izquierda, del ejercicio ★ 5-6-02: pliega por la izquierda
; una lista no vacía, con el primero como valor de partida.
; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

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

; El orden de las claves: los números de menor a mayor; los símbolos,
; por orden alfabético.
; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; Primero se ordenan los pares por clave: sort es estable, y los
; valores de una clave quedan en el orden de los datos, uno al lado del
; otro. Un plegado por la derecha los junta: si el par tiene la clave
; del primer grupo, su valor va adelante en ese grupo; si no, empieza un
; grupo nuevo. Los grupos ya salen en orden.
; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (let* ((pares (sort (plegar-derecha (lambda (dato resto) (append (mapeador dato) resto))
                                      '()
                                      datos)
                      clave-anterior?))
         (grupos (plegar-derecha (lambda (par grupos)
                                   (if (and (pair? grupos)
                                            (equal? (car par) (car (car grupos))))
                                       (cons (cons (car par) (cons (cdr par) (cdr (car grupos))))
                                             (cdr grupos))
                                       (cons (list (car par) (cdr par)) grupos)))
                                 '()
                                 pares)))
    (map (lambda (grupo)
           (cons (car grupo) (plegar-derecha reductor inicial (cdr grupo))))
         grupos)))

; Cada palabra de una línea es el par (palabra . 1), y el reductor suma
; los unos.
; firma: (lista-de (lista-de simbolo)) -> (lista-de (par-de simbolo natural-positivo))
(define (cuentas-de-palabras lineas)
  (mapeo-reduccion (lambda (linea) (map (lambda (palabra) (cons palabra 1)) linea))
                   +
                   0
                   lineas))

; La primera cuenta es el valor de partida; con > estricto, en un empate
; se queda la que ya estaba, que es la anterior en orden alfabético.
; firma: (lista-de (lista-de simbolo)) -> (par-de simbolo natural-positivo)
(define (mas-frecuente lineas)
  ((reduccion-izquierda (lambda (mejor par) (if (> (cdr par) (cdr mejor)) par mejor)))
   (cuentas-de-palabras lineas)))

; firma: (lista-de (lista-de simbolo)) -> (lista-de simbolo)
(define (palabras-unicas lineas)
  (map car (filtrar (lambda (par) (= (cdr par) 1))
                    (cuentas-de-palabras lineas))))
;;; pruebas
(define cancion
  '((la luna sale por el mar)
    (el mar no sabe de la luna)
    (y la luna duerme en el mar)))

(probar "A: sumar por resto"
        (mapeo-reduccion (lambda (n) (list (cons (remainder n 3) n))) + 0 '(4 5 7 9))
        '((0 . 9) (1 . 11) (2 . 5)))
(probar "A: los datos en otro orden"
        (mapeo-reduccion (lambda (n) (list (cons (remainder n 3) n))) + 0 '(9 4 5 7))
        '((0 . 9) (1 . 11) (2 . 5)))
(probar "A: los valores de cada grupo, en el orden de los datos"
        (mapeo-reduccion (lambda (n) (list (cons (remainder n 3) n))) cons '() '(4 5 7 9 10))
        '((0 9) (1 4 7 10) (2 5)))
(probar "A: un dato da varios pares"
        (mapeo-reduccion (lambda (n)
                           (list (cons 'par n)
                                 (cons (if (even? n) 'pares 'impares) 1)))
                         +
                         0
                         '(1 2 3 4 6))
        '((impares . 2) (par . 16) (pares . 3)))
(probar "A: un mapeador que no da pares" (mapeo-reduccion (lambda (x) '()) + 0 '(1 2 3)) '())
(probar "A: sin datos" (mapeo-reduccion (lambda (x) (list x)) + 0 '()) '())
(probar "A: el reductor pliega por la derecha"
        (mapeo-reduccion (lambda (x) (list x)) - 0 '((a . 10) (a . 4) (a . 3)))
        '((a . 9)))
(probar "A: el valor inicial llega a cada grupo"
        (mapeo-reduccion (lambda (x) (list x)) + 100 '((b . 1) (a . 2) (b . 3)))
        '((a . 102) (b . 104)))

(probar "B: la canción"
        (cuentas-de-palabras cancion)
        '((de . 1) (duerme . 1) (el . 3) (en . 1) (la . 3) (luna . 3)
          (mar . 3) (no . 1) (por . 1) (sabe . 1) (sale . 1) (y . 1)))
(probar "B: dos líneas" (cuentas-de-palabras '((el sol) (el mar))) '((el . 2) (mar . 1) (sol . 1)))
(probar "B: una palabra repetida en una línea"
        (cuentas-de-palabras '((b a b) () (a c)))
        '((a . 2) (b . 2) (c . 1)))
(probar "B: sin líneas" (cuentas-de-palabras '()) '())

(probar "C: un empate de cuatro" (mas-frecuente cancion) '(el . 3))
(probar "C: sin empate" (mas-frecuente '((b a b) (a c b))) '(b . 3))
(probar "C: una sola palabra" (mas-frecuente '((sol))) '(sol . 1))
(probar "C: el empate va a la primera en orden alfabético"
        (mas-frecuente '((z y) (y x z) (w)))
        '(y . 2))

(probar "D: la canción" (palabras-unicas cancion) '(de duerme en no por sabe sale y))
(probar "D: ninguna" (palabras-unicas '((eco eco) (eco))) '())
(probar "D: dos" (palabras-unicas '((b a b) (a c d))) '(c d))
;;; contexto
; valor-de y sobrescrita, de la sección 3.9, y el orden de las claves.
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

; firma: (par-de c v) (par-de c v) -> booleano
(define (clave-anterior? a b)
  (if (number? (car a))
      (< (car a) (car b))
      (string<? (symbol->string (car a)) (symbol->string (car b)))))

; mapeo-reduccion con su propia recursión, en tres etapas.
; firma: (d -> (lista-de (par-de c v))) (lista-de d) -> (lista-de (par-de c v))
(define (pares-de mapeador datos)
  (if (null? datos)
      '()
      (append (mapeador (car datos)) (pares-de mapeador (cdr datos)))))

; firma: (lista-de (par-de c v)) -> (tabla-de c (lista-de v))
(define (agrupados pares)
  (if (null? pares)
      '()
      (let ((clave (car (car pares)))
            (tabla (agrupados (cdr pares))))
        (sobrescrita clave (cons (cdr (car pares)) (valor-de clave tabla '())) tabla))))

; firma: (v r -> r) r (lista-de v) -> r
(define (reducido reductor inicial valores)
  (if (null? valores)
      inicial
      (reductor (car valores) (reducido reductor inicial (cdr valores)))))

; firma: (v r -> r) r (tabla-de c (lista-de v)) -> (tabla-de c r)
(define (grupos-reducidos reductor inicial grupos)
  (if (null? grupos)
      '()
      (cons (cons (car (car grupos)) (reducido reductor inicial (cdr (car grupos))))
            (grupos-reducidos reductor inicial (cdr grupos)))))

; firma: (d -> (lista-de (par-de c v))) (v r -> r) r (lista-de d) -> (lista-de (par-de c r))
(define (mapeo-reduccion mapeador reductor inicial datos)
  (sort (grupos-reducidos reductor inicial (agrupados (pares-de mapeador datos)))
        clave-anterior?))

; Lo que vendió cada vendedor, una venta por par.
(define ventas '((ana . 3) (beto . 5) (ana . 2) (carla . 5)))
;;; predecir
(mapeo-reduccion (lambda (venta) (list venta)) + 0 ventas) ; ⇒ ((ana . 5) (beto . 5) (carla . 5))
; Cada venta es su propio par: el reductor suma lo que vendió cada uno.
(mapeo-reduccion (lambda (venta) (list (cons (car venta) 1))) + 0 ventas) ; ⇒ ((ana . 2) (beto . 1) (carla . 1))
; Cada venta vale 1: el reductor cuenta cuántas ventas hizo cada uno.
(mapeo-reduccion (lambda (venta) (list venta)) max 0 ventas) ; ⇒ ((ana . 3) (beto . 5) (carla . 5))
; Con max, la venta más grande de cada uno.
(mapeo-reduccion (lambda (venta) (list (cons (cdr venta) (car venta)))) cons '() ventas) ; ⇒ ((2 ana) (3 ana) (5 beto carla))
; El mapeador da vuelta cada par: la clave es el monto, y los valores, los nombres. Con cons y '(), cada grupo queda como lista: (5 beto carla) es el par (5 . (beto carla)). Las claves son números, y se ordenan con <.
(mapeo-reduccion (lambda (venta) (list (cons (cdr venta) (car venta)))) + 0 ventas) ; ⇒ error
; Los mismos grupos, pero el reductor intenta sumar nombres: (+ 'beto (+ 'carla 0)) es un error de tipos.
(mapeo-reduccion (lambda (venta) '()) + 0 ventas) ; ⇒ ()
; El mapeador no da ningún par: no hay grupos que reducir.
