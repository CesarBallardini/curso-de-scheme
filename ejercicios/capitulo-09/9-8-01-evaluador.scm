; fuentes: PLLC-ej-evaluacion-uniforme, TAPL-5.3.8
;;; propuesto
; El evaluador del lenguaje del ejemplo 9-8-iswim, de dos maneras. Un
; valor es una constante o una abstracción. La evaluación es por valor,
; de izquierda a derecha, y no entra en las abstracciones.
;
; A. paso-de-evaluacion: t con un paso dado, o #f si t es un valor o
; está trabado. Las reglas, por forma:
; - (m n): si m no es un valor, el paso se da en m; si no, si n no es un
;   valor, en n; con los dos hechos, si m es (λ x p), el paso es [n/x]p.
; - (signo m n): primero m, después n; con los dos hechos, si son
;   números, el paso es el valor de la operación.
; - (si0 m n p): primero m; cuando m es un número, el paso es n si m es
;   0, y p si no. Las ramas no se tocan antes.
; Un término está trabado cuando no es un valor y ninguna regla le da un
; paso: una variable suelta, la suma de una abstracción, un número
; aplicado, o un término con una parte trabada donde toca dar el paso.
;    (paso-de-evaluacion '(+ (+ 1 2) (+ 3 4)))      ; ⇒ (+ 3 (+ 3 4))
;    (paso-de-evaluacion '((λ x (* x x)) (+ 1 2)))  ; ⇒ ((λ x (* x x)) 3)
;    (paso-de-evaluacion '((λ x (* x x)) 3))        ; ⇒ (* 3 3)
;    (paso-de-evaluacion '(λ x (+ 1 2)))            ; ⇒ #f
;    (paso-de-evaluacion '(+ (λ x x) 1))            ; ⇒ #f
;
; B. evaluado: (evaluado t tope) da pasos desde t. Si llega a un valor
; en a lo sumo tope pasos, es ese valor; si llega a un término trabado,
; el símbolo error; si necesita más pasos, el símbolo demasiados-pasos.
;    (evaluado '((λ x (* x x)) (+ 1 2)) 10)         ; ⇒ 9
;    (evaluado '(+ (λ x x) 1) 10)                   ; ⇒ error
;    (evaluado '((λ x (x x)) (λ x (x x))) 10)       ; ⇒ demasiados-pasos
;
; C. evaluado-gran-paso: el mismo resultado sin dar pasos, recursivo
; sobre la forma del término, como valor-de en el ejemplo 9-8-iswim,
; pero con error cuando el programa se traba. No lleva tope: Verificar
; la llama solo con programas que terminan.
;    (evaluado-gran-paso '((λ x (* x x)) (+ 1 2)))  ; ⇒ 9
;    (evaluado-gran-paso '((λ x (x 1)) 2))          ; ⇒ error
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)
; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))
; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))
; firma: termino -> termino
(define (operador-de t)
  (car t))
; firma: termino -> termino
(define (operando-de t)
  (cadr t))
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; Lo nuevo de la etapa 9.8 (ejemplo 9-8-iswim): una constante es un
; número; una operación, (signo m n), con uno de los signos + - * =; un
; condicional, (si0 m n p).
; firma: valor -> booleano
(define (constante? t)
  (number? t))
; firma: valor -> booleano
(define (operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; firma: termino -> simbolo
(define (signo-de t)
  (car t))
; firma: termino -> termino
(define (primer-argumento t)
  (cadr t))
; firma: termino -> termino
(define (segundo-argumento t)
  (caddr t))
; firma: simbolo termino termino -> termino
(define (crea-operacion signo m n)
  (list signo m n))
; firma: valor -> booleano
(define (condicional? t)
  (and (list? t)
       (= (length t) 4)
       (eq? (car t) 'si0)))
; firma: termino -> termino
(define (condicion-de t)
  (cadr t))
; firma: termino -> termino
(define (rama-cero-de t)
  (caddr t))
; firma: termino -> termino
(define (rama-otro-de t)
  (cadddr t))
; firma: termino termino termino -> termino
(define (crea-condicional m n p)
  (list 'si0 m n p))

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; libre-en? y libres, de la etapa 9.2, con los casos nuevos: una
; constante no tiene variables; una operación y un condicional tienen
; las de sus partes.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((constante? t) #f)
        ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        ((operacion? t)
         (or (libre-en? x (primer-argumento t))
             (libre-en? x (segundo-argumento t))))
        ((condicional? t)
         (or (libre-en? x (condicion-de t))
             (libre-en? x (rama-cero-de t))
             (libre-en? x (rama-otro-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((constante? t) '())
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        ((operacion? t)
         (union (libres (primer-argumento t))
                (libres (segundo-argumento t))))
        ((condicional? t)
         (union (libres (condicion-de t))
                (union (libres (rama-cero-de t))
                       (libres (rama-otro-de t)))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; nombre-nuevo, de la etapa 9.3 (dada), con cifra? de la 9.1: el primero
; de x1, x2, … que no está tomado, con la raíz del nombre x.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))

; sustituido: [n/x]m, de la etapa 9.3, con los casos nuevos: una
; constante queda como está, y en una operación o un condicional se
; sustituye en cada parte, como en una aplicación.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((constante? m) m)
        ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((operacion? m)
         (crea-operacion (signo-de m)
                         (sustituido n x (primer-argumento m))
                         (sustituido n x (segundo-argumento m))))
        ((condicional? m)
         (crea-condicional (sustituido n x (condicion-de m))
                           (sustituido n x (rama-cero-de m))
                           (sustituido n x (rama-otro-de m))))
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; La regla δ: el valor de una operación cuyos dos argumentos ya son
; números. La igualdad da 1 si son iguales y 0 si no: el lenguaje no
; tiene booleanos, y el 0 hace de falso.
; firma: simbolo numero numero -> numero
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Un valor: una constante o una abstracción.
; firma: termino -> booleano
(define (valor? t)
  (or (constante? t)
      (abstraccion? t)))

; firma: termino -> (o-falso termino)
(define (paso-de-evaluacion t)
  ...)

; firma: termino natural -> (termino o simbolo)
(define (evaluado t tope)
  ...)

; firma: termino -> (termino o simbolo)
(define (evaluado-gran-paso t)
  ...)
;;; solucion
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)
; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))
; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))
; firma: termino -> termino
(define (operador-de t)
  (car t))
; firma: termino -> termino
(define (operando-de t)
  (cadr t))
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; Lo nuevo de la etapa 9.8 (ejemplo 9-8-iswim): una constante es un
; número; una operación, (signo m n), con uno de los signos + - * =; un
; condicional, (si0 m n p).
; firma: valor -> booleano
(define (constante? t)
  (number? t))
; firma: valor -> booleano
(define (operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; firma: termino -> simbolo
(define (signo-de t)
  (car t))
; firma: termino -> termino
(define (primer-argumento t)
  (cadr t))
; firma: termino -> termino
(define (segundo-argumento t)
  (caddr t))
; firma: simbolo termino termino -> termino
(define (crea-operacion signo m n)
  (list signo m n))
; firma: valor -> booleano
(define (condicional? t)
  (and (list? t)
       (= (length t) 4)
       (eq? (car t) 'si0)))
; firma: termino -> termino
(define (condicion-de t)
  (cadr t))
; firma: termino -> termino
(define (rama-cero-de t)
  (caddr t))
; firma: termino -> termino
(define (rama-otro-de t)
  (cadddr t))
; firma: termino termino termino -> termino
(define (crea-condicional m n p)
  (list 'si0 m n p))

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; libre-en? y libres, de la etapa 9.2, con los casos nuevos: una
; constante no tiene variables; una operación y un condicional tienen
; las de sus partes.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((constante? t) #f)
        ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        ((operacion? t)
         (or (libre-en? x (primer-argumento t))
             (libre-en? x (segundo-argumento t))))
        ((condicional? t)
         (or (libre-en? x (condicion-de t))
             (libre-en? x (rama-cero-de t))
             (libre-en? x (rama-otro-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((constante? t) '())
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        ((operacion? t)
         (union (libres (primer-argumento t))
                (libres (segundo-argumento t))))
        ((condicional? t)
         (union (libres (condicion-de t))
                (union (libres (rama-cero-de t))
                       (libres (rama-otro-de t)))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; nombre-nuevo, de la etapa 9.3 (dada), con cifra? de la 9.1: el primero
; de x1, x2, … que no está tomado, con la raíz del nombre x.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))

; sustituido: [n/x]m, de la etapa 9.3, con los casos nuevos: una
; constante queda como está, y en una operación o un condicional se
; sustituye en cada parte, como en una aplicación.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((constante? m) m)
        ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((operacion? m)
         (crea-operacion (signo-de m)
                         (sustituido n x (primer-argumento m))
                         (sustituido n x (segundo-argumento m))))
        ((condicional? m)
         (crea-condicional (sustituido n x (condicion-de m))
                           (sustituido n x (rama-cero-de m))
                           (sustituido n x (rama-otro-de m))))
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; La regla δ: el valor de una operación cuyos dos argumentos ya son
; números. La igualdad da 1 si son iguales y 0 si no: el lenguaje no
; tiene booleanos, y el 0 hace de falso.
; firma: simbolo numero numero -> numero
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Un valor: una constante o una abstracción.
; firma: termino -> booleano
(define (valor? t)
  (or (constante? t)
      (abstraccion? t)))

; Un paso por valor. Un valor no tiene paso, y una variable suelta
; tampoco. En las demás formas, las partes se miran de izquierda a
; derecha: si una no es un valor, el paso se da adentro de ella; con
; todas las partes hechas, se aplica la regla de la forma, si se puede.
; firma: termino -> (o-falso termino)
(define (paso-de-evaluacion t)
  (cond ((valor? t) #f)
        ((variable? t) #f)
        ((operacion? t)
         (let ((a (primer-argumento t))
               (b (segundo-argumento t)))
           (cond ((not (valor? a))
                  (let ((s (paso-de-evaluacion a)))
                    (if s (crea-operacion (signo-de t) s b) #f)))
                 ((not (valor? b))
                  (let ((s (paso-de-evaluacion b)))
                    (if s (crea-operacion (signo-de t) a s) #f)))
                 ((and (constante? a) (constante? b))       ; la regla δ
                  (valor-de-operacion (signo-de t) a b))
                 (else #f))))
        ((condicional? t)
         (let ((c (condicion-de t)))
           (cond ((not (valor? c))
                  (let ((s (paso-de-evaluacion c)))
                    (if s
                        (crea-condicional s (rama-cero-de t) (rama-otro-de t))
                        #f)))
                 ((not (constante? c)) #f)
                 ((= c 0) (rama-cero-de t))
                 (else (rama-otro-de t)))))
        (else
         (let ((f (operador-de t))
               (a (operando-de t)))
           (cond ((not (valor? f))
                  (let ((s (paso-de-evaluacion f)))
                    (if s (crea-aplicacion s a) #f)))
                 ((not (valor? a))
                  (let ((s (paso-de-evaluacion a)))
                    (if s (crea-aplicacion f s) #f)))
                 ((abstraccion? f)                          ; la regla β
                  (sustituido a (parametro-de f) (cuerpo-de f)))
                 (else #f))))))

; Con un paso, se sigue, si el tope lo permite. Sin paso, t es un valor
; o está trabado.
; firma: termino natural -> (termino o simbolo)
(define (evaluado t tope)
  (let ((s (paso-de-evaluacion t)))
    (cond (s (if (= tope 0)
                 'demasiados-pasos
                 (evaluado s (- tope 1))))
          ((valor? t) t)
          (else 'error))))

; De una vez, como valor-de en el ejemplo 9-8-iswim, pero con el
; resultado de cada parte mirado antes de seguir: si es error, o no es
; de la clase que la forma necesita, el resultado es error.
; firma: termino -> (termino o simbolo)
(define (evaluado-gran-paso t)
  (cond ((valor? t) t)
        ((variable? t) 'error)
        ((operacion? t)
         (let ((a (evaluado-gran-paso (primer-argumento t))))
           (if (eq? a 'error)
               'error
               (let ((b (evaluado-gran-paso (segundo-argumento t))))
                 (if (and (constante? a) (constante? b))
                     (valor-de-operacion (signo-de t) a b)
                     'error)))))
        ((condicional? t)
         (let ((c (evaluado-gran-paso (condicion-de t))))
           (cond ((not (constante? c)) 'error)
                 ((= c 0) (evaluado-gran-paso (rama-cero-de t)))
                 (else (evaluado-gran-paso (rama-otro-de t))))))
        (else
         (let ((f (evaluado-gran-paso (operador-de t))))
           (if (eq? f 'error)
               'error
               (let ((a (evaluado-gran-paso (operando-de t))))
                 (if (and (abstraccion? f) (valor? a))
                     (evaluado-gran-paso
                      (sustituido a (parametro-de f) (cuerpo-de f)))
                     'error)))))))
;;; alternativa con-auxiliares
; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)
; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))
; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))
; firma: termino -> termino
(define (operador-de t)
  (car t))
; firma: termino -> termino
(define (operando-de t)
  (cadr t))
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; Lo nuevo de la etapa 9.8 (ejemplo 9-8-iswim): una constante es un
; número; una operación, (signo m n), con uno de los signos + - * =; un
; condicional, (si0 m n p).
; firma: valor -> booleano
(define (constante? t)
  (number? t))
; firma: valor -> booleano
(define (operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; firma: termino -> simbolo
(define (signo-de t)
  (car t))
; firma: termino -> termino
(define (primer-argumento t)
  (cadr t))
; firma: termino -> termino
(define (segundo-argumento t)
  (caddr t))
; firma: simbolo termino termino -> termino
(define (crea-operacion signo m n)
  (list signo m n))
; firma: valor -> booleano
(define (condicional? t)
  (and (list? t)
       (= (length t) 4)
       (eq? (car t) 'si0)))
; firma: termino -> termino
(define (condicion-de t)
  (cadr t))
; firma: termino -> termino
(define (rama-cero-de t)
  (caddr t))
; firma: termino -> termino
(define (rama-otro-de t)
  (cadddr t))
; firma: termino termino termino -> termino
(define (crea-condicional m n p)
  (list 'si0 m n p))

; Los conjuntos de la sección 3.8, dados: pertenece? (3.2), agregado,
; sin-todos (3-8-01) y union (3-8-interseccion).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; libre-en? y libres, de la etapa 9.2, con los casos nuevos: una
; constante no tiene variables; una operación y un condicional tienen
; las de sus partes.
; firma: simbolo termino -> booleano
(define (libre-en? x t)
  (cond ((constante? t) #f)
        ((variable? t) (eq? (nombre-de-variable t) x))
        ((abstraccion? t)
         (and (not (eq? (parametro-de t) x))
              (libre-en? x (cuerpo-de t))))
        ((operacion? t)
         (or (libre-en? x (primer-argumento t))
             (libre-en? x (segundo-argumento t))))
        ((condicional? t)
         (or (libre-en? x (condicion-de t))
             (libre-en? x (rama-cero-de t))
             (libre-en? x (rama-otro-de t))))
        (else (or (libre-en? x (operador-de t))
                  (libre-en? x (operando-de t))))))
; firma: termino -> (conjunto-de simbolo)
(define (libres t)
  (cond ((constante? t) '())
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres (cuerpo-de t))))
        ((operacion? t)
         (union (libres (primer-argumento t))
                (libres (segundo-argumento t))))
        ((condicional? t)
         (union (libres (condicion-de t))
                (union (libres (rama-cero-de t))
                       (libres (rama-otro-de t)))))
        (else (union (libres (operador-de t))
                     (libres (operando-de t))))))

; nombre-nuevo, de la etapa 9.3 (dada), con cifra? de la 9.1: el primero
; de x1, x2, … que no está tomado, con la raíz del nombre x.
; firma: caracter -> booleano
(define (cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
; La raíz de un nombre son sus caracteres sin las cifras del final. Al
; revés, las cifras del final quedan adelante, y se saltean.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-cifras-adelante cs)
  (cond ((null? cs) '())
        ((cifra? (car cs)) (sin-cifras-adelante (cdr cs)))
        (else cs)))
; firma: simbolo -> cadena
(define (raiz-del-nombre x)
  (list->string
   (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x)))))))
; El nombre raiz seguido del número k: "y" y 2 dan y2.
; firma: cadena natural-positivo -> simbolo
(define (nombre-numerado raiz k)
  (string->symbol (string-append raiz (number->string k))))
; El primero de los nombres numerados desde k que no está tomado.
; firma: cadena natural-positivo (conjunto-de simbolo) -> simbolo
(define (primer-nombre-libre raiz k tomados)
  (if (pertenece? (nombre-numerado raiz k) tomados)
      (primer-nombre-libre raiz (+ k 1) tomados)
      (nombre-numerado raiz k)))
; firma: simbolo (conjunto-de simbolo) -> simbolo
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (raiz-del-nombre x) 1 tomados))

; sustituido: [n/x]m, de la etapa 9.3, con los casos nuevos: una
; constante queda como está, y en una operación o un condicional se
; sustituye en cada parte, como en una aplicación.
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((constante? m) m)
        ((and (variable? m) (eq? (nombre-de-variable m) x)) ; regla 1
         n)
        ((variable? m)                                     ; regla 2
         m)
        ((operacion? m)
         (crea-operacion (signo-de m)
                         (sustituido n x (primer-argumento m))
                         (sustituido n x (segundo-argumento m))))
        ((condicional? m)
         (crea-condicional (sustituido n x (condicion-de m))
                           (sustituido n x (rama-cero-de m))
                           (sustituido n x (rama-otro-de m))))
        ((aplicacion? m)                                   ; regla 3
         (crea-aplicacion (sustituido n x (operador-de m))
                          (sustituido n x (operando-de m))))
        ((eq? (parametro-de m) x)                          ; regla 4
         m)
        ((or (not (libre-en? (parametro-de m) n))          ; regla 5
             (not (libre-en? x (cuerpo-de m))))
         (crea-abstraccion (parametro-de m)
                           (sustituido n x (cuerpo-de m))))
        (else                                              ; regla 6
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres n) (libres (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido n x (sustituido (crea-variable z)
                                        (parametro-de m)
                                        (cuerpo-de m))))))))

; La regla δ: el valor de una operación cuyos dos argumentos ya son
; números. La igualdad da 1 si son iguales y 0 si no: el lenguaje no
; tiene booleanos, y el 0 hace de falso.
; firma: simbolo numero numero -> numero
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Un valor: una constante o una abstracción.
; firma: termino -> booleano
(define (valor? t)
  (or (constante? t)
      (abstraccion? t)))

; Un paso adentro de una parte, y el término armado con la parte
; nueva; #f si la parte no tiene paso.
; firma: termino (termino -> termino) -> (o-falso termino)
(define (paso-adentro parte armado)
  (let ((s (paso-de-evaluacion parte)))
    (if s
        (armado s)
        #f)))
; firma: termino -> (o-falso termino)
(define (paso-de-evaluacion t)
  (cond ((valor? t) #f)
        ((variable? t) #f)
        ((operacion? t)
         (let ((a (primer-argumento t))
               (b (segundo-argumento t)))
           (cond ((not (valor? a))
                  (paso-adentro a (lambda (s) (crea-operacion (signo-de t) s b))))
                 ((not (valor? b))
                  (paso-adentro b (lambda (s) (crea-operacion (signo-de t) a s))))
                 ((and (constante? a) (constante? b))
                  (valor-de-operacion (signo-de t) a b))
                 (else #f))))
        ((condicional? t)
         (let ((c (condicion-de t)))
           (cond ((not (valor? c))
                  (paso-adentro
                   c
                   (lambda (s)
                     (crea-condicional s (rama-cero-de t) (rama-otro-de t)))))
                 ((not (constante? c)) #f)
                 ((= c 0) (rama-cero-de t))
                 (else (rama-otro-de t)))))
        (else
         (let ((f (operador-de t))
               (a (operando-de t)))
           (cond ((not (valor? f))
                  (paso-adentro f (lambda (s) (crea-aplicacion s a))))
                 ((not (valor? a))
                  (paso-adentro a (lambda (s) (crea-aplicacion f s))))
                 ((abstraccion? f)
                  (sustituido a (parametro-de f) (cuerpo-de f)))
                 (else #f))))))
; La lista de los términos por los que pasa t, hasta que no hay paso o
; se acaba el tope: evaluado mira el último.
; firma: termino natural -> (lista-de termino)
(define (pasos-desde t tope)
  (let ((s (paso-de-evaluacion t)))
    (if (and s (> tope 0))
        (cons t (pasos-desde s (- tope 1)))
        (list t))))
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))
; firma: termino natural -> (termino o simbolo)
(define (evaluado t tope)
  (let ((final (ultimo (pasos-desde t tope))))
    (cond ((valor? final) final)
          ((paso-de-evaluacion final) 'demasiados-pasos)
          (else 'error))))
; Sigue con el resultado r si no es error: el error de una parte es el
; error del todo.
; firma: (termino o simbolo) (termino -> (termino o simbolo)) -> (termino o simbolo)
(define (con-resultado r siguiente)
  (if (eq? r 'error)
      'error
      (siguiente r)))
; firma: termino -> (termino o simbolo)
(define (evaluado-gran-paso t)
  (cond ((valor? t) t)
        ((variable? t) 'error)
        ((operacion? t)
         (con-resultado
          (evaluado-gran-paso (primer-argumento t))
          (lambda (a)
            (con-resultado
             (evaluado-gran-paso (segundo-argumento t))
             (lambda (b)
               (if (and (constante? a) (constante? b))
                   (valor-de-operacion (signo-de t) a b)
                   'error))))))
        ((condicional? t)
         (con-resultado
          (evaluado-gran-paso (condicion-de t))
          (lambda (c)
            (cond ((not (constante? c)) 'error)
                  ((= c 0) (evaluado-gran-paso (rama-cero-de t)))
                  (else (evaluado-gran-paso (rama-otro-de t)))))))
        (else
         (con-resultado
          (evaluado-gran-paso (operador-de t))
          (lambda (f)
            (con-resultado
             (evaluado-gran-paso (operando-de t))
             (lambda (a)
               (if (abstraccion? f)
                   (evaluado-gran-paso
                    (sustituido a (parametro-de f) (cuerpo-de f)))
                   'error))))))))
;;; pruebas
(define (prueba-sin-todos x l)
  (cond ((null? l) '())
        ((eq? (car l) x) (prueba-sin-todos x (cdr l)))
        (else (cons (car l) (prueba-sin-todos x (cdr l))))))
(define (prueba-operacion? t)
  (and (pair? t) (pair? (memq (car t) '(+ - * =)))))
(define (prueba-condicional? t)
  (and (pair? t) (eq? (car t) 'si0)))
(define (prueba-abstraccion? t)
  (and (pair? t) (eq? (car t) 'λ)))
(define (prueba-libres t)
  (cond ((number? t) '())
        ((symbol? t) (list t))
        ((prueba-abstraccion? t) (prueba-sin-todos (cadr t) (prueba-libres (caddr t))))
        ((prueba-operacion? t) (append (prueba-libres (cadr t)) (prueba-libres (caddr t))))
        ((prueba-condicional? t)
         (append (prueba-libres (cadr t)) (prueba-libres (caddr t)) (prueba-libres (cadddr t))))
        (else (append (prueba-libres (car t)) (prueba-libres (cadr t))))))
(define (prueba-sin-cifras-adelante cs)
  (if (and (pair? cs) (char-numeric? (car cs)))
      (prueba-sin-cifras-adelante (cdr cs))
      cs))
(define (prueba-nombre-nuevo x tomados)
  (let ((raiz (list->string
               (reverse (prueba-sin-cifras-adelante (reverse (string->list (symbol->string x))))))))
    (let buscar ((k 1))
      (let ((y (string->symbol (string-append raiz (number->string k)))))
        (if (memq y tomados) (buscar (+ k 1)) y)))))
(define (prueba-sustituido n x m)
  (cond ((number? m) m)
        ((symbol? m) (if (eq? m x) n m))
        ((prueba-operacion? m)
         (list (car m) (prueba-sustituido n x (cadr m)) (prueba-sustituido n x (caddr m))))
        ((prueba-condicional? m)
         (list 'si0
               (prueba-sustituido n x (cadr m))
               (prueba-sustituido n x (caddr m))
               (prueba-sustituido n x (cadddr m))))
        ((not (prueba-abstraccion? m))
         (list (prueba-sustituido n x (car m)) (prueba-sustituido n x (cadr m))))
        ((eq? (cadr m) x) m)
        ((or (not (memq (cadr m) (prueba-libres n))) (not (memq x (prueba-libres (caddr m)))))
         (list 'λ (cadr m) (prueba-sustituido n x (caddr m))))
        (else
         (let ((z (prueba-nombre-nuevo (cadr m) (append (prueba-libres n) (prueba-libres (caddr m))))))
           (list 'λ z (prueba-sustituido n x (prueba-sustituido z (cadr m) (caddr m))))))))
(define (prueba-valor? t)
  (or (number? t) (prueba-abstraccion? t)))
(define (prueba-delta signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
(define (prueba-paso-de-evaluacion t)
  (cond ((prueba-valor? t) #f)
        ((symbol? t) #f)
        ((prueba-operacion? t)
         (let ((a (cadr t))
               (b (caddr t)))
           (cond ((not (prueba-valor? a))
                  (let ((s (prueba-paso-de-evaluacion a))) (and s (list (car t) s b))))
                 ((not (prueba-valor? b))
                  (let ((s (prueba-paso-de-evaluacion b))) (and s (list (car t) a s))))
                 ((and (number? a) (number? b)) (prueba-delta (car t) a b))
                 (else #f))))
        ((prueba-condicional? t)
         (let ((c (cadr t)))
           (cond ((not (prueba-valor? c))
                  (let ((s (prueba-paso-de-evaluacion c)))
                    (and s (list 'si0 s (caddr t) (cadddr t)))))
                 ((not (number? c)) #f)
                 ((= c 0) (caddr t))
                 (else (cadddr t)))))
        (else
         (let ((f (car t))
               (a (cadr t)))
           (cond ((not (prueba-valor? f))
                  (let ((s (prueba-paso-de-evaluacion f))) (and s (list s a))))
                 ((not (prueba-valor? a))
                  (let ((s (prueba-paso-de-evaluacion a))) (and s (list f s))))
                 ((prueba-abstraccion? f) (prueba-sustituido a (cadr f) (caddr f)))
                 (else #f))))))
(define (prueba-evaluado t tope)
  (let ((s (prueba-paso-de-evaluacion t)))
    (cond (s (if (= tope 0) 'demasiados-pasos (prueba-evaluado s (- tope 1))))
          ((prueba-valor? t) t)
          (else 'error))))
; Un término salvo α: cada variable ligada pasa a ser el par (ligada . k),
; con k el índice de De Bruijn, y cada λ pierde su parámetro. Los
; números, las libres y las palabras de las formas quedan como están.
(define (prueba-indice x ligadas k)
  (cond ((null? ligadas) x)
        ((eq? x (car ligadas)) (cons 'ligada k))
        (else (prueba-indice x (cdr ligadas) (+ k 1)))))
(define (prueba-en-indices t ligadas)
  (cond ((symbol? t) (prueba-indice t ligadas 0))
        ((not (pair? t)) t)
        ((and (eq? (car t) 'λ) (list? t) (= (length t) 3))
         (list 'λ (prueba-en-indices (caddr t) (cons (cadr t) ligadas))))
        ((list? t) (map (lambda (p) (prueba-en-indices p ligadas)) t))
        (else t)))
(define (prueba-alfa t)
  (prueba-en-indices t '()))
(define prueba-omega '((λ x (x x)) (λ x (x x))))
(define prueba-z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))
(define prueba-factorial
  (list prueba-z '(λ f (λ n (si0 n 1 (* n (f (- n 1))))))))
(define prueba-suma-hasta
  (list prueba-z '(λ f (λ n (si0 n 0 (+ n (f (- n 1))))))))
; Los programas de prueba: todos llegan, por valor, a un valor o a un
; término trabado.
(define prueba-programas
  (list 7
        '(λ x x)
        '(+ 3 5)
        '(* (+ 1 2) (- 10 4))
        '(= (+ 2 2) 4)
        '(= 3 4)
        '(- 3 5)
        '(si0 (- 2 2) 10 20)
        '(si0 5 10 20)
        '(si0 0 1 (3 4))
        (list 'si0 1 prueba-omega 7)
        '((λ x (* x x)) (+ 1 2))
        '(((λ f (λ x (f (f x)))) (λ n (* n 2))) 5)
        '((λ f (f 3)) (λ x (+ x 1)))
        '((λ x (λ y (+ x y))) (+ 1 2))
        '(λ x (+ 1 2))
        '((λ x (λ y (+ x (* 2 3)))) 1)
        '(((λ x (λ x x)) 1) 2)
        '((λ x ((λ x (+ x 1)) (* x 10))) 2)
        '(((λ a (λ b (si0 (= a b) (- a b) (* a b)))) 6) 6)
        '(((λ a (λ b (si0 (= a b) (- a b) (* a b)))) 6) 2)
        (list prueba-factorial 0)
        (list prueba-factorial 3)
        (list prueba-factorial 5)
        (list prueba-suma-hasta 10)
        (list (list '(λ f (λ x (f (f x)))) prueba-factorial) 3)
        'x
        '(+ (λ x x) 1)
        '(+ 1 (λ x x))
        '(3 4)
        '(si0 (λ x x) 1 2)
        '((λ x (x 1)) 2)
        '(+ 1 (2 3))
        '((λ x y) 1)
        '(* 2 (+ w 1))
        '(si0 1 2 w)
        '((λ x (λ y x)) (λ z y))))
; Los programas en los que f y g no dan lo mismo, salvo α.
(define (prueba-distintos f g programas)
  (cond ((null? programas) '())
        ((equal? (prueba-alfa (f (car programas))) (prueba-alfa (g (car programas))))
         (prueba-distintos f g (cdr programas)))
        (else (cons (car programas) (prueba-distintos f g (cdr programas))))))
; Los primeros términos por los que pasa t con un paso dado, hasta k
; pasos, salvo α.
(define (prueba-pasos paso t k)
  (let ((s (paso t)))
    (if (and s (> k 0))
        (cons (prueba-alfa t) (prueba-pasos paso s (- k 1)))
        (list (prueba-alfa t)))))
(probar "A: la regla δ" (paso-de-evaluacion '(+ 3 5)) 8)
(probar "A: la igualdad da 1 o 0"
        (list (paso-de-evaluacion '(= 4 4)) (paso-de-evaluacion '(= 4 5)))
        '(1 0))
(probar "A: en una operación, primero el argumento de la izquierda"
        (paso-de-evaluacion '(+ (+ 1 2) (+ 3 4))) '(+ 3 (+ 3 4)))
(probar "A: y después el de la derecha"
        (paso-de-evaluacion '(+ 3 (+ 3 4))) '(+ 3 7))
(probar "A: por valor, primero el argumento"
        (prueba-alfa (paso-de-evaluacion '((λ x (* x x)) (+ 1 2))))
        (prueba-alfa '((λ x (* x x)) 3)))
(probar "A: con el argumento hecho, la regla β"
        (paso-de-evaluacion '((λ x (* x x)) 3)) '(* 3 3))
(probar "A: en una aplicación, primero el operador"
        (prueba-alfa (paso-de-evaluacion '(((λ x x) (λ y y)) (+ 1 2))))
        (prueba-alfa '((λ y y) (+ 1 2))))
(probar "A: una abstracción puede ser el argumento"
        (prueba-alfa (paso-de-evaluacion '((λ f (f 3)) (λ x (+ x 1)))))
        (prueba-alfa '((λ x (+ x 1)) 3)))
(probar "A: el condicional, primero la condición"
        (paso-de-evaluacion '(si0 (- 2 2) (+ 1 1) (+ 2 2))) '(si0 0 (+ 1 1) (+ 2 2)))
(probar "A: con la condición en 0, la primera rama, sin tocarla"
        (paso-de-evaluacion '(si0 0 (+ 1 1) (+ 2 2))) '(+ 1 1))
(probar "A: con otro número, la segunda"
        (paso-de-evaluacion '(si0 4 (+ 1 1) (+ 2 2))) '(+ 2 2))
(probar "A: un número no tiene paso" (paso-de-evaluacion 7) #f)
(probar "A: no se entra en una abstracción" (paso-de-evaluacion '(λ x (+ 1 2))) #f)
(probar "A: una variable suelta está trabada" (paso-de-evaluacion 'x) #f)
(probar "A: sumar una abstracción está trabado" (paso-de-evaluacion '(+ (λ x x) 1)) #f)
(probar "A: aplicar un número está trabado" (paso-de-evaluacion '(3 4)) #f)
(probar "A: un condicional sobre una abstracción está trabado"
        (paso-de-evaluacion '(si0 (λ x x) 1 2)) #f)
(probar "A: trabado adentro, trabado afuera"
        (paso-de-evaluacion '(+ (x 1) (+ 1 2))) #f)
(probar "A: los primeros pasos de cada programa, como en la referencia"
        (prueba-distintos (lambda (p) (prueba-pasos paso-de-evaluacion p 12))
                          (lambda (p) (prueba-pasos prueba-paso-de-evaluacion p 12))
                          prueba-programas)
        '())
(probar "B: aritmética" (evaluado '(* (+ 1 2) (- 10 4)) 20) 18)
(probar "B: un valor ya está evaluado, también con tope 0"
        (list (evaluado 7 0) (prueba-alfa (evaluado '(λ x (+ 1 2)) 0)))
        (list 7 (prueba-alfa '(λ x (+ 1 2)))))
(probar "B: orden superior"
        (evaluado '(((λ f (λ x (f (f x)))) (λ n (* n 2))) 5) 50) 20)
(probar "B: el resultado puede ser una función, sin reducir adentro"
        (prueba-alfa (evaluado '((λ x (λ y (+ x (* 2 3)))) 1) 20))
        (prueba-alfa '(λ y (+ 1 (* 2 3)))))
(probar "B: la rama que no se elige no se evalúa"
        (list (evaluado '(si0 0 1 (3 4)) 20) (evaluado (list 'si0 1 prueba-omega 7) 20))
        '(1 7))
(probar "B: el factorial de 5, con Z" (evaluado (list prueba-factorial 5) 200) 120)
(probar "B: la suma de 1 a 10, con Z" (evaluado (list prueba-suma-hasta 10) 300) 55)
(probar "B: sumar una abstracción es un error" (evaluado '(+ (λ x x) 1) 20) 'error)
(probar "B: aplicar un número es un error" (evaluado '(3 4) 20) 'error)
(probar "B: una variable sin valor es un error" (evaluado '((λ x y) 1) 20) 'error)
(probar "B: el error puede aparecer después de varios pasos"
        (evaluado '((λ f (+ (f 1) (f f))) (λ x (* x 2))) 20) 'error)
(probar "B: un programa que no termina agota el tope"
        (evaluado prueba-omega 50) 'demasiados-pasos)
(probar "B: por valor, el argumento se evalúa aunque no se use"
        (evaluado (list '(λ x 1) prueba-omega) 50) 'demasiados-pasos)
(probar "B: con los pasos justos llega"
        (evaluado '((λ x (* x x)) (+ 1 2)) 3) 9)
(probar "B: con un paso menos, no"
        (evaluado '((λ x (* x x)) (+ 1 2)) 2) 'demasiados-pasos)
(probar "B: cada programa, como en la referencia"
        (prueba-distintos (lambda (p) (evaluado p 300))
                          (lambda (p) (prueba-evaluado p 300))
                          prueba-programas)
        '())
(probar "C: aritmética" (evaluado-gran-paso '(* (+ 1 2) (- 10 4))) 18)
(probar "C: una abstracción es su propio valor"
        (prueba-alfa (evaluado-gran-paso '(λ x (+ 1 2))))
        (prueba-alfa '(λ x (+ 1 2))))
(probar "C: el factorial de 5, con Z" (evaluado-gran-paso (list prueba-factorial 5)) 120)
(probar "C: la rama que no se elige no se evalúa"
        (evaluado-gran-paso (list 'si0 1 prueba-omega 7)) 7)
(probar "C: sumar una abstracción es un error" (evaluado-gran-paso '(+ 1 (λ x x))) 'error)
(probar "C: aplicar un número es un error" (evaluado-gran-paso '((λ x (x 1)) 2)) 'error)
(probar "C: un condicional sobre una abstracción es un error"
        (evaluado-gran-paso '(si0 (λ x x) 1 2)) 'error)
(probar "C: una variable sin valor es un error" (evaluado-gran-paso '(* 2 (+ w 1))) 'error)
(probar "C: el error de una parte es el del todo"
        (evaluado-gran-paso '((λ x (+ x 1)) (3 4))) 'error)
(probar "C: los dos evaluadores dan lo mismo en cada programa"
        (prueba-distintos (lambda (p) (evaluado p 300)) evaluado-gran-paso prueba-programas)
        '())
(probar "C: y lo mismo que la referencia"
        (prueba-distintos evaluado-gran-paso
                          (lambda (p) (prueba-evaluado p 300))
                          prueba-programas)
        '())
;;; contexto
; El evaluador de este ejercicio, compacto, sobre las listas.
(define (sin-todos x l)
  (cond ((null? l) '())
        ((eq? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
(define (operacion? t)
  (and (pair? t) (pair? (memq (car t) '(+ - * =)))))
(define (condicional? t)
  (and (pair? t) (eq? (car t) 'si0)))
(define (abstraccion? t)
  (and (pair? t) (eq? (car t) 'λ)))
(define (libres t)
  (cond ((number? t) '())
        ((symbol? t) (list t))
        ((abstraccion? t) (sin-todos (cadr t) (libres (caddr t))))
        ((operacion? t) (append (libres (cadr t)) (libres (caddr t))))
        ((condicional? t)
         (append (libres (cadr t)) (libres (caddr t)) (libres (cadddr t))))
        (else (append (libres (car t)) (libres (cadr t))))))
(define (sin-cifras-adelante cs)
  (if (and (pair? cs) (char-numeric? (car cs)))
      (sin-cifras-adelante (cdr cs))
      cs))
(define (nombre-nuevo x tomados)
  (let ((raiz (list->string
               (reverse (sin-cifras-adelante (reverse (string->list (symbol->string x))))))))
    (let buscar ((k 1))
      (let ((y (string->symbol (string-append raiz (number->string k)))))
        (if (memq y tomados) (buscar (+ k 1)) y)))))
(define (sustituido n x m)
  (cond ((number? m) m)
        ((symbol? m) (if (eq? m x) n m))
        ((operacion? m)
         (list (car m) (sustituido n x (cadr m)) (sustituido n x (caddr m))))
        ((condicional? m)
         (list 'si0
               (sustituido n x (cadr m))
               (sustituido n x (caddr m))
               (sustituido n x (cadddr m))))
        ((not (abstraccion? m))
         (list (sustituido n x (car m)) (sustituido n x (cadr m))))
        ((eq? (cadr m) x) m)
        ((or (not (memq (cadr m) (libres n))) (not (memq x (libres (caddr m)))))
         (list 'λ (cadr m) (sustituido n x (caddr m))))
        (else
         (let ((z (nombre-nuevo (cadr m) (append (libres n) (libres (caddr m))))))
           (list 'λ z (sustituido n x (sustituido z (cadr m) (caddr m))))))))
(define (valor? t)
  (or (number? t) (abstraccion? t)))
(define (delta signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
(define (paso-de-evaluacion t)
  (cond ((valor? t) #f)
        ((symbol? t) #f)
        ((operacion? t)
         (let ((a (cadr t))
               (b (caddr t)))
           (cond ((not (valor? a))
                  (let ((s (paso-de-evaluacion a))) (and s (list (car t) s b))))
                 ((not (valor? b))
                  (let ((s (paso-de-evaluacion b))) (and s (list (car t) a s))))
                 ((and (number? a) (number? b)) (delta (car t) a b))
                 (else #f))))
        ((condicional? t)
         (let ((c (cadr t)))
           (cond ((not (valor? c))
                  (let ((s (paso-de-evaluacion c)))
                    (and s (list 'si0 s (caddr t) (cadddr t)))))
                 ((not (number? c)) #f)
                 ((= c 0) (caddr t))
                 (else (cadddr t)))))
        (else
         (let ((f (car t))
               (a (cadr t)))
           (cond ((not (valor? f))
                  (let ((s (paso-de-evaluacion f))) (and s (list s a))))
                 ((not (valor? a))
                  (let ((s (paso-de-evaluacion a))) (and s (list f s))))
                 ((abstraccion? f) (sustituido a (cadr f) (caddr f)))
                 (else #f))))))
(define (evaluado t tope)
  (let ((s (paso-de-evaluacion t)))
    (cond (s (if (= tope 0) 'demasiados-pasos (evaluado s (- tope 1))))
          ((valor? t) t)
          (else 'error))))
; El reductor de la etapa 9.5 con la regla δ: un paso en orden normal,
; que entra en las abstracciones, y forma-normal con un tope de pasos.
(define (en-el-primero paso partes)
  (if (null? partes)
      #f
      (let ((s (paso (car partes))))
        (if s
            (cons s (cdr partes))
            (let ((resto (en-el-primero paso (cdr partes))))
              (and resto (cons (car partes) resto)))))))
(define (paso-normal-con-delta t)
  (cond ((number? t) #f)
        ((symbol? t) #f)
        ((abstraccion? t)
         (let ((c (paso-normal-con-delta (caddr t))))
           (and c (list 'λ (cadr t) c))))
        ((and (operacion? t) (number? (cadr t)) (number? (caddr t)))
         (delta (car t) (cadr t) (caddr t)))
        ((and (condicional? t) (number? (cadr t)))
         (if (= (cadr t) 0) (caddr t) (cadddr t)))
        ((or (operacion? t) (condicional? t))
         (let ((partes (en-el-primero paso-normal-con-delta (cdr t))))
           (and partes (cons (car t) partes))))
        ((abstraccion? (car t))
         (sustituido (cadr t) (cadr (car t)) (caddr (car t))))
        (else (en-el-primero paso-normal-con-delta t))))
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
(define omega '((λ x (x x)) (λ x (x x))))
(define z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))
(define y '(λ f ((λ x (f (x x))) (λ x (f (x x))))))
(define funcional '(λ f (λ n (si0 n 1 (* n (f (- n 1)))))))
(define factorial-con-z (list z funcional))
(define factorial-con-y (list y funcional))
;;; predecir
(evaluado (list factorial-con-z 4) 100)                              ; ⇒ 24
; Con Z, por valor: 33 pasos. La función que Z entrega a la funcional es λv.((x x) v), una abstracción: es un valor, y la recursión espera adentro hasta que se la llama.
(evaluado (list factorial-con-y 4) 100)                              ; ⇒ demasiados-pasos
; Con Y, por valor: antes de entrar en la funcional hay que evaluar el argumento (x x), que vuelve a armar (f (x x)), sin fin. Es lo que mostró la sección 6.7 en orden aplicativo.
(forma-normal (list factorial-con-y 4) paso-normal-con-delta 100)    ; ⇒ 24
; En orden normal, (x x) entra sin evaluar y se reduce solo cuando el condicional llega a la rama que lo usa: 41 pasos. Con numerales de Church, el factorial de 4 no entraba en los topes de la etapa 9.5.
(evaluado (list '(λ x 1) omega) 100)                                 ; ⇒ demasiados-pasos
; Por valor, el argumento se evalúa aunque el cuerpo no lo use.
(forma-normal (list '(λ x 1) omega) paso-normal-con-delta 100)       ; ⇒ 1
; En orden normal, el redex de más afuera descarta a Ω en un paso.
(evaluado '((λ n (si0 n 1 (3 4))) 0) 100)                            ; ⇒ 1
; La rama (3 4) está trabada, pero el condicional elige la otra y no la evalúa.
(forma-normal (list factorial-con-z 4) paso-normal-con-delta 100)    ; ⇒ 24
; Z también sirve en orden normal: 45 pasos, cuatro más que con Y, por el redex de más que agrega λv.((x x) v) en cada vuelta.
