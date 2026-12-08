; fuentes: FRBA08-G4-1.7
;;; propuesto
; Un integrante del equipo: (integrante nombre edad ingreso virtudes),
; con el año de ingreso y la lista de sus virtudes.
; firma: cadena natural natural (lista-de simbolo) -> integrante
(define (crea-integrante nombre edad ingreso virtudes)
  (list 'integrante nombre edad ingreso virtudes))

; firma: integrante -> cadena
(define (integrante-nombre i)
  (cadr i))

; firma: integrante -> natural
(define (integrante-edad i)
  (caddr i))

; firma: integrante -> natural
(define (integrante-ingreso i)
  (cadddr i))

; firma: integrante -> (lista-de simbolo)
(define (integrante-virtudes i)
  (car (cddddr i)))

(define plantel
  (list (crea-integrante "Julia" 31 2019 '(creatividad liderazgo))
        (crea-integrante "Tomás" 24 2022 '(prolijidad))
        (crea-integrante "Irene" 45 2008 '(paciencia oratoria prolijidad))
        (crea-integrante "Nahuel" 29 2019 '(creatividad))
        (crea-integrante "Paula" 24 2015 '(oratoria trabajo-en-equipo liderazgo))
        (crea-integrante "Ciro" 38 2022 '())))

; El único ordenamiento: el del ejemplo 5-3-ordenar-con-comparador.
; menor? es un orden estricto; los empatados quedan en su orden.
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-mezcla-segun menor? l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((n (quotient (length l) 2)))
        (mezcla-segun menor?
                      (ordenada-por-mezcla-segun menor? (primeros n l))
                      (ordenada-por-mezcla-segun menor? (sin-los-primeros n l))))))

; Del ejercicio 5-3-04.
; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; A. El comparador que compara dos elementos por su clave, con menor?.
; ((criterio-por integrante-edad <) (car plantel) (cadr plantel))  ; ⇒ #f
; firma: ...
(define (criterio-por clave menor?)
  ...)

; B. El plantel ordenado por año de ingreso, por edad y por cantidad de
;    virtudes, de la mayor a la menor. Los empatados quedan en el orden
;    en que venían.
; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso p)
  ...)

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-edad p)
  ...)

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-virtudes p)
  ...)

; C. Por año de ingreso y, entre los del mismo año, por edad.
; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso-y-edad p)
  ...)
;;; solucion
; firma: cadena natural natural (lista-de simbolo) -> integrante
(define (crea-integrante nombre edad ingreso virtudes)
  (list 'integrante nombre edad ingreso virtudes))

; firma: integrante -> cadena
(define (integrante-nombre i)
  (cadr i))

; firma: integrante -> natural
(define (integrante-edad i)
  (caddr i))

; firma: integrante -> natural
(define (integrante-ingreso i)
  (cadddr i))

; firma: integrante -> (lista-de simbolo)
(define (integrante-virtudes i)
  (car (cddddr i)))

(define plantel
  (list (crea-integrante "Julia" 31 2019 '(creatividad liderazgo))
        (crea-integrante "Tomás" 24 2022 '(prolijidad))
        (crea-integrante "Irene" 45 2008 '(paciencia oratoria prolijidad))
        (crea-integrante "Nahuel" 29 2019 '(creatividad))
        (crea-integrante "Paula" 24 2015 '(oratoria trabajo-en-equipo liderazgo))
        (crea-integrante "Ciro" 38 2022 '())))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-mezcla-segun menor? l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((n (quotient (length l) 2)))
        (mezcla-segun menor?
                      (ordenada-por-mezcla-segun menor? (primeros n l))
                      (ordenada-por-mezcla-segun menor? (sin-los-primeros n l))))))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; La lambda ve clave y menor?: cada comparador fabricado guarda los suyos.
; firma: (a -> b) (b b -> booleano) -> (a a -> booleano)
(define (criterio-por clave menor?)
  (lambda (x y) (menor? (clave x) (clave y))))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso p)
  (ordenada-por-mezcla-segun (criterio-por integrante-ingreso <) p))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-edad p)
  (ordenada-por-mezcla-segun (criterio-por integrante-edad <) p))

; De la mayor a la menor: el mismo criterio con los argumentos al revés,
; que sigue siendo estricto.
; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-virtudes p)
  (ordenada-por-mezcla-segun
   (voltear (criterio-por (lambda (i) (length (integrante-virtudes i))) <))
   p))

; Como el ordenamiento es estable, se ordena primero por la clave que
; desempata y después por la principal.
; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso-y-edad p)
  (plantel-por-ingreso (plantel-por-edad p)))
;;; alternativa con-insercion
; La inserción con orden genérico del ejercicio 5-3-18 en lugar de la
; mezcla: también es estable, y los criterios no cambian.
; firma: cadena natural natural (lista-de simbolo) -> integrante
(define (crea-integrante nombre edad ingreso virtudes)
  (list 'integrante nombre edad ingreso virtudes))

; firma: integrante -> cadena
(define (integrante-nombre i)
  (cadr i))

; firma: integrante -> natural
(define (integrante-edad i)
  (caddr i))

; firma: integrante -> natural
(define (integrante-ingreso i)
  (cadddr i))

; firma: integrante -> (lista-de simbolo)
(define (integrante-virtudes i)
  (car (cddddr i)))

; firma: (a a -> booleano) a (lista-de a) -> (lista-de a)
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((not (menor? (car l) x)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-insercion-segun menor? l)
  (if (null? l)
      '()
      (insertado-en-orden-segun menor? (car l)
                                (ordenada-por-insercion-segun menor? (cdr l)))))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (a -> b) (b b -> booleano) -> (a a -> booleano)
(define (criterio-por clave menor?)
  (lambda (x y) (menor? (clave x) (clave y))))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso p)
  (ordenada-por-insercion-segun (criterio-por integrante-ingreso <) p))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-edad p)
  (ordenada-por-insercion-segun (criterio-por integrante-edad <) p))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-virtudes p)
  (ordenada-por-insercion-segun
   (voltear (criterio-por (lambda (i) (length (integrante-virtudes i))) <))
   p))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso-y-edad p)
  (plantel-por-ingreso (plantel-por-edad p)))
;;; alternativa un-criterio-compuesto
; C con un solo ordenamiento: un comparador que mira el año y, si es el
; mismo, la edad. Con sort, de la biblioteca del curso, que recibe la
; lista primero.
; firma: integrante -> natural
(define (integrante-edad i)
  (caddr i))

; firma: integrante -> natural
(define (integrante-ingreso i)
  (cadddr i))

; firma: integrante -> (lista-de simbolo)
(define (integrante-virtudes i)
  (car (cddddr i)))

; firma: (a b -> c) -> (b a -> c)
(define (voltear f)
  (lambda (x y) (f y x)))

; firma: (a -> b) (b b -> booleano) -> (a a -> booleano)
(define (criterio-por clave menor?)
  (lambda (x y) (menor? (clave x) (clave y))))

; Si el primer criterio no ordena a x e y en ningún sentido, decide el
; segundo.
; firma: (a a -> booleano) (a a -> booleano) -> (a a -> booleano)
(define (con-desempate primero segundo)
  (lambda (x y)
    (or (primero x y)
        (and (not (primero y x)) (segundo x y)))))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso p)
  (sort p (criterio-por integrante-ingreso <)))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-edad p)
  (sort p (criterio-por integrante-edad <)))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-virtudes p)
  (sort p (voltear (criterio-por (lambda (i) (length (integrante-virtudes i))) <))))

; firma: (lista-de integrante) -> (lista-de integrante)
(define (plantel-por-ingreso-y-edad p)
  (sort p (con-desempate (criterio-por integrante-ingreso <)
                         (criterio-por integrante-edad <))))
;;; pruebas
(define plantel-de-prueba
  '((integrante "Julia" 31 2019 (creatividad liderazgo))
    (integrante "Tomás" 24 2022 (prolijidad))
    (integrante "Irene" 45 2008 (paciencia oratoria prolijidad))
    (integrante "Nahuel" 29 2019 (creatividad))
    (integrante "Paula" 24 2015 (oratoria trabajo-en-equipo liderazgo))
    (integrante "Ciro" 38 2022 ())))
(define otro-plantel-de-prueba
  '((integrante "Ema" 52 2001 (paciencia))
    (integrante "Leo" 33 2001 (oratoria creatividad))
    (integrante "Inés" 33 1999 (paciencia))
    (integrante "Gael" 20 2024 (creatividad liderazgo prolijidad))))
(probar "A: compara por la clave" ((criterio-por car <) '(3 a) '(8 b)) #t)
(probar "A: con otro orden" ((criterio-por car >) '(3 a) '(8 b)) #f)
(probar "A: con otra clave" ((criterio-por string-length <) "sol" "luna") #t)
(probar "A: empatados, ninguno va antes" ((criterio-por cadr <) '(x 5) '(y 5)) #f)
(probar "A: dos comparadores a la vez"
        (let ((por-largo (criterio-por length <))
              (por-primero (criterio-por car string<?)))
          (list (por-largo '(1 2) '(3)) (por-primero '("ana") '("bea"))))
        '(#f #t))
(probar "A: sirve para ordenar con sort"
        (sort '((b . 3) (a . 1) (c . 2)) (criterio-por cdr <)) '((a . 1) (c . 2) (b . 3)))
(probar "B: por ingreso" (map cadr (plantel-por-ingreso plantel-de-prueba))
        '("Irene" "Paula" "Julia" "Nahuel" "Tomás" "Ciro"))
(probar "B: por edad, los empatados en su orden" (map cadr (plantel-por-edad plantel-de-prueba))
        '("Tomás" "Paula" "Nahuel" "Julia" "Ciro" "Irene"))
(probar "B: por virtudes, de más a menos, los empatados en su orden"
        (map cadr (plantel-por-virtudes plantel-de-prueba))
        '("Irene" "Paula" "Julia" "Tomás" "Nahuel" "Ciro"))
(probar "B: otro plantel, por ingreso" (map cadr (plantel-por-ingreso otro-plantel-de-prueba))
        '("Inés" "Ema" "Leo" "Gael"))
(probar "B: otro plantel, por virtudes" (map cadr (plantel-por-virtudes otro-plantel-de-prueba))
        '("Gael" "Leo" "Ema" "Inés"))
(probar "B: un plantel vacío" (plantel-por-edad '()) '())
(probar "C: por ingreso y edad" (map cadr (plantel-por-ingreso-y-edad plantel-de-prueba))
        '("Irene" "Paula" "Nahuel" "Julia" "Tomás" "Ciro"))
(probar "C: otro plantel" (map cadr (plantel-por-ingreso-y-edad otro-plantel-de-prueba))
        '("Inés" "Leo" "Ema" "Gael"))
(probar-error "A: una clave que no se aplica" ((criterio-por car <) 3 4))
;;; escribir
; Cada firma, como una lista citada, con la notación de las firmas: una
; función de dos argumentos es (t u -> v), y las variables de tipo se
; llaman a, b… en el orden en que aparecen.
; ? La firma de criterio-por.
'((a -> b) (b b -> booleano) -> (a a -> booleano))
; criterio-por recibe la clave, que va de los elementos (a) a lo que se compara (b), y el orden entre claves, que compara dos b. Devuelve un comparador entre elementos: dos a y un booleano.
; ? La firma del único ordenamiento, ordenada-por-mezcla-segun.
'((a a -> booleano) (lista-de a) -> (lista-de a))
; Es la respuesta a la pregunta de la fuente: el ordenamiento no sabe nada de integrantes. Cualquier comparador entre dos a sirve, y lo que cambia de un orden a otro es solo ese argumento.
