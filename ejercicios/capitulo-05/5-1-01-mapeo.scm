; fuentes: FRSF-fos-mapeo, FRSF-guia2-ej19, PY-fa22-disc10.map-fn, C311-a1-4, CHI-EJ-2.14, CA-7.14, MIC-ej-mapcars
;;; propuesto
; A. mapeo: la lista de los valores de f en cada elemento de l, en el
;    mismo orden. Sin usar map.
; B. reemplazados, del ejercicio 3-5-05: la lista l con cada aparición de
;    viejo (comparada con equal?) cambiada por nuevo. Esta vez sin
;    recursión: reemplazados no se llama a sí misma, sino que usa mapeo.
; (mapeo (lambda (x) (* x 10)) '(1 2 3)) ; ⇒ (10 20 30)
; (reemplazados 0 7 '(7 1 7 2)) ; ⇒ (0 1 0 2)

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  ...)

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  ...)
;;; solucion
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (mapeo (lambda (x) (if (equal? x viejo) nuevo x))
         l))
;;; alternativa con-auxiliar
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (f (car l))
            (mapeo f (cdr l)))))

; La cuenta que se le hace a cada elemento, con nombre: una definición
; interna, que ve a nuevo y a viejo.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (define (cambiado x)
    (if (equal? x viejo) nuevo x))
  (mapeo cambiado l))
;;; alternativa con-cond
; mapeo por casos, con cond, como las plantillas del capítulo 3.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (cond ((null? l) '())
        (else (cons (f (car l)) (mapeo f (cdr l))))))

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazados nuevo viejo l)
  (mapeo (lambda (x) (cond ((equal? x viejo) nuevo)
                           (else x)))
         l))
;;; pruebas
(probar "A: la lista vacía" (mapeo abs '()) '())
(probar "A: un procedimiento primitivo" (mapeo abs '(-3 4 -5)) '(3 4 5))
(probar "A: una lambda" (mapeo (lambda (x) (* x 10)) '(1 2 3)) '(10 20 30))
(probar "A: el orden se conserva" (mapeo (lambda (x) (- x 1)) '(9 1 5)) '(8 0 4))
(probar "A: de números a booleanos" (mapeo even? '(1 2 3 4)) '(#f #t #f #t))
(probar "A: de listas a números" (mapeo length '((a b) () (c d e))) '(2 0 3))
(probar "A: cada elemento envuelto" (mapeo list '(a b)) '((a) (b)))
(probar "A: un solo elemento" (mapeo car '((x y))) '(x))
(probar "A: lo mismo que map" (mapeo string-length '("sol" "luna")) (map string-length '("sol" "luna")))

(probar "B: el ejemplo" (reemplazados 0 7 '(7 1 7 2)) '(0 1 0 2))
(probar "B: la lista vacía" (reemplazados 'x 'y '()) '())
(probar "B: nada que reemplazar" (reemplazados 'x 'y '(a b c)) '(a b c))
(probar "B: todos" (reemplazados 'si 'no '(no no)) '(si si))
(probar "B: cadenas, con equal?" (reemplazados "androide" "robot" '("pelota" "robot" "trompo"))
        '("pelota" "androide" "trompo"))
(probar "B: listas como elementos" (reemplazados '() '(1 2) '((1 2) (3) (1 2))) '(() (3) ()))
(probar "B: viejo y nuevo en ese orden" (reemplazados 'b 'a '(a b a)) '(b b b))
