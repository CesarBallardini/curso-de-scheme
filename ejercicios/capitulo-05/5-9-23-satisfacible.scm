; fuentes: CS3-sp94-f-P8
;;; propuesto
; Una fórmula lógica de n variables es una función de n argumentos
; booleanos, como en el ejercicio 5-5-02. Es satisfacible si alguna
; asignación de valores a sus variables la hace verdadera. Ya están
; escritas no, y, o, asignaciones (del ejercicio 5-5-02), alguno?,
; todos? y filtrar. Escribir:
; A. satisfacible?: si f es verdadera en alguna asignación, con
;    alguno? y apply.
; B. modelos: la lista de éxitos, las asignaciones que hacen verdadera
;    a f, en el orden de asignaciones.
; C. tautologia?: si f es verdadera en todas las asignaciones, sin
;    todos? ni recorrer asignaciones: con satisfacible? y la negación
;    de f.
; D. equivalentes?: si f y g, de n variables cada una, dan lo mismo en
;    cada asignación, también con satisfacible?.
; n va de 0 a 5: a lo sumo 32 asignaciones.
; (satisfacible? 2 (lambda (p q) (y p (no p))))   ; ⇒ #f
; (modelos 2 o)                                   ; ⇒ ((#t #t) (#t #f) (#f #t))

; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; Del ejercicio 5-5-02.
; firma: natural -> (lista-de (lista-de booleano))
(define (asignaciones n)
  (if (= n 0)
      '(())
      (let ((del-resto (asignaciones (- n 1))))
        (append (map (lambda (fila) (cons #t fila)) del-resto)
                (map (lambda (fila) (cons #f fila)) del-resto)))))

; De la sección 5.4.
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: natural (booleano ... -> booleano) -> booleano
(define (satisfacible? n f)
  ...)

; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (modelos n f)
  ...)

; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  ...)

; firma: natural (booleano ... -> booleano) (booleano ... -> booleano) -> booleano
(define (equivalentes? n f g)
  ...)
;;; solucion
; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; firma: natural -> (lista-de (lista-de booleano))
(define (asignaciones n)
  (if (= n 0)
      '(())
      (let ((del-resto (asignaciones (- n 1))))
        (append (map (lambda (fila) (cons #t fila)) del-resto)
                (map (lambda (fila) (cons #f fila)) del-resto)))))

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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Generar las asignaciones y preguntar si alguna pasa: apply pasa la
; asignación como los n argumentos de f.
; firma: natural (booleano ... -> booleano) -> booleano
(define (satisfacible? n f)
  (alguno? (lambda (asignacion) (apply f asignacion))
           (asignaciones n)))

; La misma prueba, con filtrar: todas las que pasan.
; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (modelos n f)
  (filtrar (lambda (asignacion) (apply f asignacion))
           (asignaciones n)))

; f es verdadera en todas si su negación no lo es en ninguna. La
; negación recibe sus argumentos como lista, con el parámetro con punto
; de la sección 1.5, y se los pasa a f con apply.
; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  (not (satisfacible? n (lambda valores (no (apply f valores))))))

; f y g son equivalentes si ninguna asignación les da valores distintos.
; firma: natural (booleano ... -> booleano) (booleano ... -> booleano) -> booleano
(define (equivalentes? n f g)
  (not (satisfacible? n (lambda valores
                          (not (eq? (apply f valores) (apply g valores)))))))
;;; alternativa con-modelos
; satisfacible? es «la lista de éxitos no es vacía», y tautologia?,
; «todas las asignaciones son modelos».
; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; firma: natural -> (lista-de (lista-de booleano))
(define (asignaciones n)
  (if (= n 0)
      '(())
      (let ((del-resto (asignaciones (- n 1))))
        (append (map (lambda (fila) (cons #t fila)) del-resto)
                (map (lambda (fila) (cons #f fila)) del-resto)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (modelos n f)
  (filtrar (lambda (asignacion) (apply f asignacion))
           (asignaciones n)))

; firma: natural (booleano ... -> booleano) -> booleano
(define (satisfacible? n f)
  (not (null? (modelos n f))))

; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  (= (length (modelos n f)) (expt 2 n)))

; firma: natural (booleano ... -> booleano) (booleano ... -> booleano) -> booleano
(define (equivalentes? n f g)
  (null? (modelos n (lambda valores
                      (not (eq? (apply f valores) (apply g valores)))))))
;;; alternativa fijando-la-primera
; Sin la lista de asignaciones: f es satisfacible si lo es con la
; primera variable en #t o con la primera en #f. Fijar la primera deja
; una función de n - 1 variables, como en la alternativa del mismo
; nombre del ejercicio 5-5-02. El or deja de buscar con el primer éxito.
; firma: booleano -> booleano
(define (no p)
  (not p))

; firma: booleano booleano -> booleano
(define (y p q)
  (and p q))

; firma: booleano booleano -> booleano
(define (o p q)
  (or p q))

; firma: (booleano ... -> booleano) booleano -> (booleano ... -> booleano)
(define (fijada f v)
  (lambda resto (apply f v resto)))

; firma: natural (booleano ... -> booleano) -> booleano
(define (satisfacible? n f)
  (if (= n 0)
      (f)
      (or (satisfacible? (- n 1) (fijada f #t))
          (satisfacible? (- n 1) (fijada f #f)))))

; Los modelos con la primera en #t, cada uno con #t adelante, y después
; los de la primera en #f.
; firma: natural (booleano ... -> booleano) -> (lista-de (lista-de booleano))
(define (modelos n f)
  (if (= n 0)
      (if (f) '(()) '())
      (append (map (lambda (m) (cons #t m)) (modelos (- n 1) (fijada f #t)))
              (map (lambda (m) (cons #f m)) (modelos (- n 1) (fijada f #f))))))

; firma: natural (booleano ... -> booleano) -> booleano
(define (tautologia? n f)
  (not (satisfacible? n (lambda valores (no (apply f valores))))))

; firma: natural (booleano ... -> booleano) (booleano ... -> booleano) -> booleano
(define (equivalentes? n f g)
  (not (satisfacible? n (lambda valores
                          (not (eq? (apply f valores) (apply g valores)))))))
;;; pruebas
(probar "satisfacible: una contradicción no"
        (satisfacible? 2 (lambda (p q) (and p (not p))))
        #f)
(probar "satisfacible: con una sola asignación que sirve"
        (satisfacible? 3 (lambda (a b c) (and (or a b) (not a) (not c))))
        #t)
(probar "satisfacible: sin variables, la constante"
        (list (satisfacible? 0 (lambda () #t)) (satisfacible? 0 (lambda () #f)))
        '(#t #f))
(probar "satisfacible: la única asignación es la última"
        (satisfacible? 4 (lambda (a b c d) (not (or a (or b (or c d))))))
        #t)
(probar "modelos: los de o"
        (modelos 2 (lambda (p q) (or p q)))
        '((#t #t) (#t #f) (#f #t)))
(probar "modelos: uno solo"
        (modelos 3 (lambda (a b c) (and (or a b) (not a) (not c))))
        '((#f #t #f)))
(probar "modelos: ninguno"
        (modelos 2 (lambda (p q) (and p (not p))))
        '())
(probar "modelos: exactamente una de cuatro"
        (modelos 4 (lambda vs
                     (= 1 (apply + (map (lambda (v) (if v 1 0)) vs)))))
        '((#t #f #f #f) (#f #t #f #f) (#f #f #t #f) (#f #f #f #t)))
(probar "modelos: alguna de cinco, 31 de 32"
        (length (modelos 5 (lambda (a b c d e) (or a b c d e))))
        31)
(probar "tautología: tercero excluido" (tautologia? 1 (lambda (p) (or p (not p)))) #t)
(probar "tautología: no lo es" (tautologia? 1 (lambda (p) (not p))) #f)
(probar "tautología: p o no (p y q)"
        (tautologia? 2 (lambda (p q) (or p (not (and p q)))))
        #t)
(probar "tautología: falla solo en una de 16"
        (tautologia? 4 (lambda (a b c d) (or a b c (not d))))
        #f)
(probar "tautología: sin variables" (tautologia? 0 (lambda () #t)) #t)
(probar "equivalentes: De Morgan"
        (equivalentes? 2
                       (lambda (p q) (not (and p q)))
                       (lambda (p q) (or (not p) (not q))))
        #t)
(probar "equivalentes: la versión equivocada de De Morgan"
        (equivalentes? 2
                       (lambda (p q) (not (and p q)))
                       (lambda (p q) (and (not p) (not q))))
        #f)
(probar "equivalentes: distributiva"
        (equivalentes? 3
                       (lambda (a b c) (and a (or b c)))
                       (lambda (a b c) (or (and a b) (and a c))))
        #t)
(probar "equivalentes: implicación y su recíproca no"
        (equivalentes? 2
                       (lambda (p q) (or (not p) q))
                       (lambda (p q) (or (not q) p)))
        #f)
