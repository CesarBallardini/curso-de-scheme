; fuentes: ML-5.12, ML-5.27, ML-5.26
;;; propuesto
; Un resultado es un número, (numero valor), o un error, (error motivo),
; como en el ejemplo 4-1-numero-o-error, cuyas definiciones ya están
; escritas. Escribir:
; A. suma-de-numeros: la suma de dos resultados que son números, como
;    resultado (no hace falta que funcione con errores);
; B. suma-de-resultados: la suma de dos resultados cualesquiera; si alguno
;    es un error, la suma es ese error (el primero, si los dos lo son);
; C. total-de-resultados: la suma de una lista de resultados, o su primer
;    error.
; (suma-de-numeros (crea-numero 3) (crea-numero 4)) ; ⇒ (numero 7)
; (suma-de-resultados (cociente 1 0) (crea-numero 4)) ; ⇒ (error division-por-cero)
; (total-de-resultados (list (cociente 6 3) (crea-numero 5))) ; ⇒ (numero 7)

; firma: numero -> resultado
(define (crea-numero valor)
  (list 'numero valor))

; firma: resultado -> numero
(define (numero-valor r)
  (cadr r))

; firma: resultado -> booleano
(define (numero? r)
  (eq? (car r) 'numero))

; firma: simbolo -> resultado
(define (crea-error motivo)
  (list 'error motivo))

; firma: resultado -> simbolo
(define (error-motivo r)
  (cadr r))

; firma: resultado -> booleano
(define (error? r)
  (eq? (car r) 'error))

; firma: numero numero -> resultado
(define (cociente a b)
  (if (= b 0)
      (crea-error 'division-por-cero)
      (crea-numero (/ a b))))

; firma: resultado resultado -> resultado
(define (suma-de-numeros r s)
  ...)

; firma: resultado resultado -> resultado
(define (suma-de-resultados r s)
  ...)

; firma: (lista-de resultado) -> resultado
(define (total-de-resultados resultados)
  ...)
;;; solucion
; firma: numero -> resultado
(define (crea-numero valor)
  (list 'numero valor))

; firma: resultado -> numero
(define (numero-valor r)
  (cadr r))

; firma: resultado -> booleano
(define (numero? r)
  (eq? (car r) 'numero))

; firma: simbolo -> resultado
(define (crea-error motivo)
  (list 'error motivo))

; firma: resultado -> simbolo
(define (error-motivo r)
  (cadr r))

; firma: resultado -> booleano
(define (error? r)
  (eq? (car r) 'error))

; firma: numero numero -> resultado
(define (cociente a b)
  (if (= b 0)
      (crea-error 'division-por-cero)
      (crea-numero (/ a b))))

; A. Se sacan los dos números, se suman, y la suma se vuelve a envolver.
; firma: resultado resultado -> resultado
(define (suma-de-numeros r s)
  (crea-numero (+ (numero-valor r) (numero-valor s))))

; B. Los errores primero: el de r, si lo hay, y si no, el de s. Si no hay
; ninguno, los dos son números, y vale A.
; firma: resultado resultado -> resultado
(define (suma-de-resultados r s)
  (cond ((error? r) r)
        ((error? s) s)
        (else (suma-de-numeros r s))))

; C. El molde «acumular», con (numero 0) como neutro y B como combinación.
; firma: (lista-de resultado) -> resultado
(define (total-de-resultados resultados)
  (if (null? resultados)
      (crea-numero 0)
      (suma-de-resultados (car resultados)
                          (total-de-resultados (cdr resultados)))))
;;; alternativa corta-en-el-error
; firma: numero -> resultado
(define (crea-numero valor)
  (list 'numero valor))

; firma: resultado -> numero
(define (numero-valor r)
  (cadr r))

; firma: resultado -> booleano
(define (numero? r)
  (eq? (car r) 'numero))

; firma: simbolo -> resultado
(define (crea-error motivo)
  (list 'error motivo))

; firma: resultado -> simbolo
(define (error-motivo r)
  (cadr r))

; firma: resultado -> booleano
(define (error? r)
  (eq? (car r) 'error))

; firma: numero numero -> resultado
(define (cociente a b)
  (if (= b 0)
      (crea-error 'division-por-cero)
      (crea-numero (/ a b))))

; firma: resultado resultado -> resultado
(define (suma-de-numeros r s)
  (crea-numero (+ (numero-valor r) (numero-valor s))))

; B. Primero el caso feliz.
; firma: resultado resultado -> resultado
(define (suma-de-resultados r s)
  (if (and (numero? r) (numero? s))
      (suma-de-numeros r s)
      (if (error? r) r s)))

; C. Con un acumulador: el primer error termina la recorrida, sin mirar
; el resto de la lista.
; firma: (lista-de resultado) -> resultado
(define (total-de-resultados resultados)
  (let sumar ((resto resultados) (total 0))
    (cond ((null? resto) (crea-numero total))
          ((error? (car resto)) (car resto))
          (else (sumar (cdr resto) (+ total (numero-valor (car resto))))))))
;;; pruebas
(probar "A: dos números" (suma-de-numeros (crea-numero 3) (crea-numero 4)) (crea-numero 7))
(probar "A: con fracciones" (suma-de-numeros (cociente 1 2) (cociente 1 3)) (crea-numero 5/6))
(probar "A: con negativos" (suma-de-numeros (crea-numero -8) (crea-numero 5)) (crea-numero -3))

(probar "B: dos números" (suma-de-resultados (crea-numero 3) (crea-numero 4)) (crea-numero 7))
(probar "B: el error de la izquierda"
        (suma-de-resultados (cociente 1 0) (crea-numero 4))
        (crea-error 'division-por-cero))
(probar "B: el error de la derecha"
        (suma-de-resultados (crea-numero 4) (crea-error 'negativo))
        (crea-error 'negativo))
(probar "B: dos errores, vale el primero"
        (suma-de-resultados (crea-error 'negativo) (cociente 1 0))
        (crea-error 'negativo))
(probar "B: sumas encadenadas"
        (suma-de-resultados (suma-de-resultados (cociente 6 3) (cociente 6 2)) (crea-numero 1))
        (crea-numero 6))

(probar "C: la lista vacía suma cero" (total-de-resultados '()) (crea-numero 0))
(probar "C: solo números"
        (total-de-resultados (list (cociente 6 3) (crea-numero 5) (crea-numero -1)))
        (crea-numero 6))
(probar "C: un error en el medio"
        (total-de-resultados (list (crea-numero 1) (cociente 2 0) (crea-numero 3)))
        (crea-error 'division-por-cero))
(probar "C: dos errores, vale el primero"
        (total-de-resultados (list (crea-numero 1) (crea-error 'negativo) (cociente 2 0)))
        (crea-error 'negativo))
