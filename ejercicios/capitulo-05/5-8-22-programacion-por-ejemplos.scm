; fuentes: 61A-H5.X2
;;; propuesto
; Una plantilla es una lista de posiciones (naturales desde 1) y de
; plantillas: (3 (1 2)) pide el tercer elemento y, después, la lista
; del primero y el segundo. Un patrón es una plantilla, o dos copias de
; una misma plantilla seguidas del símbolo etc, la segunda con todas sus
; posiciones corridas en d > 0: ((1 2) (3 4) etc) tiene la unidad
; ((1 2)), corrida en 2.
; A. plantilla-llenada: la plantilla con cada posición cambiada por el
;    elemento de l que está en ella.
; B. corrida: la plantilla con cada posición aumentada en d.
; C. reagrupacion: la función que reagrupa una lista como dice el
;    patrón. Con etc, la unidad se llena, después la unidad corrida en
;    d, en 2d, ..., mientras alcancen los elementos de la lista, y todo
;    se junta en una lista; lo que no completa una unidad se descarta.
; D. Con reagrupacion: en-pares y pares-intercambiados.
; (plantilla-llenada '(3 (1 2)) '(a b c))      ; ⇒ (c (a b))
; (corrida '(3 (1 2)) 10)                      ; ⇒ (13 (11 12))
; ((reagrupacion '((1 2) (3 4) etc)) '(el sol de mayo brilla))
;                                               ; ⇒ ((el sol) (de mayo))
; (pares-intercambiados '(1 2 3 4 5))          ; ⇒ (2 1 4 3)

; Del ejemplo 5-2-combinaciones.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; Del ejercicio 3-2-08: los primeros n elementos de l.
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Las posiciones de una plantilla, en orden, a cualquier profundidad.
; firma: plantilla -> (lista-de natural)
(define (posiciones plantilla)
  (mapeo-aplanado (lambda (p) (if (number? p) (list p) (posiciones p)))
                  plantilla))

; firma: plantilla (lista-de a) -> (lista-de b)
(define (plantilla-llenada plantilla l)
  ...)

; firma: plantilla natural -> plantilla
(define (corrida plantilla d)
  ...)

; firma: patron -> ((lista-de a) -> (lista-de b))
(define (reagrupacion patron)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define en-pares
  ...)

; firma: (lista-de a) -> (lista-de a)
(define pares-intercambiados
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: plantilla -> (lista-de natural)
(define (posiciones plantilla)
  (mapeo-aplanado (lambda (p) (if (number? p) (list p) (posiciones p)))
                  plantilla))

; Una posición da su elemento; una plantilla anidada, su lista.
; firma: plantilla (lista-de a) -> (lista-de b)
(define (plantilla-llenada plantilla l)
  (map (lambda (p)
         (if (number? p)
             (list-ref l (- p 1))
             (plantilla-llenada p l)))
       plantilla))

; firma: plantilla natural -> plantilla
(define (corrida plantilla d)
  (map (lambda (p) (if (number? p) (+ p d) (corrida p d)))
       plantilla))

; La unidad llenada, y las corridas que siguen, mientras la mayor
; posición no pase del largo de l.
; firma: plantilla natural (lista-de a) -> (lista-de b)
(define (unidades-llenadas unidad d l)
  (if (> (apply max (posiciones unidad)) (length l))
      '()
      (append (plantilla-llenada unidad l)
              (unidades-llenadas (corrida unidad d) d l))))

; El patrón se analiza una vez, al armar la función: la unidad es la
; primera mitad de lo que precede a etc, y d, cuánto se corre la
; primera posición de una mitad a la otra.
; firma: patron -> ((lista-de a) -> (lista-de b))
(define (reagrupacion patron)
  (if (eq? (car (reverse patron)) 'etc)
      (let* ((bloques (reverse (cdr (reverse patron))))
             (mitad (quotient (length bloques) 2))
             (unidad (primeros mitad bloques))
             (d (- (car (posiciones (list-tail bloques mitad)))
                   (car (posiciones unidad)))))
        (lambda (l) (unidades-llenadas unidad d l)))
      (lambda (l) (plantilla-llenada patron l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define en-pares
  (reagrupacion '((1 2) (3 4) etc)))

; firma: (lista-de a) -> (lista-de a)
(define pares-intercambiados
  (reagrupacion '(2 1 4 3 etc)))
;;; alternativa en-dos-pasos
; Primero la función de dos argumentos, el patrón y la lista; después,
; reagrupacion fija el patrón, como la currificación de la sección 5.3.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l))
              (mapeo-aplanado f (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: plantilla -> (lista-de natural)
(define (posiciones plantilla)
  (mapeo-aplanado (lambda (p) (if (number? p) (list p) (posiciones p)))
                  plantilla))

; firma: plantilla (lista-de a) -> (lista-de b)
(define (plantilla-llenada plantilla l)
  (cond ((null? plantilla) '())
        ((number? (car plantilla))
         (cons (list-ref l (- (car plantilla) 1))
               (plantilla-llenada (cdr plantilla) l)))
        (else
         (cons (plantilla-llenada (car plantilla) l)
               (plantilla-llenada (cdr plantilla) l)))))

; firma: plantilla natural -> plantilla
(define (corrida plantilla d)
  (cond ((null? plantilla) '())
        ((number? (car plantilla))
         (cons (+ (car plantilla) d) (corrida (cdr plantilla) d)))
        (else
         (cons (corrida (car plantilla) d) (corrida (cdr plantilla) d)))))

; firma: patron (lista-de a) -> (lista-de b)
(define (reagrupada patron l)
  (if (eq? (car (reverse patron)) 'etc)
      (let* ((bloques (reverse (cdr (reverse patron))))
             (mitad (quotient (length bloques) 2))
             (d (- (car (posiciones (list-tail bloques mitad)))
                   (car (posiciones bloques)))))
        (let llenadas ((unidad (primeros mitad bloques)))
          (if (> (apply max (posiciones unidad)) (length l))
              '()
              (append (plantilla-llenada unidad l)
                      (llenadas (corrida unidad d))))))
      (plantilla-llenada patron l)))

; firma: patron -> ((lista-de a) -> (lista-de b))
(define (reagrupacion patron)
  (lambda (l) (reagrupada patron l)))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define en-pares
  (reagrupacion '((1 2) (3 4) etc)))

; firma: (lista-de a) -> (lista-de a)
(define pares-intercambiados
  (reagrupacion '(2 1 4 3 etc)))
;;; pruebas
(probar "plantilla-llenada plana"
        (plantilla-llenada '(3 1 2) '(a b c d))
        '(c a b))
(probar "plantilla-llenada anidada"
        (plantilla-llenada '(3 (1 2)) '(a b c))
        '(c (a b)))
(probar "plantilla-llenada repite posiciones"
        (plantilla-llenada '((1 1) (2)) '(x y))
        '((x x) (y)))
(probar "corrida" (corrida '(3 (1 2)) 10) '(13 (11 12)))
(probar "corrida en 0" (corrida '((1 2) 3) 0) '((1 2) 3))
(probar "corrida a dos niveles" (corrida '(1 ((2) 3)) 4) '(5 ((6) 7)))
(probar "en pares, sobra uno"
        ((reagrupacion '((1 2) (3 4) etc)) '(el sol de mayo brilla))
        '((el sol) (de mayo)))
(probar "pares solapados"
        ((reagrupacion '((1 2) (2 3) etc)) '(a b c d))
        '((a b) (b c) (c d)))
(probar "de a tres"
        ((reagrupacion '((1 2 3) (4 5 6) etc)) '(1 2 3 4 5 6 7 8))
        '((1 2 3) (4 5 6)))
(probar "salteados"
        ((reagrupacion '(1 3 etc)) '(a b c d e))
        '(a c e))
(probar "una unidad anidada"
        ((reagrupacion '((1 (2 3)) (4 (5 6)) etc)) '(a b c d e f))
        '((a (b c)) (d (e f))))
(probar "sin etc: una plantilla fija"
        ((reagrupacion '(2 3 1)) '(lunes martes miercoles))
        '(martes miercoles lunes))
(probar "ninguna unidad completa"
        ((reagrupacion '((1 2 3) (4 5 6) etc)) '(a b))
        '())
(probar "reagrupacion devuelve un procedimiento"
        (procedure? (reagrupacion '(1 2 etc)))
        #t)
(probar "dos reagrupaciones a la vez"
        (let ((f (reagrupacion '((1 2) (3 4) etc)))
              (g (reagrupacion '(2 1 4 3 etc))))
          (list (f '(p q r s)) (g '(p q r s))))
        '(((p q) (r s)) (q p s r)))
(probar "en-pares" (en-pares '(1 2 3 4 5 6)) '((1 2) (3 4) (5 6)))
(probar "en-pares de la vacía" (en-pares '()) '())
(probar "pares-intercambiados" (pares-intercambiados '(1 2 3 4 5)) '(2 1 4 3))
(probar "pares-intercambiados con símbolos"
        (pares-intercambiados '(el sol de mayo))
        '(sol el mayo de))
(probar-error "una plantilla fija con una posición que no existe"
              ((reagrupacion '(1 5)) '(a b)))
