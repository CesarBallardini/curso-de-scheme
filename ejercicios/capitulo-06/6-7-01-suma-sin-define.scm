; fuentes: TSPL-3.2-ej1, CA-ej-factorial-autoaplicado, RFSE-ej-label, PLLC-4.11
;;; propuesto
; Completar suma-de, que suma los números de una lista. El let nombra a
; sumador, pero el cuerpo de sumador no ve ese nombre: un let no sirve
; para llamarse a sí mismo. Por eso sumador recibe, además de la lista,
; el procedimiento que tiene que llamar para sumar el resto, y la
; primera llamada le pasa el mismo sumador. Sin define interno, letrec
; ni let con nombre, y sin llamar a suma-de.
;    (suma-de '(4 5 6))                         ; ⇒ 15
;    (suma-de '())                              ; ⇒ 0

; firma: (lista-de numero) -> numero
(define (suma-de l)
  (let ((sumador
         (lambda (propio l)
           ...)))
    (sumador sumador l)))
;;; solucion
; propio es el mismo sumador: para sumar el resto se lo llama como se
; llamó a sumador, pasándole otra vez a sí mismo.
; firma: (lista-de numero) -> numero
(define (suma-de l)
  (let ((sumador
         (lambda (propio l)
           (if (null? l)
               0
               (+ (car l) (propio propio (cdr l)))))))
    (sumador sumador l)))
;;; alternativa currificada
; Como en el cálculo lambda, cada lambda recibe un argumento: sumador
; recibe primero a sí mismo y devuelve la función de la lista.
; firma: (lista-de numero) -> numero
(define (suma-de l)
  (let ((sumador
         (lambda (propio)
           (lambda (l)
             (if (null? l)
                 0
                 (+ (car l) ((propio propio) (cdr l))))))))
    ((sumador sumador) l)))
;;; alternativa con-acumulador
; El que se recibe a sí mismo lleva también la suma de lo ya visto.
; firma: (lista-de numero) -> numero
(define (suma-de l)
  (let ((sumador
         (lambda (propio l hecho)
           (if (null? l)
               hecho
               (propio propio (cdr l) (+ hecho (car l)))))))
    (sumador sumador l 0)))
;;; alternativa con-z
; Con el combinador z de la sección, la fábrica tiene la forma de una
; definición recursiva común: recibe «la suma» y la usa para el resto.
; firma: (lista-de numero) -> numero
(define (suma-de l)
  (let ((z (lambda (f)
             ((lambda (g) (g g))
              (lambda (g) (f (lambda (x) ((g g) x))))))))
    ((z (lambda (suma)
          (lambda (l)
            (if (null? l)
                0
                (+ (car l) (suma (cdr l)))))))
     l)))
;;; pruebas
(probar "la lista vacía suma 0"
        (suma-de '())
        0)
(probar "un solo número"
        (suma-de '(7))
        7)
(probar "tres números"
        (suma-de '(4 5 6))
        15)
(probar "con negativos y decimales"
        (suma-de '(10 -3 2.5))
        9.5)
(probar "una lista larga"
        (suma-de '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20))
        210)
