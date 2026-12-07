; fuentes: CA-ej-table-find, CHI-T10-4/5, CHI-T10-6
;;; propuesto
; A. busqueda-en-tabla: busca la clave en la tabla (una lista de pares,
;    sección 3.9). Si la encuentra, devuelve (si-esta valor), con el
;    valor del primer par que tiene esa clave; si no, (si-no-esta).
;    si-no-esta es un procedimiento sin argumentos, y se llama solo si la
;    clave no está.
; B. Con busqueda-en-tabla, sin recursión propia: figura? y telefono-de
;    del ejercicio 3-9-14 (el teléfono, o #f si la persona no está), y
;    valor-de de la sección 3.9 (el valor, o por-omision).
; C. procesado: recorre l. Con la lista vacía devuelve (al-terminar). Si
;    el primero cumple p, devuelve (al-cumplir primero resto), donde
;    resto es un procedimiento sin argumentos que, si se lo llama, da el
;    procesado del resto de la lista. Si no cumple, sigue con el resto.
; D. Con procesado, sin recursión propia: filtrar (los elementos de l
;    que cumplen p), primero-que-cumple (el primer elemento de l que
;    cumple p, o #f) y pertenece? (si x está en l, comparando con equal?).
; (busqueda-en-tabla 'b '((a . 1) (b . 2)) (lambda (v) (* 10 v)) (lambda () 'no))
; ; ⇒ 20
; (filtrar odd? '(1 2 3 4 5)) ; ⇒ (1 3 5)

(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  ...)

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  ...)

; firma: simbolo (tabla-de simbolo cadena) -> cadena o #f
(define (telefono-de persona libreta)
  ...)

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  ...)

; firma: (a -> booleano) (a (-> b) -> b) (-> b) (lista-de a) -> b
(define (procesado p al-cumplir al-terminar l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  ...)

; firma: (a -> booleano) (lista-de a) -> a o #f
(define (primero-que-cumple p l)
  ...)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  ...)
;;; solucion
(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; La búsqueda de valor-de, con las dos respuestas como argumentos.
; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (cond ((null? tabla) (si-no-esta))
        ((equal? (car (car tabla)) clave) (si-esta (cdr (car tabla))))
        (else (busqueda-en-tabla clave (cdr tabla) si-esta si-no-esta))))

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (busqueda-en-tabla persona libreta
                     (lambda (telefono) #t)
                     (lambda () #f)))

; firma: simbolo (tabla-de simbolo cadena) -> cadena o #f
(define (telefono-de persona libreta)
  (busqueda-en-tabla persona libreta
                     (lambda (telefono) telefono)
                     (lambda () #f)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (busqueda-en-tabla clave tabla
                     (lambda (valor) valor)
                     (lambda () por-omision)))

; El resto se pasa sin calcular, envuelto en una lambda: al-cumplir
; decide si lo necesita.
; firma: (a -> booleano) (a (-> b) -> b) (-> b) (lista-de a) -> b
(define (procesado p al-cumplir al-terminar l)
  (cond ((null? l) (al-terminar))
        ((p (car l))
         (al-cumplir (car l)
                     (lambda () (procesado p al-cumplir al-terminar (cdr l)))))
        (else (procesado p al-cumplir al-terminar (cdr l)))))

; El que cumple va delante de los del resto: hace falta el resto.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (procesado p
             (lambda (x resto) (cons x (resto)))
             (lambda () '())
             l))

; El primero que cumple es la respuesta: el resto no se recorre.
; firma: (a -> booleano) (lista-de a) -> a o #f
(define (primero-que-cumple p l)
  (procesado p
             (lambda (x resto) x)
             (lambda () #f)
             l))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (procesado (lambda (y) (equal? y x))
             (lambda (y resto) #t)
             (lambda () #f)
             l))
;;; alternativa con-procesado
(define libreta
  '((ana . "342-455-1020")
    (bruno . "342-460-7731")
    (dario . "11-4802-5566")
    (eva . "351-422-9087")))

; firma: (a -> booleano) (a (-> b) -> b) (-> b) (lista-de a) -> b
(define (procesado p al-cumplir al-terminar l)
  (cond ((null? l) (al-terminar))
        ((p (car l))
         (al-cumplir (car l)
                     (lambda () (procesado p al-cumplir al-terminar (cdr l)))))
        (else (procesado p al-cumplir al-terminar (cdr l)))))

; La búsqueda en la tabla también es un procesado: la prueba mira la
; clave de cada par, al cumplir se aplica si-esta al valor del par, y
; al terminar se llama si-no-esta.
; firma: c (tabla-de c v) (v -> b) (-> b) -> b
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (procesado (lambda (par) (equal? (car par) clave))
             (lambda (par resto) (si-esta (cdr par)))
             si-no-esta
             tabla))

; firma: simbolo (tabla-de simbolo cadena) -> booleano
(define (figura? persona libreta)
  (busqueda-en-tabla persona libreta
                     (lambda (telefono) #t)
                     (lambda () #f)))

; firma: simbolo (tabla-de simbolo cadena) -> cadena o #f
(define (telefono-de persona libreta)
  (busqueda-en-tabla persona libreta
                     (lambda (telefono) telefono)
                     (lambda () #f)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (busqueda-en-tabla clave tabla
                     (lambda (valor) valor)
                     (lambda () por-omision)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (procesado p
             (lambda (x resto) (cons x (resto)))
             (lambda () '())
             l))

; firma: (a -> booleano) (lista-de a) -> a o #f
(define (primero-que-cumple p l)
  (procesado p
             (lambda (x resto) x)
             (lambda () #f)
             l))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (procesado (lambda (y) (equal? y x))
             (lambda (y resto) #t)
             (lambda () #f)
             l))
;;; pruebas
(define alturas '((ana . 162) (bruno . 175) (carla . 158)))

(probar "A: el ejemplo"
        (busqueda-en-tabla 'b '((a . 1) (b . 2)) (lambda (v) (* 10 v)) (lambda () 'no)) 20)
(probar "A: no está"
        (busqueda-en-tabla 'c '((a . 1) (b . 2)) (lambda (v) (* 10 v)) (lambda () 'no)) 'no)
(probar "A: la tabla vacía" (busqueda-en-tabla 'a '() car (lambda () 0)) 0)
(probar "A: el primer par con la clave"
        (busqueda-en-tabla 'x '((x . 1) (x . 2)) (lambda (v) v) (lambda () 0)) 1)
(probar "A: si-esta recibe el valor, no el par"
        (busqueda-en-tabla 'bruno alturas (lambda (v) (- v 100)) (lambda () 0)) 75)
(probar "A: claves que son cadenas"
        (busqueda-en-tabla "Parana" '(("Rosario" . 3) ("Parana" . 2)) list (lambda () '())) '(2))
(probar "A: si-no-esta no se llama si la encuentra"
        (busqueda-en-tabla 'ana alturas (lambda (v) v) (lambda () (car '()))) 162)
(probar-error "A: si-no-esta se llama si no la encuentra"
              (busqueda-en-tabla 'dario alturas (lambda (v) v) (lambda () (car '()))))
(probar "B: figura" (figura? 'bruno libreta) #t)
(probar "B: no figura" (figura? 'carla libreta) #f)
(probar "B: en la libreta vacía" (figura? 'ana '()) #f)
(probar "B: un teléfono" (telefono-de 'dario libreta) "11-4802-5566")
(probar "B: sin teléfono" (telefono-de 'carla libreta) #f)
(probar "B: valor-de" (valor-de 'carla alturas 0) 158)
(probar "B: valor-de, por omisión" (valor-de 'dario alturas 'sin-dato) 'sin-dato)
(probar "C: contar los impares"
        (procesado odd? (lambda (x resto) (+ 1 (resto))) (lambda () 0) '(1 2 3 5)) 3)
(probar "C: el último par"
        (procesado even?
                   (lambda (x resto) (let ((r (resto))) (if r r x)))
                   (lambda () #f)
                   '(2 3 4 5))
        4)
(probar "C: la lista vacía" (procesado odd? (lambda (x resto) x) (lambda () 'vacia) '()) 'vacia)
(probar "C: ninguno cumple"
        (procesado odd? (lambda (x resto) x) (lambda () 'ninguno) '(2 4)) 'ninguno)
(probar "C: al-terminar no se llama si no hace falta"
        (procesado even? (lambda (x resto) x) (lambda () (car '())) '(1 2)) 2)
(probar "D: filtrar" (filtrar odd? '(1 2 3 4 5)) '(1 3 5))
(probar "D: filtrar con una lambda"
        (filtrar (lambda (par) (> (cdr par) 160)) alturas) '((ana . 162) (bruno . 175)))
(probar "D: filtrar, ninguno" (filtrar string? '(1 a #\b)) '())
(probar "D: el primero que cumple" (primero-que-cumple even? '(3 8 5 6)) 8)
(probar "D: ninguno cumple" (primero-que-cumple negative? '(3 8)) #f)
(probar "D: no recorre de más"
        (primero-que-cumple (lambda (x) (= 10 (/ 100 x))) '(5 10 0)) 10)
(probar "D: pertenece" (pertenece? 'c '(a b c)) #t)
(probar "D: no pertenece" (pertenece? 'z '(a b c)) #f)
(probar "D: pertenece, con equal?" (pertenece? '(1 2) '((1) (1 2))) #t)
(probar "D: pertenece, la vacía" (pertenece? 1 '()) #f)
