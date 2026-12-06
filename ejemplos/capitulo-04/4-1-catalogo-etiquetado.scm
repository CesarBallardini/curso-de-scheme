; fuentes: CA-ej-catalogo-etiquetado, L10-ej4, L10-ej5, L10-ej10, L10-ej12, ML-5.15, C211-24-Lec10, TSPL-12.1.4, DP-Q3.1-5, DP-4.1-7, MIC-ej-objetos-con-tipo, MIC-ej-booleanos-con-tipo
; Un artículo del catálogo de una tienda es una película, un libro o un
; disco: tres variantes, cada una con su etiqueta. Las operaciones
; genéricas (título, precio, descripción) miran la etiqueta y despachan
; con case a la variante que corresponde.

; Sin etiqueta, un par no dice qué es: 95, ¿son minutos o páginas?
(cons "Viento sur" 95)                         ; ⇒ ("Viento sur" . 95)

; etiqueta: el único car que se aplica a un artículo cualquiera.
; firma: articulo -> simbolo
(define (etiqueta a)
  (car a))

; Película: (pelicula titulo minutos precio).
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

; Libro: (libro titulo autor paginas precio).
; firma: cadena cadena natural natural -> articulo
(define (crea-libro titulo autor paginas precio)
  (list 'libro titulo autor paginas precio))

; firma: articulo -> booleano
(define (libro? a)
  (eq? (etiqueta a) 'libro))

; firma: articulo -> cadena
(define (libro-titulo a) (cadr a))
; firma: articulo -> cadena
(define (libro-autor a) (caddr a))
; firma: articulo -> natural
(define (libro-paginas a) (cadddr a))
; firma: articulo -> natural
(define (libro-precio a) (car (cddddr a)))

; Disco: (disco precio titulo pistas). El precio va primero: cada
; variante guarda sus campos como le conviene.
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

; Las operaciones genéricas: una cláusula de case por variante.
; firma: articulo -> cadena
(define (titulo a)
  (case (etiqueta a)
    ((pelicula) (pelicula-titulo a))
    ((libro) (libro-titulo a))
    ((disco) (disco-titulo a))))

; firma: articulo -> natural
(define (precio a)
  (case (etiqueta a)
    ((pelicula) (pelicula-precio a))
    ((libro) (libro-precio a))
    ((disco) (disco-precio a))))

; descripcion: una línea que dice qué es y cuánto dura o mide.
; firma: articulo -> cadena
(define (descripcion a)
  (case (etiqueta a)
    ((pelicula)
     (string-append "película de " (number->string (pelicula-minutos a)) " minutos"))
    ((libro)
     (string-append "libro de " (libro-autor a) ", "
                    (number->string (libro-paginas a)) " páginas"))
    ((disco)
     (string-append "disco de " (number->string (disco-pistas a)) " pistas"))))

(define viento (crea-pelicula "Viento sur" 95 4500))
(define faro (crea-libro "El faro del norte" "Elsa Duarte" 320 12000))
(define rio (crea-disco 9000 "Río abajo" 11))

viento                                         ; ⇒ (pelicula "Viento sur" 95 4500)
rio                                            ; ⇒ (disco 9000 "Río abajo" 11)
(libro? faro)                                  ; ⇒ #t
(titulo rio)                                   ; ⇒ "Río abajo"
(precio faro)                                  ; ⇒ 12000
(descripcion viento)                           ; ⇒ "película de 95 minutos"
(descripcion faro)                             ; ⇒ "libro de Elsa Duarte, 320 páginas"

; Un catálogo es una lista de artículos, mezclados. La recursión del
; capítulo 3 lo recorre, y cada artículo se atiende con las genéricas.
(define catalogo (list viento faro rio (crea-pelicula "Tres lunas" 110 5200)))

; firma: (lista-de articulo) -> natural
(define (precio-total catalogo)
  (if (null? catalogo)
      0
      (+ (precio (car catalogo)) (precio-total (cdr catalogo)))))

; titulos-de-peliculas: el molde «filtrar» con un predicado de variante.
; firma: (lista-de articulo) -> (lista-de cadena)
(define (titulos-de-peliculas catalogo)
  (cond ((null? catalogo) '())
        ((pelicula? (car catalogo))
         (cons (titulo (car catalogo)) (titulos-de-peliculas (cdr catalogo))))
        (else (titulos-de-peliculas (cdr catalogo)))))

(precio-total catalogo)                        ; ⇒ 30700
(titulos-de-peliculas catalogo)                ; ⇒ ("Viento sur" "Tres lunas")
