; fuentes: COMP210-S03-HW8-3, CS017-F07-HW6
;;; propuesto
; Un visitante de listas es un registro (visitante si-vacia si-par) con
; dos funciones: si-vacia, sin argumentos, da el resultado para la lista
; vacía; si-par recibe el primer elemento y el resultado para el resto,
; y da el resultado para la lista entera.
; A. lista-visitada: el resultado de recorrer l con el visitante v. Y
;    visitante-sin-negativos, un visitante (no una función) con el que
;    lista-visitada da la lista sin sus números negativos.
; B. comparador-currificado: recibe una relación rel de dos argumentos y
;    devuelve una función que recibe y y devuelve el predicado «x cumple
;    (rel x y)».
; C. visitante-filtro: el visitante que conserva los elementos que
;    cumplen p. Con él y con B, filtrada-segun: los x de l que cumplen
;    (rel x y), sin recursión propia.
; D. orden-entre: <, = o >, según si a va antes que b para menor?,
;    empatan, o va después. comparacion-segun: recibe menor? y una
;    clave, y devuelve la función de un valor k y un registro que dice
;    dónde va k respecto de la clave del registro, como
;    comparacion-de-anios del ejercicio 5-1-29.
; (lista-visitada visitante-sin-negativos '(3 -1 0 -7)) ; ⇒ (3 0)
; (((comparador-currificado <) 10) 5)           ; ⇒ #t
; (filtrada-segun < 5 '(3 8 1))                 ; ⇒ (3 1)
; ((comparacion-segun < libro-anio) 1950 zama)  ; ⇒ <

; firma: (-> b) (a b -> b) -> visitante
(define (crea-visitante si-vacia si-par)
  (list 'visitante si-vacia si-par))

; firma: visitante -> (-> b)
(define (visitante-si-vacia v)
  (cadr v))

; firma: visitante -> (a b -> b)
(define (visitante-si-par v)
  (caddr v))

; Un libro, del ejercicio 5-1-29: (libro titulo anio).
; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

(define zama (crea-libro "Zama" 1956))

; Dónde va un año respecto del año de un libro: <, = o >.
; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; firma: visitante (lista-de a) -> b
(define (lista-visitada v l)
  ...)

(define visitante-sin-negativos
  ...)

; firma: (a b -> booleano) -> (b -> (a -> booleano))
(define (comparador-currificado rel)
  ...)

; firma: (a -> booleano) -> visitante
(define (visitante-filtro p)
  ...)

; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (filtrada-segun rel y l)
  ...)

; firma: (a a -> booleano) a a -> simbolo
(define (orden-entre menor? a b)
  ...)

; firma: (c c -> booleano) (r -> c) -> (c r -> simbolo)
(define (comparacion-segun menor? clave)
  ...)
;;; solucion
; firma: (-> b) (a b -> b) -> visitante
(define (crea-visitante si-vacia si-par)
  (list 'visitante si-vacia si-par))

; firma: visitante -> (-> b)
(define (visitante-si-vacia v)
  (cadr v))

; firma: visitante -> (a b -> b)
(define (visitante-si-par v)
  (caddr v))

; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

(define zama (crea-libro "Zama" 1956))

; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; A. La recursión es la de siempre; lo que hace cada caso lo dice el
; visitante. si-vacia se llama sin argumentos: (f).
; firma: visitante (lista-de a) -> b
(define (lista-visitada v l)
  (if (null? l)
      ((visitante-si-vacia v))
      ((visitante-si-par v) (car l) (lista-visitada v (cdr l)))))

(define visitante-sin-negativos
  (crea-visitante (lambda () '())
                  (lambda (x resto)
                    (if (negative? x) resto (cons x resto)))))

; B. Dos lambda: la de afuera recibe y, la de adentro recibe x.
; firma: (a b -> booleano) -> (b -> (a -> booleano))
(define (comparador-currificado rel)
  (lambda (y)
    (lambda (x) (rel x y))))

; C. visitante-sin-negativos, con la pregunta como argumento.
; firma: (a -> booleano) -> visitante
(define (visitante-filtro p)
  (crea-visitante (lambda () '())
                  (lambda (x resto)
                    (if (p x) (cons x resto) resto))))

; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (filtrada-segun rel y l)
  (lista-visitada (visitante-filtro ((comparador-currificado rel) y)) l))

; D. Si ninguno va antes que el otro, empatan.
; firma: (a a -> booleano) a a -> simbolo
(define (orden-entre menor? a b)
  (cond ((menor? a b) '<)
        ((menor? b a) '>)
        (else '=)))

; La comparación de tres resultados, en una línea.
; firma: (c c -> booleano) (r -> c) -> (c r -> simbolo)
(define (comparacion-segun menor? clave)
  (lambda (k registro) (orden-entre menor? k (clave registro))))
;;; alternativa con-secciones
; ((comparador-currificado rel) y) es la sección derecha de rel con y.
; Y comparacion-segun, sin orden-entre, con el cond dentro de la lambda.
; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: (-> b) (a b -> b) -> visitante
(define (crea-visitante si-vacia si-par)
  (list 'visitante si-vacia si-par))

; firma: visitante -> (-> b)
(define (visitante-si-vacia v)
  (cadr v))

; firma: visitante -> (a b -> b)
(define (visitante-si-par v)
  (caddr v))

; firma: cadena entero -> libro
(define (crea-libro titulo anio)
  (list 'libro titulo anio))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> entero
(define (libro-anio l)
  (caddr l))

(define zama (crea-libro "Zama" 1956))

; firma: entero libro -> simbolo
(define (comparacion-de-anios anio l)
  (cond ((< anio (libro-anio l)) '<)
        ((= anio (libro-anio l)) '=)
        (else '>)))

; firma: visitante (lista-de a) -> b
(define (lista-visitada v l)
  (if (null? l)
      ((visitante-si-vacia v))
      ((visitante-si-par v) (car l) (lista-visitada v (cdr l)))))

; firma: (a -> booleano) -> visitante
(define (visitante-filtro p)
  (crea-visitante (lambda () '())
                  (lambda (x resto)
                    (if (p x) (cons x resto) resto))))

; firma: (a b -> booleano) -> (b -> (a -> booleano))
(define (comparador-currificado rel)
  (lambda (y) (seccion-derecha rel y)))

; Sin negativos: los que son >= 0.
(define visitante-sin-negativos
  (visitante-filtro ((comparador-currificado >=) 0)))

; firma: (a b -> booleano) b (lista-de a) -> (lista-de a)
(define (filtrada-segun rel y l)
  (lista-visitada (visitante-filtro (seccion-derecha rel y)) l))

; firma: (a a -> booleano) a a -> simbolo
(define (orden-entre menor? a b)
  (cond ((menor? a b) '<)
        ((menor? b a) '>)
        (else '=)))

; firma: (c c -> booleano) (r -> c) -> (c r -> simbolo)
(define (comparacion-segun menor? clave)
  (lambda (k registro)
    (cond ((menor? k (clave registro)) '<)
          ((menor? (clave registro) k) '>)
          (else '=))))
;;; pruebas
(define rayuela (crea-libro "Rayuela" 1963))

(probar "A: sin negativos" (lista-visitada visitante-sin-negativos '(3 -1 0 -7 5)) '(3 0 5))
(probar "A: sin negativos, lista vacía" (lista-visitada visitante-sin-negativos '()) '())
(probar "A: un visitante que suma" (lista-visitada (crea-visitante (lambda () 0) +) '(4 5 6)) 15)
(probar "A: un visitante que cuenta"
        (lista-visitada (crea-visitante (lambda () 0) (lambda (x r) (+ 1 r))) '(a b c))
        3)
(probar "A: un visitante que copia"
        (lista-visitada (crea-visitante (lambda () '()) cons) '(1 (2) 3))
        '(1 (2) 3))
(probar "A: si-vacia se llama una vez, al final"
        (lista-visitada (crea-visitante (lambda () '(fin)) cons) '(a b))
        '(a b fin))
(probar "B: menor que 10" (((comparador-currificado <) 10) 5) #t)
(probar "B: menor que 0" (((comparador-currificado <) 0) 5) #f)
(probar "B: cadenas" (((comparador-currificado string<?) "m") "luz") #t)
(probar "B: dos predicados a la vez"
        (let ((f ((comparador-currificado <) 0)) (g ((comparador-currificado <) 10)))
          (list (f 5) (g 5)))
        '(#f #t))
(probar "B: dentro de map" (map ((comparador-currificado >) 2) '(1 2 3)) '(#f #f #t))
(probar "C: los pares" (lista-visitada (visitante-filtro even?) '(1 2 3 4)) '(2 4))
(probar "C: los símbolos" (lista-visitada (visitante-filtro symbol?) '(a 1 "b" c)) '(a c))
(probar "C: menores que 5" (filtrada-segun < 5 '(3 8 1 5)) '(3 1))
(probar "C: no negativos" (filtrada-segun >= 0 '(3 -1 0)) '(3 0))
(probar "C: antes que m" (filtrada-segun string<? "m" '("sol" "ala" "luz")) '("ala" "luz"))
(probar "C: iguales a a" (filtrada-segun equal? 'a '(a b a)) '(a a))
(probar "D: los tres resultados" (list (orden-entre < 1 2) (orden-entre < 2 2) (orden-entre < 3 2))
        '(< = >))
(probar "D: con cadenas" (orden-entre string<? "pan" "ajo") '>)
(probar "D: igual que comparacion-de-anios"
        (map (lambda (k) ((comparacion-segun < libro-anio) k zama)) '(1950 1956 1960))
        (map (lambda (k) (comparacion-de-anios k zama)) '(1950 1956 1960)))
(probar "D: con otro libro"
        (map (lambda (k) ((comparacion-segun < libro-anio) k rayuela)) '(1970 1963 1900))
        '(> = <))
(probar "D: por el título" ((comparacion-segun string<? libro-titulo) "Rayuela" zama) '<)
(probar "D: de mayor a menor" ((comparacion-segun > libro-anio) 1950 zama) '>)
(probar "D: dos comparaciones a la vez"
        (let ((f (comparacion-segun < libro-anio)) (g (comparacion-segun > libro-anio)))
          (list (f 1960 zama) (g 1960 zama)))
        '(> <))
(probar-error "A: un elemento que no es un número" (lista-visitada visitante-sin-negativos '(1 a)))
