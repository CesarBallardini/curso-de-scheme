; fuentes: CA-8.12, CA-8.13, C211-24-lab12a, TFP-ej-treesort
;;; propuesto
; A. lista-ordenada->abb: el árbol de búsqueda de altura mínima con los
;    elementos de una lista ordenada sin repetidos. La raíz es el
;    elemento del medio, el de la posición (quotient n 2) contando desde
;    0, si la lista tiene n elementos; los de antes forman el izquierdo,
;    y los de después, el derecho, de la misma manera.
; B. abb-de-altura-minima: un árbol de búsqueda con los mismos valores
;    que a, y altura mínima.
; (lista-ordenada->abb '(1 2 3))   ; ⇒ (2 (1 () ()) (3 () ()))

(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Los primeros n elementos de la lista.
; firma: (lista-de a) natural -> (lista-de a)
(define (primeros lista n)
  (if (= n 0)
      '()
      (cons (car lista) (primeros (cdr lista) (- n 1)))))

; La lista sin sus primeros n elementos.
; firma: (lista-de a) natural -> (lista-de a)
(define (sin-los-primeros lista n)
  (if (= n 0)
      lista
      (sin-los-primeros (cdr lista) (- n 1))))

; firma: (lista-de numero) -> (arbol-de numero)
(define (lista-ordenada->abb lista)
  ...)

; firma: (arbol-de numero) -> (arbol-de numero)
(define (abb-de-altura-minima a)
  ...)
;;; solucion
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; Los primeros n elementos de la lista.
; firma: (lista-de a) natural -> (lista-de a)
(define (primeros lista n)
  (if (= n 0)
      '()
      (cons (car lista) (primeros (cdr lista) (- n 1)))))

; La lista sin sus primeros n elementos.
; firma: (lista-de a) natural -> (lista-de a)
(define (sin-los-primeros lista n)
  (if (= n 0)
      lista
      (sin-los-primeros (cdr lista) (- n 1))))

; firma: (lista-de numero) -> (arbol-de numero)
(define (lista-ordenada->abb lista)
  (if (null? lista)
      arbol-vacio
      (let ((medio (quotient (length lista) 2)))
        (crea-arbol (list-ref lista medio)
                    (lista-ordenada->abb (primeros lista medio))
                    (lista-ordenada->abb (sin-los-primeros lista (+ medio 1)))))))

; firma: (arbol-de numero) -> (arbol-de numero)
(define (abb-de-altura-minima a)
  (lista-ordenada->abb (inorden a)))
;;; alternativa en-un-recorrido
(define arbol-vacio '())

; firma: (arbol-de a) -> booleano
(define (arbol-vacio? a)
  (null? a))

; firma: a (arbol-de a) (arbol-de a) -> (arbol-de a)
(define (crea-arbol r i d)
  (list r i d))

; firma: a -> (arbol-de a)
(define (crea-hoja x)
  (crea-arbol x arbol-vacio arbol-vacio))

; firma: (arbol-de a) -> a
(define (arbol-raiz a)
  (car a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-izq a)
  (cadr a))

; firma: (arbol-de a) -> (arbol-de a)
(define (arbol-der a)
  (caddr a))

; firma: (arbol-de a) -> (lista-de a)
(define (inorden a)
  (if (arbol-vacio? a)
      '()
      (append (inorden (arbol-izq a))
              (cons (arbol-raiz a)
                    (inorden (arbol-der a))))))

; El par (arbol . resto): el árbol de los primeros n elementos de la
; lista, y los elementos que quedan después de ellos. Cada elemento se
; mira una sola vez: no hace falta contar ni cortar la lista.
; firma: (lista-de numero) natural -> par
(define (arbol-y-resto lista n)
  (if (= n 0)
      (cons arbol-vacio lista)
      (let* ((cantidad-izq (quotient n 2))
             (izq (arbol-y-resto lista cantidad-izq))
             (desde-la-raiz (cdr izq))
             (der (arbol-y-resto (cdr desde-la-raiz) (- n cantidad-izq 1))))
        (cons (crea-arbol (car desde-la-raiz) (car izq) (car der))
              (cdr der)))))

; firma: (lista-de numero) -> (arbol-de numero)
(define (lista-ordenada->abb lista)
  (car (arbol-y-resto lista (length lista))))

; firma: (arbol-de numero) -> (arbol-de numero)
(define (abb-de-altura-minima a)
  (lista-ordenada->abb (inorden a)))
;;; pruebas
; firma: (arbol-de a) -> entero
(define (altura a)
  (if (arbol-vacio? a)
      -1
      (+ 1 (max (altura (arbol-izq a)) (altura (arbol-der a))))))
(define (cadena)
  (crea-arbol 1 arbol-vacio
   (crea-arbol 2 arbol-vacio
    (crea-arbol 3 arbol-vacio
     (crea-arbol 4 arbol-vacio
      (crea-arbol 5 arbol-vacio
       (crea-arbol 6 arbol-vacio (crea-hoja 7))))))))
(probar "A: tres elementos"
        (lista-ordenada->abb '(1 2 3))
        (crea-arbol 2 (crea-hoja 1) (crea-hoja 3)))
(probar "A: con cuatro, el medio es el de la posición 2"
        (lista-ordenada->abb '(10 20 30 40))
        (crea-arbol 30 (crea-arbol 20 (crea-hoja 10) arbol-vacio) (crea-hoja 40)))
(probar "A: la lista vacía" (lista-ordenada->abb '()) arbol-vacio)
(probar "A: un elemento" (lista-ordenada->abb '(5)) (crea-hoja 5))
(probar "A: siete elementos dan un árbol lleno"
        (lista-ordenada->abb '(1 2 3 4 5 6 7))
        (crea-arbol 4
                    (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
                    (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
(probar "A: con diez elementos, altura 3 y el mismo inorden"
        (let ((a (lista-ordenada->abb '(2 4 6 8 10 12 14 16 18 20))))
          (list (altura a) (inorden a)))
        '(3 (2 4 6 8 10 12 14 16 18 20)))
(probar "B: una cadena de siete, reacomodada"
        (abb-de-altura-minima (cadena))
        (crea-arbol 4
                    (crea-arbol 2 (crea-hoja 1) (crea-hoja 3))
                    (crea-arbol 6 (crea-hoja 5) (crea-hoja 7))))
(probar "B: el árbol vacío" (abb-de-altura-minima arbol-vacio) arbol-vacio)
(define arbol-vacio 'nil)
(define (arbol-vacio? a)
  (eq? a 'nil))
(probar "con nil: A, cuatro elementos"
        (lista-ordenada->abb '(10 20 30 40))
        '(30 (20 (10 nil nil) nil) (40 nil nil)))
(probar "con nil: B, una cadena"
        (altura (abb-de-altura-minima (cadena)))
        2)
