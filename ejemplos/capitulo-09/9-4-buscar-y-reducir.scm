; fuentes: ML-11-ej1
; Buscar el redex y reducirlo. La reducción mecánica que describe
; MacLennan (sección 11.2) busca un redex, lo reduce con la sustitución
; y repite. Aquí, un solo paso,
; sobre un término con dos redex, en los dos órdenes, hecho a mano con
; los selectores para seguir la búsqueda.

; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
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
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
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

; libre-en? y libres, de la etapa 9.2 (ejercicio 9-2-01, dadas).
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; cifra?, de la etapa 9.1 (dada): si el carácter c es una cifra del 0 al 9.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))

; nombre-nuevo y sustituido, de la etapa 9.3 (ejercicio 9-3-01, dadas).
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))
; sustituido: [n/x]m, una cláusula por regla de la cátedra. En la regla
; 6, z no está libre ni en n ni en el cuerpo: después de [z/y], la λz no
; captura nada de lo que entra.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; redex?: una aplicación cuyo operador es una abstracción.
; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))

(redex? '((λ x (x a)) b))                     ; ⇒ #t
(redex? '(f (λ y y)))                         ; ⇒ #f
(redex? '(((λ x x) y) z))                     ; ⇒ #f
(redex? '(λ x ((λ y y) x)))                   ; ⇒ #f

; reducido: la regla β sobre un redex (λx.M N), que da [N/x]M.
; firma: termino -> termino
(define (reducido r)
  (sustituido (operando-de r)
              (parametro-de (operador-de r))
              (cuerpo-de (operador-de r))))

(reducido '((λ x (x a)) b))                   ; ⇒ (b a)
(reducido '((λ x (x x)) (λ x (x x))))         ; ⇒ ((λ x (x x)) (λ x (x x)))

; Con sustituido, el paso renombra cuando hace falta, y elige el
; nombre como lo elige Verificar: [x/f]λx.(x f) es λx1.(x1 x).
(reducido '((λ f (λ x (x f))) x))             ; ⇒ (λ x1 (x1 x))

; El término de la sección, λz.((λx.(x x)) ((λy.y) z)): dos redex,
; uno adentro del otro, los dos bajo una λ.
(define t '(λ z ((λ x (x x)) ((λ y y) z))))
(redex? t)                                    ; ⇒ #f
(define cuerpo (cuerpo-de t))
cuerpo                                        ; ⇒ ((λ x (x x)) ((λ y y) z))
(redex? cuerpo)                               ; ⇒ #t

; Orden normal: el primer redex que se encuentra al bajar desde la raíz
; es el cuerpo entero. Se reduce, y se vuelve a armar la λ de afuera.
(reducido cuerpo)                             ; ⇒ (((λ y y) z) ((λ y y) z))
(crea-abstraccion (parametro-de t) (reducido cuerpo))
                                              ; ⇒ (λ z (((λ y y) z) ((λ y y) z)))

; Orden aplicativo: antes de reducir el cuerpo, se busca un redex en su
; operador y en su operando. El operador, λx.(x x), no tiene ninguno:
; su cuerpo aplica una variable. El operando sí es uno, y adentro no
; tiene otro: es el que se reduce.
(redex? (cuerpo-de (operador-de cuerpo)))     ; ⇒ #f
(redex? (operando-de cuerpo))                 ; ⇒ #t
(reducido (operando-de cuerpo))               ; ⇒ z
(crea-abstraccion (parametro-de t)
                  (crea-aplicacion (operador-de cuerpo)
                                   (reducido (operando-de cuerpo))))
                                              ; ⇒ (λ z ((λ x (x x)) z))
