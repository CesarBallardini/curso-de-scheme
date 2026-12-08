; fuentes: HtDP2e-ej-269, HtDP2e-ej-287, CS2500-F14-Ex2-5b, CS2500-F14-Ex2-5d, CS2500-F16-Ex2-2b, TSPL-12.4.3
;;; propuesto
; Un almacén guarda su inventario como una lista de artículos: cada uno
; con su nombre, su precio y su rubro. Escribir, sin recursión, con
; filtrar, alguno? o todos? y una lambda:
; A. baratos: los artículos de precio menor que 1000.
; B. por-encima-de: los artículos de precio mayor que uno dado.
; C. sin-el-articulo: el inventario sin los artículos que se llaman
;    como el nombre dado.
; D. nombres-comunes: los nombres de una lista que también están en
;    otra, en el orden de la primera.
; E. sin-carne?: si ningún artículo del inventario es del rubro carne.
; F. sin-las-frecuentes: una lista de palabras sin las que aparecen en
;    ella más de k veces; las otras quedan todas, en su orden.
; (map articulo-nombre (baratos almacen))           ; ⇒ (pan tomate)
; (map articulo-nombre (por-encima-de 4000 almacen)) ; ⇒ (asado pollo)
; (sin-las-frecuentes 2 '(el sol y el mar y el viento))
; ; ⇒ (sol y mar y viento)

; firma: simbolo natural simbolo -> articulo
(define (crea-articulo nombre precio rubro)
  (list 'articulo nombre precio rubro))

; firma: articulo -> simbolo
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> natural
(define (articulo-precio a)
  (caddr a))

; firma: articulo -> simbolo
(define (articulo-rubro a)
  (cadddr a))

(define almacen
  (list (crea-articulo 'yerba 2800 'almacen)
        (crea-articulo 'pan 950 'panaderia)
        (crea-articulo 'asado 9500 'carne)
        (crea-articulo 'tomate 700 'verdura)
        (crea-articulo 'leche 1100 'lacteo)
        (crea-articulo 'pollo 4200 'carne)
        (crea-articulo 'fideos 1000 'almacen)))

; filtrar, alguno? y todos?, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-de articulo) -> (lista-de articulo)
(define (baratos inventario)
  ...)

; firma: natural (lista-de articulo) -> (lista-de articulo)
(define (por-encima-de precio inventario)
  ...)

; firma: simbolo (lista-de articulo) -> (lista-de articulo)
(define (sin-el-articulo nombre inventario)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (nombres-comunes a b)
  ...)

; firma: (lista-de articulo) -> booleano
(define (sin-carne? inventario)
  ...)

; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (sin-las-frecuentes k palabras)
  ...)
;;; solucion
; firma: simbolo natural simbolo -> articulo
(define (crea-articulo nombre precio rubro)
  (list 'articulo nombre precio rubro))

; firma: articulo -> simbolo
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> natural
(define (articulo-precio a)
  (caddr a))

; firma: articulo -> simbolo
(define (articulo-rubro a)
  (cadddr a))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; La pregunta tiene el 1000 fijo adentro.
; firma: (lista-de articulo) -> (lista-de articulo)
(define (baratos inventario)
  (filtrar (lambda (a) (< (articulo-precio a) 1000)) inventario))

; La lambda ve el parámetro precio de por-encima-de.
; firma: natural (lista-de articulo) -> (lista-de articulo)
(define (por-encima-de precio inventario)
  (filtrar (lambda (a) (> (articulo-precio a) precio)) inventario))

; Quedan los que no se llaman así: la pregunta, negada.
; firma: simbolo (lista-de articulo) -> (lista-de articulo)
(define (sin-el-articulo nombre inventario)
  (filtrar (lambda (a) (not (eq? (articulo-nombre a) nombre))) inventario))

; member devuelve una cola de b o #f: para filtrar, cualquier valor que
; no sea #f cuenta como sí.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (nombres-comunes a b)
  (filtrar (lambda (x) (member x b)) a))

; Todos los artículos son de otro rubro.
; firma: (lista-de articulo) -> booleano
(define (sin-carne? inventario)
  (todos? (lambda (a) (not (eq? (articulo-rubro a) 'carne))) inventario))

; Cuántas veces está w en l: el largo del filtro «igual a w».
; firma: a (lista-de a) -> natural
(define (apariciones w l)
  (length (filtrar (lambda (x) (equal? x w)) l)))

; Cada palabra se cuenta en la lista entera, no en lo que queda.
; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (sin-las-frecuentes k palabras)
  (filtrar (lambda (w) (<= (apariciones w palabras) k)) palabras))
;;; alternativa de-primer-orden
; Las versiones del molde «filtrar» de la sección 3.5, con la pregunta
; escrita adentro de cada recursión.
; firma: simbolo natural simbolo -> articulo
(define (crea-articulo nombre precio rubro)
  (list 'articulo nombre precio rubro))

; firma: articulo -> simbolo
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> natural
(define (articulo-precio a)
  (caddr a))

; firma: articulo -> simbolo
(define (articulo-rubro a)
  (cadddr a))

; firma: (lista-de articulo) -> (lista-de articulo)
(define (baratos inventario)
  (cond ((null? inventario) '())
        ((< (articulo-precio (car inventario)) 1000)
         (cons (car inventario) (baratos (cdr inventario))))
        (else (baratos (cdr inventario)))))

; firma: natural (lista-de articulo) -> (lista-de articulo)
(define (por-encima-de precio inventario)
  (cond ((null? inventario) '())
        ((> (articulo-precio (car inventario)) precio)
         (cons (car inventario) (por-encima-de precio (cdr inventario))))
        (else (por-encima-de precio (cdr inventario)))))

; firma: simbolo (lista-de articulo) -> (lista-de articulo)
(define (sin-el-articulo nombre inventario)
  (cond ((null? inventario) '())
        ((eq? (articulo-nombre (car inventario)) nombre)
         (sin-el-articulo nombre (cdr inventario)))
        (else (cons (car inventario) (sin-el-articulo nombre (cdr inventario))))))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (nombres-comunes a b)
  (cond ((null? a) '())
        ((member (car a) b) (cons (car a) (nombres-comunes (cdr a) b)))
        (else (nombres-comunes (cdr a) b))))

; firma: (lista-de articulo) -> booleano
(define (sin-carne? inventario)
  (cond ((null? inventario) #t)
        ((eq? (articulo-rubro (car inventario)) 'carne) #f)
        (else (sin-carne? (cdr inventario)))))

; firma: a (lista-de a) -> natural
(define (apariciones w l)
  (cond ((null? l) 0)
        ((equal? (car l) w) (+ 1 (apariciones w (cdr l))))
        (else (apariciones w (cdr l)))))

; La lista entera viaja aparte, para contar en ella: el recorrido baja
; por resto, y cada palabra se cuenta en todas.
; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (sin-las-frecuentes k palabras)
  (let recorrido ((resto palabras))
    (cond ((null? resto) '())
          ((<= (apariciones (car resto) palabras) k)
           (cons (car resto) (recorrido (cdr resto))))
          (else (recorrido (cdr resto))))))
;;; alternativa con-rechazados
; Las preguntas negadas pasan a rechazados, del ejercicio 5-4-01, y
; «ninguno es de carne» es «no hay alguno de carne».
; firma: simbolo natural simbolo -> articulo
(define (crea-articulo nombre precio rubro)
  (list 'articulo nombre precio rubro))

; firma: articulo -> simbolo
(define (articulo-nombre a)
  (cadr a))

; firma: articulo -> natural
(define (articulo-precio a)
  (caddr a))

; firma: articulo -> simbolo
(define (articulo-rubro a)
  (cadddr a))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; rechazados, del ejercicio 5-4-01.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; firma: (lista-de articulo) -> (lista-de articulo)
(define (baratos inventario)
  (rechazados (lambda (a) (>= (articulo-precio a) 1000)) inventario))

; firma: natural (lista-de articulo) -> (lista-de articulo)
(define (por-encima-de precio inventario)
  (rechazados (lambda (a) (<= (articulo-precio a) precio)) inventario))

; firma: simbolo (lista-de articulo) -> (lista-de articulo)
(define (sin-el-articulo nombre inventario)
  (rechazados (lambda (a) (eq? (articulo-nombre a) nombre)) inventario))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (nombres-comunes a b)
  (rechazados (lambda (x) (not (member x b))) a))

; firma: (lista-de articulo) -> booleano
(define (sin-carne? inventario)
  (not (alguno? (lambda (a) (eq? (articulo-rubro a) 'carne)) inventario)))

; firma: natural (lista-de simbolo) -> (lista-de simbolo)
(define (sin-las-frecuentes k palabras)
  (rechazados (lambda (w) (> (length (filtrar (lambda (x) (equal? x w)) palabras)) k))
              palabras))
;;; pruebas
(define verduleria
  (list (crea-articulo 'papa 600 'verdura)
        (crea-articulo 'palta 2400 'verdura)
        (crea-articulo 'huevos 3100 'granja)
        (crea-articulo 'cebolla 999 'verdura)
        (crea-articulo 'zapallo 1000 'verdura)))
(define carniceria
  (list (crea-articulo 'vacio 8800 'carne)
        (crea-articulo 'chorizo 3900 'carne)
        (crea-articulo 'carbon 2500 'almacen)))

(probar "A: los baratos" (map articulo-nombre (baratos verduleria)) '(papa cebolla))
(probar "A: 1000 no es barato" (baratos (list (crea-articulo 'zapallo 1000 'verdura))) '())
(probar "A: el inventario vacío" (baratos '()) '())
(probar "A: ninguno barato" (baratos carniceria) '())
(probar-error "A: algo que no es una lista" (baratos 5))

(probar "B: de más de 2000" (map articulo-nombre (por-encima-de 2000 verduleria))
        '(palta huevos))
(probar "B: otro precio, otra respuesta" (map articulo-nombre (por-encima-de 3000 verduleria))
        '(huevos))
(probar "B: el mismo precio no está por encima" (por-encima-de 3100 (list (crea-articulo 'huevos 3100 'granja)))
        '())
(probar "B: con 0, todos" (length (por-encima-de 0 carniceria)) 3)
(probar "B: el inventario vacío" (por-encima-de 10 '()) '())

(probar "C: sin la palta" (map articulo-nombre (sin-el-articulo 'palta verduleria))
        '(papa huevos cebolla zapallo))
(probar "C: un nombre que no está" (sin-el-articulo 'kiwi carniceria) carniceria)
(probar "C: todas las apariciones"
        (sin-el-articulo 'pan (list (crea-articulo 'pan 950 'panaderia)
                                    (crea-articulo 'leche 1100 'lacteo)
                                    (crea-articulo 'pan 1200 'panaderia)))
        (list (crea-articulo 'leche 1100 'lacteo)))
(probar "C: el inventario vacío" (sin-el-articulo 'pan '()) '())

(probar "D: en el orden de la primera" (nombres-comunes '(pan leche yerba) '(yerba cafe pan))
        '(pan yerba))
(probar "D: ninguno en común" (nombres-comunes '(te mate) '(cafe)) '())
(probar "D: la primera vacía" (nombres-comunes '() '(cafe)) '())
(probar "D: la segunda vacía" (nombres-comunes '(cafe) '()) '())
(probar "D: con los nombres de un inventario"
        (nombres-comunes (map articulo-nombre verduleria) '(zapallo papa))
        '(papa zapallo))

(probar "E: una verdulería no tiene carne" (sin-carne? verduleria) #t)
(probar "E: una carnicería sí" (sin-carne? carniceria) #f)
(probar "E: la carne al final" (sin-carne? (append verduleria (list (crea-articulo 'pollo 4200 'carne))))
        #f)
(probar "E: el inventario vacío no tiene carne" (sin-carne? '()) #t)

(probar "F: el ejemplo" (sin-las-frecuentes 2 '(el sol y el mar y el viento))
        '(sol y mar y viento))
(probar "F: con k = 1 se van las repetidas" (sin-las-frecuentes 1 '(el sol y el mar y el viento))
        '(sol mar viento))
(probar "F: con k = 0 no queda ninguna" (sin-las-frecuentes 0 '(a b a)) '())
(probar "F: con un k grande, todas" (sin-las-frecuentes 5 '(de la mar a la mar)) '(de la mar a la mar))
(probar "F: la lista vacía" (sin-las-frecuentes 2 '()) '())
