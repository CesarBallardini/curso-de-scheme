; fuentes: HtDP2e-ej-475, P3-5a, P3-5b, P3-5c, P3-5d
;;; propuesto
; Los grafos de la sección 4.7, como listas de adyacencia. Ninguna de
; las funciones pedidas recorre una lista de vecinos con su propia
; recursión: lo hacen alguno? o un plegado.
; A. camino: un camino de origen a destino que no repite nodos, o #f,
;    como el del ejemplo 4-7-camino; la búsqueda entre los vecinos, que
;    allí hacía camino-desde-alguno, la hace alguno?.
; B. visitados-desde: la del ejemplo 4-7-profundidad, con un plegado
;    por la izquierda sobre los vecinos en lugar de visitados-desde-lista.
; C. plegar-grafo: recibe f, un valor inicial, un nodo n y un grafo, y
;    pliega por la izquierda los nodos que se alcanzan desde n, en el
;    orden del recorrido en profundidad: (f acumulado nodo). Sin armar la
;    lista del recorrido: lo acumulado es el par (visitados . valor).
; D. plegar-grafo-en-anchura: lo mismo, en el orden del recorrido en
;    anchura.
; E. indice-del-sitio: recibe una página de inicio, un sitio y la tabla
;    de textos (página -> palabras), y devuelve una función que recibe
;    una palabra y da la lista de las páginas alcanzables desde inicio
;    que la contienen, en el orden del recorrido en profundidad, cada
;    una una sola vez. El índice se arma con plegar-grafo, una sola vez,
;    y sin nada mutable.
; (camino 'prolog 'noticias paginas)                     ; ⇒ (prolog inicio noticias)
; (plegar-grafo (lambda (k nodo) (+ k 1)) 0 'inicio paginas)  ; ⇒ 6
; ((indice-del-sitio 'inicio paginas textos) 'funciones) ; ⇒ (scheme ejercicios)

; La barrera de 4-7-listas-de-adyacencia, la red y el sitio web.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; Las palabras de cada página: una tabla de la sección 3.9.
(define textos
  '((inicio bienvenida curso scheme prolog)
    (cursos curso scheme prolog listas)
    (scheme scheme listas funciones lambda)
    (prolog prolog listas reglas hechos)
    (ejercicios ejercicios listas funciones recursiva)
    (noticias novedades curso fechas)))

; valor-de y sobrescrita, de la sección 3.9.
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

; El recorrido en anchura de 4-7-anchura, con la cola como lista.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

; plegar-izquierda, de la sección.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; alguno?, de la sección 5.4. Devuelve el primer valor de p que no es
; #f, no solo #t, y no mira los elementos que siguen.
; firma: (a -> (o-falso b)) (lista-de a) -> (o-falso b)
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: nodo nodo grafo -> (o-falso (lista-de nodo))
(define (camino origen destino g)
  ...)

; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  ...)

; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo f inicial n g)
  ...)

; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo-en-anchura f inicial n g)
  ...)

; firma: nodo grafo (tabla-de nodo (lista-de simbolo)) -> (simbolo -> (lista-de nodo))
(define (indice-del-sitio inicio g textos)
  ...)
;;; solucion
; La barrera de 4-7-listas-de-adyacencia, la red y el sitio web.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; Las palabras de cada página: una tabla de la sección 3.9.
(define textos
  '((inicio bienvenida curso scheme prolog)
    (cursos curso scheme prolog listas)
    (scheme scheme listas funciones lambda)
    (prolog prolog listas reglas hechos)
    (ejercicios ejercicios listas funciones recursiva)
    (noticias novedades curso fechas)))

; valor-de y sobrescrita, de la sección 3.9.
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

; El recorrido en anchura de 4-7-anchura, con la cola como lista.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

; plegar-izquierda, de la sección.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; alguno?, de la sección 5.4. Devuelve el primer valor de p que no es
; #f, no solo #t, y no mira los elementos que siguen.
; firma: (a -> (o-falso b)) (lista-de a) -> (o-falso b)
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; El camino desde n evita los nodos del camino que se viene armando.
; alguno? prueba los vecinos en orden y devuelve el primer camino que
; encuentra, o #f: es camino-desde-alguno.
; firma: nodo nodo grafo -> (o-falso (lista-de nodo))
(define (camino origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (list destino))
          ((memq n evitados) #f)
          (else
           (let ((resto (alguno? (lambda (v) (desde v (cons n evitados)))
                                 (vecinos n g))))
             (if resto
                 (cons n resto)
                 #f)))))
  (desde origen '()))

; Los visitados que deja un vecino son los que recibe el siguiente: eso
; es plegar por la izquierda, con los visitados como lo acumulado.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (plegar-izquierda (lambda (vistos v) (visitados-desde v g vistos))
                        (cons n visitados)
                        (vecinos n g))))

; El mismo recorrido, con el par (visitados . valor) como lo acumulado:
; al visitar un nodo, f lo junta con el valor.
; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo f inicial n g)
  (define (desde nodo estado)
    (if (memq nodo (car estado))
        estado
        (plegar-izquierda (lambda (e v) (desde v e))
                          (cons (cons nodo (car estado)) (f (cdr estado) nodo))
                          (vecinos nodo g))))
  (cdr (desde n (cons '() inicial))))

; En anchura, sobre la lista que da recorrido-en-anchura.
; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo-en-anchura f inicial n g)
  (plegar-izquierda f inicial (recorrido-en-anchura n g)))

; La tabla palabra -> páginas, con una página más al final de la lista
; de la palabra, si no estaba.
; firma: simbolo nodo (tabla-de simbolo (lista-de nodo)) -> (tabla-de simbolo (lista-de nodo))
(define (con-pagina palabra pagina tabla)
  (let ((ya (valor-de palabra tabla '())))
    (if (memq pagina ya)
        tabla
        (sobrescrita palabra (append ya (list pagina)) tabla))))

; Al visitar una página, cada una de sus palabras la anota: un plegado
; adentro de otro. La función que se devuelve solo consulta la tabla.
; firma: nodo grafo (tabla-de nodo (lista-de simbolo)) -> (simbolo -> (lista-de nodo))
(define (indice-del-sitio inicio g textos)
  (let ((tabla (plegar-grafo
                (lambda (tabla pagina)
                  (plegar-izquierda (lambda (t palabra) (con-pagina palabra pagina t))
                                    tabla
                                    (valor-de pagina textos '())))
                '()
                inicio
                g)))
    (lambda (palabra) (valor-de palabra tabla '()))))
;;; alternativa alguno-con-plegado
; La barrera de 4-7-listas-de-adyacencia, la red y el sitio web.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; Las palabras de cada página: una tabla de la sección 3.9.
(define textos
  '((inicio bienvenida curso scheme prolog)
    (cursos curso scheme prolog listas)
    (scheme scheme listas funciones lambda)
    (prolog prolog listas reglas hechos)
    (ejercicios ejercicios listas funciones recursiva)
    (noticias novedades curso fechas)))

; valor-de y sobrescrita, de la sección 3.9.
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

; El recorrido en anchura de 4-7-anchura, con la cola como lista.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

; plegar-izquierda, de la sección.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; plegar-derecha, de la sección, y alguno? escrito con ella, como en el
; ejemplo 5-6-plegar-derecha. Da los mismos valores, pero no corta:
; plegar-derecha calcula el resultado del resto antes de llamar a la
; lambda, y la búsqueda prueba todos los vecinos aunque el primero ya
; haya dado un camino.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> (o-falso b)) (lista-de a) -> (o-falso b)
(define (alguno? p l)
  (plegar-derecha (lambda (x resto) (or (p x) resto)) #f l))

; El camino desde n evita los nodos del camino que se viene armando.
; alguno? prueba los vecinos en orden y devuelve el primer camino que
; encuentra, o #f: es camino-desde-alguno.
; firma: nodo nodo grafo -> (o-falso (lista-de nodo))
(define (camino origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (list destino))
          ((memq n evitados) #f)
          (else
           (let ((resto (alguno? (lambda (v) (desde v (cons n evitados)))
                                 (vecinos n g))))
             (if resto
                 (cons n resto)
                 #f)))))
  (desde origen '()))

; Los visitados que deja un vecino son los que recibe el siguiente: eso
; es plegar por la izquierda, con los visitados como lo acumulado.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (plegar-izquierda (lambda (vistos v) (visitados-desde v g vistos))
                        (cons n visitados)
                        (vecinos n g))))

; El mismo recorrido, con el par (visitados . valor) como lo acumulado:
; al visitar un nodo, f lo junta con el valor.
; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo f inicial n g)
  (define (desde nodo estado)
    (if (memq nodo (car estado))
        estado
        (plegar-izquierda (lambda (e v) (desde v e))
                          (cons (cons nodo (car estado)) (f (cdr estado) nodo))
                          (vecinos nodo g))))
  (cdr (desde n (cons '() inicial))))

; En anchura, sobre la lista que da recorrido-en-anchura.
; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo-en-anchura f inicial n g)
  (plegar-izquierda f inicial (recorrido-en-anchura n g)))

; La tabla palabra -> páginas, con una página más al final de la lista
; de la palabra, si no estaba.
; firma: simbolo nodo (tabla-de simbolo (lista-de nodo)) -> (tabla-de simbolo (lista-de nodo))
(define (con-pagina palabra pagina tabla)
  (let ((ya (valor-de palabra tabla '())))
    (if (memq pagina ya)
        tabla
        (sobrescrita palabra (append ya (list pagina)) tabla))))

; Al visitar una página, cada una de sus palabras la anota: un plegado
; adentro de otro. La función que se devuelve solo consulta la tabla.
; firma: nodo grafo (tabla-de nodo (lista-de simbolo)) -> (simbolo -> (lista-de nodo))
(define (indice-del-sitio inicio g textos)
  (let ((tabla (plegar-grafo
                (lambda (tabla pagina)
                  (plegar-izquierda (lambda (t palabra) (con-pagina palabra pagina t))
                                    tabla
                                    (valor-de pagina textos '())))
                '()
                inicio
                g)))
    (lambda (palabra) (valor-de palabra tabla '()))))
;;; alternativa con-la-lista-del-recorrido
; La barrera de 4-7-listas-de-adyacencia, la red y el sitio web.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))

(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; Las palabras de cada página: una tabla de la sección 3.9.
(define textos
  '((inicio bienvenida curso scheme prolog)
    (cursos curso scheme prolog listas)
    (scheme scheme listas funciones lambda)
    (prolog prolog listas reglas hechos)
    (ejercicios ejercicios listas funciones recursiva)
    (noticias novedades curso fechas)))

; valor-de y sobrescrita, de la sección 3.9.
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

; El recorrido en anchura de 4-7-anchura, con la cola como lista.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

; plegar-izquierda, de la sección.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; alguno?, de la sección 5.4. Devuelve el primer valor de p que no es
; #f, no solo #t, y no mira los elementos que siguen.
; firma: (a -> (o-falso b)) (lista-de a) -> (o-falso b)
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; El camino desde n evita los nodos del camino que se viene armando.
; alguno? prueba los vecinos en orden y devuelve el primer camino que
; encuentra, o #f: es camino-desde-alguno.
; firma: nodo nodo grafo -> (o-falso (lista-de nodo))
(define (camino origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (list destino))
          ((memq n evitados) #f)
          (else
           (let ((resto (alguno? (lambda (v) (desde v (cons n evitados)))
                                 (vecinos n g))))
             (if resto
                 (cons n resto)
                 #f)))))
  (desde origen '()))

; Los visitados que deja un vecino son los que recibe el siguiente: eso
; es plegar por la izquierda, con los visitados como lo acumulado.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (plegar-izquierda (lambda (vistos v) (visitados-desde v g vistos))
                        (cons n visitados)
                        (vecinos n g))))

; Primero la lista del recorrido en profundidad, con visitados-desde, y
; después un plegado sobre ella: más simple, pero arma una lista que
; solo se usa para recorrerla.
; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo f inicial n g)
  (plegar-izquierda f inicial (reverse (visitados-desde n g '()))))

; En anchura, sobre la lista que da recorrido-en-anchura.
; firma: (b nodo -> b) b nodo grafo -> b
(define (plegar-grafo-en-anchura f inicial n g)
  (plegar-izquierda f inicial (recorrido-en-anchura n g)))

; La tabla palabra -> páginas, con una página más al final de la lista
; de la palabra, si no estaba.
; firma: simbolo nodo (tabla-de simbolo (lista-de nodo)) -> (tabla-de simbolo (lista-de nodo))
(define (con-pagina palabra pagina tabla)
  (let ((ya (valor-de palabra tabla '())))
    (if (memq pagina ya)
        tabla
        (sobrescrita palabra (append ya (list pagina)) tabla))))

; Al visitar una página, cada una de sus palabras la anota: un plegado
; adentro de otro. La función que se devuelve solo consulta la tabla.
; firma: nodo grafo (tabla-de nodo (lista-de simbolo)) -> (simbolo -> (lista-de nodo))
(define (indice-del-sitio inicio g textos)
  (let ((tabla (plegar-grafo
                (lambda (tabla pagina)
                  (plegar-izquierda (lambda (t palabra) (con-pagina palabra pagina t))
                                    tabla
                                    (valor-de pagina textos '())))
                '()
                inicio
                g)))
    (lambda (palabra) (valor-de palabra tabla '()))))
;;; pruebas
(probar "A: vuelve atrás desde scheme" (camino 'prolog 'noticias paginas) '(prolog inicio noticias))
(probar "A: el primer vecino lleva" (camino 'inicio 'ejercicios paginas) '(inicio cursos scheme ejercicios))
(probar "A: no hay camino" (camino 'noticias 'inicio paginas) #f)
(probar "A: con ciclos" (camino 'c 'd red) '(c e a b d))
(probar "A: el mismo nodo" (camino 'a 'a red) '(a))
(probar "A: un nodo sin fila" (camino 'z 'a red) #f)

(probar "B: la red" (visitados-desde 'a red '()) '(d e c b a))
(probar "B: el sitio" (visitados-desde 'inicio paginas '()) '(noticias prolog ejercicios scheme cursos inicio))
(probar "B: sin enlaces" (visitados-desde 'noticias paginas '()) '(noticias))
(probar "B: con un visitado de antes"
        (visitados-desde 'prolog paginas '(cursos))
        '(noticias inicio prolog cursos))

(probar "C: contar las páginas" (plegar-grafo (lambda (k nodo) (+ k 1)) 0 'inicio paginas) 6)
(probar "C: en el orden de la profundidad"
        (plegar-grafo (lambda (l nodo) (cons nodo l)) '() 'inicio paginas)
        '(noticias prolog ejercicios scheme cursos inicio))
(probar "C: la red desde e"
        (plegar-grafo (lambda (l nodo) (cons nodo l)) '() 'e red)
        '(d c b a e))
(probar "C: las páginas sin enlaces"
        (plegar-grafo (lambda (l nodo) (if (null? (vecinos nodo paginas)) (cons nodo l) l))
                      '()
                      'prolog
                      paginas)
        '(noticias))
(probar "C: un solo nodo"
        (plegar-grafo (lambda (l nodo) (cons nodo l)) '() 'noticias paginas)
        '(noticias))

(probar "D: en el orden de la anchura"
        (plegar-grafo-en-anchura (lambda (l nodo) (cons nodo l)) '() 'inicio paginas)
        '(ejercicios prolog scheme noticias cursos inicio))
(probar "D: contar los nodos" (plegar-grafo-en-anchura (lambda (k nodo) (+ k 1)) 0 'a red) 5)
(probar "D: la red desde d"
        (plegar-grafo-en-anchura (lambda (l nodo) (cons nodo l)) '() 'd red)
        '(c b e a d))

(probar "E: devuelve un procedimiento" (procedure? (indice-del-sitio 'inicio paginas textos)) #t)
(probar "E: varias palabras desde inicio"
        (map (indice-del-sitio 'inicio paginas textos)
             '(funciones listas curso scheme recursiva fechas lambda))
        '((scheme ejercicios)
          (cursos scheme ejercicios prolog)
          (inicio cursos noticias)
          (inicio cursos scheme)
          (ejercicios)
          (noticias)
          (scheme)))
(probar "E: una palabra que no está" ((indice-del-sitio 'inicio paginas textos) 'haskell) '())
(probar "E: desde prolog, en otro orden"
        ((indice-del-sitio 'prolog paginas textos) 'listas)
        '(prolog cursos scheme ejercicios))
(probar "E: dos índices a la vez"
        (let ((desde-noticias (indice-del-sitio 'noticias paginas textos))
              (desde-inicio (indice-del-sitio 'inicio paginas textos)))
          (list (desde-noticias 'curso) (desde-noticias 'listas) (desde-inicio 'listas)))
        '((noticias) () (cursos scheme ejercicios prolog)))
(probar "E: otros textos"
        ((indice-del-sitio 'a red '((a uno dos dos) (b dos) (c tres) (d dos tres) (e uno))) 'dos)
        '(a b d))
