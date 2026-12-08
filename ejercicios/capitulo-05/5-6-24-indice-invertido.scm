; fuentes: 61A-H13.1a, 61A-H13.1b, 61A-L13.3a
;;; propuesto
; Con el mapeo-reduccion del ejercicio 5-6-23: un mapeador da pares
; (clave . valor) de cada dato; los valores de cada clave se pliegan por
; la derecha con el reductor y el valor inicial, y el resultado sale
; ordenado por clave. Un documento es (nombre línea ...), y cada línea,
; una lista de palabras. Las tres funciones usan mapeo-reduccion.
; A. indice-invertido: para cada palabra de los documentos, la lista de
;    los documentos donde aparece, cada uno una sola vez y en el orden de
;    la lista de documentos: ((palabra documento ...) ...), en orden
;    alfabético de las palabras.
; B. indice-invertido-largas: lo mismo, solo con las palabras de al
;    menos n letras.
; C. lineas-que-coinciden: recibe un patrón y los documentos, y devuelve
;    ((documento línea ...) ...): para cada documento que tiene alguna
;    línea que coincide con el patrón (según coincide?, dada), esas
;    líneas, en su orden; los documentos, en orden alfabético.
; (valor-de 'tomate (indice-invertido documentos) '())
; ; ⇒ (receta-pizza receta-ensalada nota-compras)
; (indice-invertido-largas 8 documentos)  ; ⇒ ((levadura receta-pizza))
; (lineas-que-coinciden '(* tomate) documentos)
; ; ⇒ ((nota-compras (comprar harina y tomate)) (receta-ensalada (cortar el tomate)))

; plegar-derecha, de la sección; filtrar, de la 5.4; valor-de y
; sobrescrita, de la 3.9; clave-anterior? y mapeo-reduccion, del
; ejercicio 5-6-23.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))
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

; Cada documento es su nombre y sus líneas; cada línea, una lista de
; palabras.
(define documentos
  '((receta-pan (harina agua sal) (amasar la masa con agua tibia))
    (receta-pizza (harina agua sal levadura) (estirar la masa) (cubrir con tomate y queso))
    (receta-ensalada (tomate lechuga sal) (cortar el tomate))
    (nota-compras (comprar harina y tomate) (no olvidar la sal))))

; Todas las palabras de un documento, en orden.
; firma: documento -> (lista-de simbolo)
(define (palabras-del-documento documento)
  (plegar-derecha append '() (cdr documento)))

; Si la línea coincide con el patrón: el comodín * ocupa cualquier
; cantidad de palabras, ninguna incluida, y ? ocupa exactamente una.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (coincide? patron linea)
  (cond ((null? patron) (null? linea))
        ((eq? (car patron) '*)
         (or (coincide? (cdr patron) linea)
             (and (pair? linea) (coincide? patron (cdr linea)))))
        ((null? linea) #f)
        ((or (eq? (car patron) '?) (eq? (car patron) (car linea)))
         (coincide? (cdr patron) (cdr linea)))
        (else #f)))

; firma: (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-invertido documentos)
  ...)

; firma: natural (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-invertido-largas n documentos)
  ...)

; firma: (lista-de simbolo) (lista-de documento) -> (tabla-de simbolo (lista-de (lista-de simbolo)))
(define (lineas-que-coinciden patron documentos)
  ...)
;;; solucion
; plegar-derecha, de la sección; filtrar, de la 5.4; valor-de y
; sobrescrita, de la 3.9; clave-anterior? y mapeo-reduccion, del
; ejercicio 5-6-23.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))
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

; Cada documento es su nombre y sus líneas; cada línea, una lista de
; palabras.
(define documentos
  '((receta-pan (harina agua sal) (amasar la masa con agua tibia))
    (receta-pizza (harina agua sal levadura) (estirar la masa) (cubrir con tomate y queso))
    (receta-ensalada (tomate lechuga sal) (cortar el tomate))
    (nota-compras (comprar harina y tomate) (no olvidar la sal))))

; Todas las palabras de un documento, en orden.
; firma: documento -> (lista-de simbolo)
(define (palabras-del-documento documento)
  (plegar-derecha append '() (cdr documento)))

; Si la línea coincide con el patrón: el comodín * ocupa cualquier
; cantidad de palabras, ninguna incluida, y ? ocupa exactamente una.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (coincide? patron linea)
  (cond ((null? patron) (null? linea))
        ((eq? (car patron) '*)
         (or (coincide? (cdr patron) linea)
             (and (pair? linea) (coincide? patron (cdr linea)))))
        ((null? linea) #f)
        ((or (eq? (car patron) '?) (eq? (car patron) (car linea)))
         (coincide? (cdr patron) (cdr linea)))
        (else #f)))

; Agrega un documento adelante de la lista, salvo que ya esté primero:
; los pares de un mismo documento llegan seguidos, y así cada uno queda
; una sola vez.
; firma: simbolo (lista-de simbolo) -> (lista-de simbolo)
(define (con-documento nombre nombres)
  (if (and (pair? nombres) (eq? (car nombres) nombre))
      nombres
      (cons nombre nombres)))

; El índice de las palabras que cumplen p: cada palabra que cumple da
; el par (palabra . documento).
; firma: (simbolo -> booleano) (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-de-las-que-cumplen p documentos)
  (mapeo-reduccion (lambda (documento)
                     (map (lambda (palabra) (cons palabra (car documento)))
                          (filtrar p (palabras-del-documento documento))))
                   con-documento
                   '()
                   documentos))

; firma: (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-invertido documentos)
  (indice-de-las-que-cumplen (lambda (palabra) #t) documentos))

; firma: natural (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-invertido-largas n documentos)
  (indice-de-las-que-cumplen
   (lambda (palabra) (>= (string-length (symbol->string palabra)) n))
   documentos))

; Cada línea que coincide da el par (documento . línea), y cons junta
; las líneas de cada documento en su orden.
; firma: (lista-de simbolo) (lista-de documento) -> (tabla-de simbolo (lista-de (lista-de simbolo)))
(define (lineas-que-coinciden patron documentos)
  (mapeo-reduccion (lambda (documento)
                     (map (lambda (linea) (cons (car documento) linea))
                          (filtrar (lambda (linea) (coincide? patron linea))
                                   (cdr documento))))
                   cons
                   '()
                   documentos))
;;; alternativa sin-repetidas
; plegar-derecha, de la sección; filtrar, de la 5.4; valor-de y
; sobrescrita, de la 3.9; clave-anterior? y mapeo-reduccion, del
; ejercicio 5-6-23.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))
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

; Cada documento es su nombre y sus líneas; cada línea, una lista de
; palabras.
(define documentos
  '((receta-pan (harina agua sal) (amasar la masa con agua tibia))
    (receta-pizza (harina agua sal levadura) (estirar la masa) (cubrir con tomate y queso))
    (receta-ensalada (tomate lechuga sal) (cortar el tomate))
    (nota-compras (comprar harina y tomate) (no olvidar la sal))))

; Todas las palabras de un documento, en orden.
; firma: documento -> (lista-de simbolo)
(define (palabras-del-documento documento)
  (plegar-derecha append '() (cdr documento)))

; Si la línea coincide con el patrón: el comodín * ocupa cualquier
; cantidad de palabras, ninguna incluida, y ? ocupa exactamente una.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (coincide? patron linea)
  (cond ((null? patron) (null? linea))
        ((eq? (car patron) '*)
         (or (coincide? (cdr patron) linea)
             (and (pair? linea) (coincide? patron (cdr linea)))))
        ((null? linea) #f)
        ((or (eq? (car patron) '?) (eq? (car patron) (car linea)))
         (coincide? (cdr patron) (cdr linea)))
        (else #f)))

; Sin repetidas desde el mapeador: cada documento da un par por palabra
; distinta, y el reductor es cons. sin-repetidas, con un plegado por la
; derecha: cada palabra entra si no aparece más adelante, y queda su
; última aparición.
; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (sin-repetidas l)
  (plegar-derecha (lambda (x resto) (if (memq x resto) resto (cons x resto))) '() l))

; firma: (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-invertido documentos)
  (mapeo-reduccion (lambda (documento)
                     (map (lambda (palabra) (cons palabra (car documento)))
                          (sin-repetidas (palabras-del-documento documento))))
                   cons
                   '()
                   documentos))

; Las palabras cortas se quitan del índice ya armado: cada par de la
; tabla es (palabra documento ...).
; firma: natural (lista-de documento) -> (tabla-de simbolo (lista-de simbolo))
(define (indice-invertido-largas n documentos)
  (filtrar (lambda (fila) (>= (string-length (symbol->string (car fila))) n))
           (indice-invertido documentos)))

; firma: (lista-de simbolo) (lista-de documento) -> (tabla-de simbolo (lista-de (lista-de simbolo)))
(define (lineas-que-coinciden patron documentos)
  (mapeo-reduccion (lambda (documento)
                     (plegar-derecha (lambda (linea resto)
                                       (if (coincide? patron linea)
                                           (cons (cons (car documento) linea) resto)
                                           resto))
                                     '()
                                     (cdr documento)))
                   cons
                   '()
                   documentos))
;;; pruebas
(probar "A: el índice de los documentos"
        (indice-invertido documentos)
        '((agua receta-pan receta-pizza) (amasar receta-pan) (comprar nota-compras)
          (con receta-pan receta-pizza) (cortar receta-ensalada) (cubrir receta-pizza)
          (el receta-ensalada) (estirar receta-pizza)
          (harina receta-pan receta-pizza nota-compras)
          (la receta-pan receta-pizza nota-compras) (lechuga receta-ensalada)
          (levadura receta-pizza) (masa receta-pan receta-pizza) (no nota-compras)
          (olvidar nota-compras) (queso receta-pizza)
          (sal receta-pan receta-pizza receta-ensalada nota-compras) (tibia receta-pan)
          (tomate receta-pizza receta-ensalada nota-compras) (y receta-pizza nota-compras)))
(probar "A: una palabra repetida en un documento lo nombra una vez"
        (valor-de 'tomate (indice-invertido documentos) '())
        '(receta-pizza receta-ensalada nota-compras))
(probar "A: otros documentos, en su orden"
        (indice-invertido '((b (x y x)) (a (y) (z y))))
        '((x b) (y b a) (z a)))
(probar "A: sin documentos" (indice-invertido '()) '())

(probar "B: ocho letras o más" (indice-invertido-largas 8 documentos) '((levadura receta-pizza)))
(probar "B: seis letras o más"
        (indice-invertido-largas 6 documentos)
        '((amasar receta-pan) (comprar nota-compras) (cortar receta-ensalada)
          (cubrir receta-pizza) (estirar receta-pizza)
          (harina receta-pan receta-pizza nota-compras) (lechuga receta-ensalada)
          (levadura receta-pizza) (olvidar nota-compras)
          (tomate receta-pizza receta-ensalada nota-compras)))
(probar "B: ninguna tan larga" (indice-invertido-largas 20 documentos) '())
(probar "B: otros documentos"
        (indice-invertido-largas 3 '((b (x yy zzz)) (a (zzz wwww yy))))
        '((wwww a) (zzz b a)))
(probar "B: con 0 es el índice entero"
        (indice-invertido-largas 0 documentos)
        (indice-invertido documentos))

(probar "C: termina en tomate"
        (lineas-que-coinciden '(* tomate) documentos)
        '((nota-compras (comprar harina y tomate)) (receta-ensalada (cortar el tomate))))
(probar "C: la en cualquier lugar"
        (lineas-que-coinciden '(* la *) documentos)
        '((nota-compras (no olvidar la sal))
          (receta-pan (amasar la masa con agua tibia))
          (receta-pizza (estirar la masa))))
(probar "C: tres palabras, la última sal"
        (lineas-que-coinciden '(? ? sal) documentos)
        '((receta-ensalada (tomate lechuga sal)) (receta-pan (harina agua sal))))
(probar "C: varias líneas de un documento, en su orden"
        (lineas-que-coinciden '(? * ?) '((d (a) (a b) (a b c) ())))
        '((d (a b) (a b c))))
(probar "C: empieza con harina"
        (lineas-que-coinciden '(harina *) documentos)
        '((receta-pan (harina agua sal)) (receta-pizza (harina agua sal levadura))))
(probar "C: ninguna coincide" (lineas-que-coinciden '(queso) documentos) '())
(probar "C: un documento sin líneas"
        (lineas-que-coinciden '(*) '((d1 (a b)) (d2)))
        '((d1 (a b))))
