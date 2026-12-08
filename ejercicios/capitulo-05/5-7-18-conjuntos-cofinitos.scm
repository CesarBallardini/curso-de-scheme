; fuentes: ML-7.7
;;; propuesto
; Un conjunto finito o cofinito es un par (etiqueta . lista):
; - (finito . l): los elementos de l, y ningún otro;
; - (cofinito . l): todos los valores, salvo los de l.
; l no tiene repetidos. Se supone que hay infinitos valores posibles.
; Escribir, sin salir de la barrera:
; - pertenece? x c y complemento c;
; - union a b e interseccion a b, finitos o cofinitos;
; - lista-de-elementos c: los elementos de un finito, y #f para un
;   cofinito;
; - mismo-conjunto? a b: si a y b tienen los mismos elementos.
; (pertenece? 7 (crea-cofinito '(1 2)))                ; ⇒ #t
; (union (crea-finito '(1 2)) (crea-cofinito '(2 3)))  ; le falta el 3

; Las operaciones de listas sin repetidos de la sección 3.8, con
; nombres que no chocan con los de los conjuntos.
; firma: a (lista-de a) -> booleano
(define (en-lista? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (en-lista? x (cdr l)))))

; Los elementos de a que están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (cons (car a) (interseccion-de-listas (cdr a) b)))
        (else (interseccion-de-listas (cdr a) b))))

; Los elementos de a que no están en b, delante de b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-de-listas a b)
  (cond ((null? a) b)
        ((en-lista? (car a) b) (union-de-listas (cdr a) b))
        (else (cons (car a) (union-de-listas (cdr a) b)))))

; Los elementos de a que no están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (diferencia-de-listas (cdr a) b))
        (else (cons (car a) (diferencia-de-listas (cdr a) b)))))

; Si dos listas tienen los mismos elementos, en cualquier orden: a ninguna
; le sobra nada respecto de la otra.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (listas-iguales? a b)
  (and (null? (diferencia-de-listas a b))
       (null? (diferencia-de-listas b a))))

; La barrera: un conjunto finito o cofinito es (etiqueta . lista).
; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-finito l)
  (cons 'finito l))

; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-cofinito l)
  (cons 'cofinito l))

; firma: (finito-o-cofinito a) -> booleano
(define (finito? c)
  (eq? (car c) 'finito))

; firma: (finito-o-cofinito a) -> booleano
(define (cofinito? c)
  (eq? (car c) 'cofinito))

; La lista guardada: los elementos de un finito, o los que le faltan a un
; cofinito.
; firma: (finito-o-cofinito a) -> (conjunto-de a)
(define (guardados c)
  (cdr c))

; firma: a (finito-o-cofinito a) -> booleano
(define (pertenece? x c)
  ...)

; firma: (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (complemento c)
  ...)

; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (union a b)
  ...)

; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (interseccion a b)
  ...)

; firma: (finito-o-cofinito a) -> (o-falso (conjunto-de a))
(define (lista-de-elementos c)
  ...)

; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> booleano
(define (mismo-conjunto? a b)
  ...)
;;; solucion
; Las operaciones de listas sin repetidos de la sección 3.8, con
; nombres que no chocan con los de los conjuntos.
; firma: a (lista-de a) -> booleano
(define (en-lista? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (en-lista? x (cdr l)))))

; Los elementos de a que están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (cons (car a) (interseccion-de-listas (cdr a) b)))
        (else (interseccion-de-listas (cdr a) b))))

; Los elementos de a que no están en b, delante de b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-de-listas a b)
  (cond ((null? a) b)
        ((en-lista? (car a) b) (union-de-listas (cdr a) b))
        (else (cons (car a) (union-de-listas (cdr a) b)))))

; Los elementos de a que no están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (diferencia-de-listas (cdr a) b))
        (else (cons (car a) (diferencia-de-listas (cdr a) b)))))

; Si dos listas tienen los mismos elementos, en cualquier orden: a ninguna
; le sobra nada respecto de la otra.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (listas-iguales? a b)
  (and (null? (diferencia-de-listas a b))
       (null? (diferencia-de-listas b a))))

; La barrera: un conjunto finito o cofinito es (etiqueta . lista).
; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-finito l)
  (cons 'finito l))

; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-cofinito l)
  (cons 'cofinito l))

; firma: (finito-o-cofinito a) -> booleano
(define (finito? c)
  (eq? (car c) 'finito))

; firma: (finito-o-cofinito a) -> booleano
(define (cofinito? c)
  (eq? (car c) 'cofinito))

; La lista guardada: los elementos de un finito, o los que le faltan a un
; cofinito.
; firma: (finito-o-cofinito a) -> (conjunto-de a)
(define (guardados c)
  (cdr c))

; En un finito, x está si está en la lista; en un cofinito, si no está.
; firma: a (finito-o-cofinito a) -> booleano
(define (pertenece? x c)
  (if (finito? c)
      (en-lista? x (guardados c))
      (not (en-lista? x (guardados c)))))

; Lo que le falta a uno es lo que tiene el otro: la misma lista, con la
; otra etiqueta.
; firma: (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (complemento c)
  (if (finito? c)
      (crea-cofinito (guardados c))
      (crea-finito (guardados c))))

; Con un cofinito en la unión, el resultado es cofinito: le faltan los
; que les faltan a los dos.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (union a b)
  (let ((la (guardados a))
        (lb (guardados b)))
    (cond ((and (finito? a) (finito? b))
           (crea-finito (union-de-listas la lb)))
          ((finito? a) (crea-cofinito (diferencia-de-listas lb la)))
          ((finito? b) (crea-cofinito (diferencia-de-listas la lb)))
          (else (crea-cofinito (interseccion-de-listas la lb))))))

; Con un finito en la intersección, el resultado es finito: sus elementos
; que el otro tiene.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (interseccion a b)
  (let ((la (guardados a))
        (lb (guardados b)))
    (cond ((and (finito? a) (finito? b))
           (crea-finito (interseccion-de-listas la lb)))
          ((finito? a) (crea-finito (diferencia-de-listas la lb)))
          ((finito? b) (crea-finito (diferencia-de-listas lb la)))
          (else (crea-cofinito (union-de-listas la lb))))))

; Un cofinito tiene infinitos elementos: la respuesta convenida es #f.
; firma: (finito-o-cofinito a) -> (o-falso (conjunto-de a))
(define (lista-de-elementos c)
  (if (finito? c)
      (guardados c)
      #f))

; Con infinitos valores posibles, un finito nunca es igual a un cofinito.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> booleano
(define (mismo-conjunto? a b)
  (and (or (and (finito? a) (finito? b))
           (and (cofinito? a) (cofinito? b)))
       (listas-iguales? (guardados a) (guardados b))))
;;; alternativa de-morgan
; Las operaciones de listas sin repetidos de la sección 3.8, con
; nombres que no chocan con los de los conjuntos.
; firma: a (lista-de a) -> booleano
(define (en-lista? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (en-lista? x (cdr l)))))

; Los elementos de a que están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (cons (car a) (interseccion-de-listas (cdr a) b)))
        (else (interseccion-de-listas (cdr a) b))))

; Los elementos de a que no están en b, delante de b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-de-listas a b)
  (cond ((null? a) b)
        ((en-lista? (car a) b) (union-de-listas (cdr a) b))
        (else (cons (car a) (union-de-listas (cdr a) b)))))

; Los elementos de a que no están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (diferencia-de-listas (cdr a) b))
        (else (cons (car a) (diferencia-de-listas (cdr a) b)))))

; Si dos listas tienen los mismos elementos, en cualquier orden: a ninguna
; le sobra nada respecto de la otra.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (listas-iguales? a b)
  (and (null? (diferencia-de-listas a b))
       (null? (diferencia-de-listas b a))))

; La barrera: un conjunto finito o cofinito es (etiqueta . lista).
; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-finito l)
  (cons 'finito l))

; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-cofinito l)
  (cons 'cofinito l))

; firma: (finito-o-cofinito a) -> booleano
(define (finito? c)
  (eq? (car c) 'finito))

; firma: (finito-o-cofinito a) -> booleano
(define (cofinito? c)
  (eq? (car c) 'cofinito))

; La lista guardada: los elementos de un finito, o los que le faltan a un
; cofinito.
; firma: (finito-o-cofinito a) -> (conjunto-de a)
(define (guardados c)
  (cdr c))

; firma: a -> a
(define (identidad x)
  x)

; La etiqueta elige qué se hace con la respuesta de la lista: dejarla
; como está o negarla.
; firma: a (finito-o-cofinito a) -> booleano
(define (pertenece? x c)
  ((if (finito? c) identidad not)
   (en-lista? x (guardados c))))

; Lo que le falta a uno es lo que tiene el otro: la misma lista, con la
; otra etiqueta.
; firma: (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (complemento c)
  (if (finito? c)
      (crea-cofinito (guardados c))
      (crea-finito (guardados c))))

; Con un cofinito en la unión, el resultado es cofinito: le faltan los
; que les faltan a los dos.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (union a b)
  (let ((la (guardados a))
        (lb (guardados b)))
    (cond ((and (finito? a) (finito? b))
           (crea-finito (union-de-listas la lb)))
          ((finito? a) (crea-cofinito (diferencia-de-listas lb la)))
          ((finito? b) (crea-cofinito (diferencia-de-listas la lb)))
          (else (crea-cofinito (interseccion-de-listas la lb))))))

; De Morgan: lo que está en a y en b es lo que no está fuera de a ni
; fuera de b. Los cuatro casos los resuelven union y complemento.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (interseccion a b)
  (complemento (union (complemento a) (complemento b))))

; Un cofinito tiene infinitos elementos: la respuesta convenida es #f.
; firma: (finito-o-cofinito a) -> (o-falso (conjunto-de a))
(define (lista-de-elementos c)
  (if (finito? c)
      (guardados c)
      #f))

; Con infinitos valores posibles, un finito nunca es igual a un cofinito.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> booleano
(define (mismo-conjunto? a b)
  (and (or (and (finito? a) (finito? b))
           (and (cofinito? a) (cofinito? b)))
       (listas-iguales? (guardados a) (guardados b))))
;;; alternativa simetrica
; Las operaciones de listas sin repetidos de la sección 3.8, con
; nombres que no chocan con los de los conjuntos.
; firma: a (lista-de a) -> booleano
(define (en-lista? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (en-lista? x (cdr l)))))

; Los elementos de a que están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (cons (car a) (interseccion-de-listas (cdr a) b)))
        (else (interseccion-de-listas (cdr a) b))))

; Los elementos de a que no están en b, delante de b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-de-listas a b)
  (cond ((null? a) b)
        ((en-lista? (car a) b) (union-de-listas (cdr a) b))
        (else (cons (car a) (union-de-listas (cdr a) b)))))

; Los elementos de a que no están en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-de-listas a b)
  (cond ((null? a) '())
        ((en-lista? (car a) b) (diferencia-de-listas (cdr a) b))
        (else (cons (car a) (diferencia-de-listas (cdr a) b)))))

; Si dos listas tienen los mismos elementos, en cualquier orden: a ninguna
; le sobra nada respecto de la otra.
; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (listas-iguales? a b)
  (and (null? (diferencia-de-listas a b))
       (null? (diferencia-de-listas b a))))

; La barrera: un conjunto finito o cofinito es (etiqueta . lista).
; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-finito l)
  (cons 'finito l))

; firma: (conjunto-de a) -> (finito-o-cofinito a)
(define (crea-cofinito l)
  (cons 'cofinito l))

; firma: (finito-o-cofinito a) -> booleano
(define (finito? c)
  (eq? (car c) 'finito))

; firma: (finito-o-cofinito a) -> booleano
(define (cofinito? c)
  (eq? (car c) 'cofinito))

; La lista guardada: los elementos de un finito, o los que le faltan a un
; cofinito.
; firma: (finito-o-cofinito a) -> (conjunto-de a)
(define (guardados c)
  (cdr c))

; En un finito, x está si está en la lista; en un cofinito, si no está.
; firma: a (finito-o-cofinito a) -> booleano
(define (pertenece? x c)
  (if (finito? c)
      (en-lista? x (guardados c))
      (not (en-lista? x (guardados c)))))

; Lo que le falta a uno es lo que tiene el otro: la misma lista, con la
; otra etiqueta.
; firma: (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (complemento c)
  (if (finito? c)
      (crea-cofinito (guardados c))
      (crea-finito (guardados c))))

; El caso de un cofinito con un finito se da vuelta: la unión no depende
; del orden, y quedan tres casos.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (union a b)
  (cond ((and (cofinito? a) (finito? b)) (union b a))
        ((and (finito? a) (finito? b))
         (crea-finito (union-de-listas (guardados a) (guardados b))))
        ((finito? a)
         (crea-cofinito (diferencia-de-listas (guardados b) (guardados a))))
        (else
         (crea-cofinito (interseccion-de-listas (guardados a) (guardados b))))))

; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> (finito-o-cofinito a)
(define (interseccion a b)
  (cond ((and (cofinito? a) (finito? b)) (interseccion b a))
        ((and (finito? a) (finito? b))
         (crea-finito (interseccion-de-listas (guardados a) (guardados b))))
        ((finito? a)
         (crea-finito (diferencia-de-listas (guardados a) (guardados b))))
        (else
         (crea-cofinito (union-de-listas (guardados a) (guardados b))))))

; Un cofinito tiene infinitos elementos: la respuesta convenida es #f.
; firma: (finito-o-cofinito a) -> (o-falso (conjunto-de a))
(define (lista-de-elementos c)
  (if (finito? c)
      (guardados c)
      #f))

; Con infinitos valores posibles, un finito nunca es igual a un cofinito.
; firma: (finito-o-cofinito a) (finito-o-cofinito a) -> booleano
(define (mismo-conjunto? a b)
  (and (or (and (finito? a) (finito? b))
           (and (cofinito? a) (cofinito? b)))
       (listas-iguales? (guardados a) (guardados b))))
;;; pruebas
(define pares-chicos (crea-finito '(2 4 6)))
(define primos-chicos (crea-finito '(2 3 5 7)))
(define sin-1-2 (crea-cofinito '(1 2)))
(define sin-2-3-4 (crea-cofinito '(2 3 4)))
(define (respuestas c)
  (map (lambda (x) (pertenece? x c)) '(1 2 3 4 5 6 7 8)))
(probar "un par en los pares chicos" (pertenece? 4 pares-chicos) #t)
(probar "un impar en los pares chicos" (pertenece? 5 pares-chicos) #f)
(probar "un cofinito tiene lo que no excluye" (pertenece? 5 sin-1-2) #t)
(probar "un cofinito no tiene lo que excluye" (pertenece? 2 sin-1-2) #f)
(probar "con símbolos" (list (pertenece? 'sol (crea-cofinito '(luna)))
                             (pertenece? 'sol (crea-finito '())))
        '(#t #f))
(probar "el complemento de un finito es cofinito"
        (list (cofinito? (complemento pares-chicos)) (respuestas (complemento pares-chicos)))
        '(#t (#t #f #t #f #t #f #t #t)))
(probar "el complemento de un cofinito es finito"
        (list (finito? (complemento sin-1-2)) (sort (lista-de-elementos (complemento sin-1-2)) <))
        '(#t (1 2)))
(probar "el complemento del complemento"
        (list (finito? (complemento (complemento primos-chicos)))
              (sort (guardados (complemento (complemento primos-chicos))) <))
        '(#t (2 3 5 7)))
(probar "unión de dos finitos"
        (list (finito? (union pares-chicos primos-chicos))
              (sort (lista-de-elementos (union pares-chicos primos-chicos)) <))
        '(#t (2 3 4 5 6 7)))
(probar "unión de un finito y un cofinito"
        (list (cofinito? (union pares-chicos sin-2-3-4)) (respuestas (union pares-chicos sin-2-3-4)))
        '(#t (#t #t #f #t #t #t #t #t)))
(probar "unión de un cofinito y un finito"
        (list (cofinito? (union sin-2-3-4 primos-chicos)) (respuestas (union sin-2-3-4 primos-chicos)))
        '(#t (#t #t #t #f #t #t #t #t)))
(probar "unión de dos cofinitos"
        (list (cofinito? (union sin-1-2 sin-2-3-4)) (respuestas (union sin-1-2 sin-2-3-4)))
        '(#t (#t #f #t #t #t #t #t #t)))
(probar "intersección de dos finitos"
        (list (finito? (interseccion pares-chicos primos-chicos))
              (lista-de-elementos (interseccion pares-chicos primos-chicos)))
        '(#t (2)))
(probar "intersección de un finito y un cofinito"
        (list (finito? (interseccion primos-chicos sin-2-3-4))
              (sort (lista-de-elementos (interseccion primos-chicos sin-2-3-4)) <))
        '(#t (5 7)))
(probar "intersección de un cofinito y un finito"
        (list (finito? (interseccion sin-1-2 pares-chicos))
              (sort (lista-de-elementos (interseccion sin-1-2 pares-chicos)) <))
        '(#t (4 6)))
(probar "intersección de dos cofinitos"
        (list (cofinito? (interseccion sin-1-2 sin-2-3-4)) (respuestas (interseccion sin-1-2 sin-2-3-4)))
        '(#t (#f #f #f #f #t #t #t #t)))
(probar "la lista guardada no tiene repetidos"
        (list (length (guardados (interseccion sin-1-2 sin-2-3-4)))
              (length (guardados (union pares-chicos primos-chicos))))
        '(4 6))
(probar "los elementos de un finito"
        (sort (lista-de-elementos primos-chicos) <)
        '(2 3 5 7))
(probar "un cofinito no se lista" (lista-de-elementos sin-1-2) #f)
(probar "el vacío" (lista-de-elementos (crea-finito '())) '())
(probar "el todo no se lista" (lista-de-elementos (complemento (crea-finito '()))) #f)
(probar "dos finitos en otro orden" (mismo-conjunto? (crea-finito '(1 2 3)) (crea-finito '(3 1 2))) #t)
(probar "dos cofinitos en otro orden" (mismo-conjunto? (crea-cofinito '(1 2)) (crea-cofinito '(2 1))) #t)
(probar "un finito y un cofinito con la misma lista"
        (mismo-conjunto? (crea-finito '(1 2)) (crea-cofinito '(1 2)))
        #f)
(probar "a un finito le sobra uno" (mismo-conjunto? (crea-finito '(1 2 3)) (crea-finito '(1 2))) #f)
(probar "a un cofinito le falta uno más" (mismo-conjunto? (crea-cofinito '(1 2)) (crea-cofinito '(1 2 3))) #f)
(probar "dos vacíos" (mismo-conjunto? (crea-finito '()) (crea-finito '())) #t)
(probar "De Morgan"
        (mismo-conjunto? (interseccion sin-1-2 primos-chicos)
                         (complemento (union (complemento sin-1-2) (complemento primos-chicos))))
        #t)
