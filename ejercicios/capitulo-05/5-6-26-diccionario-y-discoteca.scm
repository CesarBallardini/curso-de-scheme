; fuentes: HtDP2e-ej-275, HtDP2e-ej-276, CS017-F07-HW7
;;; propuesto
; Las funciones de los ejercicios 3-9-19 y 3-8-09, otra vez, sin que
; ninguna se llame a sí misma: con map, filtrar y plegados. Ya están
; escritas plegar-derecha, plegar-izquierda, filtrar, valor-de,
; sobrescrita, anotada (de la sección 3.9) y la barrera de tema.
; A. Un diccionario es una lista de palabras: cadenas en minúscula, no
;    vacías. inicial: la primera letra de una palabra (un carácter).
;    cuenta-por-letra: la tabla (letra . cantidad) de las iniciales del
;    diccionario, en cualquier orden. inicial-predominante: el par de la
;    letra con la que empiezan más palabras; con un empate, el de la
;    letra anterior (el diccionario no es vacío). palabras-por-letra: la
;    tabla (letra palabra ...), con las palabras de cada letra en el
;    orden del diccionario.
; B. Una colección de música es una lista de temas. duracion-total: los
;    segundos de todos los temas. titulos-de: los títulos de los temas
;    de un álbum, en su orden. albumes: los álbumes, cada uno una vez,
;    en el orden de su primera aparición. duracion-por-album: la tabla
;    (album . segundos), con los álbumes en ese orden.
; (inicial-predominante frutas)               ; ⇒ (#\p . 4)
; (duracion-total coleccion)                  ; ⇒ 1139
; (albumes coleccion)                         ; ⇒ (cielo-abierto tierra-adentro costa)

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

(define frutas
  '("pera" "mango" "pomelo" "kiwi" "mandarina" "palta" "durazno" "pasa" "kaki"))

; Un tema de la colección: su título, el álbum y la duración en segundos.
; firma: cadena simbolo natural -> tema
(define (crea-tema titulo album segundos)
  (list 'tema titulo album segundos))

; firma: tema -> cadena
(define (tema-titulo t)
  (cadr t))

; firma: tema -> simbolo
(define (tema-album t)
  (caddr t))

; firma: tema -> natural
(define (tema-segundos t)
  (cadddr t))

(define coleccion
  (list (crea-tema "Zamba de la luna" 'cielo-abierto 214)
        (crea-tema "Río de noche" 'cielo-abierto 187)
        (crea-tema "Chacarera del monte" 'tierra-adentro 165)
        (crea-tema "Vidala" 'cielo-abierto 240)
        (crea-tema "Malambo" 'tierra-adentro 132)
        (crea-tema "Huella del sur" 'costa 201)))

; firma: cadena -> caracter
(define (inicial palabra)
  ...)

; firma: (lista-de cadena) -> (tabla-de caracter natural)
(define (cuenta-por-letra diccionario)
  ...)

; firma: (lista-no-vacia-de cadena) -> (par-de caracter natural)
(define (inicial-predominante diccionario)
  ...)

; firma: (lista-de cadena) -> (tabla-de caracter (lista-de cadena))
(define (palabras-por-letra diccionario)
  ...)

; firma: (lista-de tema) -> natural
(define (duracion-total temas)
  ...)

; firma: simbolo (lista-de tema) -> (lista-de cadena)
(define (titulos-de album temas)
  ...)

; firma: (lista-de tema) -> (lista-de simbolo)
(define (albumes temas)
  ...)

; firma: (lista-de tema) -> (tabla-de simbolo natural)
(define (duracion-por-album temas)
  ...)
;;; solucion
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

(define frutas
  '("pera" "mango" "pomelo" "kiwi" "mandarina" "palta" "durazno" "pasa" "kaki"))

; Un tema de la colección: su título, el álbum y la duración en segundos.
; firma: cadena simbolo natural -> tema
(define (crea-tema titulo album segundos)
  (list 'tema titulo album segundos))

; firma: tema -> cadena
(define (tema-titulo t)
  (cadr t))

; firma: tema -> simbolo
(define (tema-album t)
  (caddr t))

; firma: tema -> natural
(define (tema-segundos t)
  (cadddr t))

(define coleccion
  (list (crea-tema "Zamba de la luna" 'cielo-abierto 214)
        (crea-tema "Río de noche" 'cielo-abierto 187)
        (crea-tema "Chacarera del monte" 'tierra-adentro 165)
        (crea-tema "Vidala" 'cielo-abierto 240)
        (crea-tema "Malambo" 'tierra-adentro 132)
        (crea-tema "Huella del sur" 'costa 201)))

; firma: cadena -> caracter
(define (inicial palabra)
  (string-ref palabra 0))

; A. Las iniciales, y cada una anotada en la tabla del resto: anotada ya
; recibe el elemento y la tabla, en el orden de plegar-derecha.
; firma: (lista-de cadena) -> (tabla-de caracter natural)
(define (cuenta-por-letra diccionario)
  (plegar-derecha anotada '() (map inicial diccionario)))

; preferido: de dos pares (letra . cantidad), el de cantidad mayor; con
; un empate, el de la letra anterior.
; firma: (par-de caracter natural) (par-de caracter natural) -> (par-de caracter natural)
(define (preferido a b)
  (if (or (> (cdr a) (cdr b))
          (and (= (cdr a) (cdr b)) (char<? (car a) (car b))))
      a
      b))

; El primer par es el valor de partida, y preferido elige entre el
; mejor hasta ahí y el siguiente.
; firma: (lista-no-vacia-de cadena) -> (par-de caracter natural)
(define (inicial-predominante diccionario)
  (let ((cuenta (cuenta-por-letra diccionario)))
    (plegar-izquierda preferido (car cuenta) (cdr cuenta))))

; Cada palabra va delante de las de su letra en la tabla del resto.
; firma: (lista-de cadena) -> (tabla-de caracter (lista-de cadena))
(define (palabras-por-letra diccionario)
  (plegar-derecha (lambda (p tabla)
                    (sobrescrita (inicial p)
                                 (cons p (valor-de (inicial p) tabla '()))
                                 tabla))
                  '()
                  diccionario))

; B. Los segundos de cada tema, sumados.
; firma: (lista-de tema) -> natural
(define (duracion-total temas)
  (plegar-derecha + 0 (map tema-segundos temas)))

; firma: simbolo (lista-de tema) -> (lista-de cadena)
(define (titulos-de album temas)
  (map tema-titulo (filtrar (lambda (t) (eq? (tema-album t) album)) temas)))

; Cada álbum va adelante de los del resto, de los que se lo quita: así
; queda en el lugar de su primera aparición.
; firma: (lista-de tema) -> (lista-de simbolo)
(define (albumes temas)
  (plegar-derecha (lambda (a resto)
                    (cons a (filtrar (lambda (b) (not (eq? a b))) resto)))
                  '()
                  (map tema-album temas)))

; firma: (lista-de tema) -> (tabla-de simbolo natural)
(define (duracion-por-album temas)
  (map (lambda (a)
         (cons a (duracion-total (filtrar (lambda (t) (eq? (tema-album t) a)) temas))))
       (albumes temas)))
;;; alternativa otras-herramientas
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

(define frutas
  '("pera" "mango" "pomelo" "kiwi" "mandarina" "palta" "durazno" "pasa" "kaki"))

; Un tema de la colección: su título, el álbum y la duración en segundos.
; firma: cadena simbolo natural -> tema
(define (crea-tema titulo album segundos)
  (list 'tema titulo album segundos))

; firma: tema -> cadena
(define (tema-titulo t)
  (cadr t))

; firma: tema -> simbolo
(define (tema-album t)
  (caddr t))

; firma: tema -> natural
(define (tema-segundos t)
  (cadddr t))

(define coleccion
  (list (crea-tema "Zamba de la luna" 'cielo-abierto 214)
        (crea-tema "Río de noche" 'cielo-abierto 187)
        (crea-tema "Chacarera del monte" 'tierra-adentro 165)
        (crea-tema "Vidala" 'cielo-abierto 240)
        (crea-tema "Malambo" 'tierra-adentro 132)
        (crea-tema "Huella del sur" 'costa 201)))

; firma: cadena -> caracter
(define (inicial palabra)
  (string-ref palabra 0))

; Por la izquierda, la lambda da vuelta los argumentos de anotada.
; firma: (lista-de cadena) -> (tabla-de caracter natural)
(define (cuenta-por-letra diccionario)
  (plegar-izquierda (lambda (tabla p) (anotada (inicial p) tabla)) '() diccionario))

; Ordenar la tabla con el mismo criterio y tomar el primero.
; firma: (lista-no-vacia-de cadena) -> (par-de caracter natural)
(define (inicial-predominante diccionario)
  (car (sort (cuenta-por-letra diccionario)
             (lambda (a b)
               (or (> (cdr a) (cdr b))
                   (and (= (cdr a) (cdr b)) (char<? (car a) (car b))))))))

; Las letras, sin repetir, y las palabras de cada una con filtrar.
; firma: (lista-de cadena) -> (tabla-de caracter (lista-de cadena))
(define (palabras-por-letra diccionario)
  (map (lambda (letra)
         (cons letra (filtrar (lambda (p) (char=? (inicial p) letra)) diccionario)))
       (map car (cuenta-por-letra diccionario))))

; firma: (lista-de tema) -> natural
(define (duracion-total temas)
  (plegar-izquierda (lambda (total t) (+ total (tema-segundos t))) 0 temas))

; firma: simbolo (lista-de tema) -> (lista-de cadena)
(define (titulos-de album temas)
  (plegar-derecha (lambda (t resto)
                    (if (eq? (tema-album t) album) (cons (tema-titulo t) resto) resto))
                  '()
                  temas))

; Por la izquierda, un álbum nuevo va al final de los ya vistos.
; firma: (lista-de tema) -> (lista-de simbolo)
(define (albumes temas)
  (plegar-izquierda (lambda (vistos t)
                      (if (memq (tema-album t) vistos)
                          vistos
                          (append vistos (list (tema-album t)))))
                    '()
                    temas))

; La tabla se arma en un solo recorrido, con sobrescrita, que deja cada
; álbum en el lugar de su primera aparición.
; firma: (lista-de tema) -> (tabla-de simbolo natural)
(define (duracion-por-album temas)
  (plegar-izquierda (lambda (tabla t)
                      (sobrescrita (tema-album t)
                                   (+ (tema-segundos t) (valor-de (tema-album t) tabla 0))
                                   tabla))
                    '()
                    temas))
;;; pruebas
; Las tablas del diccionario no tienen un orden fijo: se ordenan por
; letra antes de compararlas.
(define (letra-anterior? a b)
  (char<? (car a) (car b)))
(define vueltas
  (list (crea-tema "Uno" 'x 100) (crea-tema "Dos" 'y 50) (crea-tema "Tres" 'x 30)))
(probar "A: la inicial" (inicial "kiwi") #\k)
(probar "A: la cuenta por letra"
        (sort (cuenta-por-letra frutas) letra-anterior?)
        '((#\d . 1) (#\k . 2) (#\m . 2) (#\p . 4)))
(probar "A: la cuenta de un diccionario vacío" (cuenta-por-letra '()) '())
(probar "A: la inicial predominante" (inicial-predominante frutas) '(#\p . 4))
(probar "A: un empate, la letra anterior"
        (inicial-predominante '("te" "trigo" "mate" "miel"))
        '(#\m . 2))
(probar "A: un empate en el otro orden"
        (inicial-predominante '("mate" "miel" "te" "trigo"))
        '(#\m . 2))
(probar "A: una sola palabra" (inicial-predominante '("uva")) '(#\u . 1))
(probar "A: las palabras por letra"
        (sort (palabras-por-letra frutas) letra-anterior?)
        '((#\d "durazno")
          (#\k "kiwi" "kaki")
          (#\m "mango" "mandarina")
          (#\p "pera" "pomelo" "palta" "pasa")))
(probar "A: las palabras de un diccionario vacío" (palabras-por-letra '()) '())
(probar "B: la duración total" (duracion-total coleccion) 1139)
(probar "B: sin temas" (duracion-total '()) 0)
(probar "B: los títulos de un álbum"
        (titulos-de 'cielo-abierto coleccion)
        '("Zamba de la luna" "Río de noche" "Vidala"))
(probar "B: un álbum que no está" (titulos-de 'otro coleccion) '())
(probar "B: los álbumes" (albumes coleccion) '(cielo-abierto tierra-adentro costa))
(probar "B: el orden de la primera aparición" (albumes vueltas) '(x y))
(probar "B: sin temas, ningún álbum" (albumes '()) '())
(probar "B: la duración por álbum"
        (duracion-por-album coleccion)
        '((cielo-abierto . 641) (tierra-adentro . 297) (costa . 201)))
(probar "B: la duración por álbum, en orden" (duracion-por-album vueltas) '((x . 130) (y . 50)))
