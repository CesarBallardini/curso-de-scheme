; fuentes: 61A-L6.1d, 61A-H6.6
;;; propuesto
; Dos formas más para el lenguaje de la etapa:
; - (y m n) vale lo mismo que (si0 m 0 n): si m da 0, el falso del
;   lenguaje, vale 0 y n no se evalúa; si m da otro número, vale lo que
;   n; si m da una abstracción, es un error.
; - (sea x m n) vale lo mismo que ((λ x n) m): n con el valor de m en
;   lugar de x. La x está ligada en n, no en m.
; evaluado-ampliado: como evaluado, para programas que pueden tener las
; dos formas en cualquier lugar.
;    (evaluado-ampliado '(y 0 (3 4)) 20)                      ; ⇒ 0
;    (evaluado-ampliado '(y 2 (+ 1 4)) 20)                    ; ⇒ 5
;    (evaluado-ampliado '(sea x (+ 2 3) (* x x)) 20)          ; ⇒ 25
;    (evaluado-ampliado '(sea x 1 (sea x (+ x 1) (* x 10))) 20) ; ⇒ 20
; Hay dos caminos: traducir el programa a las formas que evaluado ya
; conoce, o darles a las formas nuevas sus propias reglas en el paso,
; en las libres y en la sustitución.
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

; paso-de-evaluacion y evaluado, del ejercicio 9-8-01 (dadas).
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

; Las dos formas nuevas (dadas). (y m n) tiene la forma de una
; operación: sus partes se leen con primer-argumento y segundo-argumento.
; firma: valor -> booleano
(define (conjuncion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'y)))
; firma: termino termino -> termino
(define (crea-conjuncion m n)
  (list 'y m n))
; firma: valor -> booleano
(define (definicion-local? t)
  (and (list? t)
       (= (length t) 4)
       (eq? (car t) 'sea)))
; firma: termino -> simbolo
(define (nombre-local t)
  (cadr t))
; firma: termino -> termino
(define (valor-local t)
  (caddr t))
; firma: termino -> termino
(define (cuerpo-local t)
  (cadddr t))
; firma: simbolo termino termino -> termino
(define (crea-definicion-local x m n)
  (list 'sea x m n))

; firma: termino natural -> (termino o simbolo)
(define (evaluado-ampliado t tope)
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

; paso-de-evaluacion y evaluado, del ejercicio 9-8-01 (dadas).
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

; Las dos formas nuevas (dadas). (y m n) tiene la forma de una
; operación: sus partes se leen con primer-argumento y segundo-argumento.
; firma: valor -> booleano
(define (conjuncion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'y)))
; firma: termino termino -> termino
(define (crea-conjuncion m n)
  (list 'y m n))
; firma: valor -> booleano
(define (definicion-local? t)
  (and (list? t)
       (= (length t) 4)
       (eq? (car t) 'sea)))
; firma: termino -> simbolo
(define (nombre-local t)
  (cadr t))
; firma: termino -> termino
(define (valor-local t)
  (caddr t))
; firma: termino -> termino
(define (cuerpo-local t)
  (cadddr t))
; firma: simbolo termino termino -> termino
(define (crea-definicion-local x m n)
  (list 'sea x m n))

; El programa sin las formas nuevas: cada (y m n) pasa a ser
; (si0 m 0 n), y cada (sea x m n), ((λ x n) m), con sus partes ya
; traducidas. Las dos formas nuevas se miran antes que las demás.
; firma: termino -> termino
(define (en-el-nucleo t)
  (cond ((constante? t) t)
        ((variable? t) t)
        ((conjuncion? t)
         (crea-condicional (en-el-nucleo (primer-argumento t))
                           0
                           (en-el-nucleo (segundo-argumento t))))
        ((definicion-local? t)
         (crea-aplicacion
          (crea-abstraccion (nombre-local t) (en-el-nucleo (cuerpo-local t)))
          (en-el-nucleo (valor-local t))))
        ((abstraccion? t)
         (crea-abstraccion (parametro-de t) (en-el-nucleo (cuerpo-de t))))
        ((operacion? t)
         (crea-operacion (signo-de t)
                         (en-el-nucleo (primer-argumento t))
                         (en-el-nucleo (segundo-argumento t))))
        ((condicional? t)
         (crea-condicional (en-el-nucleo (condicion-de t))
                           (en-el-nucleo (rama-cero-de t))
                           (en-el-nucleo (rama-otro-de t))))
        (else (crea-aplicacion (en-el-nucleo (operador-de t))
                               (en-el-nucleo (operando-de t))))))
; firma: termino natural -> (termino o simbolo)
(define (evaluado-ampliado t tope)
  (evaluado (en-el-nucleo t) tope))
;;; alternativa con-reglas-propias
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

; paso-de-evaluacion y evaluado, del ejercicio 9-8-01 (dadas).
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

; Las dos formas nuevas (dadas). (y m n) tiene la forma de una
; operación: sus partes se leen con primer-argumento y segundo-argumento.
; firma: valor -> booleano
(define (conjuncion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'y)))
; firma: termino termino -> termino
(define (crea-conjuncion m n)
  (list 'y m n))
; firma: valor -> booleano
(define (definicion-local? t)
  (and (list? t)
       (= (length t) 4)
       (eq? (car t) 'sea)))
; firma: termino -> simbolo
(define (nombre-local t)
  (cadr t))
; firma: termino -> termino
(define (valor-local t)
  (caddr t))
; firma: termino -> termino
(define (cuerpo-local t)
  (cadddr t))
; firma: simbolo termino termino -> termino
(define (crea-definicion-local x m n)
  (list 'sea x m n))

; Las libres, con las formas nuevas: (sea x m n) liga a x en n, como
; (λ x n), y no en m.
; firma: termino -> (conjunto-de simbolo)
(define (libres-ampliadas t)
  (cond ((constante? t) '())
        ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (libres-ampliadas (cuerpo-de t))))
        ((definicion-local? t)
         (union (libres-ampliadas (valor-local t))
                (sin-todos (nombre-local t) (libres-ampliadas (cuerpo-local t)))))
        ((condicional? t)
         (union (libres-ampliadas (condicion-de t))
                (union (libres-ampliadas (rama-cero-de t))
                       (libres-ampliadas (rama-otro-de t)))))
        ((or (operacion? t) (conjuncion? t))
         (union (libres-ampliadas (primer-argumento t))
                (libres-ampliadas (segundo-argumento t))))
        (else (union (libres-ampliadas (operador-de t))
                     (libres-ampliadas (operando-de t))))))
; La sustitución, con las formas nuevas. En (sea y m n), el cuerpo se
; sustituye como el de (λ y n), con las reglas 4 a 6, y de la
; abstracción que resulta se toman el nombre y el cuerpo.
; firma: termino simbolo termino -> termino
(define (sustituido-ampliado n x m)
  (cond ((constante? m) m)
        ((variable? m) (if (eq? (nombre-de-variable m) x) n m))
        ((or (operacion? m) (conjuncion? m))
         (list (car m)
               (sustituido-ampliado n x (primer-argumento m))
               (sustituido-ampliado n x (segundo-argumento m))))
        ((condicional? m)
         (crea-condicional (sustituido-ampliado n x (condicion-de m))
                           (sustituido-ampliado n x (rama-cero-de m))
                           (sustituido-ampliado n x (rama-otro-de m))))
        ((definicion-local? m)
         (let ((como-abstraccion
                (sustituido-ampliado
                 n x (crea-abstraccion (nombre-local m) (cuerpo-local m)))))
           (crea-definicion-local (parametro-de como-abstraccion)
                                  (sustituido-ampliado n x (valor-local m))
                                  (cuerpo-de como-abstraccion))))
        ((aplicacion? m)
         (crea-aplicacion (sustituido-ampliado n x (operador-de m))
                          (sustituido-ampliado n x (operando-de m))))
        ((eq? (parametro-de m) x) m)
        ((or (not (pertenece? (parametro-de m) (libres-ampliadas n)))
             (not (pertenece? x (libres-ampliadas (cuerpo-de m)))))
         (crea-abstraccion (parametro-de m)
                           (sustituido-ampliado n x (cuerpo-de m))))
        (else
         (let ((z (nombre-nuevo (parametro-de m)
                                (union (libres-ampliadas n)
                                       (libres-ampliadas (cuerpo-de m))))))
           (crea-abstraccion
            z
            (sustituido-ampliado n x (sustituido-ampliado (crea-variable z)
                                                          (parametro-de m)
                                                          (cuerpo-de m))))))))
; El paso, con una regla para cada forma nueva.
; firma: termino -> (o-falso termino)
(define (paso-ampliado t)
  (cond ((valor? t) #f)
        ((variable? t) #f)
        ((conjuncion? t)
         (let ((a (primer-argumento t)))
           (cond ((not (valor? a))
                  (let ((s (paso-ampliado a)))
                    (if s (crea-conjuncion s (segundo-argumento t)) #f)))
                 ((not (constante? a)) #f)
                 ((= a 0) 0)
                 (else (segundo-argumento t)))))
        ((definicion-local? t)
         (let ((v (valor-local t)))
           (if (valor? v)
               (sustituido-ampliado v (nombre-local t) (cuerpo-local t))
               (let ((s (paso-ampliado v)))
                 (if s
                     (crea-definicion-local (nombre-local t) s (cuerpo-local t))
                     #f)))))
        ((operacion? t)
         (let ((a (primer-argumento t))
               (b (segundo-argumento t)))
           (cond ((not (valor? a))
                  (let ((s (paso-ampliado a)))
                    (if s (crea-operacion (signo-de t) s b) #f)))
                 ((not (valor? b))
                  (let ((s (paso-ampliado b)))
                    (if s (crea-operacion (signo-de t) a s) #f)))
                 ((and (constante? a) (constante? b))
                  (valor-de-operacion (signo-de t) a b))
                 (else #f))))
        ((condicional? t)
         (let ((c (condicion-de t)))
           (cond ((not (valor? c))
                  (let ((s (paso-ampliado c)))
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
                  (let ((s (paso-ampliado f)))
                    (if s (crea-aplicacion s a) #f)))
                 ((not (valor? a))
                  (let ((s (paso-ampliado a)))
                    (if s (crea-aplicacion f s) #f)))
                 ((abstraccion? f)
                  (sustituido-ampliado a (parametro-de f) (cuerpo-de f)))
                 (else #f))))))
; firma: termino natural -> (termino o simbolo)
(define (evaluado-ampliado t tope)
  (let ((s (paso-ampliado t)))
    (cond (s (if (= tope 0)
                 'demasiados-pasos
                 (evaluado-ampliado s (- tope 1))))
          ((valor? t) t)
          (else 'error))))
;;; pruebas
(define prueba-omega '((λ x (x x)) (λ x (x x))))
(define prueba-z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))
(probar "y: con 0 a la izquierda vale 0" (evaluado-ampliado '(y 0 5) 20) 0)
(probar "y: con 0 a la izquierda, la derecha no se evalúa"
        (list (evaluado-ampliado '(y 0 (3 4)) 20)
              (evaluado-ampliado (list 'y 0 prueba-omega) 20))
        '(0 0))
(probar "y: con otro número a la izquierda, vale la derecha"
        (evaluado-ampliado '(y 2 (+ 1 4)) 20) 5)
(probar "y: la izquierda se evalúa" (evaluado-ampliado '(y (- 2 2) (3 4)) 20) 0)
(probar "y: la derecha puede dar 0" (evaluado-ampliado '(y 3 (- 1 1)) 20) 0)
(probar "y: anidadas, hasta el primer falso"
        (list (evaluado-ampliado '(y 1 (y 2 (y 3 4))) 20)
              (evaluado-ampliado '(y 1 (y 0 (3 4))) 20)
              (evaluado-ampliado '(y (y 1 0) (3 4)) 20))
        '(4 0 0))
(probar "y: con una abstracción a la izquierda es un error"
        (evaluado-ampliado '(y (λ x x) 1) 20) 'error)
(probar "y: el error de la derecha se ve si se la evalúa"
        (evaluado-ampliado '(y 1 (3 4)) 20) 'error)
(probar "y: adentro de una operación"
        (evaluado-ampliado '(+ (y 1 10) (y 0 10)) 20) 10)
(probar "y: con la igualdad"
        (evaluado-ampliado '((λ n (si0 (y (= n 3) (= (* n n) 9)) 100 200)) 3) 30) 200)
(probar "sea: un valor con nombre" (evaluado-ampliado '(sea x 5 (+ x 1)) 20) 6)
(probar "sea: el valor se evalúa una vez, antes"
        (evaluado-ampliado '(sea x (+ 2 3) (* x x)) 20) 25)
(probar "sea: anidadas, la de adentro ve la de afuera"
        (evaluado-ampliado '(sea x 2 (sea w (* x 3) (+ x w))) 30) 8)
(probar "sea: el mismo nombre, la de adentro tapa a la de afuera"
        (evaluado-ampliado '(sea x 1 (sea x (+ x 1) (* x 10))) 30) 20)
(probar "sea: el nombre no vale en su propio valor"
        (evaluado-ampliado '(sea x (+ x 1) x) 20) 'error)
(probar "sea: una función con nombre"
        (evaluado-ampliado '(sea doble (λ n (* n 2)) (doble (doble 5))) 30) 20)
(probar "sea: adentro de una abstracción"
        (evaluado-ampliado '((λ a (sea b (+ a 1) (* a b))) 3) 30) 12)
(probar "sea: tapa al parámetro de afuera"
        (evaluado-ampliado '((λ x (sea x 5 (+ x x))) 1) 30) 10)
(probar "sea: por valor, el valor se evalúa aunque no se use"
        (list (evaluado-ampliado '(sea x (3 4) 1) 20)
              (evaluado-ampliado (list 'sea 'x prueba-omega 1) 40))
        '(error demasiados-pasos))
(probar "sea: en las ramas de un condicional"
        (evaluado-ampliado '(si0 (sea x 0 x) (sea x 1 (+ x 1)) (3 4)) 30) 2)
(probar "las dos juntas"
        (evaluado-ampliado '(sea a 0 (sea b 7 (+ (y a (3 4)) (y b (+ b 1))))) 40) 8)
(probar "y sigue sirviendo de nombre de variable"
        (list (evaluado-ampliado '((λ y (+ y 1)) 2) 20)
              (evaluado-ampliado '(sea y 2 (y y 9)) 20))
        '(3 9))
(probar "lo de antes sigue igual: aritmética y orden superior"
        (evaluado-ampliado '(((λ f (λ x (f (f x)))) (λ n (* n 2))) (+ 2 3)) 50) 20)
(probar "lo de antes sigue igual: errores y tope"
        (list (evaluado-ampliado '(+ (λ x x) 1) 20) (evaluado-ampliado prueba-omega 40))
        '(error demasiados-pasos))
(probar "un factorial con las dos formas"
        (evaluado-ampliado
         (list 'sea 'factorial
               (list prueba-z
                     '(λ f (λ n (si0 (y n 1) 1 (sea anterior (f (- n 1)) (* n anterior))))))
               '(factorial 5))
         400)
        120)
