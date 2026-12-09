; fuentes: PY-sp18-lab13.permutations, HtDP2e-ej-477, HtDP1e-ext-7, SICP-ej-mapeos-anidados
;;; propuesto
; permutaciones: todos los reordenamientos de una lista. Para cada
; elemento x de la lista, las permutaciones que empiezan con x son x
; delante de cada permutación de la lista sin x. Escribirla con
; mapeo-aplanado y sin-primero, que ya están escritas. El orden de las
; permutaciones en el resultado no importa.
; (permutaciones '(a b)) ; ⇒ ((a b) (b a))
; (length (permutaciones '(a b c d))) ; ⇒ 24

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 3.2: l sin la primera aparición de x.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  ...)
;;; solucion
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; La vacía tiene una sola permutación, la vacía. Si no, cada x de l va
; adelante de cada permutación del resto, y mapeo-aplanado junta las
; listas de todos los x en una sola.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))
;;; alternativa con-antepuesto
; El map de adentro es antepuesto-a-cada-una, del ejemplo
; 5-2-combinaciones.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (antepuesto-a-cada-una x (permutaciones (sin-primero x l))))
                      l)))
;;; alternativa por-insercion
; La otra manera, la del ejercicio 3-6-45: el primero se inserta en cada
; lugar de cada permutación del resto. mapeo-aplanado reemplaza a
; insertado-en-cada-palabra.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: a (lista-de a) -> (lista-de (lista-de a))
(define (insertado-en-todas-las-posiciones x p)
  (if (null? p)
      (list (list x))
      (cons (cons x p)
            (map (lambda (q) (cons (car p) q))
                 (insertado-en-todas-las-posiciones x (cdr p))))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (p) (insertado-en-todas-las-posiciones (car l) p))
                      (permutaciones (cdr l)))))
;;; pruebas
(probar "la vacía tiene una" (permutaciones '()) '(()))
(probar "de un elemento" (permutaciones '(sol)) '((sol)))
(probar "de dos, en cualquier orden"
        (let ((ps (permutaciones '(x y))))
          (list (length ps) (if (member '(x y) ps) #t #f) (if (member '(y x) ps) #t #f)))
        '(2 #t #t))
(probar "de tres: las seis, en cualquier orden"
        (let ((ps (permutaciones '(1 2 3)))
              (esperadas '((1 2 3) (1 3 2) (2 1 3) (2 3 1) (3 1 2) (3 2 1))))
          (list (length ps)
                (apply + (map (lambda (p) (if (member p ps) 1 0)) esperadas))))
        '(6 6))
(probar "de cinco son 120" (length (permutaciones '(a b c d e))) 120)
(probar "cada una tiene los mismos elementos"
        (map (lambda (p) (list (length p) (apply + p))) (permutaciones '(10 20 3)))
        '((3 33) (3 33) (3 33) (3 33) (3 33) (3 33)))
(probar "reordenar las letras de una palabra"
        (let ((ps (map list->string (permutaciones (string->list "mar")))))
          (list (length ps)
                (apply + (map (lambda (s) (if (member s ps) 1 0))
                              '("mar" "mra" "amr" "arm" "rma" "ram")))))
        '(6 6))
(probar "de cuatro, sin repetidas"
        (let ((ps (permutaciones '(a b c d))))
          (let contar ((resto ps) (distintas 0))
            (cond ((null? resto) (list (length ps) distintas))
                  ((member (car resto) (cdr resto)) (contar (cdr resto) distintas))
                  (else (contar (cdr resto) (+ distintas 1))))))
        '(24 24))
