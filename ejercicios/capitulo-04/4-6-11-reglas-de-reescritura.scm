; fuentes: ML-10-ej1, ML-10-ej2, ML-10.6, ML-10.7, ML-10.8, ML-10.9, ML-10.10
;;; propuesto
; La barrera de los términos. Un término es una cifra (un número del 0
; al 9), un sucesor (s t), una operación (op t1 t2) con op igual a +, *
; o -, o un numeral decimal (decimal c1 c2 ...), con una o más cifras.
; firma: termino -> booleano
(define (cifra? t)
  (number? t))

; firma: termino -> booleano
(define (cero? t)
  (eqv? t 0))

; firma: termino -> termino
(define (crea-sucesor t)
  (list 's t))

; firma: termino -> booleano
(define (sucesor? t)
  (and (pair? t) (eq? (car t) 's)))

; El término del que t es el sucesor.
; firma: termino -> termino
(define (predecesor t)
  (cadr t))

; firma: simbolo termino termino -> termino
(define (crea-operacion op t1 t2)
  (list op t1 t2))

; firma: termino -> simbolo
(define (operador t)
  (car t))

; firma: termino -> termino
(define (primer-operando t)
  (cadr t))

; firma: termino -> termino
(define (segundo-operando t)
  (caddr t))

; firma: (lista-de natural) -> termino
(define (crea-decimal cifras)
  (cons 'decimal cifras))

; firma: termino -> booleano
(define (decimal? t)
  (and (pair? t) (eq? (car t) 'decimal)))

; firma: termino -> (lista-de natural)
(define (cifras t)
  (cdr t))

; Dos auxiliares de listas, para los numerales decimales.
; firma: (lista-de a) -> a
(define (ultima-cifra l)
  (if (null? (cdr l))
      (car l)
      (ultima-cifra (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-la-ultima-cifra l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-la-ultima-cifra (cdr l)))))

; reducible-en-la-raiz?: ¿alguna regla se aplica al término entero?
; firma: termino -> booleano
(define (reducible-en-la-raiz? t)
  ...)

; reescrito-en-la-raiz: el término que da la regla que se aplica a la
; raíz de t. Solo se llama cuando hay una.
; firma: termino -> termino
(define (reescrito-en-la-raiz t)
  ...)

; reducible?: ¿alguna regla se aplica a t o a alguno de sus
; subtérminos?
; firma: termino -> booleano
(define (reducible? t)
  ...)

; reescrito: t después de un paso, con la regla que se aplica al primer
; subtérmino reducible en preorden. Solo se llama si t es reducible.
; firma: termino -> termino
(define (reescrito t)
  ...)

; forma-normal: la forma normal de t, a la que se llega repitiendo el
; paso hasta que ninguna regla se aplica.
; firma: termino -> termino
(define (forma-normal t)
  ...)
;;; solucion
; La barrera de los términos. Un término es una cifra (un número del 0
; al 9), un sucesor (s t), una operación (op t1 t2) con op igual a +, *
; o -, o un numeral decimal (decimal c1 c2 ...), con una o más cifras.
; firma: termino -> booleano
(define (cifra? t)
  (number? t))

; firma: termino -> booleano
(define (cero? t)
  (eqv? t 0))

; firma: termino -> termino
(define (crea-sucesor t)
  (list 's t))

; firma: termino -> booleano
(define (sucesor? t)
  (and (pair? t) (eq? (car t) 's)))

; El término del que t es el sucesor.
; firma: termino -> termino
(define (predecesor t)
  (cadr t))

; firma: simbolo termino termino -> termino
(define (crea-operacion op t1 t2)
  (list op t1 t2))

; firma: termino -> simbolo
(define (operador t)
  (car t))

; firma: termino -> termino
(define (primer-operando t)
  (cadr t))

; firma: termino -> termino
(define (segundo-operando t)
  (caddr t))

; firma: (lista-de natural) -> termino
(define (crea-decimal cifras)
  (cons 'decimal cifras))

; firma: termino -> booleano
(define (decimal? t)
  (and (pair? t) (eq? (car t) 'decimal)))

; firma: termino -> (lista-de natural)
(define (cifras t)
  (cdr t))

; Dos auxiliares de listas, para los numerales decimales.
; firma: (lista-de a) -> a
(define (ultima-cifra l)
  (if (null? (cdr l))
      (car l)
      (ultima-cifra (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-la-ultima-cifra l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-la-ultima-cifra (cdr l)))))

; Las reglas, una pregunta por cada forma del término. Una cifra
; distinta de 0 se reescribe; un sucesor nunca; un numeral decimal
; siempre. Una suma o un producto, según su primer operando; una resta,
; según los dos.
; firma: termino -> booleano
(define (reducible-en-la-raiz? t)
  (cond ((cifra? t) (> t 0))
        ((sucesor? t) #f)
        ((decimal? t) #t)
        (else
         (case (operador t)
           ((+ *) (or (cero? (primer-operando t))
                      (sucesor? (primer-operando t))))
           ((-) (or (cero? (segundo-operando t))
                    (and (sucesor? (primer-operando t))
                         (sucesor? (segundo-operando t)))))
           (else #f)))))

; El numeral de las cifras cs: con una sola, la cifra; con más, el
; numeral sin la última, por diez, más la última. Diez es (s 9).
; firma: (lista-de natural) -> termino
(define (decimal-reescrito cs)
  (if (null? (cdr cs))
      (car cs)
      (crea-operacion '+
                      (crea-operacion '* (crea-decimal (sin-la-ultima-cifra cs))
                                      (crea-sucesor 9))
                      (ultima-cifra cs))))

; Cada regla, a la derecha de su caso:
;   k            =>  (s k-1)            si k es una cifra distinta de 0
;   (+ 0 n)      =>  n
;   (+ (s m) n)  =>  (s (+ m n))
;   (* 0 n)      =>  0
;   (* (s m) n)  =>  (+ n (* m n))
;   (- m 0)      =>  m
;   (- (s m) (s n))  =>  (- m n)
;   (decimal ...)    =>  decimal-reescrito
; firma: termino -> termino
(define (reescrito-en-la-raiz t)
  (cond ((cifra? t) (crea-sucesor (- t 1)))
        ((decimal? t) (decimal-reescrito (cifras t)))
        (else
         (let ((a (primer-operando t))
               (b (segundo-operando t)))
           (case (operador t)
             ((+) (if (cero? a)
                      b
                      (crea-sucesor (crea-operacion '+ (predecesor a) b))))
             ((*) (if (cero? a)
                      0
                      (crea-operacion '+ b (crea-operacion '* (predecesor a) b))))
             ((-) (if (cero? b)
                      a
                      (crea-operacion '- (predecesor a) (predecesor b)))))))))

; La raíz primero; después, el subtérmino de un sucesor, o los operandos
; de una operación. Un numeral decimal siempre es reducible en la raíz.
; firma: termino -> booleano
(define (reducible? t)
  (cond ((reducible-en-la-raiz? t) #t)
        ((cifra? t) #f)
        ((sucesor? t) (reducible? (predecesor t)))
        (else (or (reducible? (primer-operando t))
                  (reducible? (segundo-operando t))))))

; Un paso: en la raíz si se puede; si no, en el primer subtérmino que
; sea reducible, de izquierda a derecha. El resto queda igual.
; firma: termino -> termino
(define (reescrito t)
  (cond ((reducible-en-la-raiz? t) (reescrito-en-la-raiz t))
        ((sucesor? t) (crea-sucesor (reescrito (predecesor t))))
        ((reducible? (primer-operando t))
         (crea-operacion (operador t)
                         (reescrito (primer-operando t))
                         (segundo-operando t)))
        (else (crea-operacion (operador t)
                              (primer-operando t)
                              (reescrito (segundo-operando t))))))

; firma: termino -> termino
(define (forma-normal t)
  (if (reducible? t)
      (forma-normal (reescrito t))
      t))
;;; alternativa una-pasada
; La barrera de los términos. Un término es una cifra (un número del 0
; al 9), un sucesor (s t), una operación (op t1 t2) con op igual a +, *
; o -, o un numeral decimal (decimal c1 c2 ...), con una o más cifras.
; firma: termino -> booleano
(define (cifra? t)
  (number? t))

; firma: termino -> booleano
(define (cero? t)
  (eqv? t 0))

; firma: termino -> termino
(define (crea-sucesor t)
  (list 's t))

; firma: termino -> booleano
(define (sucesor? t)
  (and (pair? t) (eq? (car t) 's)))

; El término del que t es el sucesor.
; firma: termino -> termino
(define (predecesor t)
  (cadr t))

; firma: simbolo termino termino -> termino
(define (crea-operacion op t1 t2)
  (list op t1 t2))

; firma: termino -> simbolo
(define (operador t)
  (car t))

; firma: termino -> termino
(define (primer-operando t)
  (cadr t))

; firma: termino -> termino
(define (segundo-operando t)
  (caddr t))

; firma: (lista-de natural) -> termino
(define (crea-decimal cifras)
  (cons 'decimal cifras))

; firma: termino -> booleano
(define (decimal? t)
  (and (pair? t) (eq? (car t) 'decimal)))

; firma: termino -> (lista-de natural)
(define (cifras t)
  (cdr t))

; Dos auxiliares de listas, para los numerales decimales.
; firma: (lista-de a) -> a
(define (ultima-cifra l)
  (if (null? (cdr l))
      (car l)
      (ultima-cifra (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-la-ultima-cifra l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-la-ultima-cifra (cdr l)))))

; Las reglas, una pregunta por cada forma del término. Una cifra
; distinta de 0 se reescribe; un sucesor nunca; un numeral decimal
; siempre. Una suma o un producto, según su primer operando; una resta,
; según los dos.
; firma: termino -> booleano
(define (reducible-en-la-raiz? t)
  (cond ((cifra? t) (> t 0))
        ((sucesor? t) #f)
        ((decimal? t) #t)
        (else
         (case (operador t)
           ((+ *) (or (cero? (primer-operando t))
                      (sucesor? (primer-operando t))))
           ((-) (or (cero? (segundo-operando t))
                    (and (sucesor? (primer-operando t))
                         (sucesor? (segundo-operando t)))))
           (else #f)))))

; El numeral de las cifras cs: con una sola, la cifra; con más, el
; numeral sin la última, por diez, más la última. Diez es (s 9).
; firma: (lista-de natural) -> termino
(define (decimal-reescrito cs)
  (if (null? (cdr cs))
      (car cs)
      (crea-operacion '+
                      (crea-operacion '* (crea-decimal (sin-la-ultima-cifra cs))
                                      (crea-sucesor 9))
                      (ultima-cifra cs))))

; Cada regla, a la derecha de su caso:
;   k            =>  (s k-1)            si k es una cifra distinta de 0
;   (+ 0 n)      =>  n
;   (+ (s m) n)  =>  (s (+ m n))
;   (* 0 n)      =>  0
;   (* (s m) n)  =>  (+ n (* m n))
;   (- m 0)      =>  m
;   (- (s m) (s n))  =>  (- m n)
;   (decimal ...)    =>  decimal-reescrito
; firma: termino -> termino
(define (reescrito-en-la-raiz t)
  (cond ((cifra? t) (crea-sucesor (- t 1)))
        ((decimal? t) (decimal-reescrito (cifras t)))
        (else
         (let ((a (primer-operando t))
               (b (segundo-operando t)))
           (case (operador t)
             ((+) (if (cero? a)
                      b
                      (crea-sucesor (crea-operacion '+ (predecesor a) b))))
             ((*) (if (cero? a)
                      0
                      (crea-operacion '+ b (crea-operacion '* (predecesor a) b))))
             ((-) (if (cero? b)
                      a
                      (crea-operacion '- (predecesor a) (predecesor b)))))))))

; Una sola pasada: paso-o-falso devuelve t después de un paso, o #f si
; ninguna regla se aplica en ningún lugar. Así, cada paso recorre el
; término una vez, sin preguntar antes reducible? en cada nivel.
; firma: termino -> termino o #f
(define (paso-o-falso t)
  (cond ((reducible-en-la-raiz? t) (reescrito-en-la-raiz t))
        ((cifra? t) #f)
        ((sucesor? t)
         (let ((adentro (paso-o-falso (predecesor t))))
           (if adentro
               (crea-sucesor adentro)
               #f)))
        (else
         (let ((primero (paso-o-falso (primer-operando t))))
           (if primero
               (crea-operacion (operador t) primero (segundo-operando t))
               (let ((segundo (paso-o-falso (segundo-operando t))))
                 (if segundo
                     (crea-operacion (operador t) (primer-operando t) segundo)
                     #f)))))))

; firma: termino -> booleano
(define (reducible? t)
  (if (paso-o-falso t) #t #f))

; firma: termino -> termino
(define (reescrito t)
  (paso-o-falso t))

; firma: termino -> termino
(define (forma-normal t)
  (let ((siguiente (paso-o-falso t)))
    (if siguiente
        (forma-normal siguiente)
        t)))
;;; pruebas
; El numeral de n en la forma con sucesor: n veces s sobre el 0.
(define (numeral n)
  (if (= n 0)
      0
      (crea-sucesor (numeral (- n 1)))))
(probar "una cifra es reducible" (reducible-en-la-raiz? 3) #t)
(probar "el 0 no es reducible" (reducible-en-la-raiz? 0) #f)
(probar "una suma con 2 adelante no es reducible en la raíz"
        (reducible-en-la-raiz? (crea-operacion '+ 2 1))
        #f)
(probar "una resta de dos sucesores es reducible en la raíz"
        (reducible-en-la-raiz? (crea-operacion '- (numeral 2) (numeral 1)))
        #t)
(probar "una resta de 0 menos un sucesor no tiene regla"
        (reducible-en-la-raiz? (crea-operacion '- 0 (numeral 1)))
        #f)
(probar "regla de una cifra" (reescrito-en-la-raiz 3) '(s 2))
(probar "regla de la suma con 0" (reescrito-en-la-raiz (crea-operacion '+ 0 4)) 4)
(probar "regla de la suma con un sucesor"
        (reescrito-en-la-raiz (crea-operacion '+ (crea-sucesor 1) 3))
        '(s (+ 1 3)))
(probar "regla del producto con 0" (reescrito-en-la-raiz (crea-operacion '* 0 7)) 0)
(probar "regla del producto con un sucesor"
        (reescrito-en-la-raiz (crea-operacion '* (crea-sucesor 1) 4))
        '(+ 4 (* 1 4)))
(probar "regla de la resta de 0" (reescrito-en-la-raiz (crea-operacion '- 5 0)) 5)
(probar "regla de la resta de dos sucesores"
        (reescrito-en-la-raiz (crea-operacion '- (crea-sucesor 4) (crea-sucesor 1)))
        '(- 4 1))
(probar "regla de un numeral de una cifra" (reescrito-en-la-raiz (crea-decimal '(7))) 7)
(probar "regla de un numeral de dos cifras"
        (reescrito-en-la-raiz (crea-decimal '(1 2)))
        '(+ (* (decimal 1) (s 9)) 2))
(probar "un sucesor de 0 no es reducible" (reducible? (numeral 3)) #f)
(probar "un sucesor de una cifra es reducible" (reducible? (crea-sucesor 2)) #t)
(probar "una resta trabada no es reducible"
        (reducible? (crea-operacion '- 0 (numeral 2)))
        #f)
(probar "un paso adentro del primer operando"
        (reescrito (crea-operacion '+ 2 1))
        '(+ (s 1) 1))
(probar "un paso en la raíz" (reescrito '(+ (s 1) 1)) '(s (+ 1 1)))
(probar "un paso adentro de un sucesor" (reescrito '(s (+ 0 3))) '(s 3))
(probar "un paso en el segundo operando" (reescrito '(- (s 0) 4)) '(- (s 0) (s 3)))
(probar "el primer paso de MacLennan" (reescrito '(* (+ 2 1) 4)) '(* (+ (s 1) 1) 4))
(probar "un paso en la raíz no toca los operandos" (reescrito '(+ 0 (* 2 2))) '(* 2 2))
(probar "forma normal de una cifra" (forma-normal 4) (numeral 4))
(probar "forma normal de 0" (forma-normal 0) 0)
(probar "forma normal de (s 2)" (forma-normal '(s 2)) (numeral 3))
(probar "forma normal de 1 + (s 0)" (forma-normal '(+ 1 (s 0))) (numeral 2))
(probar "forma normal de (s (1 + 1)) × 4" (forma-normal '(* (s (+ 1 1)) 4)) (numeral 12))
(probar "forma normal de 3 × 2" (forma-normal '(* 3 2)) (numeral 6))
(probar "forma normal de (2 − 1) × 3" (forma-normal '(* (- 2 1) 3)) (numeral 3))
(probar "forma normal de (2 + 1) × 4" (forma-normal '(* (+ 2 1) 4)) (numeral 12))
(probar "forma normal de una resta que no alcanza"
        (forma-normal '(- 2 3))
        '(- 0 (s 0)))
(probar "forma normal de un numeral decimal" (forma-normal '(decimal 1 2)) (numeral 12))
(probar "forma normal con un numeral de tres cifras"
        (forma-normal '(- (decimal 1 0 3) (decimal 9 8)))
        (numeral 5))
(probar "forma normal de una suma con un numeral"
        (forma-normal '(+ (decimal 2 0) 7))
        (numeral 27))
(probar-error "un numeral sin cifras no es un término" (forma-normal '(decimal)))
;;; contexto
(define (crea-sucesor t)
  (list 's t))

(define (crea-operacion op t1 t2)
  (list op t1 t2))
;;; escribir
; ? El árbol del sucesor de 2.
(crea-sucesor 2)
; El sucesor de la cifra 2: (s 2). Todavía no está en forma normal, porque la cifra 2 se reescribe como (s 1).
; ? El árbol de 1 + (sucesor de 0).
(crea-operacion '+ 1 (crea-sucesor 0))
; Una suma con la cifra 1 a la izquierda y el sucesor de 0 a la derecha: (+ 1 (s 0)).
; ? El árbol de [sucesor de (1 + 1)] × 4.
(crea-operacion '* (crea-sucesor (crea-operacion '+ 1 1)) 4)
; El producto tiene a la izquierda el sucesor de una suma: (* (s (+ 1 1)) 4).
; ? El árbol de 3 × 2.
(crea-operacion '* 3 2)
; Un producto de dos cifras: (* 3 2).
; ? El árbol de (2 − 1) × 3.
(crea-operacion '* (crea-operacion '- 2 1) 3)
; El producto se hace último, y por eso es la raíz: (* (- 2 1) 3).
