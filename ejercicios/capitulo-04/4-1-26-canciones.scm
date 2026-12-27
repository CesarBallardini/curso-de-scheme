; fuentes: HtDP2e-ej-200, HtDP2e-ej-202, HtDP2e-ej-203, HtDP2e-ej-204
;;; propuesto
; Una pista de una colección de música es (pista titulo album segundos
; escuchada): su título, el álbum al que pertenece, cuánto dura en
; segundos y la fecha en que se escuchó por última vez. Las fechas son
; las de 4-1-25, con fecha-anterior?. Todo eso ya está escrito.
; Escribir:
; - A. tiempo-total: los segundos que dura la colección entera;
; - B. pistas-del-album: las pistas de la colección que son de ese álbum;
; - C. escuchadas-despues: las pistas de ese álbum que se escucharon por
;   última vez después de la fecha dada;
; - D. (dificultad 3) agrupadas-por-album: la colección partida en una
;   lista de pistas por álbum, con los álbumes en el orden en que aparecen
;   por primera vez y las pistas de cada uno en el orden de la colección.
; (tiempo-total coleccion) ; ⇒ 1406
; (length (pistas-del-album "Ruta 40" coleccion)) ; ⇒ 3

; firma: natural natural natural -> fecha
(define (crea-fecha dia mes anio)
  (list 'fecha dia mes anio))

; firma: fecha -> natural
(define (fecha-dia f)
  (cadr f))

; firma: fecha -> natural
(define (fecha-mes f)
  (caddr f))

; firma: fecha -> natural
(define (fecha-anio f)
  (cadddr f))

; firma: fecha fecha -> booleano
(define (fecha-anterior? f g)
  (cond ((not (= (fecha-anio f) (fecha-anio g))) (< (fecha-anio f) (fecha-anio g)))
        ((not (= (fecha-mes f) (fecha-mes g))) (< (fecha-mes f) (fecha-mes g)))
        (else (< (fecha-dia f) (fecha-dia g)))))

; firma: cadena cadena natural fecha -> pista
(define (crea-pista titulo album segundos escuchada)
  (list 'pista titulo album segundos escuchada))

; firma: pista -> cadena
(define (pista-titulo p)
  (cadr p))

; firma: pista -> cadena
(define (pista-album p)
  (caddr p))

; firma: pista -> natural
(define (pista-segundos p)
  (cadddr p))

; firma: pista -> fecha
(define (pista-escuchada p)
  (car (cddddr p)))

(define coleccion
  (list (crea-pista "Viento de la puna" "Ruta 40" 245 (crea-fecha 12 3 2026))
        (crea-pista "Mareas" "Costa y monte" 198 (crea-fecha 2 1 2026))
        (crea-pista "Salinas" "Ruta 40" 312 (crea-fecha 28 11 2025))
        (crea-pista "Faro" "Costa y monte" 221 (crea-fecha 5 6 2026))
        (crea-pista "Cuesta arriba" "Ruta 40" 187 (crea-fecha 30 4 2026))
        (crea-pista "Lluvia lenta" "Nocturnos" 243 (crea-fecha 1 2 2026))))

; firma: (lista-de pista) -> natural
(define (tiempo-total pistas)
  ...)

; firma: cadena (lista-de pista) -> (lista-de pista)
(define (pistas-del-album album pistas)
  ...)

; firma: cadena fecha (lista-de pista) -> (lista-de pista)
(define (escuchadas-despues album fecha pistas)
  ...)

; firma: (lista-de pista) -> (lista-de (lista-de pista))
(define (agrupadas-por-album pistas)
  ...)
;;; solucion
; firma: natural natural natural -> fecha
(define (crea-fecha dia mes anio)
  (list 'fecha dia mes anio))

; firma: fecha -> natural
(define (fecha-dia f)
  (cadr f))

; firma: fecha -> natural
(define (fecha-mes f)
  (caddr f))

; firma: fecha -> natural
(define (fecha-anio f)
  (cadddr f))

; firma: fecha fecha -> booleano
(define (fecha-anterior? f g)
  (cond ((not (= (fecha-anio f) (fecha-anio g))) (< (fecha-anio f) (fecha-anio g)))
        ((not (= (fecha-mes f) (fecha-mes g))) (< (fecha-mes f) (fecha-mes g)))
        (else (< (fecha-dia f) (fecha-dia g)))))

; firma: cadena cadena natural fecha -> pista
(define (crea-pista titulo album segundos escuchada)
  (list 'pista titulo album segundos escuchada))

; firma: pista -> cadena
(define (pista-titulo p)
  (cadr p))

; firma: pista -> cadena
(define (pista-album p)
  (caddr p))

; firma: pista -> natural
(define (pista-segundos p)
  (cadddr p))

; firma: pista -> fecha
(define (pista-escuchada p)
  (car (cddddr p)))

(define coleccion
  (list (crea-pista "Viento de la puna" "Ruta 40" 245 (crea-fecha 12 3 2026))
        (crea-pista "Mareas" "Costa y monte" 198 (crea-fecha 2 1 2026))
        (crea-pista "Salinas" "Ruta 40" 312 (crea-fecha 28 11 2025))
        (crea-pista "Faro" "Costa y monte" 221 (crea-fecha 5 6 2026))
        (crea-pista "Cuesta arriba" "Ruta 40" 187 (crea-fecha 30 4 2026))
        (crea-pista "Lluvia lenta" "Nocturnos" 243 (crea-fecha 1 2 2026))))

; A. El molde «acumular» de la sección 3.4, con un selector.
; firma: (lista-de pista) -> natural
(define (tiempo-total pistas)
  (if (null? pistas)
      0
      (+ (pista-segundos (car pistas)) (tiempo-total (cdr pistas)))))

; B. El molde «filtrar»: se queda con las pistas de ese álbum.
; firma: cadena (lista-de pista) -> (lista-de pista)
(define (pistas-del-album album pistas)
  (cond ((null? pistas) '())
        ((string=? (pista-album (car pistas)) album)
         (cons (car pistas) (pistas-del-album album (cdr pistas))))
        (else (pistas-del-album album (cdr pistas)))))

; C. Dos condiciones para una pista: la pregunta va en una auxiliar.
; firma: pista cadena fecha -> booleano
(define (escuchada-despues? p album fecha)
  (and (string=? (pista-album p) album)
       (fecha-anterior? fecha (pista-escuchada p))))

; firma: cadena fecha (lista-de pista) -> (lista-de pista)
(define (escuchadas-despues album fecha pistas)
  (cond ((null? pistas) '())
        ((escuchada-despues? (car pistas) album fecha)
         (cons (car pistas) (escuchadas-despues album fecha (cdr pistas))))
        (else (escuchadas-despues album fecha (cdr pistas)))))

; D. Primero, los nombres de los álbumes sin repetir, en el orden de su
; primera aparición; después, las pistas de cada uno.
; firma: (lista-de pista) -> (lista-de cadena)
(define (nombres-de-albumes pistas)
  (if (null? pistas)
      '()
      (cons (pista-album (car pistas)) (nombres-de-albumes (cdr pistas)))))

; sin-todos y sin-repetidos son las del ejemplo 3-9-frecuencias: el
; primero se queda, y sus repeticiones se borran del resto antes de
; seguir, así que queda la primera aparición de cada uno.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (lista-de cadena) (lista-de pista) -> (lista-de (lista-de pista))
(define (grupos albumes pistas)
  (if (null? albumes)
      '()
      (cons (pistas-del-album (car albumes) pistas)
            (grupos (cdr albumes) pistas))))

; firma: (lista-de pista) -> (lista-de (lista-de pista))
(define (agrupadas-por-album pistas)
  (grupos (sin-repetidos (nombres-de-albumes pistas)) pistas))
;;; alternativa de-a-una
; firma: natural natural natural -> fecha
(define (crea-fecha dia mes anio)
  (list 'fecha dia mes anio))

; firma: fecha -> natural
(define (fecha-dia f)
  (cadr f))

; firma: fecha -> natural
(define (fecha-mes f)
  (caddr f))

; firma: fecha -> natural
(define (fecha-anio f)
  (cadddr f))

; firma: fecha fecha -> booleano
(define (fecha-anterior? f g)
  (cond ((not (= (fecha-anio f) (fecha-anio g))) (< (fecha-anio f) (fecha-anio g)))
        ((not (= (fecha-mes f) (fecha-mes g))) (< (fecha-mes f) (fecha-mes g)))
        (else (< (fecha-dia f) (fecha-dia g)))))

; firma: cadena cadena natural fecha -> pista
(define (crea-pista titulo album segundos escuchada)
  (list 'pista titulo album segundos escuchada))

; firma: pista -> cadena
(define (pista-titulo p)
  (cadr p))

; firma: pista -> cadena
(define (pista-album p)
  (caddr p))

; firma: pista -> natural
(define (pista-segundos p)
  (cadddr p))

; firma: pista -> fecha
(define (pista-escuchada p)
  (car (cddddr p)))

(define coleccion
  (list (crea-pista "Viento de la puna" "Ruta 40" 245 (crea-fecha 12 3 2026))
        (crea-pista "Mareas" "Costa y monte" 198 (crea-fecha 2 1 2026))
        (crea-pista "Salinas" "Ruta 40" 312 (crea-fecha 28 11 2025))
        (crea-pista "Faro" "Costa y monte" 221 (crea-fecha 5 6 2026))
        (crea-pista "Cuesta arriba" "Ruta 40" 187 (crea-fecha 30 4 2026))
        (crea-pista "Lluvia lenta" "Nocturnos" 243 (crea-fecha 1 2 2026))))

; Con acumulador, como en la sección 3.7.
; firma: (lista-de pista) natural -> natural
(define (segundos-desde pistas total)
  (if (null? pistas)
      total
      (segundos-desde (cdr pistas) (+ total (pista-segundos (car pistas))))))

; firma: (lista-de pista) -> natural
(define (tiempo-total pistas)
  (segundos-desde pistas 0))

; firma: cadena (lista-de pista) -> (lista-de pista)
(define (pistas-del-album album pistas)
  (cond ((null? pistas) '())
        ((string=? (pista-album (car pistas)) album)
         (cons (car pistas) (pistas-del-album album (cdr pistas))))
        (else (pistas-del-album album (cdr pistas)))))

; C desde B: primero las del álbum, después las escuchadas después.
; firma: fecha (lista-de pista) -> (lista-de pista)
(define (posteriores-a fecha pistas)
  (cond ((null? pistas) '())
        ((fecha-anterior? fecha (pista-escuchada (car pistas)))
         (cons (car pistas) (posteriores-a fecha (cdr pistas))))
        (else (posteriores-a fecha (cdr pistas)))))

; firma: cadena fecha (lista-de pista) -> (lista-de pista)
(define (escuchadas-despues album fecha pistas)
  (posteriores-a fecha (pistas-del-album album pistas)))

; D de a una pista: cada una se agrega al final de su grupo, o abre un
; grupo nuevo al final de la lista de grupos. Cada grupo es una lista no
; vacía de pistas del mismo álbum.
; firma: (lista-de pista) (lista-de pista) -> (lista-de pista)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de (lista-de pista)) pista -> (lista-de (lista-de pista))
(define (con-la-pista grupos p)
  (cond ((null? grupos) (list (list p)))
        ((string=? (pista-album (car (car grupos))) (pista-album p))
         (cons (concatenada (car grupos) (list p)) (cdr grupos)))
        (else (cons (car grupos) (con-la-pista (cdr grupos) p)))))

; firma: (lista-de (lista-de pista)) (lista-de pista) -> (lista-de (lista-de pista))
(define (agrupadas-desde grupos pistas)
  (if (null? pistas)
      grupos
      (agrupadas-desde (con-la-pista grupos (car pistas)) (cdr pistas))))

; firma: (lista-de pista) -> (lista-de (lista-de pista))
(define (agrupadas-por-album pistas)
  (agrupadas-desde '() pistas))
;;; pruebas
(define puna (crea-pista "Viento de la puna" "Ruta 40" 245 (crea-fecha 12 3 2026)))
(define mareas (crea-pista "Mareas" "Costa y monte" 198 (crea-fecha 2 1 2026)))
(define salinas (crea-pista "Salinas" "Ruta 40" 312 (crea-fecha 28 11 2025)))
(define faro (crea-pista "Faro" "Costa y monte" 221 (crea-fecha 5 6 2026)))
(define cuesta (crea-pista "Cuesta arriba" "Ruta 40" 187 (crea-fecha 30 4 2026)))
(define lluvia (crea-pista "Lluvia lenta" "Nocturnos" 243 (crea-fecha 1 2 2026)))
(define todas (list puna mareas salinas faro cuesta lluvia))

(probar "tiempo total" (tiempo-total todas) 1406)
(probar "tiempo de una pista" (tiempo-total (list faro)) 221)
(probar "tiempo de ninguna" (tiempo-total '()) 0)
(probar "las de un álbum, en orden" (pistas-del-album "Ruta 40" todas) (list puna salinas cuesta))
(probar "un álbum de una pista" (pistas-del-album "Nocturnos" todas) (list lluvia))
(probar "un álbum que no está" (pistas-del-album "Otoño" todas) '())
(probar "escuchadas después de una fecha"
        (escuchadas-despues "Ruta 40" (crea-fecha 1 1 2026) todas)
        (list puna cuesta))
(probar "el mismo día no es después"
        (escuchadas-despues "Ruta 40" (crea-fecha 30 4 2026) todas)
        '())
(probar "otro álbum, otra fecha"
        (escuchadas-despues "Costa y monte" (crea-fecha 1 1 2026) todas)
        (list mareas faro))
(probar "ninguna escuchada después"
        (escuchadas-despues "Nocturnos" (crea-fecha 2 2 2026) todas)
        '())
(probar "agrupadas por álbum"
        (agrupadas-por-album todas)
        (list (list puna salinas cuesta) (list mareas faro) (list lluvia)))
(probar "un álbum solo" (agrupadas-por-album (list salinas cuesta)) (list (list salinas cuesta)))
(probar "agrupar ninguna" (agrupadas-por-album '()) '())
(probar "el orden de la primera aparición"
        (agrupadas-por-album (list lluvia faro puna mareas))
        (list (list lluvia) (list faro mareas) (list puna)))
