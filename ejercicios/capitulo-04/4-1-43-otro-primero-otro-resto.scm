; fuentes: ML-5.18, ML-5.19
;;; propuesto
; Una lista no vacía es un registro de dos campos: el primero y el resto.
; Cambiar un campo es construir otra lista, y la original no cambia.
; - con-otro-primero: la lista l con x en lugar de su primer elemento;
; - con-otro-resto: la lista l con r en lugar de su resto.
; Con ellas dos (sin cons):
; - concatenada: los elementos de s seguidos de los de t, reemplazando
;   el resto de s por la concatenación de su resto con t;
; - reemplazado-en: la lista l con x en la posición n, contando desde 0,
;   como en el ejercicio 3-2-12.
; (con-otro-primero '(sal pimienta) 'azucar) ; ⇒ (azucar pimienta)
; (con-otro-resto '(sal pimienta) '(aceite)) ; ⇒ (sal aceite)
; (reemplazado-en '(a b c d) 2 'z) ; ⇒ (a b z d)

; firma: (lista-de a) a -> (lista-de a)
(define (con-otro-primero l x)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (con-otro-resto l r)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada s t)
  ...)

; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  ...)
;;; solucion
; firma: (lista-de a) a -> (lista-de a)
(define (con-otro-primero l x)
  (cons x (cdr l)))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (con-otro-resto l r)
  (cons (car l) r))

; concatenada: si s es vacía, t; si no, s con su resto reemplazado por
; la concatenación de ese resto con t.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada s t)
  (if (null? s)
      t
      (con-otro-resto s (concatenada (cdr s) t))))

; reemplazado-en: en la posición 0 cambia el primero; en otra, cambia el
; resto por el resto con el reemplazo una posición antes.
; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (if (= n 0)
      (con-otro-primero l x)
      (con-otro-resto l (reemplazado-en (cdr l) (- n 1) x))))
;;; alternativa por-tramos
; firma: (lista-de a) a -> (lista-de a)
(define (con-otro-primero l x)
  (cons x (cdr l)))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (con-otro-resto l r)
  (cons (car l) r))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada s t)
  (if (null? s)
      t
      (con-otro-resto s (concatenada (cdr s) t))))

; primeros: los n primeros elementos de l: cada uno con el resto
; reemplazado por los primeros de ese resto.
; firma: (lista-de a) numero -> (lista-de a)
(define (primeros l n)
  (if (= n 0)
      '()
      (con-otro-resto l (primeros (cdr l) (- n 1)))))

; reemplazado-en: los n primeros, seguidos de la cola que empieza en la
; posición n con otro primero.
; firma: (lista-de a) numero a -> (lista-de a)
(define (reemplazado-en l n x)
  (concatenada (primeros l n) (con-otro-primero (list-tail l n) x)))
;;; pruebas
(define condimentos '(sal pimienta oregano))

(probar "otro primero" (con-otro-primero condimentos 'azucar) '(azucar pimienta oregano))
(probar "otro primero de una lista de uno" (con-otro-primero '(sal) 'azucar) '(azucar))
(probar "otro resto" (con-otro-resto condimentos '(aceite)) '(sal aceite))
(probar "el resto vacío" (con-otro-resto condimentos '()) '(sal))
(probar "la original no cambia"
        (list (con-otro-primero condimentos 'azucar) (con-otro-resto condimentos '()) condimentos)
        '((azucar pimienta oregano) (sal) (sal pimienta oregano)))
(probar "el resto se comparte"
        (eq? (cdr (con-otro-primero condimentos 'azucar)) (cdr condimentos))
        #t)
(probar-error "otro primero de la vacía" (con-otro-primero '() 'azucar))
(probar "concatenada" (concatenada '(1 2 3) '(4 5)) '(1 2 3 4 5))
(probar "concatenada con la vacía adelante" (concatenada '() '(4 5)) '(4 5))
(probar "concatenada con la vacía atrás" (concatenada '(1 2) '()) '(1 2))
(probar "concatenada como append" (concatenada '(a (b c)) '(d)) (append '(a (b c)) '(d)))
(probar "la segunda se comparte"
        (let ((t '(4 5)))
          (eq? (cdr (cdr (concatenada '(1 2) t))) t))
        #t)
(probar "reemplazado en el medio" (reemplazado-en '(a b c d) 2 'z) '(a b z d))
(probar "reemplazado el primero" (reemplazado-en '(a b c d) 0 'z) '(z b c d))
(probar "reemplazado el último" (reemplazado-en '(a b c d) 3 'z) '(a b c z))
(probar "reemplazado no cambia la original"
        (let ((l '(1 2 3)))
          (list (reemplazado-en l 1 9) l))
        '((1 9 3) (1 2 3)))
(probar-error "reemplazado fuera de la lista" (reemplazado-en '(a b) 2 'z))
