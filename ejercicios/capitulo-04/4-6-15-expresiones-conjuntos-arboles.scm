; fuentes: UNAM-P3-E3, UNAM-P3-E4
;;; propuesto
; Las operaciones de conjuntos de la sección 3.8 (y el producto del
; ejercicio 3-8-23), ya escritas.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; El universo del complemento: los naturales del 0 al 99.
(define universo (intervalo 0 99))

; La barrera de las expresiones de conjuntos. Un literal es
; (conjunto x1 ... xk), sin elementos repetidos; una operación es
; (union e1 e2), (interseccion e1 e2), (diferencia e1 e2),
; (producto e1 e2) o (complemento e1).
; firma: expresion-de-conjuntos -> simbolo
(define (operador e)
  (car e))

; firma: expresion-de-conjuntos -> booleano
(define (literal? e)
  (eq? (operador e) 'conjunto))

; firma: expresion-de-conjuntos -> (conjunto-de a)
(define (elementos e)
  (cdr e))

; firma: expresion-de-conjuntos -> expresion-de-conjuntos
(define (primer-operando e)
  (cadr e))

; firma: expresion-de-conjuntos -> expresion-de-conjuntos
(define (segundo-operando e)
  (caddr e))

; valor-de-conjunto: el conjunto que denota e, sin repetidos.
; (valor-de-conjunto '(union (conjunto 1 2) (conjunto 2 3))) ; ⇒ (1 2 3), o en otro orden
; firma: expresion-de-conjuntos -> (conjunto-de a)
(define (valor-de-conjunto e)
  ...)

; contenida?: si el valor de e1 está incluido en el de e2.
; firma: expresion-de-conjuntos expresion-de-conjuntos -> booleano
(define (contenida? e1 e2)
  ...)

; equivalentes?: si e1 y e2 tienen el mismo valor.
; firma: expresion-de-conjuntos expresion-de-conjuntos -> booleano
(define (equivalentes? e1 e2)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define universo (intervalo 0 99))

; firma: expresion-de-conjuntos -> simbolo
(define (operador e)
  (car e))

; firma: expresion-de-conjuntos -> booleano
(define (literal? e)
  (eq? (operador e) 'conjunto))

; firma: expresion-de-conjuntos -> (conjunto-de a)
(define (elementos e)
  (cdr e))

; firma: expresion-de-conjuntos -> expresion-de-conjuntos
(define (primer-operando e)
  (cadr e))

; firma: expresion-de-conjuntos -> expresion-de-conjuntos
(define (segundo-operando e)
  (caddr e))

; Como valor-logico: un literal es su propio valor, y para una operación
; un case sobre el símbolo elige la función de la sección 3.8. El
; complemento tiene un solo operando.
; firma: expresion-de-conjuntos -> (conjunto-de a)
(define (valor-de-conjunto e)
  (if (literal? e)
      (elementos e)
      (case (operador e)
        ((union) (union (valor-de-conjunto (primer-operando e))
                        (valor-de-conjunto (segundo-operando e))))
        ((interseccion) (interseccion (valor-de-conjunto (primer-operando e))
                                      (valor-de-conjunto (segundo-operando e))))
        ((diferencia) (diferencia (valor-de-conjunto (primer-operando e))
                                  (valor-de-conjunto (segundo-operando e))))
        ((producto) (producto-de-conjuntos (valor-de-conjunto (primer-operando e))
                                           (valor-de-conjunto (segundo-operando e))))
        ((complemento) (diferencia universo
                                   (valor-de-conjunto (primer-operando e)))))))

; Se calculan los dos valores y se comparan como conjuntos.
; firma: expresion-de-conjuntos expresion-de-conjuntos -> booleano
(define (contenida? e1 e2)
  (subconjunto? (valor-de-conjunto e1) (valor-de-conjunto e2)))

; firma: expresion-de-conjuntos expresion-de-conjuntos -> booleano
(define (equivalentes? e1 e2)
  (conjuntos-iguales? (valor-de-conjunto e1) (valor-de-conjunto e2)))
;;; alternativa con-auxiliar
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))

; firma: a (conjunto-de b) (lista-de (lista a b)) -> (lista-de (lista a b))
(define (pares-delante x b resto)
  (if (null? b)
      resto
      (cons (list x (car b)) (pares-delante x (cdr b) resto))))

; firma: (conjunto-de a) (conjunto-de b) -> (conjunto-de (lista a b))
(define (producto-de-conjuntos a b)
  (if (null? a)
      '()
      (pares-delante (car a) b (producto-de-conjuntos (cdr a) b))))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define universo (intervalo 0 99))

; firma: expresion-de-conjuntos -> simbolo
(define (operador e)
  (car e))

; firma: expresion-de-conjuntos -> booleano
(define (literal? e)
  (eq? (operador e) 'conjunto))

; firma: expresion-de-conjuntos -> (conjunto-de a)
(define (elementos e)
  (cdr e))

; firma: expresion-de-conjuntos -> expresion-de-conjuntos
(define (primer-operando e)
  (cadr e))

; firma: expresion-de-conjuntos -> expresion-de-conjuntos
(define (segundo-operando e)
  (caddr e))

; Como valor y valor-de-operacion: el significado de cada operador
; binario va en una auxiliar que recibe dos conjuntos ya calculados.
; firma: simbolo (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (conjunto-de-operacion op a b)
  (case op
    ((union) (union a b))
    ((interseccion) (interseccion a b))
    ((diferencia) (diferencia a b))
    ((producto) (producto-de-conjuntos a b))))

; Tres formas: un literal, el complemento, con un operando, y una
; operación binaria.
; firma: expresion-de-conjuntos -> (conjunto-de a)
(define (valor-de-conjunto e)
  (cond ((literal? e) (elementos e))
        ((eq? (operador e) 'complemento)
         (diferencia universo (valor-de-conjunto (primer-operando e))))
        (else (conjunto-de-operacion (operador e)
                                     (valor-de-conjunto (primer-operando e))
                                     (valor-de-conjunto (segundo-operando e))))))

; firma: expresion-de-conjuntos expresion-de-conjuntos -> booleano
(define (contenida? e1 e2)
  (subconjunto? (valor-de-conjunto e1) (valor-de-conjunto e2)))

; firma: expresion-de-conjuntos expresion-de-conjuntos -> booleano
(define (equivalentes? e1 e2)
  (conjuntos-iguales? (valor-de-conjunto e1) (valor-de-conjunto e2)))
;;; pruebas
; Para comparar sin depender del orden: el obtenido no tiene repetidos
; y tiene los mismos elementos que el esperado.
(define (sin-repetidos-de-prueba? l)
  (cond ((null? l) #t)
        ((member (car l) (cdr l)) #f)
        (else (sin-repetidos-de-prueba? (cdr l)))))
(define (incluida-de-prueba? a b)
  (cond ((null? a) #t)
        ((member (car a) b) (incluida-de-prueba? (cdr a) b))
        (else #f)))
(define (mismo-conjunto-de-prueba? obtenido esperado)
  (and (sin-repetidos-de-prueba? obtenido)
       (incluida-de-prueba? obtenido esperado)
       (incluida-de-prueba? esperado obtenido)))
(define a-de-prueba '(conjunto 1 2 3 4))
(define b-de-prueba '(conjunto 3 4 5))
(probar "un literal"
        (mismo-conjunto-de-prueba? (valor-de-conjunto a-de-prueba) '(1 2 3 4))
        #t)
(probar "el literal vacío" (valor-de-conjunto '(conjunto)) '())
(probar "una unión"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto (list 'union a-de-prueba b-de-prueba))
         '(1 2 3 4 5))
        #t)
(probar "una intersección"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto (list 'interseccion a-de-prueba b-de-prueba))
         '(3 4))
        #t)
(probar "una diferencia"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto (list 'diferencia a-de-prueba b-de-prueba))
         '(1 2))
        #t)
(probar "la diferencia al revés"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto (list 'diferencia b-de-prueba a-de-prueba))
         '(5))
        #t)
(probar "un producto"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto '(producto (conjunto 1 2) (conjunto a b)))
         '((1 a) (1 b) (2 a) (2 b)))
        #t)
(probar "con símbolos"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto '(union (conjunto mate te) (conjunto te cafe)))
         '(mate te cafe))
        #t)
(probar "anidada"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto (list 'union
                                  (list 'interseccion a-de-prueba b-de-prueba)
                                  (list 'diferencia b-de-prueba a-de-prueba)))
         '(3 4 5))
        #t)
(probar "el complemento tiene los demás del universo"
        (length (valor-de-conjunto '(complemento (conjunto 1 2 3))))
        97)
(probar "el complemento tiene el 0 y el 99"
        (and (member 0 (valor-de-conjunto '(complemento (conjunto 1 2 3))))
             (member 99 (valor-de-conjunto '(complemento (conjunto 1 2 3))))
             #t)
        #t)
(probar "el complemento no tiene los del operando"
        (member 2 (valor-de-conjunto '(complemento (conjunto 1 2 3))))
        #f)
(probar "el complemento del vacío es el universo"
        (length (valor-de-conjunto '(complemento (conjunto))))
        100)
(probar "el complemento del complemento"
        (mismo-conjunto-de-prueba?
         (valor-de-conjunto '(complemento (complemento (conjunto 5 7))))
         '(5 7))
        #t)
(probar "contenida: la intersección en uno de los dos"
        (contenida? (list 'interseccion a-de-prueba b-de-prueba) a-de-prueba)
        #t)
(probar "contenida: no" (contenida? a-de-prueba b-de-prueba) #f)
(probar "contenida: el vacío en cualquiera" (contenida? '(conjunto) b-de-prueba) #t)
(probar "contenida: la diferencia, fuera del otro"
        (contenida? (list 'diferencia a-de-prueba b-de-prueba)
                    (list 'complemento b-de-prueba))
        #t)
(probar "equivalentes: la unión en los dos órdenes"
        (equivalentes? (list 'union a-de-prueba b-de-prueba)
                       (list 'union b-de-prueba a-de-prueba))
        #t)
(probar "equivalentes: dos listas distintas, el mismo conjunto"
        (equivalentes? '(conjunto 1 2 3) '(conjunto 3 1 2))
        #t)
(probar "equivalentes: las dos diferencias no"
        (equivalentes? (list 'diferencia a-de-prueba b-de-prueba)
                       (list 'diferencia b-de-prueba a-de-prueba))
        #f)
(probar "equivalentes: el producto no es conmutativo"
        (equivalentes? '(producto (conjunto 1) (conjunto 2))
                       '(producto (conjunto 2) (conjunto 1)))
        #f)
(probar "equivalentes: una ley de De Morgan"
        (equivalentes? (list 'complemento (list 'union a-de-prueba b-de-prueba))
                       (list 'interseccion
                             (list 'complemento a-de-prueba)
                             (list 'complemento b-de-prueba)))
        #t)
(probar "equivalentes: la diferencia es la intersección con el complemento"
        (equivalentes? (list 'diferencia a-de-prueba b-de-prueba)
                       (list 'interseccion a-de-prueba (list 'complemento b-de-prueba)))
        #t)
