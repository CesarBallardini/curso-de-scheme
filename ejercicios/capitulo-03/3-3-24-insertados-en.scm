; fuentes: PY-sp21-ep09.splice
;;; propuesto
; insertados-en: la lista l con cada valor de la lista valores insertado en
; la posición correspondiente de la lista posiciones. Las posiciones cuentan
; desde 0, se refieren a l tal como es antes de insertar nada, y van en orden
; creciente; dos valores pueden ir a la misma posición, y entonces quedan en
; el orden en que vienen. Un valor en la posición (length l) va al final.
; Precondición: valores y posiciones tienen el mismo largo.
; insertado-en-indice, del ejercicio 3-2-11, ya está escrita.
; (insertados-en '(x y) '(a b c d) '(1 3)) ; ⇒ (a x b c y d)
; Sugerencia: insertar primero los de atrás no corre las posiciones de los
; de adelante.

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en-indice x l i)
  (if (= i 0)
      (cons x l)
      (cons (car l) (insertado-en-indice x (cdr l) (- i 1)))))

; firma: (lista-de a) (lista-de a) (lista-de numero) -> (lista-de a)
(define (insertados-en valores l posiciones)
  ...)
;;; solucion
; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en-indice x l i)
  (if (= i 0)
      (cons x l)
      (cons (car l) (insertado-en-indice x (cdr l) (- i 1)))))

; firma: (lista-de a) (lista-de a) (lista-de numero) -> (lista-de a)
(define (insertados-en valores l posiciones)
  (if (null? valores)
      l
      (insertado-en-indice (car valores)
                           (insertados-en (cdr valores) l (cdr posiciones))
                           (car posiciones))))
;;; alternativa una-pasada
; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en-indice x l i)
  (if (= i 0)
      (cons x l)
      (cons (car l) (insertado-en-indice x (cdr l) (- i 1)))))

; Se recorre l contando la posición i: si el próximo valor va en i, se lo
; pone y l no avanza; si no, pasa el primero de l y i sube en uno.
; firma: (lista-de a) (lista-de a) (lista-de numero) -> (lista-de a)
(define (insertados-en valores l posiciones)
  (let recorrer ((vs valores) (ps posiciones) (resto l) (i 0))
    (cond ((null? vs) resto)
          ((= (car ps) i) (cons (car vs) (recorrer (cdr vs) (cdr ps) resto i)))
          (else (cons (car resto) (recorrer vs ps (cdr resto) (+ i 1)))))))
;;; pruebas
(probar "dos valores" (insertados-en '(x y) '(a b c d) '(1 3)) '(a x b c y d))
(probar "adelante y al final" (insertados-en '(x y) '(a b) '(0 2)) '(x a b y))
(probar "la misma posición" (insertados-en '(x y) '(a b) '(1 1)) '(a x y b))
(probar "ningún valor" (insertados-en '() '(a b) '()) '(a b))
(probar "en la vacía" (insertados-en '(x y) '() '(0 0)) '(x y))
(probar "uno solo, como insertado-en-indice"
        (insertados-en '(z) '(a b c) '(2))
        (insertado-en-indice 'z '(a b c) 2))
(probar "el largo suma"
        (length (insertados-en '(1 2 3) '(a b c d e) '(0 2 5)))
        8)
