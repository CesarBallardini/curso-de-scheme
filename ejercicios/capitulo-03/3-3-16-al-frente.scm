; fuentes: UA-P04-E3a
;;; propuesto
; llevado-al-frente: la lista l con la primera aparición de x llevada al
; principio, y los demás elementos en el orden en que estaban. Si x no está,
; l queda igual. pertenece? y sin-primero, de la sección 3.2, ya están
; escritas.
; (llevado-al-frente 'c '(a b c d c)) ; ⇒ (c a b d c)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: a (lista-de a) -> (lista-de a)
(define (llevado-al-frente x l)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: a (lista-de a) -> (lista-de a)
(define (llevado-al-frente x l)
  (if (pertenece? x l)
      (cons x (sin-primero x l))
      l))
;;; alternativa una-pasada
; Si x está en el resto, la llamada recursiva lo devuelve adelante: se lo
; deja adelante y se pone el primero detrás de él.
; firma: a (lista-de a) -> (lista-de a)
(define (llevado-al-frente x l)
  (cond ((null? l) '())
        ((equal? (car l) x) l)
        (else (let ((resto (llevado-al-frente x (cdr l))))
                (if (and (pair? resto) (equal? (car resto) x))
                    (cons x (cons (car l) (cdr resto)))
                    (cons (car l) resto))))))
;;; pruebas
(probar "en el medio" (llevado-al-frente 'c '(a b c d)) '(c a b d))
(probar "solo la primera aparición" (llevado-al-frente 'c '(a b c d c)) '(c a b d c))
(probar "ya está al frente" (llevado-al-frente 'a '(a b c)) '(a b c))
(probar "al final" (llevado-al-frente 'd '(a b c d)) '(d a b c))
(probar "no está" (llevado-al-frente 'z '(a b c)) '(a b c))
(probar "la vacía" (llevado-al-frente 'z '()) '())
(probar "una lista como dato" (llevado-al-frente '(2) '(1 (2) 3)) '((2) 1 3))
(probar "el largo no cambia"
        (length (llevado-al-frente 5 '(1 2 3 4 5 6)))
        6)
