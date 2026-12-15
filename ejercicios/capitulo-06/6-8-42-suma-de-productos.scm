; fuentes: ML-6.65
; Un artículo del catálogo de la sección 4.1 es una película, un libro o
; un disco: un tipo suma, y cada variante es un producto con su
; constructor y sus selectores. Demostrar, por ecuaciones, las
; identidades de MacLennan para la variante película: la construcción de
; los selectores deshace el constructor, y el constructor, aplicado a la
; lista de campos, la rehace; cada selector es una posición de esa lista;
; y la operación genérica precio elige el selector de la variante.
;;; contexto
; El catálogo etiquetado de la sección 4.1; componer y construccion, de la
; sección 5.5; seccion-izquierda, de la sección 5.3.
; firma: articulo -> simbolo
(define (etiqueta a)
  (car a))

; firma: cadena natural natural -> articulo
(define (crea-pelicula titulo minutos precio)
  (list 'pelicula titulo minutos precio))

; firma: articulo -> booleano
(define (pelicula? a)
  (eq? (etiqueta a) 'pelicula))

; firma: articulo -> cadena
(define (pelicula-titulo a) (cadr a))
; firma: articulo -> natural
(define (pelicula-minutos a) (caddr a))
; firma: articulo -> natural
(define (pelicula-precio a) (cadddr a))

; firma: cadena cadena natural natural -> articulo
(define (crea-libro titulo autor paginas precio)
  (list 'libro titulo autor paginas precio))

; firma: articulo -> booleano
(define (libro? a)
  (eq? (etiqueta a) 'libro))

; firma: articulo -> natural
(define (libro-precio a) (car (cddddr a)))

; firma: natural cadena natural -> articulo
(define (crea-disco precio titulo pistas)
  (list 'disco precio titulo pistas))

; firma: articulo -> booleano
(define (disco? a)
  (eq? (etiqueta a) 'disco))

; firma: articulo -> natural
(define (disco-precio a) (cadr a))
; firma: articulo -> cadena
(define (disco-titulo a) (caddr a))
; firma: articulo -> natural
(define (disco-pistas a) (cadddr a))

; firma: articulo -> natural
(define (precio a)
  (case (etiqueta a)
    ((pelicula) (pelicula-precio a))
    ((libro) (libro-precio a))
    ((disco) (disco-precio a))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> b) ... -> (a -> (lista-de b))
(define (construccion . fs)
  (lambda (x) (map (lambda (f) (f x)) fs)))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; Los testigos: los campos de una película, la película p hecha con
; ellos, y un disco d.
(define t "Viento sur")
(define m 95)
(define q 4500)
(define p (crea-pelicula t m q))
(define d (crea-disco 9000 "Río abajo" 11))
;;; clasificar
; A. Las leyes de selección de la variante película, que son las de un
; producto (ejercicio 6-8-31): para todos t, m y q, cada selector devuelve
; su campo. Y el predicado de la variante.
; opciones: definición de componer, definición de construccion, definición de seccion-izquierda, definición de apply, definición de crea-pelicula, definición de pelicula-titulo, definición de pelicula-minutos, definición de pelicula-precio, definición de crea-disco, definición de disco-precio, definición de precio, definición de etiqueta, propiedad ya probada, aritmética, no vale
"(pelicula-minutos (crea-pelicula t m q)) = (caddr (list 'pelicula t m q))" ; ⇒ definición de crea-pelicula
; El constructor arma la lista con la etiqueta adelante; el selector es caddr (con su definición, en el mismo renglón).
"(caddr (list 'pelicula t m q)) = m"                                       ; ⇒ propiedad ya probada
; El tercer elemento, después de la etiqueta y del título: las leyes de car y cdr de la sección 2.7.
"(pelicula-minutos (crea-pelicula t m q)) = t"                             ; ⇒ no vale
; caddr salta la etiqueta: el segundo elemento es el título, el tercero los minutos. Con los testigos, 95 y "Viento sur".
"(pelicula? (crea-pelicula t m q)) = #t"                                   ; ⇒ definición de etiqueta
; La etiqueta de una película es pelicula (con las definiciones de pelicula? y de crea-pelicula).
;;; clasificar
; B. La inversa del constructor es la construcción de los selectores: con
; C = (seccion-izquierda apply crea-pelicula), que arma una película con
; una lista de campos, y C⁻¹ = (construccion pelicula-titulo
; pelicula-minutos pelicula-precio), C⁻¹ ∘ C es la identidad en las listas
; de tres campos. Se aplican los dos lados a (list t m q).
; opciones: definición de componer, definición de construccion, definición de seccion-izquierda, definición de apply, definición de crea-pelicula, definición de pelicula-titulo, definición de pelicula-minutos, definición de pelicula-precio, definición de crea-disco, definición de disco-precio, definición de precio, definición de etiqueta, propiedad ya probada, aritmética, no vale
"((componer (construccion pelicula-titulo pelicula-minutos pelicula-precio) (seccion-izquierda apply crea-pelicula)) (list t m q)) = ((construccion pelicula-titulo pelicula-minutos pelicula-precio) ((seccion-izquierda apply crea-pelicula) (list t m q)))" ; ⇒ definición de componer
; Primero C, después C⁻¹.
"((seccion-izquierda apply crea-pelicula) (list t m q)) = (apply crea-pelicula (list t m q))" ; ⇒ definición de seccion-izquierda
; La sección fija apply y el constructor; la lista llega última.
"(apply crea-pelicula (list t m q)) = (crea-pelicula t m q)"               ; ⇒ definición de apply
; apply reparte la lista en los tres argumentos.
"((construccion pelicula-titulo pelicula-minutos pelicula-precio) (crea-pelicula t m q)) = (list (pelicula-titulo (crea-pelicula t m q)) (pelicula-minutos (crea-pelicula t m q)) (pelicula-precio (crea-pelicula t m q)))" ; ⇒ definición de construccion
; Cada selector aplicado a la película, en el orden de la construcción.
"(list (pelicula-titulo (crea-pelicula t m q)) (pelicula-minutos (crea-pelicula t m q)) (pelicula-precio (crea-pelicula t m q))) = (list t m q)" ; ⇒ propiedad ya probada
; Las leyes de selección de la tabla A.
"((construccion pelicula-titulo pelicula-minutos pelicula-precio) (crea-pelicula t m q)) = (list 'pelicula t m q)" ; ⇒ no vale
; La construcción da los campos, no la película: la etiqueta no es un campo. Con los testigos, ("Viento sur" 95 4500).
;;; clasificar
; C. Al revés, C ∘ C⁻¹ es la identidad en las películas: toda película es
; (crea-pelicula t m q) para algún t, m y q, y se aplican los dos lados a
; ella. En el tipo suma la identidad vale solo en su variante.
; opciones: definición de componer, definición de construccion, definición de seccion-izquierda, definición de apply, definición de crea-pelicula, definición de pelicula-titulo, definición de pelicula-minutos, definición de pelicula-precio, definición de crea-disco, definición de disco-precio, definición de precio, definición de etiqueta, propiedad ya probada, aritmética, no vale
"((componer (seccion-izquierda apply crea-pelicula) (construccion pelicula-titulo pelicula-minutos pelicula-precio)) (crea-pelicula t m q)) = ((seccion-izquierda apply crea-pelicula) (list t m q))" ; ⇒ propiedad ya probada
; La definición de componer, y después C⁻¹ aplicada a la película, que la tabla B calculó: la lista de sus campos.
"((seccion-izquierda apply crea-pelicula) (list t m q)) = (crea-pelicula t m q)" ; ⇒ definición de apply
; La sección y apply, como en la tabla B (las dos definiciones, en el mismo renglón).
"((componer (seccion-izquierda apply crea-pelicula) (construccion pelicula-titulo pelicula-minutos pelicula-precio)) d) = d" ; ⇒ no vale
; d es un disco: los selectores de película leen sus campos en otras posiciones, y el constructor arma una película. Con los testigos, (pelicula 9000 "Río abajo" 11) y no (disco 9000 "Río abajo" 11).
;;; clasificar
; D. Cada selector es una posición de la lista de campos:
; (pelicula-minutos a) = (car (cdr ((construccion pelicula-titulo pelicula-minutos pelicula-precio) a))),
; el «izquierda después de derecha» de MacLennan. Y la operación genérica
; precio, en un artículo de cada variante, elige el selector de esa
; variante.
; opciones: definición de componer, definición de construccion, definición de seccion-izquierda, definición de apply, definición de crea-pelicula, definición de pelicula-titulo, definición de pelicula-minutos, definición de pelicula-precio, definición de crea-disco, definición de disco-precio, definición de precio, definición de etiqueta, propiedad ya probada, aritmética, no vale
"(car (cdr ((construccion pelicula-titulo pelicula-minutos pelicula-precio) a))) = (car (cdr (list (pelicula-titulo a) (pelicula-minutos a) (pelicula-precio a))))" ; ⇒ definición de construccion
; La construcción aplicada a a.
"(car (cdr (list (pelicula-titulo a) (pelicula-minutos a) (pelicula-precio a)))) = (pelicula-minutos a)" ; ⇒ propiedad ya probada
; El segundo de una lista de tres, por las leyes de car y cdr de la sección 2.7.
"(precio d) = (disco-precio d)"                                            ; ⇒ definición de precio
; La etiqueta es disco: la tercera cláusula del case.
"(precio d) = (pelicula-precio d)"                                         ; ⇒ no vale
; El selector de otra variante lee otra posición: pelicula-precio es cadddr, y da 11, las pistas.
"(disco-precio d) = 9000"                                                  ; ⇒ definición de disco-precio
; d es (crea-disco 9000 "Río abajo" 11): en el disco, el precio va primero, después de la etiqueta.
;;; escribir
; Con los testigos del contexto: t es "Viento sur", m es 95, q es 4500, p
; es la película hecha con ellos y d es (disco 9000 "Río abajo" 11).
; ? ((construccion pelicula-titulo pelicula-minutos pelicula-precio) p),
;   escrito con list y sin selectores.
(list t m q)
; La lista de los campos, sin etiqueta: ("Viento sur" 95 4500). Con la etiqueta, (list 'pelicula t m q), es la película, no sus campos.
; ? (pelicula-precio p), escrito con car, cdr y la construcción de los
;   tres selectores.
(car (cdr (cdr ((construccion pelicula-titulo pelicula-minutos pelicula-precio) p))))
; El tercero de la lista de campos: 4500. Con un solo cdr, 95.
; ? Lo que da C ∘ C⁻¹ de las películas aplicada al disco d, escrito con
;   crea-pelicula.
(crea-pelicula 9000 "Río abajo" 11)
; Una película con los campos del disco leídos en otro orden: (pelicula 9000 "Río abajo" 11). La identidad solo vale en su variante.
;;; predecir
; Las identidades en muchos datos: 40 listas de campos y las películas
; hechas con ellas; el precio genérico, en discos y películas.
(define numeros '(3 1 4 1 5 9 2 6 5 3 5 8 9 7 9 3 2 3 8 4 6 2 6 4 3 3 8 3 2 7 9 5 0 2 8 8 4 1 9 7))
(define campos (map (lambda (k) (list (number->string k) (+ 60 k) (* 100 k))) numeros))
(define peliculas (map (lambda (c) (apply crea-pelicula c)) campos))
(define c-inversa (construccion pelicula-titulo pelicula-minutos pelicula-precio))
(define c (seccion-izquierda apply crea-pelicula))
(equal? (map (componer c-inversa c) campos) campos)                        ; ⇒ #t
; La tabla B en 40 listas de campos.
(equal? (map (componer c c-inversa) peliculas) peliculas)                  ; ⇒ #t
; La tabla C en 40 películas.
(define discos (map (lambda (k) (crea-disco (* 100 k) (number->string k) (+ 10 k))) numeros))
(equal? (append (map precio peliculas) (map precio discos))
        (append (map pelicula-precio peliculas) (map disco-precio discos))) ; ⇒ #t
; La tabla D: el precio genérico es el de cada variante. Las ecuaciones valen para todos los artículos, no solo para estos 80.
