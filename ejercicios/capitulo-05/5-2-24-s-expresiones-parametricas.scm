; fuentes: HtDP2e-ej-321
;;; propuesto
; Una (s-expresion-de t) es una de:
; - un átomo de la clase t;
; - una lista de (s-expresion-de t).
; El s-expresion de la sección 4.5 es (s-expresion-de atomo).
;
; A. cantidad-atomos-segun: cuántos átomos de la clase hay en l, a
;    cualquier profundidad. de-la-clase? dice si un elemento es un átomo
;    de la clase; si no lo es, es una lista, y se cuentan los suyos.
; B. cantidad-atomos, del ejemplo 4-5-s-expresiones, en una línea, con
;    cantidad-atomos-segun.
; C. cantidad-puntos: cuántos puntos (sección 4.1) hay en una lista
;    anidada de puntos, en una línea, con cantidad-atomos-segun.
; (cantidad-atomos-segun number? '(1 (2 3) ((4)))) ; ⇒ 4

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Los puntos de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: a -> booleano
(define (punto? x)
  (and (pair? x) (eq? (car x) 'punto)))

; firma: ((s-expresion-de a) -> booleano) (lista-de (s-expresion-de a)) -> natural
(define (cantidad-atomos-segun de-la-clase? l)
  ...)

; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  ...)

; firma: (lista-de (s-expresion-de punto)) -> natural
(define (cantidad-puntos l)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: a -> booleano
(define (punto? x)
  (and (pair? x) (eq? (car x) 'punto)))

; Cada elemento aporta 1 si es un átomo de la clase, y si no, lo que
; aportan sus propios elementos. La pregunta por la clase va primero:
; un punto es una lista, y tiene que contar como átomo.
; firma: ((s-expresion-de a) -> booleano) (lista-de (s-expresion-de a)) -> natural
(define (cantidad-atomos-segun de-la-clase? l)
  (apply + (map (lambda (e)
                  (if (de-la-clase? e)
                      1
                      (cantidad-atomos-segun de-la-clase? e)))
                l)))

; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  (cantidad-atomos-segun atomo? l))

; firma: (lista-de (s-expresion-de punto)) -> natural
(define (cantidad-puntos l)
  (cantidad-atomos-segun punto? l))
;;; alternativa car-y-cdr
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: a -> booleano
(define (punto? x)
  (and (pair? x) (eq? (car x) 'punto)))

; cantidad-atomos de la sección 4.5, con de-la-clase? en el lugar de
; atomo?: las mismas tres preguntas.
; firma: ((s-expresion-de a) -> booleano) (lista-de (s-expresion-de a)) -> natural
(define (cantidad-atomos-segun de-la-clase? l)
  (cond ((null? l) 0)
        ((de-la-clase? (car l))
         (+ 1 (cantidad-atomos-segun de-la-clase? (cdr l))))
        (else (+ (cantidad-atomos-segun de-la-clase? (car l))
                 (cantidad-atomos-segun de-la-clase? (cdr l))))))

; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  (cantidad-atomos-segun atomo? l))

; firma: (lista-de (s-expresion-de punto)) -> natural
(define (cantidad-puntos l)
  (cantidad-atomos-segun punto? l))
;;; pruebas
(probar "A: el ejemplo" (cantidad-atomos-segun number? '(1 (2 3) ((4)))) 4)
(probar "A: símbolos" (cantidad-atomos-segun symbol? '(sol (luna) ((mar estrella)))) 4)
(probar "A: cadenas" (cantidad-atomos-segun string? '("a" ("b" ()) "c")) 3)
(probar "A: la lista vacía" (cantidad-atomos-segun number? '()) 0)
(probar "A: con number?, () es una lista vacía"
        (cantidad-atomos-segun number? '(1 () (2 (())))) 2)
(probar "A: con atomo?, () es un átomo"
        (cantidad-atomos-segun atomo? '(1 () (2 (())))) 4)
(probar "A: átomos que son pares"
        (cantidad-atomos-segun (lambda (x) (and (pair? x) (number? (car x)) (number? (cdr x))))
                               '((1 . 2) ((3 . 4) (5 . 6))))
        3)
(probar "B: una lista plana" (cantidad-atomos '(a b c)) 3)
(probar "B: una sublista" (cantidad-atomos '((a b) c)) 3)
(probar "B: el árbol de 4.5" (cantidad-atomos '((a b) c (d (e f)))) 6)
(probar "B: la lista vacía" (cantidad-atomos '()) 0)
(probar "B: () adentro cuenta" (cantidad-atomos '(a () b)) 3)
(probar "B: muy adentro" (cantidad-atomos '(((a)))) 1)
(probar "B: un punto son tres átomos" (cantidad-atomos (list (crea-punto 1 2))) 3)
(probar "C: un punto" (cantidad-puntos (list (crea-punto 1 2))) 1)
(probar "C: a varias profundidades"
        (cantidad-puntos (list (crea-punto 1 2) (list (crea-punto 3 4) (crea-punto 0 0)))) 3)
(probar "C: con sublistas vacías"
        (cantidad-puntos (list '() (list (list (crea-punto 5 5))))) 1)
(probar "C: la lista vacía" (cantidad-puntos '()) 0)
;;; clasificar
; Una (s-expresion-de numero) es un número o una lista de
; (s-expresion-de numero); una (s-expresion-de simbolo), un símbolo o
; una lista de (s-expresion-de simbolo). ¿De cuál de las dos clases es
; cada valor?
; opciones: solo de números, solo de símbolos, de las dos, de ninguna
'(1 (2 3) ((4)))      ; ⇒ solo de números
; Cada elemento es un número o una lista de números, a cualquier profundidad.
'(sol (luna) mar)     ; ⇒ solo de símbolos
'(1 (sol))            ; ⇒ de ninguna
; Hay un número y un símbolo: los átomos de una (s-expresion-de t) son todos de la misma clase.
7                     ; ⇒ solo de números
; Un átomo de la clase es una S-expresión de esa clase, sin lista alrededor.
'luna                 ; ⇒ solo de símbolos
'()                   ; ⇒ de las dos
; La lista vacía es una lista de (s-expresion-de t) para cualquier t: no tiene elementos que la contradigan.
'(() (()))            ; ⇒ de las dos
; Solo listas, ninguna con átomos: de las dos clases a la vez.
'(1 . 2)              ; ⇒ de ninguna
; No es un número ni un símbolo, y tampoco es una lista: su cdr es 2, no una lista.
'(2 #\b)              ; ⇒ de ninguna
; #\b es un carácter, que no es número ni símbolo.
;;; escribir
; Cada clase y cada firma, como una lista citada, con la notación de
; las firmas del curso.
; ? La clase s-expresion de la sección 4.5, como un caso de
;   (s-expresion-de t).
'(s-expresion-de atomo)
; Sus átomos son los de atomo?: todo lo que no es un par.
; ? La firma de cantidad-atomos-segun, con a para la clase de los
;   átomos.
'(((s-expresion-de a) -> booleano) (lista-de (s-expresion-de a)) -> natural)
; de-la-clase? recibe cada elemento de l, que es una (s-expresion-de a): un átomo de la clase o una lista. Devuelve un booleano. El resultado es una cuenta.
; ? La firma de cantidad-puntos.
'((lista-de (s-expresion-de punto)) -> natural)
; La de cantidad-atomos-segun con a = punto, sin el primer argumento, que cantidad-puntos ya fija.
