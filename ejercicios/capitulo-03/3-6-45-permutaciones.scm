; fuentes: USM-T4-9, HtDP2e-ej-212, HtDP2e-ej-213, HtDP2e-ej-214, HtDP2e-mp-12.3, HtDP2e-ej-259
;;; propuesto
; Una palabra es una lista de letras (símbolos).
; insertado-en-todas-las-posiciones: las palabras que salen de poner x en
; cada lugar de la palabra p, del primero al último.
; insertado-en-cada-palabra: lo mismo para cada palabra de una lista, todo
; en una sola lista.
; permutaciones: todos los reordenamientos de una lista.
; anagramas-en: las permutaciones de una palabra que están en el
; diccionario.
; antepuesto-a-cada-una (3-3-08), concatenada y pertenece? ya están
; escritas.
; (insertado-en-todas-las-posiciones 'a '(b c)) ; ⇒ ((a b c) (b a c) (b c a))
; (permutaciones '(1 2)) ; ⇒ ((1 2) (2 1))

(define diccionario
  '((a m o r) (m o r a) (r a m o) (r o m a) (o m b u) (a r o m a)))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (insertado-en-todas-las-posiciones x p)
  ...)

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (insertado-en-cada-palabra x palabras)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  ...)

; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (anagramas-en palabra dic)
  ...)
;;; solucion
(define diccionario
  '((a m o r) (m o r a) (r a m o) (r o m a) (o m b u) (a r o m a)))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; x va delante de toda la palabra, o detrás de su primera letra, en
; alguna de las posiciones del resto.
; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (insertado-en-todas-las-posiciones x p)
  (if (null? p)
      (list (list x))
      (cons (cons x p)
            (antepuesto-a-cada-una (car p)
                                   (insertado-en-todas-las-posiciones x (cdr p))))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (insertado-en-cada-palabra x palabras)
  (if (null? palabras)
      '()
      (concatenada (insertado-en-todas-las-posiciones x (car palabras))
                   (insertado-en-cada-palabra x (cdr palabras)))))

; Las permutaciones de la vacía son una sola: la vacía.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      (list '())
      (insertado-en-cada-palabra (car l) (permutaciones (cdr l)))))

; en-el-diccionario: las palabras de la lista que están en dic.
; firma: (lista-de (lista-de simbolo)) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (en-el-diccionario palabras dic)
  (cond ((null? palabras) '())
        ((pertenece? (car palabras) dic)
         (cons (car palabras) (en-el-diccionario (cdr palabras) dic)))
        (else (en-el-diccionario (cdr palabras) dic))))

; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (anagramas-en palabra dic)
  (en-el-diccionario (permutaciones palabra) dic))
;;; alternativa con-define-interno
; Los auxiliares que solo usa una función, como define internos de esa
; función; las demás, como en la solución.
(define diccionario
  '((a m o r) (m o r a) (r a m o) (r o m a) (o m b u) (a r o m a)))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (insertado-en-todas-las-posiciones x p)
  (if (null? p)
      (list (list x))
      (cons (cons x p)
            (antepuesto-a-cada-una (car p)
                                   (insertado-en-todas-las-posiciones x (cdr p))))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (insertado-en-cada-palabra x palabras)
  (if (null? palabras)
      '()
      (concatenada (insertado-en-todas-las-posiciones x (car palabras))
                   (insertado-en-cada-palabra x (cdr palabras)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      (list '())
      (insertado-en-cada-palabra (car l) (permutaciones (cdr l)))))

; firma: (lista-de simbolo) (lista-de (lista-de simbolo)) -> (lista-de (lista-de simbolo))
(define (anagramas-en palabra dic)
  (define (en-el-diccionario palabras)
    (cond ((null? palabras) '())
          ((pertenece? (car palabras) dic)
           (cons (car palabras) (en-el-diccionario (cdr palabras))))
          (else (en-el-diccionario (cdr palabras)))))
  (en-el-diccionario (permutaciones palabra)))
;;; pruebas
(probar "en todas las posiciones" (insertado-en-todas-las-posiciones 'a '(b c))
        '((a b c) (b a c) (b c a)))
(probar "en la vacía" (insertado-en-todas-las-posiciones 'a '()) '((a)))
(probar "en cada palabra" (insertado-en-cada-palabra 'x '((a) (b)))
        '((x a) (a x) (x b) (b x)))
(probar "reordenamientos de dos letras" (permutaciones '(e r)) '((e r) (r e)))
(probar "de tres" (permutaciones '(a b c))
        '((a b c) (b a c) (b c a) (a c b) (c a b) (c b a)))
(probar "de la vacía" (permutaciones '()) '(()))
(probar "cuántas de cinco" (length (permutaciones '(1 2 3 4 5))) 120)
(probar "anagramas de roma" (anagramas-en '(r o m a) diccionario)
        '((r o m a) (m o r a) (r a m o) (a m o r)))
(probar "sin anagramas" (anagramas-en '(s o l) diccionario) '())
