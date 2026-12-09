; fuentes: CS017-F17-Lab05, CA-ej-changes
;;; propuesto
; Una subsecuencia de una lista se obtiene quitándole algunos elementos
; sin cambiar el orden de los que quedan. Las listas son de símbolos.
; A. subsecuencia?: ¿s es una subsecuencia de l?
; B. subsecuencia-comun-maxima: una lista que es subsecuencia de a y de
;    b a la vez, del mayor largo posible. Si hay varias, cualquiera.
; C. distancia-de-edicion: la menor cantidad de cambios que convierten a
;    en b, si cada cambio inserta un elemento, borra uno o reemplaza uno
;    por otro.
; argumento-maximo ya está escrita.
; (subsecuencia? '(m t e) '(m a t e)) ; ⇒ #t
; (subsecuencia-comun-maxima '(m a t e) '(t o m a t e)) ; ⇒ (m a t e)
; (distancia-de-edicion '(c a s a) '(m a s a)) ; ⇒ 1

; Del ejemplo 5-9-mochila: en un empate, el primero.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (subsecuencia? s l)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (subsecuencia-comun-maxima a b)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (distancia-de-edicion a b)
  ...)
;;; solucion
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; La vacía es subsecuencia de cualquiera; nada más lo es de la vacía.
; Si los primeros coinciden, ese elemento de l se usa; si no, el
; primero de l se saltea.
; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (subsecuencia? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        ((eq? (car s) (car l)) (subsecuencia? (cdr s) (cdr l)))
        (else (subsecuencia? s (cdr l)))))

; Si los primeros coinciden, van en la común, y se sigue con los dos
; restos. Si no, alguno de los dos no está en la común: se prueba sin
; el primero de a y sin el primero de b, y se elige la más larga.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (subsecuencia-comun-maxima a b)
  (cond ((or (null? a) (null? b)) '())
        ((eq? (car a) (car b))
         (cons (car a) (subsecuencia-comun-maxima (cdr a) (cdr b))))
        (else (argumento-maximo
               length
               (list (subsecuencia-comun-maxima (cdr a) b)
                     (subsecuencia-comun-maxima a (cdr b)))))))

; Si a se acabó, hay que insertar lo que queda de b; si b se acabó,
; borrar lo que queda de a. Si los primeros coinciden, no se toca nada.
; Si no, un cambio y lo mejor de tres caminos: borrar el primero de a,
; insertar el primero de b delante de a, o reemplazar uno por el otro.
; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (distancia-de-edicion a b)
  (cond ((null? a) (length b))
        ((null? b) (length a))
        ((eq? (car a) (car b)) (distancia-de-edicion (cdr a) (cdr b)))
        (else (+ 1 (min (distancia-de-edicion (cdr a) b)
                        (distancia-de-edicion a (cdr b))
                        (distancia-de-edicion (cdr a) (cdr b)))))))
;;; alternativa generar-y-probar
; B por generar y probar: las subsecuencias de a son sus subconjuntos,
; del ejercicio 5-2-18; se filtran las que también son subsecuencias de
; b y se elige la más larga. Con a de 7 elementos son 128 candidatos.
; C desde el final, como Concrete Abstractions, que compara los últimos
; elementos: con las listas dadas vuelta, los últimos pasan a ser los
; primeros, y la cantidad de cambios es la misma.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (subconjuntos l)
  (if (null? l)
      (list '())
      (let ((resto (subconjuntos (cdr l))))
        (append resto (map (lambda (s) (cons (car l) s)) resto)))))

; firma: (lista-de simbolo) (lista-de simbolo) -> booleano
(define (subsecuencia? s l)
  (cond ((null? s) #t)
        ((null? l) #f)
        ((eq? (car s) (car l)) (subsecuencia? (cdr s) (cdr l)))
        (else (subsecuencia? s (cdr l)))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (subsecuencia-comun-maxima a b)
  (argumento-maximo length
                    (filtrar (lambda (s) (subsecuencia? s b))
                             (subconjuntos a))))

; firma: (lista-de simbolo) (lista-de simbolo) -> natural
(define (distancia-de-edicion a b)
  (let distancia ((x (reverse a)) (y (reverse b)))
    (cond ((null? x) (length y))
          ((null? y) (length x))
          ((eq? (car x) (car y)) (distancia (cdr x) (cdr y)))
          (else (+ 1 (min (distancia (cdr x) y)
                          (distancia x (cdr y))
                          (distancia (cdr x) (cdr y))))))))
;;; pruebas
(probar "A: salteando elementos" (subsecuencia? '(m t e) '(m a t e)) #t)
(probar "A: el orden importa" (subsecuencia? '(t m) '(m a t e)) #f)
(probar "A: la vacía siempre" (subsecuencia? '() '(m a t e)) #t)
(probar "A: más larga, nunca" (subsecuencia? '(m a t e s) '(m a t e)) #f)
(probar "A: un elemento repetido necesita dos apariciones"
        (list (subsecuencia? '(a a) '(a l a)) (subsecuencia? '(a a) '(l a s)))
        '(#t #f))
(probar "B: una sola posible"
        (subsecuencia-comun-maxima '(m a t e) '(t o m a t e))
        '(m a t e))
(probar "B: nada en común" (subsecuencia-comun-maxima '(s o l) '(m a r)) '())
(probar "B: con una vacía" (subsecuencia-comun-maxima '() '(m a r)) '())
(probar "B: siete y seis: largo 4, de las dos"
        (let* ((a '(a b c b d a b))
               (b '(b d c a b a))
               (r (subsecuencia-comun-maxima a b))
               (sub? (lambda (s l)
                       (let mirar ((s s) (l l))
                         (cond ((null? s) #t)
                               ((null? l) #f)
                               ((eq? (car s) (car l)) (mirar (cdr s) (cdr l)))
                               (else (mirar s (cdr l))))))))
          (list (length r) (sub? r a) (sub? r b)))
        '(4 #t #t))
(probar "B: cinco y seis: largo 4, de las dos"
        (let* ((a '(r e m a r))
               (b '(m a r e a r))
               (r (subsecuencia-comun-maxima a b))
               (sub? (lambda (s l)
                       (let mirar ((s s) (l l))
                         (cond ((null? s) #t)
                               ((null? l) #f)
                               ((eq? (car s) (car l)) (mirar (cdr s) (cdr l)))
                               (else (mirar s (cdr l))))))))
          (list (length r) (sub? r a) (sub? r b)))
        '(4 #t #t))
(probar "C: un reemplazo" (distancia-de-edicion '(c a s a) '(m a s a)) 1)
(probar "C: iguales, ninguno" (distancia-de-edicion '(r e m o) '(r e m o)) 0)
(probar "C: desde la vacía, insertar todo" (distancia-de-edicion '() '(s o l)) 3)
(probar "C: hasta la vacía, borrar todo" (distancia-de-edicion '(s o l) '()) 3)
(probar "C: un borrado" (distancia-de-edicion '(p l a t o) '(p a t o)) 1)
(probar "C: dos inserciones" (distancia-de-edicion '(m a t e) '(t o m a t e)) 2)
(probar "C: seis y siete" (distancia-de-edicion '(k i t t e n) '(s i t t i n g)) 3)
(probar "C: cinco distintos" (distancia-de-edicion '(a b c d e) '(v w x y z)) 5)
(probar "C: no importa el sentido"
        (list (distancia-de-edicion '(r e m a r) '(m a r e a r))
              (distancia-de-edicion '(m a r e a r) '(r e m a r)))
        '(3 3))
