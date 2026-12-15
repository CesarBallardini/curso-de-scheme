; fuentes: PLLC-2.1, PLLC-2.2
; Dos gramáticas chicas, con sus datos como listas, y una propiedad de
; cada una, demostrada por inducción estructural: un caso por regla.
;   collar ::= perla | (nudo collar) | (cadena collar collar)
;   planta ::= semilla | (brote planta planta ...), con una o más plantas
; A. Todo collar tiene al menos una perla.
; B. En toda planta, cada brote es el primer elemento de una lista.
;;; contexto
; collar?: si c es un collar.
; firma: valor -> booleano
(define (collar? c)
  (cond ((eq? c 'perla) #t)
        ((and (list? c) (= (length c) 2) (eq? (car c) 'nudo))
         (collar? (cadr c)))
        ((and (list? c) (= (length c) 3) (eq? (car c) 'cadena))
         (and (collar? (cadr c)) (collar? (caddr c))))
        (else #f)))

; cantidad-de-perlas: cuántas perlas tiene el collar c.
; firma: collar -> natural
(define (cantidad-de-perlas c)
  (cond ((eq? c 'perla) 1)
        ((eq? (car c) 'nudo) (cantidad-de-perlas (cadr c)))
        (else (+ (cantidad-de-perlas (cadr c))
                 (cantidad-de-perlas (caddr c))))))

; planta? y plantas?: si p es una planta, y si l es una lista de plantas.
; firma: valor -> booleano
(define (planta? p)
  (or (eq? p 'semilla)
      (and (list? p)
           (>= (length p) 2)
           (eq? (car p) 'brote)
           (plantas? (cdr p)))))

; firma: (lista-de valor) -> booleano
(define (plantas? l)
  (or (null? l)
      (and (planta? (car l)) (plantas? (cdr l)))))

; brotes-al-principio?: si cada brote de d es el primer elemento de una
; lista. todos-al-principio? lo mismo para cada dato de la lista l.
; firma: valor -> booleano
(define (brotes-al-principio? d)
  (cond ((eq? d 'brote) #f)
        ((pair? d)
         (and (or (eq? (car d) 'brote) (brotes-al-principio? (car d)))
              (todos-al-principio? (cdr d))))
        (else #t)))

; firma: (lista-de valor) -> booleano
(define (todos-al-principio? l)
  (or (null? l)
      (and (brotes-al-principio? (car l))
           (todos-al-principio? (cdr l)))))

; Los testigos de las filas «escribir».
(define c '(cadena (nudo perla) (cadena perla perla)))
(define p '(brote semilla (brote semilla semilla) semilla))

; todos?, de la sección 5.4, y collares-de-profundidad, para la última
; tabla: todos los collares de profundidad n o menos.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? q l)
  (if (null? l)
      #t
      (and (q (car l)) (todos? q (cdr l)))))

; firma: natural -> (lista-de collar)
(define (collares-de-profundidad n)
  (if (= n 0)
      '(perla)
      (let ((menores (collares-de-profundidad (- n 1))))
        (cons 'perla
              (append (map (lambda (u) (list 'nudo u)) menores)
                      (apply append
                             (map (lambda (u)
                                    (map (lambda (v) (list 'cadena u v)) menores))
                                  menores)))))))
;;; predecir
; Qué datos están en cada gramática. Predecir el valor.
(collar? '(nudo (nudo perla)))                     ; ⇒ #t
; Dos nudos alrededor de una perla: la regla del nudo dos veces y la de la perla.
(collar? '(cadena perla))                          ; ⇒ #f
; Una cadena junta dos collares, no uno.
(collar? '(nudo))                                  ; ⇒ #f
; Un nudo sin collar adentro no se arma con ninguna regla: no hay collar vacío.
(planta? '(brote semilla))                         ; ⇒ #t
; Un brote con una sola planta: la regla pide una o más.
(planta? '(brote))                                 ; ⇒ #f
; Sin plantas después del brote.
(planta? '(semilla brote semilla))                 ; ⇒ #f
; La lista tiene que empezar con brote.
(brotes-al-principio? '(semilla brote semilla))    ; ⇒ #f
; El brote del medio no es el primero de una lista: el dato no es una planta, y la propiedad no vale.
;;; clasificar
; A. Para todo collar c, (cantidad-de-perlas c) ≥ 1. Por inducción sobre
; el collar: un caso base (perla) y dos inductivos, nudo con una
; hipótesis y cadena con dos. Elegir lo que justifica cada fila, o «no
; vale» si es falsa.
; opciones: definición de cantidad-de-perlas, definición de brotes-al-principio?, definición de todos-al-principio?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(cantidad-de-perlas 'perla) = 1"                                         ; ⇒ definición de cantidad-de-perlas
; El caso base: una perla sola tiene una.
"(cantidad-de-perlas (list 'nudo u)) = (cantidad-de-perlas u)"             ; ⇒ definición de cantidad-de-perlas
; El nudo no agrega perlas: las del collar de adentro.
"(cantidad-de-perlas (list 'nudo u)) = (+ 1 (cantidad-de-perlas u))"       ; ⇒ no vale
; Un nudo no es una perla: no suma.
"(cantidad-de-perlas u) ≥ 1"                                               ; ⇒ hipótesis inductiva
; u es una parte del nudo, y es un collar.
"(cantidad-de-perlas (list 'cadena u v)) = (+ (cantidad-de-perlas u) (cantidad-de-perlas v))" ; ⇒ definición de cantidad-de-perlas
; Las perlas de las dos partes.
"(+ (cantidad-de-perlas u) (cantidad-de-perlas v)) ≥ (+ 1 1)"              ; ⇒ hipótesis inductiva
; Dos hipótesis, una por cada collar de la cadena.
"(+ 1 1) ≥ 1"                                                              ; ⇒ aritmética
; Sobra: una cadena tiene al menos dos perlas.
;;; clasificar
; B. Para toda planta d, (brotes-al-principio? d) es #t. Por inducción
; sobre la planta: el caso base es semilla; en el paso, d es
; (cons 'brote ws), ws es una lista de plantas, y la hipótesis vale para
; cada planta w de ws. Elegir lo que justifica cada fila, o «no vale».
; opciones: definición de cantidad-de-perlas, definición de brotes-al-principio?, definición de todos-al-principio?, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(brotes-al-principio? 'semilla) = #t"                                     ; ⇒ definición de brotes-al-principio?
; La última cláusula: semilla no es brote ni un par.
"(brotes-al-principio? (cons 'brote ws)) = (todos-al-principio? ws)"       ; ⇒ definición de brotes-al-principio?
; La segunda cláusula: el primero es brote, y el or es verdadero sin mirarlo; queda el resto.
"(brotes-al-principio? (cons 'brote ws)) = (and (brotes-al-principio? 'brote) (todos-al-principio? ws))" ; ⇒ no vale
; El brote del principio no se mira como dato suelto: está en el lugar permitido. Si se mirara, daría #f.
"(todos-al-principio? (cons w resto)) = (and (brotes-al-principio? w) (todos-al-principio? resto))" ; ⇒ definición de todos-al-principio?
; La segunda alternativa del or.
"(brotes-al-principio? w) = #t"                                            ; ⇒ hipótesis inductiva
; w es una de las plantas de ws, una parte de d.
"(todos-al-principio? '()) = #t"                                           ; ⇒ definición de todos-al-principio?
; Al final de ws: con los dos renglones anteriores, por inducción sobre la lista ws, todos-al-principio? da #t.
"(planta? 'brote) = #t"                                                    ; ⇒ no vale
; brote solo no es una planta: por eso ninguna planta de ws es un brote suelto, y la hipótesis no se encuentra con el caso que da #f.
;;; escribir
; Con los testigos del contexto: c es (cadena (nudo perla) (cadena perla
; perla)) y p es (brote semilla (brote semilla semilla) semilla).
; ? Las perlas de c, escritas como la suma de las de sus dos partes, con
;   cantidad-de-perlas, cadr y caddr.
(+ (cantidad-de-perlas (cadr c)) (cantidad-de-perlas (caddr c)))
; 1 + 2 = 3. El nudo tiene una perla adentro, y la cadena de adentro, dos.
; ? Las plantas que siguen al brote de p, la lista ws del paso, con cdr.
(cdr p)
; (semilla (brote semilla semilla) semilla): tres plantas, y la del medio tiene su propio brote, al principio de su lista.
; ? Un dato con dos brotes en el que el segundo no esté al principio: la
;   lista de brote, semilla y brote.
'(brote semilla brote)
; No es una planta: el último brote no es una planta, y brotes-al-principio? da #f. La propiedad dice algo de las plantas, no de cualquier lista.
;;; predecir
; La propiedad A en los 183 collares de profundidad 3 o menos, y la B en
; cinco plantas.
(define collares (collares-de-profundidad 3))
(todos? (lambda (u) (and (collar? u) (>= (cantidad-de-perlas u) 1))) collares) ; ⇒ #t
; Son todos los collares de hasta tres niveles, y ninguno falla; los collares más hondos los cubre la inducción.
(todos? brotes-al-principio?
        '(semilla (brote semilla) (brote semilla semilla semilla)
          (brote (brote semilla) (brote (brote semilla semilla)))
          (brote semilla (brote semilla semilla) semilla))) ; ⇒ #t
; Cinco plantas; la demostración vale para todas.
