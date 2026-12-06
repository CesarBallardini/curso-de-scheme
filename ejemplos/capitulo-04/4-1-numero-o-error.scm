; fuentes: ML-5-ej2, ML-5.10, ML-5.11, TFP-ej-tipos-de-datos, PLLC-ej-variantes, MIC-ej-errores, MIC-ej-condicional-con-tipo, MIC-ej-numeros-con-tipo, MIC-5.1, MIC-ej-ml-listas-y-tuplas, MIC-ej-ml-tipos-nuevos
; Un resultado es un número o un error: una suma de dos variantes. Cada
; variante es un registro con su etiqueta, y un predicado por variante
; dice cuál vino.

; Variante numero: (numero valor).
; firma: numero -> resultado
(define (crea-numero valor)
  (list 'numero valor))

; firma: resultado -> numero
(define (numero-valor r)
  (cadr r))

; firma: resultado -> booleano
(define (numero? r)
  (eq? (car r) 'numero))

; Variante error: (error motivo), con el motivo como símbolo.
; firma: simbolo -> resultado
(define (crea-error motivo)
  (list 'error motivo))

; firma: resultado -> simbolo
(define (error-motivo r)
  (cadr r))

; firma: resultado -> booleano
(define (error? r)
  (eq? (car r) 'error))

; cociente: a / b como resultado. Si b es 0, un error en lugar de
; detener el programa.
; firma: numero numero -> resultado
(define (cociente a b)
  (if (= b 0)
      (crea-error 'division-por-cero)
      (crea-numero (/ a b))))

(cociente 12 3)                                ; ⇒ (numero 4)
(cociente 1 0)                                 ; ⇒ (error division-por-cero)
(numero? (cociente 12 3))                      ; ⇒ #t
(error? (cociente 12 3))                       ; ⇒ #f
(error-motivo (cociente 1 0))                  ; ⇒ division-por-cero

; Una función que recibe un resultado tiene una cláusula por variante.
; texto-de-resultado: lo que se le muestra a quien usa el programa.
; firma: resultado -> cadena
(define (texto-de-resultado r)
  (cond ((numero? r) (number->string (numero-valor r)))
        ((error? r) (string-append "error: " (symbol->string (error-motivo r))))))

(texto-de-resultado (cociente 7 2))            ; ⇒ "7/2"
(texto-de-resultado (cociente 7 0))            ; ⇒ "error: division-por-cero"

; raiz-entera: la raíz cuadrada de un natural que es un cuadrado
; perfecto, o un error que dice por qué no hay.
; firma: numero -> resultado
(define (raiz-entera n)
  (cond ((< n 0) (crea-error 'negativo))
        (else (raiz-desde 0 n))))

; raiz-desde: prueba k, k + 1, ... hasta que el cuadrado alcanza a n.
; firma: natural natural -> resultado
(define (raiz-desde k n)
  (cond ((= (* k k) n) (crea-numero k))
        ((> (* k k) n) (crea-error 'no-es-cuadrado))
        (else (raiz-desde (+ k 1) n))))

(raiz-entera 49)                               ; ⇒ (numero 7)
(raiz-entera 50)                               ; ⇒ (error no-es-cuadrado)
(raiz-entera -4)                               ; ⇒ (error negativo)

; mismo-resultado?: dos resultados son iguales si son de la misma
; variante y tienen el mismo contenido. Primero se compara la variante.
; firma: resultado resultado -> booleano
(define (mismo-resultado? r s)
  (cond ((and (numero? r) (numero? s)) (= (numero-valor r) (numero-valor s)))
        ((and (error? r) (error? s)) (eq? (error-motivo r) (error-motivo s)))
        (else #f)))

(mismo-resultado? (cociente 8 2) (raiz-entera 16)) ; ⇒ #t
(mismo-resultado? (cociente 8 0) (cociente 3 0))   ; ⇒ #t
(mismo-resultado? (cociente 8 2) (raiz-entera 15)) ; ⇒ #f
