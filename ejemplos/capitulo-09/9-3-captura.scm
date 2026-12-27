; fuentes: —
; Reemplazar a ciegas captura. reemplazado pone n en lugar de las
; apariciones libres de x en m con las reglas 1 a 5 de la cátedra, y
; aplica la 5 a toda λ que no liga x, sin mirar si su parámetro está
; libre en n: le falta la regla 6.

; La interfaz de los términos, del ejercicio 6-4-06.
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))

; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; Los conjuntos de la sección 3.8 y libres, de la etapa 9.2.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; reemplazado: las reglas 1 y 2 en una variable, la 3 en una
; aplicación, la 4 en una λ que liga x, y la 5 en cualquier otra λ.
; firma: termino simbolo termino -> termino
(define (reemplazado n x m)
  (cond ((variable? m)
         (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (if (eq? (parametro-de m) x)
             m
             (crea-abstraccion (parametro-de m)
                               (reemplazado n x (cuerpo-de m)))))
        (else (crea-aplicacion (reemplazado n x (operador-de m))
                               (reemplazado n x (operando-de m))))))

; Mientras ninguna λ choque con las libres de n, funciona.
(reemplazado '(f y) 'x 'x)                    ; ⇒ (f y)
(reemplazado '(f y) 'x '(x z))                ; ⇒ ((f y) z)
(reemplazado '(f y) 'x '(λ x (x z)))          ; ⇒ (λ x (x z))
(reemplazado '(f y) 'x '(λ z (x z)))          ; ⇒ (λ z ((f y) z))

; La y de (f y) es libre; adentro de λy queda ligada: la captura.
(reemplazado '(f y) 'x '(λ y (x y)))          ; ⇒ (λ y ((f y) y))

; La prueba que lo delata: [N/x]M tiene que tener las libres de M sin
; x, más las de N si x era libre en M. Aquí falta la y.
; firma: termino simbolo termino -> (conjunto-de simbolo)
(define (libres-esperadas n x m)
  (if (pertenece? x (libres m))
      (union (sin-todos x (libres m)) (libres n))
      (libres m)))

(libres-esperadas '(f y) 'x '(λ y (x y)))     ; ⇒ (f y)
(libres (reemplazado '(f y) 'x '(λ y (x y)))) ; ⇒ (f)

; Si x no es libre en el cuerpo, no entra nada, y no hay captura.
(reemplazado '(f y) 'x '(λ y (z y)))          ; ⇒ (λ y (z y))

; La corrección de la regla 6: renombrar primero el parámetro con un
; nombre nuevo. El nombre sale del viejo, con un número al final.
(symbol->string 'y)                           ; ⇒ "y"
(number->string 1)                            ; ⇒ "1"
(string-append "y" (number->string 1))        ; ⇒ "y1"
(string->symbol (string-append "y" "1"))      ; ⇒ y1

; [y1/y](x y) es (x y1); después se sustituye x en el cuerpo
; renombrado, donde ya no hay ninguna λy que capture.
(define cuerpo-renombrado (reemplazado 'y1 'y '(x y)))
cuerpo-renombrado                             ; ⇒ (x y1)
(crea-abstraccion 'y1 (reemplazado '(f y) 'x cuerpo-renombrado))
                                              ; ⇒ (λ y1 ((f y) y1))
(libres '(λ y1 ((f y) y1)))                   ; ⇒ (f y)

; y1 sirve porque no está libre ni en (f y) ni en el cuerpo (x y). Si el
; parámetro ya es y1 y choca con una y1 libre de lo que entra, reemplazado
; vuelve a capturar. El nombre nuevo sale entonces de y, sin la cifra:
; y1 está tomado, y se sigue con y2.
(reemplazado '(f y1) 'x '(λ y1 (x y1)))       ; ⇒ (λ y1 ((f y1) y1))
