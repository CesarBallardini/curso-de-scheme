; fuentes: COMP210-S03-Lab14, CS017-F07-Lab09, CS017-F17-Lab11, WFM-ej-minimax
;;; propuesto
; El juego de dos montones del ejemplo 5-1-estrategias-de-nim: en cada
; turno se sacan una o más fichas de un montón, y gana quien saca la
; última. El bloque trae su interfaz. El valor de un estado, para el
; jugador al que le toca jugar, es 1 si puede ganar juegue lo que juegue
; el otro, y -1 si no. Escribir:
; A. jugadas-posibles: todas las jugadas de un estado, primero las del
;    montón 1 y después las del 2, cada una de 1 ficha en adelante.
; B. valor: con un estado terminado, el que juega ya perdió: -1. Si no,
;    el valor de cada jugada es el opuesto del valor del estado
;    siguiente para el otro jugador, y el del estado es el mayor.
; C. estrategia-minimax: una estrategia como las del ejemplo, la jugada
;    de mayor valor (en un empate, la primera), con argumento-maximo.
; Los montones de las pruebas tienen hasta 3 y 4 fichas.
; (jugadas-posibles (crea-estado 1 2))
; ⇒ ((jugada 1 1) (jugada 1 2) (jugada 2 2))
; (valor (crea-estado 1 1)) ; ⇒ -1
; (estrategia-minimax (crea-estado 1 2)) ; ⇒ (jugada 1 2)

; Del ejemplo 5-1-estrategias-de-nim.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; De la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; De la sección 5.2.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; Del ejemplo 5-9-mochila.
; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: estado -> (lista-de jugada)
(define (jugadas-posibles estado)
  ...)

; firma: estado -> entero
(define (valor estado)
  ...)

; firma: estado -> jugada
(define (estrategia-minimax estado)
  ...)
;;; solucion
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; Para cada montón, de 1 ficha a todas las que tiene.
; firma: estado -> (lista-de jugada)
(define (jugadas-posibles estado)
  (mapeo-aplanado (lambda (monton)
                    (map (lambda (k) (crea-jugada k monton))
                         (intervalo 1 (fichas-en estado monton))))
                  '(1 2)))

; Negamax: lo que es bueno para uno es malo para el otro, y el valor de
; una jugada es el opuesto del valor del estado que deja.
; firma: estado -> entero
(define (valor estado)
  (if (terminado? estado)
      -1
      (apply max (map (lambda (j) (- (valor (estado-siguiente estado j))))
                      (jugadas-posibles estado)))))

; firma: estado -> jugada
(define (estrategia-minimax estado)
  (argumento-maximo (lambda (j) (- (valor (estado-siguiente estado j))))
                    (jugadas-posibles estado)))
;;; alternativa maximo-y-minimo
; El minimax con dos funciones: valor-al-jugar mide desde el jugador al
; que le toca, que elige el máximo; valor-al-esperar, desde el mismo
; jugador cuando le toca al otro, que elige el mínimo. Un estado
; terminado vale -1 si le toca jugar (el otro sacó la última) y 1 si
; espera.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (a -> numero) (lista-no-vacia-de a) -> a
(define (argumento-maximo f l)
  (let buscar ((elegido (car l)) (valor (f (car l))) (resto (cdr l)))
    (if (null? resto)
        elegido
        (let ((otro (f (car resto))))
          (if (> otro valor)
              (buscar (car resto) otro (cdr resto))
              (buscar elegido valor (cdr resto)))))))

; firma: estado -> (lista-de jugada)
(define (jugadas-posibles estado)
  (mapeo-aplanado (lambda (monton)
                    (map (lambda (k) (crea-jugada k monton))
                         (intervalo 1 (fichas-en estado monton))))
                  '(1 2)))

; firma: estado -> entero
(define (valor-al-jugar estado)
  (if (terminado? estado)
      -1
      (apply max (map (lambda (j) (valor-al-esperar (estado-siguiente estado j)))
                      (jugadas-posibles estado)))))

; firma: estado -> entero
(define (valor-al-esperar estado)
  (if (terminado? estado)
      1
      (apply min (map (lambda (j) (valor-al-jugar (estado-siguiente estado j)))
                      (jugadas-posibles estado)))))

; firma: estado -> entero
(define (valor estado)
  (valor-al-jugar estado))

; firma: estado -> jugada
(define (estrategia-minimax estado)
  (argumento-maximo (lambda (j) (valor-al-esperar (estado-siguiente estado j)))
                    (jugadas-posibles estado)))
;;; alternativa cortando-al-ganar
; Los valores son solo 1 y -1: en cuanto una jugada deja al otro en un
; estado de valor -1, ya no hace falta mirar las demás. alguno? deja de
; recorrer en el primer éxito; es la idea de la poda alfa-beta, en el
; caso más simple.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: estado -> (lista-de jugada)
(define (jugadas-posibles estado)
  (mapeo-aplanado (lambda (monton)
                    (map (lambda (k) (crea-jugada k monton))
                         (intervalo 1 (fichas-en estado monton))))
                  '(1 2)))

; ganadora?: la jugada deja al otro en un estado perdido.
; firma: estado jugada -> booleano
(define (ganadora? estado j)
  (= (valor (estado-siguiente estado j)) -1))

; firma: estado -> entero
(define (valor estado)
  (if (alguno? (lambda (j) (ganadora? estado j)) (jugadas-posibles estado))
      1
      -1))

; La primera jugada ganadora; si no hay, todas valen -1, y la primera.
; firma: estado -> jugada
(define (estrategia-minimax estado)
  (let probar ((jugadas (jugadas-posibles estado)))
    (cond ((null? jugadas) (car (jugadas-posibles estado)))
          ((ganadora? estado (car jugadas)) (car jugadas))
          (else (probar (cdr jugadas))))))
;;; pruebas
(probar "jugadas: las del ejemplo"
        (jugadas-posibles (cons 1 2))
        '((jugada 1 1) (jugada 1 2) (jugada 2 2)))
(probar "jugadas: un montón vacío"
        (jugadas-posibles (cons 0 3))
        '((jugada 1 2) (jugada 2 2) (jugada 3 2)))
(probar "jugadas: terminado, ninguna" (jugadas-posibles (cons 0 0)) '())
(probar "jugadas: cuántas" (length (jugadas-posibles (cons 3 4))) 7)
(probar "valor: terminado" (valor (cons 0 0)) -1)
(probar "valor: un montón, se lo lleva entero" (valor (cons 0 3)) 1)
(probar "valor: uno y uno" (valor (cons 1 1)) -1)
(probar "valor: todos los estados de hasta 3 y 4 fichas"
        (map (lambda (a) (map (lambda (b) (valor (cons a b))) '(0 1 2 3 4))) '(0 1 2 3))
        '((-1 1 1 1 1) (1 -1 1 1 1) (1 1 -1 1 1) (1 1 1 -1 1)))
(probar "estrategia: igualar los montones" (estrategia-minimax (cons 1 2)) '(jugada 1 2))
(probar "estrategia: llevarse todo" (estrategia-minimax (cons 0 4)) '(jugada 4 2))
(probar "estrategia: igualar sacando del primero" (estrategia-minimax (cons 3 1)) '(jugada 2 1))
(probar "estrategia: perdido, la primera jugada" (estrategia-minimax (cons 2 2)) '(jugada 1 1))
(probar "estrategia: gana empezando contra quien saca todo el mayor"
        (let ((siguiente (lambda (e j)
                           (if (= (caddr j) 1)
                               (cons (- (car e) (cadr j)) (cdr e))
                               (cons (car e) (- (cdr e) (cadr j))))))
              (todas-del-mayor (lambda (e)
                                 (if (>= (car e) (cdr e))
                                     (list 'jugada (car e) 1)
                                     (list 'jugada (cdr e) 2)))))
          (let jugar ((e (cons 2 3)) (juega estrategia-minimax) (espera todas-del-mayor) (jugadas 0))
            (if (= 0 (+ (car e) (cdr e)))
                (if (odd? jugadas) 'gana-la-primera 'gana-la-segunda)
                (jugar (siguiente e (juega e)) espera juega (+ jugadas 1)))))
        'gana-la-primera)
(probar "estrategia: gana segunda contra quien saca de a una"
        (let ((siguiente (lambda (e j)
                           (if (= (caddr j) 1)
                               (cons (- (car e) (cadr j)) (cdr e))
                               (cons (car e) (- (cdr e) (cadr j))))))
              (una-del-primero (lambda (e)
                                 (if (> (car e) 0) (list 'jugada 1 1) (list 'jugada 1 2)))))
          (let jugar ((e (cons 3 4)) (juega una-del-primero) (espera estrategia-minimax) (jugadas 0))
            (if (= 0 (+ (car e) (cdr e)))
                (if (odd? jugadas) 'gana-la-primera 'gana-la-segunda)
                (jugar (siguiente e (juega e)) espera juega (+ jugadas 1)))))
        'gana-la-segunda)
