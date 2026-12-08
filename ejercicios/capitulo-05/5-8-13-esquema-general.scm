; fuentes: HtDP2e-ej-437
;;; propuesto
; A. solucion-generativa recibe cuatro funciones y devuelve la función
;    que resuelve un problema así: si el problema es trivial?, su
;    solución es (resolver problema); si no, se genera un problema más
;    chico con generar, se resuelve, y su solución se combina con el
;    problema original: (combinar problema solucion-del-chico).
; B. Con solucion-generativa, sin recursión:
;    largo, el largo de una lista;
;    negados, la lista con cada número cambiado de signo;
;    en-mayusculas, la lista de caracteres pasados a mayúscula;
;    mcd, el máximo común divisor de a y b por el algoritmo de
;    Euclides (ejemplo 2-6-mcd): el problema es el par (a . b).
; ((solucion-generativa null? (lambda (l) 0) cdr (lambda (l s) (+ 1 s)))
;  '(a b c))                                    ; ⇒ 3
; (negados '(1 -2 3))                           ; ⇒ (-1 2 -3)
; (en-mayusculas '(#\h #\o #\y))                ; ⇒ (#\H #\O #\Y)
; (mcd 48 18)                                   ; ⇒ 6

; firma: (p -> booleano) (p -> s) (p -> p) (p s -> s) -> (p -> s)
(define (solucion-generativa trivial? resolver generar combinar)
  ...)

; firma: (lista-de a) -> natural
(define largo
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define negados
  ...)

; firma: (lista-de caracter) -> (lista-de caracter)
(define en-mayusculas
  ...)

; firma: natural natural -> natural
(define (mcd a b)
  ...)
;;; solucion
; El esquema: el define interno nombra la función que se devuelve, para
; que pueda llamarse con el problema generado.
; firma: (p -> booleano) (p -> s) (p -> p) (p s -> s) -> (p -> s)
(define (solucion-generativa trivial? resolver generar combinar)
  (define (resuelto problema)
    (if (trivial? problema)
        (resolver problema)
        (combinar problema (resuelto (generar problema)))))
  resuelto)

; firma: (lista-de a) -> natural
(define largo
  (solucion-generativa null?
                       (lambda (l) 0)
                       cdr
                       (lambda (l s) (+ 1 s))))

; firma: (lista-de numero) -> (lista-de numero)
(define negados
  (solucion-generativa null?
                       (lambda (l) '())
                       cdr
                       (lambda (l s) (cons (- (car l)) s))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define en-mayusculas
  (solucion-generativa null?
                       (lambda (l) '())
                       cdr
                       (lambda (l s) (cons (char-upcase (car l)) s))))

; El problema chico de Euclides es otro par, (b . resto de a entre b),
; y su solución ya es la del problema: combinar la devuelve sin tocarla.
; firma: natural natural -> natural
(define (mcd a b)
  ((solucion-generativa (lambda (par) (= (cdr par) 0))
                        car
                        (lambda (par) (cons (cdr par) (remainder (car par) (cdr par))))
                        (lambda (par s) s))
   (cons a b)))
;;; alternativa recursivas
; Primero de primer orden: cada función con su propia recursión, todas
; con la misma forma. solucion-generativa saca esa forma afuera.
; firma: (p -> booleano) (p -> s) (p -> p) (p s -> s) -> (p -> s)
(define (solucion-generativa trivial? resolver generar combinar)
  (define (resuelto problema)
    (if (trivial? problema)
        (resolver problema)
        (combinar problema (resuelto (generar problema)))))
  resuelto)

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (negados l)
  (if (null? l)
      '()
      (cons (- (car l)) (negados (cdr l)))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (en-mayusculas l)
  (if (null? l)
      '()
      (cons (char-upcase (car l)) (en-mayusculas (cdr l)))))

; firma: natural natural -> natural
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))
;;; alternativa con-condicional
; El esquema como ecuación, igual que el mapeo del ejemplo
; 5-8-map-como-ecuacion: la lambda demora la llamada al funcional.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: (p -> booleano) (p -> s) (p -> p) (p s -> s) -> (p -> s)
(define (solucion-generativa trivial? resolver generar combinar)
  (condicional trivial?
               resolver
               (lambda (problema)
                 (combinar problema
                           ((solucion-generativa trivial? resolver generar combinar)
                            (generar problema))))))

; firma: (lista-de a) -> natural
(define largo
  (solucion-generativa null? (lambda (l) 0) cdr (lambda (l s) (+ 1 s))))

; firma: (lista-de numero) -> (lista-de numero)
(define negados
  (solucion-generativa null? (lambda (l) '()) cdr (lambda (l s) (cons (- (car l)) s))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define en-mayusculas
  (solucion-generativa null?
                       (lambda (l) '())
                       cdr
                       (lambda (l s) (cons (char-upcase (car l)) s))))

; firma: natural natural -> natural
(define (mcd a b)
  ((solucion-generativa (lambda (par) (= (cdr par) 0))
                        car
                        (lambda (par) (cons (cdr par) (remainder (car par) (cdr par))))
                        (lambda (par s) s))
   (cons a b)))
;;; pruebas
(probar "el esquema da el largo"
        ((solucion-generativa null? (lambda (l) 0) cdr (lambda (l s) (+ 1 s))) '(a b c))
        3)
(probar "el esquema da la suma"
        ((solucion-generativa null? (lambda (l) 0) cdr (lambda (l s) (+ (car l) s)))
         '(4 5 6))
        15)
(probar "el esquema con naturales: el factorial"
        ((solucion-generativa zero? (lambda (n) 1) (lambda (n) (- n 1)) *) 5)
        120)
(probar "el esquema con un problema trivial de entrada"
        ((solucion-generativa (lambda (n) (< n 10)) (lambda (n) (list n))
                              (lambda (n) (quotient n 10))
                              (lambda (n s) (cons (remainder n 10) s)))
         7)
        '(7))
(probar "el esquema: las cifras de un número, de la última a la primera"
        ((solucion-generativa (lambda (n) (< n 10)) (lambda (n) (list n))
                              (lambda (n) (quotient n 10))
                              (lambda (n s) (cons (remainder n 10) s)))
         2026)
        '(6 2 0 2))
(probar "dos esquemas a la vez"
        (let ((f (solucion-generativa null? (lambda (l) 0) cdr (lambda (l s) (+ 1 s))))
              (g (solucion-generativa null? (lambda (l) 'fin) cdr (lambda (l s) (list (car l) s)))))
          (list (f '(x y)) (g '(x y)) (f '())))
        '(2 (x (y fin)) 0))
(probar "devuelve un procedimiento"
        (procedure? (solucion-generativa null? car cdr cons))
        #t)
(probar "largo" (largo '(a b c d e)) 5)
(probar "largo de la vacía" (largo '()) 0)
(probar "largo de una lista de listas" (largo '((1 2) () (3))) 3)
(probar "negados" (negados '(1 -2 3)) '(-1 2 -3))
(probar "negados de la vacía" (negados '()) '())
(probar "negados con racionales" (negados '(1/2 0 -7)) '(-1/2 0 7))
(probar "en-mayusculas" (en-mayusculas '(#\h #\o #\y)) '(#\H #\O #\Y))
(probar "en-mayusculas deja lo que no es minúscula"
        (en-mayusculas (string->list "Ruta 9"))
        (string->list "RUTA 9"))
(probar "en-mayusculas de la vacía" (en-mayusculas '()) '())
(probar "mcd" (mcd 48 18) 6)
(probar "mcd con el menor primero" (mcd 18 48) 6)
(probar "mcd de coprimos" (mcd 35 64) 1)
(probar "mcd con cero" (mcd 9 0) 9)
(probar-error "negados de algo que no es número" (negados '(1 a)))
