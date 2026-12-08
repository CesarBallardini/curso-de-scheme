; fuentes: FRSF-parcial-1C2024-map-condicional
;;; propuesto
; mapeo-condicional recibe una lista de reglas. Cada regla es un par
; (condicion . funcion). Devuelve una función que recibe una lista y
; transforma cada elemento con la función de la primera regla cuya
; condición cumple; si no cumple ninguna, el elemento queda igual.
; (define reglas (list (cons negative? -)
;                      (cons even? (lambda (n) (quotient n 2)))))
; ((mapeo-condicional reglas) '(-3 8 5 -4 6))  ; ⇒ (3 4 5 4 3)
; ((mapeo-condicional '()) '(1 2))             ; ⇒ (1 2)

; Las piezas de la sección, por si sirven.
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; Del ejercicio 5-4-09: el primer elemento de l que cumple p, o #f.
; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (primero-que-cumple p l)
  (cond ((null? l) #f)
        ((p (car l)) (car l))
        (else (primero-que-cumple p (cdr l)))))

; firma: (lista-de ((a -> booleano) . (a -> a))) -> ((lista-de a) -> (lista-de a))
(define (mapeo-condicional reglas)
  ...)
;;; solucion
; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; transformacion: la función que aplica la primera regla que se cumple.
; Sin reglas, la identidad; si no, una construcción condicional: si se
; cumple la condición de la primera regla, su función; si no, la
; transformación de las demás reglas.
; firma: (lista-de ((a -> booleano) . (a -> a))) -> (a -> a)
(define (transformacion reglas)
  (if (null? reglas)
      identidad
      (condicional (car (car reglas))
                   (cdr (car reglas))
                   (transformacion (cdr reglas)))))

; firma: (lista-de ((a -> booleano) . (a -> a))) -> ((lista-de a) -> (lista-de a))
(define (mapeo-condicional reglas)
  (lambda (l) (map (transformacion reglas) l)))
;;; alternativa con-primero-que-cumple
; Para cada elemento, se busca la primera regla cuya condición cumple.
; Si hay una, se aplica su función; si no, el elemento queda igual.
; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (primero-que-cumple p l)
  (cond ((null? l) #f)
        ((p (car l)) (car l))
        (else (primero-que-cumple p (cdr l)))))

; firma: (lista-de ((a -> booleano) . (a -> a))) a -> a
(define (transformado reglas x)
  (let ((regla (primero-que-cumple (lambda (r) ((car r) x)) reglas)))
    (if regla
        ((cdr regla) x)
        x)))

; firma: (lista-de ((a -> booleano) . (a -> a))) -> ((lista-de a) -> (lista-de a))
(define (mapeo-condicional reglas)
  (lambda (l) (map (lambda (x) (transformado reglas x)) l)))
;;; alternativa con-plegado
; La cadena de condicionales es un plegado por la derecha de las reglas,
; con la identidad para la lista vacía (sección 5.6).
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (lista-de ((a -> booleano) . (a -> a))) -> ((lista-de a) -> (lista-de a))
(define (mapeo-condicional reglas)
  (let ((transformacion
         (plegar-derecha (lambda (regla resto)
                           (condicional (car regla) (cdr regla) resto))
                         identidad
                         reglas)))
    (lambda (l) (map transformacion l))))
;;; pruebas
(define reglas-del-enunciado
  (list (cons negative? -)
        (cons even? (lambda (n) (quotient n 2)))))
(probar "devuelve un procedimiento" (procedure? (mapeo-condicional reglas-del-enunciado)) #t)
(probar "el ejemplo del enunciado"
        ((mapeo-condicional reglas-del-enunciado) '(-3 8 5 -4 6))
        '(3 4 5 4 3))
(probar "la primera regla que se cumple gana: -4 es negativo y par"
        ((mapeo-condicional reglas-del-enunciado) '(-4))
        '(4))
(probar "con las reglas en el otro orden, -4 se divide por 2"
        ((mapeo-condicional (reverse reglas-del-enunciado)) '(-4 -3 8))
        '(-2 3 4))
(probar "sin reglas, todo queda igual" ((mapeo-condicional '()) '(1 2 3)) '(1 2 3))
(probar "la lista vacía" ((mapeo-condicional reglas-del-enunciado) '()) '())
(probar "ninguna regla se cumple"
        ((mapeo-condicional (list (cons zero? (lambda (n) 100)))) '(1 2 3))
        '(1 2 3))
(probar "una sola regla"
        ((mapeo-condicional (list (cons odd? (lambda (n) (* n 10))))) '(1 2 3 4))
        '(10 2 30 4))
(probar "símbolos y cadenas"
        ((mapeo-condicional (list (cons symbol? symbol->string)
                                  (cons number? (lambda (n) (* n n)))))
         '(sol 3 "mar" luna))
        '("sol" 9 "mar" "luna"))
(probar "condiciones con lambda"
        ((mapeo-condicional (list (cons (lambda (x) (> x 100)) (lambda (x) 100))
                                  (cons (lambda (x) (< x 0)) (lambda (x) 0))))
         '(50 150 -7 100))
        '(50 100 0 100))
(probar "dos a la vez, cada una con sus reglas"
        (let ((recortadas (mapeo-condicional (list (cons (lambda (x) (> x 9)) (lambda (x) 9)))))
              (pares-duplicados (mapeo-condicional (list (cons even? (lambda (x) (* 2 x)))))))
          (list (recortadas '(4 12 9)) (pares-duplicados '(4 12 9))))
        '((4 9 9) (8 24 9)))
