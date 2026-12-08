; fuentes: RFSE-ej-search
;;; propuesto
; A. aplicada-al-primero: busca en l el primer elemento que cumple p y
;    devuelve f aplicada a él; si ninguno cumple, devuelve por-omision.
;    Con recursión, sin mirar los elementos que siguen al que cumple.
; (aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 4 6))
;                                    ; ⇒ 40
; (aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 5))
;                                    ; ⇒ ninguno
; firma: (a -> booleano) (a -> b) b (lista-de a) -> b
(define (aplicada-al-primero p f por-omision l)
  ...)

; B. Con aplicada-al-primero, en una línea cada una:
;    interno-de, el número de interno de una persona en una agenda de
;    pares (nombre . interno), o el símbolo sin-interno;
;    cuadrado-del-primer-par, el cuadrado del primer número par de la
;    lista, o 0 si no hay ninguno.
(define agenda '((rosa . 214) (dario . 230) (emilia . 207)))
; (interno-de 'dario agenda)                   ; ⇒ 230

; firma: simbolo (tabla-de simbolo natural) -> natural o simbolo
(define (interno-de nombre agenda)
  ...)

; firma: (lista-de entero) -> natural
(define (cuadrado-del-primer-par l)
  ...)

; C. Como en la fuente: el valor por omisión llega como una función sin
;    argumentos, respaldo, que se llama solo si ninguno cumple.
; firma: (a -> booleano) (a -> b) (-> b) (lista-de a) -> b
(define (aplicada-al-primero-con-respaldo p f respaldo l)
  ...)
;;; solucion
; firma: (a -> booleano) (a -> b) b (lista-de a) -> b
(define (aplicada-al-primero p f por-omision l)
  (cond ((null? l) por-omision)
        ((p (car l)) (f (car l)))
        (else (aplicada-al-primero p f por-omision (cdr l)))))

(define agenda '((rosa . 214) (dario . 230) (emilia . 207)))

; firma: simbolo (tabla-de simbolo natural) -> natural o simbolo
(define (interno-de nombre agenda)
  (aplicada-al-primero (lambda (par) (eq? (car par) nombre)) cdr 'sin-interno agenda))

; firma: (lista-de entero) -> natural
(define (cuadrado-del-primer-par l)
  (aplicada-al-primero even? (lambda (x) (* x x)) 0 l))

; La misma recursión; en el caso de la lista vacía se llama a respaldo.
; firma: (a -> booleano) (a -> b) (-> b) (lista-de a) -> b
(define (aplicada-al-primero-con-respaldo p f respaldo l)
  (cond ((null? l) (respaldo))
        ((p (car l)) (f (car l)))
        (else (aplicada-al-primero-con-respaldo p f respaldo (cdr l)))))
;;; alternativa con-la-cola
; Como member, que devuelve la cola que empieza en el hallado: una cola
; vacía dice «no hay» sin confundirse con ningún elemento.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (cola-desde-el-primero p l)
  (cond ((null? l) '())
        ((p (car l)) l)
        (else (cola-desde-el-primero p (cdr l)))))

; firma: (a -> booleano) (a -> b) b (lista-de a) -> b
(define (aplicada-al-primero p f por-omision l)
  (let ((cola (cola-desde-el-primero p l)))
    (if (null? cola)
        por-omision
        (f (car cola)))))

(define agenda '((rosa . 214) (dario . 230) (emilia . 207)))

; firma: simbolo (tabla-de simbolo natural) -> natural o simbolo
(define (interno-de nombre agenda)
  (aplicada-al-primero (lambda (par) (eq? (car par) nombre)) cdr 'sin-interno agenda))

; firma: (lista-de entero) -> natural
(define (cuadrado-del-primer-par l)
  (aplicada-al-primero even? (lambda (x) (* x x)) 0 l))

; firma: (a -> booleano) (a -> b) (-> b) (lista-de a) -> b
(define (aplicada-al-primero-con-respaldo p f respaldo l)
  (let ((cola (cola-desde-el-primero p l)))
    (if (null? cola)
        (respaldo)
        (f (car cola)))))
;;; alternativa desde-el-respaldo
; A es un caso de C: un valor fijo es la función sin argumentos que
; siempre lo devuelve.
; firma: (a -> booleano) (a -> b) (-> b) (lista-de a) -> b
(define (aplicada-al-primero-con-respaldo p f respaldo l)
  (cond ((null? l) (respaldo))
        ((p (car l)) (f (car l)))
        (else (aplicada-al-primero-con-respaldo p f respaldo (cdr l)))))

; firma: (a -> booleano) (a -> b) b (lista-de a) -> b
(define (aplicada-al-primero p f por-omision l)
  (aplicada-al-primero-con-respaldo p f (lambda () por-omision) l))

(define agenda '((rosa . 214) (dario . 230) (emilia . 207)))

; firma: simbolo (tabla-de simbolo natural) -> natural o simbolo
(define (interno-de nombre agenda)
  (aplicada-al-primero (lambda (par) (eq? (car par) nombre)) cdr 'sin-interno agenda))

; firma: (lista-de entero) -> natural
(define (cuadrado-del-primer-par l)
  (aplicada-al-primero even? (lambda (x) (* x x)) 0 l))
;;; pruebas
(probar "A: el primero que cumple" (aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 4 6))
        40)
(probar "A: ninguno cumple" (aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 5))
        'ninguno)
(probar "A: la lista vacía" (aplicada-al-primero even? abs 'nada '()) 'nada)
(probar "A: otra función y otro predicado"
        (aplicada-al-primero (lambda (s) (> (string-length s) 3)) string-length 0 '("sol" "nube" "río"))
        4)
(probar "A: el hallado puede ser #f"
        (aplicada-al-primero not (lambda (x) 'hallado) 'ninguno '(#t #f #t))
        'hallado)
(probar "A: el hallado puede ser #f, y f lo recibe"
        (aplicada-al-primero boolean? (lambda (x) (list x)) 'ninguno '(1 #f 2))
        '(#f))
(probar "A: no mira lo que sigue al que cumple"
        (aplicada-al-primero even? (lambda (x) (+ x 1)) 0 '(3 4 dos))
        5)
(probar "A: el valor por omisión puede ser una lista"
        (aplicada-al-primero negative? (lambda (x) (list x)) '() '(1 2))
        '())
(probar "B: interno-de" (interno-de 'emilia '((rosa . 214) (dario . 230) (emilia . 207))) 207)
(probar "B: interno-de alguien que no está" (interno-de 'pablo '((rosa . 214))) 'sin-interno)
(probar "B: interno-de, el primero de dos con el mismo nombre"
        (interno-de 'eva '((eva . 101) (eva . 102))) 101)
(probar "B: cuadrado del primer par" (cuadrado-del-primer-par '(7 -6 4)) 36)
(probar "B: sin pares" (cuadrado-del-primer-par '(1 3 5)) 0)
(probar "C: halla y no llama al respaldo"
        (aplicada-al-primero-con-respaldo even? (lambda (x) (* x x)) (lambda () (car '())) '(5 6))
        36)
(probar "C: sin hallar, llama al respaldo"
        (aplicada-al-primero-con-respaldo even? abs (lambda () 'nada) '(5 7))
        'nada)
(probar "C: el hallado puede ser #f"
        (aplicada-al-primero-con-respaldo not (lambda (x) 'hallado) (lambda () 'ninguno) '(#t #f))
        'hallado)
(probar-error "C: un respaldo que falla, cuando hace falta"
              (aplicada-al-primero-con-respaldo even? abs (lambda () (car '())) '(5 7)))
;;; contexto
; primero-que-cumple, del ejercicio 5-4-09, y una versión de A hecha con
; ella.
; firma: (a -> booleano) (lista-de a) -> (o-falso a)
(define (primero-que-cumple p l)
  (cond ((null? l) #f)
        ((p (car l)) (car l))
        (else (primero-que-cumple p (cdr l)))))

; firma: (a -> booleano) (a -> b) b (lista-de a) -> b
(define (aplicada-tras-buscar p f por-omision l)
  (let ((hallado (primero-que-cumple p l)))
    (if hallado
        (f hallado)
        por-omision)))
;;; predecir
(primero-que-cumple even? '(3 8 5))                              ; ⇒ 8
; El primer par es 8.
(aplicada-tras-buscar even? (lambda (x) (* x x)) 0 '(3 8 5))     ; ⇒ 64
; Se halla 8, y f da su cuadrado.
(primero-que-cumple even? '(3 5))                                ; ⇒ #f
; Ninguno cumple: #f quiere decir «no hay».
(primero-que-cumple not '(#t #f #t))                             ; ⇒ #f
; El primero que cumple not es #f mismo: ahora #f quiere decir «el hallado es #f».
(primero-que-cumple not '(#t #t))                                ; ⇒ #f
; Ninguno cumple, y la respuesta es la misma que en la fila anterior: con solo el valor no se distinguen los dos casos.
(aplicada-tras-buscar not (lambda (x) 'hallado) 'ninguno '(#t #f #t))
                                                                 ; ⇒ ninguno
; Hay un elemento que cumple, pero primero-que-cumple lo devuelve como #f, y el if lo toma por «no hay»: la respuesta correcta es hallado.
