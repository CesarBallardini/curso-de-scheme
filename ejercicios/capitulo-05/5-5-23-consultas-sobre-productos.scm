; fuentes: FRBA08-G4-1.6
;;; propuesto
; Un producto es un registro (producto nombre marca precio peso), con el
; precio en pesos y el peso en gramos.
; A. consulta: recibe un predicado p y una función f, y devuelve la
;    función que, aplicada a una lista, da f de cada elemento que
;    cumple p, en su orden. Sin recursión: un map después de un filtrar.
; B, C y D, con consulta, sin nombrar la lista:
; B. nombres-de-accesibles: los nombres de los productos de precio menor
;    que 2000.
; C. precios-de-marcas-conocidas: de cada producto cuya marca está en
;    marcas-conocidas, la lista (nombre precio).
; D. marcas-de-livianos: las marcas de los productos de menos de 500
;    gramos.
; ((consulta even? (lambda (x) (* 10 x))) '(1 2 3 4))   ; ⇒ (20 40)
; (nombres-de-accesibles gondola) ; ⇒ ("galletitas" "fideos" "sal")

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.3.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; El registro, con su barrera, como en la sección 4.1.
; firma: cadena simbolo numero numero -> producto
(define (crea-producto nombre marca precio peso)
  (list 'producto nombre marca precio peso))

; firma: producto -> cadena
(define (producto-nombre p)
  (cadr p))

; firma: producto -> simbolo
(define (producto-marca p)
  (caddr p))

; firma: producto -> numero
(define (producto-precio p)
  (cadddr p))

; firma: producto -> numero
(define (producto-peso p)
  (car (cddddr p)))

(define marcas-conocidas '(la-cumbre don-pepe el-ceibo))

(define gondola
  (list (crea-producto "yerba" 'la-cumbre 3200 1000)
        (crea-producto "galletitas" 'tres-rios 900 300)
        (crea-producto "aceite" 'don-pepe 4100 900)
        (crea-producto "fideos" 'el-ceibo 1100 500)
        (crea-producto "sal" 'sin-marca 600 250)))

; firma: (a -> booleano) (a -> b) -> ((lista-de a) -> (lista-de b))
(define (consulta p f)
  ...)

; firma: (lista-de producto) -> (lista-de cadena)
(define nombres-de-accesibles
  ...)

; firma: (lista-de producto) -> (lista-de (lista cadena numero))
(define precios-de-marcas-conocidas
  ...)

; firma: (lista-de producto) -> (lista-de simbolo)
(define marcas-de-livianos
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: cadena simbolo numero numero -> producto
(define (crea-producto nombre marca precio peso)
  (list 'producto nombre marca precio peso))

; firma: producto -> cadena
(define (producto-nombre p)
  (cadr p))

; firma: producto -> simbolo
(define (producto-marca p)
  (caddr p))

; firma: producto -> numero
(define (producto-precio p)
  (cadddr p))

; firma: producto -> numero
(define (producto-peso p)
  (car (cddddr p)))

(define marcas-conocidas '(la-cumbre don-pepe el-ceibo))

(define gondola
  (list (crea-producto "yerba" 'la-cumbre 3200 1000)
        (crea-producto "galletitas" 'tres-rios 900 300)
        (crea-producto "aceite" 'don-pepe 4100 900)
        (crea-producto "fideos" 'el-ceibo 1100 500)
        (crea-producto "sal" 'sin-marca 600 250)))

; p y f quedan guardados en la función que se devuelve.
; firma: (a -> booleano) (a -> b) -> ((lista-de a) -> (lista-de b))
(define (consulta p f)
  (lambda (l) (map f (filtrar p l))))

; La pregunta: el precio, comparado con 2000.
; firma: (lista-de producto) -> (lista-de cadena)
(define nombres-de-accesibles
  (consulta (componer (seccion-derecha < 2000) producto-precio)
            producto-nombre))

; La pregunta busca la marca en la lista; la transformación arma la
; lista (nombre precio) con una construcción.
; firma: (lista-de producto) -> (lista-de (lista cadena numero))
(define precios-de-marcas-conocidas
  (consulta (componer (seccion-derecha memq marcas-conocidas) producto-marca)
            (construccion producto-nombre producto-precio)))

; firma: (lista-de producto) -> (lista-de simbolo)
(define marcas-de-livianos
  (consulta (componer (seccion-derecha < 500) producto-peso)
            producto-marca))
;;; alternativa con-componer
; consulta también es una composición: la sección de map con f, después
; de la sección de filtrar con p. Las preguntas, con lambda.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: cadena simbolo numero numero -> producto
(define (crea-producto nombre marca precio peso)
  (list 'producto nombre marca precio peso))

; firma: producto -> cadena
(define (producto-nombre p)
  (cadr p))

; firma: producto -> simbolo
(define (producto-marca p)
  (caddr p))

; firma: producto -> numero
(define (producto-precio p)
  (cadddr p))

; firma: producto -> numero
(define (producto-peso p)
  (car (cddddr p)))

(define marcas-conocidas '(la-cumbre don-pepe el-ceibo))

(define gondola
  (list (crea-producto "yerba" 'la-cumbre 3200 1000)
        (crea-producto "galletitas" 'tres-rios 900 300)
        (crea-producto "aceite" 'don-pepe 4100 900)
        (crea-producto "fideos" 'el-ceibo 1100 500)
        (crea-producto "sal" 'sin-marca 600 250)))

; firma: (a -> booleano) (a -> b) -> ((lista-de a) -> (lista-de b))
(define (consulta p f)
  (componer (seccion-izquierda map f) (seccion-izquierda filtrar p)))

; firma: (lista-de producto) -> (lista-de cadena)
(define nombres-de-accesibles
  (consulta (lambda (x) (< (producto-precio x) 2000)) producto-nombre))

; firma: (lista-de producto) -> (lista-de (lista cadena numero))
(define precios-de-marcas-conocidas
  (consulta (lambda (x) (memq (producto-marca x) marcas-conocidas))
            (lambda (x) (list (producto-nombre x) (producto-precio x)))))

; firma: (lista-de producto) -> (lista-de simbolo)
(define marcas-de-livianos
  (consulta (lambda (x) (< (producto-peso x) 500)) producto-marca))
;;; pruebas
(define almacen
  (list (crea-producto "cafe" 'don-pepe 5400 250)
        (crea-producto "te" 'sin-marca 1500 100)
        (crea-producto "harina" 'el-ceibo 1999 1000)
        (crea-producto "arroz" 'la-cumbre 2000 499)))
(probar "A: pares por diez" ((consulta even? (lambda (x) (* 10 x))) '(1 2 3 4)) '(20 40))
(probar "A: otro predicado, otra función" ((consulta negative? abs) '(-3 5 -1 0)) '(3 1))
(probar "A: la vacía" ((consulta even? -) '()) '())
(probar "A: ninguno cumple" ((consulta symbol? length) '((a) (b c))) '())
(probar "A: dos consultas a la vez"
        (let ((largos-de-listas (consulta pair? length))
              (simbolos-como-cadenas (consulta symbol? symbol->string)))
          (list (largos-de-listas '((a b) 7 (c))) (simbolos-como-cadenas '(sol 3 luna))))
        '((2 1) ("sol" "luna")))
(probar "B: la góndola" (nombres-de-accesibles gondola) '("galletitas" "fideos" "sal"))
(probar "B: 2000 justo no es accesible" (nombres-de-accesibles almacen) '("te" "harina"))
(probar "B: sin productos" (nombres-de-accesibles '()) '())
(probar "C: la góndola" (precios-de-marcas-conocidas gondola)
        '(("yerba" 3200) ("aceite" 4100) ("fideos" 1100)))
(probar "C: el almacén" (precios-de-marcas-conocidas almacen)
        '(("cafe" 5400) ("harina" 1999) ("arroz" 2000)))
(probar "C: ninguna conocida"
        (precios-de-marcas-conocidas (list (crea-producto "miel" 'sin-marca 2500 500))) '())
(probar "D: la góndola" (marcas-de-livianos gondola) '(tres-rios sin-marca))
(probar "D: el almacén" (marcas-de-livianos almacen) '(don-pepe sin-marca la-cumbre))
(probar "D: 500 gramos justos no es liviano"
        (marcas-de-livianos (list (crea-producto "pan" 'el-ceibo 1200 500))) '())
