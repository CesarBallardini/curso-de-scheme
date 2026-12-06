; fuentes: CA-9.7, CA-9.8, CA-9.9
;;; propuesto
; Un dato etiquetado es un par: la etiqueta en el car y el dato en el cdr.
; etiquetado, etiqueta y contenido ya están escritos.
; A. lista-etiquetada: cada elemento de la lista, etiquetado con el
;    mismo tipo.
; Una videoteca junta películas, libros y discos, y cada artículo es una
; lista etiquetada: (pelicula titulo director), (libro titulo autor) o
; (disco titulo artista). Un nombre es una lista de símbolos; las
; películas guardan el apellido al final, (lucia ferro), y los libros y
; los discos, al principio, (duarte elsa).
; B. apellido-al-final: el nombre que tiene el apellido al principio,
;    con el apellido al final.
; C. creador: el director, el autor o el artista del artículo, siempre
;    con el apellido al final.
; (lista-etiquetada '(3 4) 'numero) ; ⇒ ((numero . 3) (numero . 4))
; (apellido-al-final '(sosa ivan jose)) ; ⇒ (ivan jose sosa)
; (creador (crea-libro "El faro" '(duarte elsa))) ; ⇒ (elsa duarte)

; firma: simbolo a -> (etiquetado-de a)
(define (etiquetado tipo dato)
  (cons tipo dato))

; firma: (etiquetado-de a) -> simbolo
(define (etiqueta x)
  (car x))

; firma: (etiquetado-de a) -> a
(define (contenido x)
  (cdr x))

; firma: (lista-de a) simbolo -> (lista-de (etiquetado-de a))
(define (lista-etiquetada lista tipo)
  ...)

; firma: cadena (lista-de simbolo) -> articulo
(define (crea-pelicula titulo director) (list 'pelicula titulo director))
; firma: articulo -> (lista-de simbolo)
(define (pelicula-director a) (caddr a))
; firma: cadena (lista-de simbolo) -> articulo
(define (crea-libro titulo autor) (list 'libro titulo autor))
; firma: articulo -> (lista-de simbolo)
(define (libro-autor a) (caddr a))
; firma: cadena (lista-de simbolo) -> articulo
(define (crea-disco titulo artista) (list 'disco titulo artista))
; firma: articulo -> (lista-de simbolo)
(define (disco-artista a) (caddr a))

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (apellido-al-final nombre)
  ...)

; firma: articulo -> (lista-de simbolo)
(define (creador a)
  ...)
;;; solucion
; firma: simbolo a -> (etiquetado-de a)
(define (etiquetado tipo dato)
  (cons tipo dato))

; firma: (etiquetado-de a) -> simbolo
(define (etiqueta x)
  (car x))

; firma: (etiquetado-de a) -> a
(define (contenido x)
  (cdr x))

; A. El molde «transformar»: cada elemento, etiquetado.
; firma: (lista-de a) simbolo -> (lista-de (etiquetado-de a))
(define (lista-etiquetada lista tipo)
  (if (null? lista)
      '()
      (cons (etiquetado tipo (car lista))
            (lista-etiquetada (cdr lista) tipo))))

; firma: cadena (lista-de simbolo) -> articulo
(define (crea-pelicula titulo director) (list 'pelicula titulo director))
; firma: articulo -> (lista-de simbolo)
(define (pelicula-director a) (caddr a))
; firma: cadena (lista-de simbolo) -> articulo
(define (crea-libro titulo autor) (list 'libro titulo autor))
; firma: articulo -> (lista-de simbolo)
(define (libro-autor a) (caddr a))
; firma: cadena (lista-de simbolo) -> articulo
(define (crea-disco titulo artista) (list 'disco titulo artista))
; firma: articulo -> (lista-de simbolo)
(define (disco-artista a) (caddr a))

; B. El apellido es el car; los nombres de pila, el cdr.
; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (apellido-al-final nombre)
  (append (cdr nombre) (list (car nombre))))

; C. Una cláusula por variante; las que guardan el apellido adelante lo
; pasan al final.
; firma: articulo -> (lista-de simbolo)
(define (creador a)
  (case (etiqueta a)
    ((pelicula) (pelicula-director a))
    ((libro) (apellido-al-final (libro-autor a)))
    ((disco) (apellido-al-final (disco-artista a)))))
;;; alternativa sin-append
; firma: simbolo a -> (etiquetado-de a)
(define (etiquetado tipo dato)
  (cons tipo dato))

; firma: (etiquetado-de a) -> simbolo
(define (etiqueta x)
  (car x))

; firma: (etiquetado-de a) -> a
(define (contenido x)
  (cdr x))

; firma: (lista-de a) simbolo -> (lista-de (etiquetado-de a))
(define (lista-etiquetada lista tipo)
  (cond ((null? lista) '())
        (else (cons (etiquetado tipo (car lista))
                    (lista-etiquetada (cdr lista) tipo)))))

; firma: cadena (lista-de simbolo) -> articulo
(define (crea-pelicula titulo director) (list 'pelicula titulo director))
; firma: articulo -> (lista-de simbolo)
(define (pelicula-director a) (caddr a))
; firma: cadena (lista-de simbolo) -> articulo
(define (crea-libro titulo autor) (list 'libro titulo autor))
; firma: articulo -> (lista-de simbolo)
(define (libro-autor a) (caddr a))
; firma: cadena (lista-de simbolo) -> articulo
(define (crea-disco titulo artista) (list 'disco titulo artista))
; firma: articulo -> (lista-de simbolo)
(define (disco-artista a) (caddr a))

; al-final: la lista con x agregado después del último elemento.
; firma: a (lista-de a) -> (lista-de a)
(define (al-final x l)
  (if (null? l)
      (list x)
      (cons (car l) (al-final x (cdr l)))))

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (apellido-al-final nombre)
  (al-final (car nombre) (cdr nombre)))

; Libros y discos comparten la cláusula: los dos guardan el apellido
; adelante, en el mismo lugar.
; firma: articulo -> (lista-de simbolo)
(define (creador a)
  (if (eq? (etiqueta a) 'pelicula)
      (pelicula-director a)
      (apellido-al-final (if (eq? (etiqueta a) 'libro)
                             (libro-autor a)
                             (disco-artista a)))))
;;; pruebas
(probar "A: la lista vacía" (lista-etiquetada '() 'libro) '())
(probar "A: números etiquetados" (lista-etiquetada '(3 4) 'numero) '((numero . 3) (numero . 4)))
(probar "A: registros sin etiqueta"
        (lista-etiquetada '(("Niebla" (lucia ferro)) ("Brasa" (ivan sosa))) 'pelicula)
        '((pelicula "Niebla" (lucia ferro)) (pelicula "Brasa" (ivan sosa))))
(probar "A: la etiqueta y el contenido se recuperan"
        (let ((e (car (lista-etiquetada '((1 2)) 'par))))
          (list (etiqueta e) (contenido e)))
        '(par (1 2)))

(probar "B: dos palabras" (apellido-al-final '(duarte elsa)) '(elsa duarte))
(probar "B: tres palabras" (apellido-al-final '(sosa ivan jose)) '(ivan jose sosa))
(probar "B: solo el apellido" (apellido-al-final '(rey)) '(rey))

(probar "C: el director, tal cual" (creador (crea-pelicula "Niebla" '(lucia ferro))) '(lucia ferro))
(probar "C: el autor, dado vuelta" (creador (crea-libro "El faro" '(duarte elsa))) '(elsa duarte))
(probar "C: el artista, dado vuelta" (creador (crea-disco "Río abajo" '(vera ana sofia))) '(ana sofia vera))
(probar "C: un libro etiquetado con lista-etiquetada"
        (creador (car (lista-etiquetada '(("Médanos" (luna teo))) 'libro)))
        '(teo luna))
