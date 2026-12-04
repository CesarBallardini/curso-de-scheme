; fuentes: CS3-sp05-mt1-P1a, CS3-fa05-mt1-P5c, CS3-fa04-mt2-P5b
;;; propuesto
; Tres funciones de las que solo se conoce el contrato: el código no está
; a la vista. Escribir, para cada una, una lista de casos de prueba con su
; resultado, calculado a mano, que cubra todos los casos que el contrato
; distingue. Cada caso es una lista con los argumentos y, al final, el
; resultado.
;
; 1. firma: cadena caracter -> booleano
;    propósito: si la palabra empieza o termina con la letra.
;    precondición: la palabra no es vacía.
;    Un caso: ("mate" #\m #t).
(define casos-de-empieza-o-termina
  '(("mate" #\m #t)
    ...))
;
; 2. La moneda que alcanza, del ejercicio 1-6-28.
;    firma: numero -> numero o el símbolo ninguna
;    propósito: la moneda más chica, de 10, 50, 100, 500 o 1000 pesos, que
;    alcanza sola para pagar el monto, o ninguna si ninguna alcanza.
;    precondición: el monto es positivo.
;    Un caso: (7 10).
(define casos-de-moneda
  '((7 10)
    ...))
;
; 3. firma: numero numero -> numero
;    propósito: cuántas llamadas hace la función recursiva del triángulo
;    de Pascal para calcular el número de la fila f y la columna c,
;    contando la primera. Esa función devuelve 1 sin llamarse otra vez si
;    c = 0 o c = f; si no, se llama con (f - 1, c - 1) y con (f - 1, c).
;    precondición: 0 <= c <= f, naturales.
;    Un caso: (3 0 1).
(define casos-de-llamadas-de-pascal
  '((3 0 1)
    ...))
;;; solucion
(define casos-de-empieza-o-termina
  '(("mate" #\m #t)
    ("ceibo" #\o #t)
    ("ala" #\a #t)
    ("sol" #\x #f)
    ("luna" #\u #f)
    ("y" #\y #t)
    ("y" #\z #f)))

(define casos-de-moneda
  '((7 10)
    (10 10)
    (11 50)
    (50 50)
    (99.5 100)
    (100 100)
    (300 500)
    (500 500)
    (1000 1000)
    (1001 ninguna)))

(define casos-de-llamadas-de-pascal
  '((3 0 1)
    (3 3 1)
    (0 0 1)
    (2 1 3)
    (4 2 11)))
;;; pruebas
(define (todos? cumple? lista)
  (or (null? lista)
      (and (cumple? (car lista)) (todos? cumple? (cdr lista)))))
(define (alguno? cumple? lista)
  (and (pair? lista)
       (or (cumple? (car lista)) (alguno? cumple? (cdr lista)))))
(define (empieza-o-termina? palabra letra)
  (or (char=? (string-ref palabra 0) letra)
      (char=? (string-ref palabra (- (string-length palabra) 1)) letra)))
(define (moneda-que-alcanza monto)
  (cond ((<= monto 10) 10)
        ((<= monto 50) 50)
        ((<= monto 100) 100)
        ((<= monto 500) 500)
        ((<= monto 1000) 1000)
        (else 'ninguna)))
(define (llamadas-de-pascal f c)
  (if (or (= c 0) (= c f))
      1
      (+ 1 (llamadas-de-pascal (- f 1) (- c 1)) (llamadas-de-pascal (- f 1) c))))
(define (primera-letra caso) (string-ref (car caso) 0))
(define (ultima-letra caso)
  (string-ref (car caso) (- (string-length (car caso)) 1)))

(probar "cada caso de empieza-o-termina tiene el resultado correcto"
        (todos? (lambda (caso)
                  (eq? (empieza-o-termina? (car caso) (cadr caso)) (caddr caso)))
                casos-de-empieza-o-termina)
        #t)
(probar "un caso en que empieza con la letra y no termina con ella"
        (alguno? (lambda (caso)
                   (and (char=? (primera-letra caso) (cadr caso))
                        (not (char=? (ultima-letra caso) (cadr caso)))))
                 casos-de-empieza-o-termina)
        #t)
(probar "un caso en que termina con la letra y no empieza con ella"
        (alguno? (lambda (caso)
                   (and (char=? (ultima-letra caso) (cadr caso))
                        (not (char=? (primera-letra caso) (cadr caso)))))
                 casos-de-empieza-o-termina)
        #t)
(probar "un caso en que ni empieza ni termina con la letra"
        (alguno? (lambda (caso) (not (caddr caso))) casos-de-empieza-o-termina)
        #t)
(probar "cada caso de la moneda tiene el resultado correcto"
        (todos? (lambda (caso) (equal? (moneda-que-alcanza (car caso)) (cadr caso)))
                casos-de-moneda)
        #t)
(probar "un caso para cada resultado: 10, 50, 100, 500, 1000 y ninguna"
        (map (lambda (moneda)
               (alguno? (lambda (caso) (equal? (cadr caso) moneda)) casos-de-moneda))
             '(10 50 100 500 1000 ninguna))
        '(#t #t #t #t #t #t))
(probar "un caso justo en el valor de una moneda"
        (alguno? (lambda (caso) (equal? (car caso) (cadr caso))) casos-de-moneda)
        #t)
(probar "cada caso de Pascal tiene el resultado correcto"
        (todos? (lambda (caso) (= (llamadas-de-pascal (car caso) (cadr caso)) (caddr caso)))
                casos-de-llamadas-de-pascal)
        #t)
(probar "un caso con c = 0, uno con c = f y uno interior"
        (list (alguno? (lambda (caso) (= (cadr caso) 0)) casos-de-llamadas-de-pascal)
              (alguno? (lambda (caso) (and (> (cadr caso) 0) (= (cadr caso) (car caso))))
                       casos-de-llamadas-de-pascal)
              (alguno? (lambda (caso) (< 0 (cadr caso) (car caso))) casos-de-llamadas-de-pascal))
        '(#t #t #t))
