; fuentes: 61A-MT2-2.P5
;;; propuesto
; El evaluador del ejercicio 9-8-01, copiado con una línea mal escrita.
; Estos casos lo muestran: los dos primeros fallan, el tercero no.
;    (evaluado '((λ x ((λ x (+ x 1)) (* x 10))) 2) 20)
;                                    ; da 3, y tiene que dar 21
;    (evaluado '((λ a ((λ f (f (f a))) (λ a (* a a)))) 3) 20)
;                                    ; da 9, y tiene que dar 81
;    (evaluado '((λ x ((λ w (+ w 1)) (* x 10))) 2) 20)
;                                    ; da 21, y está bien
;
; A. programa-delator: un programa, sin variables libres, lo más chico
; posible, que este evaluador evalúa mal: da algo distinto de lo que da
; el evaluador correcto, que llega a un valor. Tiene que tener a lo
; sumo 6 nodos, contando uno por cada variable, constante, abstracción,
; aplicación, operación y condicional. Los dos casos de arriba que
; fallan tienen 11 y 14.
;
; B. Corregir la línea, en el bloque.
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
        ((eq? (parametro-de m) n)                          ; regla 4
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

(define programa-delator
  '...)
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

; Una λx adentro de otra λx: la sustitución de la x de afuera tiene que
; detenerse en la de adentro. Cinco nodos: una aplicación, dos
; abstracciones, una variable y una constante.
(define programa-delator
  '((λ x (λ x x)) 1))
;;; alternativa otra-correccion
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
        ((not (libre-en? x m))                             ; sin x libre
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

; El argumento puede ser otra abstracción: seis nodos.
(define programa-delator
  '((λ x (λ x x)) (λ w w)))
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
; El mismo evaluador con el error del enunciado.
(define (prueba-sustituido-con-error n x m)
  (cond ((number? m) m)
        ((symbol? m) (if (eq? m x) n m))
        ((prueba-operacion? m)
         (list (car m) (prueba-sustituido-con-error n x (cadr m)) (prueba-sustituido-con-error n x (caddr m))))
        ((prueba-condicional? m)
         (list 'si0
               (prueba-sustituido-con-error n x (cadr m))
               (prueba-sustituido-con-error n x (caddr m))
               (prueba-sustituido-con-error n x (cadddr m))))
        ((not (prueba-abstraccion? m))
         (list (prueba-sustituido-con-error n x (car m)) (prueba-sustituido-con-error n x (cadr m))))
        ((eq? (cadr m) n) m)
        ((or (not (memq (cadr m) (prueba-libres n))) (not (memq x (prueba-libres (caddr m)))))
         (list 'λ (cadr m) (prueba-sustituido-con-error n x (caddr m))))
        (else
         (let ((z (prueba-nombre-nuevo (cadr m) (append (prueba-libres n) (prueba-libres (caddr m))))))
           (list 'λ z (prueba-sustituido-con-error n x (prueba-sustituido-con-error z (cadr m) (caddr m))))))))
(define (prueba-paso-con-error t)
  (cond ((prueba-valor? t) #f)
        ((symbol? t) #f)
        ((prueba-operacion? t)
         (let ((a (cadr t))
               (b (caddr t)))
           (cond ((not (prueba-valor? a))
                  (let ((s (prueba-paso-con-error a))) (and s (list (car t) s b))))
                 ((not (prueba-valor? b))
                  (let ((s (prueba-paso-con-error b))) (and s (list (car t) a s))))
                 ((and (number? a) (number? b)) (prueba-delta (car t) a b))
                 (else #f))))
        ((prueba-condicional? t)
         (let ((c (cadr t)))
           (cond ((not (prueba-valor? c))
                  (let ((s (prueba-paso-con-error c)))
                    (and s (list 'si0 s (caddr t) (cadddr t)))))
                 ((not (number? c)) #f)
                 ((= c 0) (caddr t))
                 (else (cadddr t)))))
        (else
         (let ((f (car t))
               (a (cadr t)))
           (cond ((not (prueba-valor? f))
                  (let ((s (prueba-paso-con-error f))) (and s (list s a))))
                 ((not (prueba-valor? a))
                  (let ((s (prueba-paso-con-error a))) (and s (list f s))))
                 ((prueba-abstraccion? f) (prueba-sustituido-con-error a (cadr f) (caddr f)))
                 (else #f))))))
(define (prueba-evaluado-con-error t tope)
  (let ((s (prueba-paso-con-error t)))
    (cond (s (if (= tope 0) 'demasiados-pasos (prueba-evaluado-con-error s (- tope 1))))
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
; Un nodo por variable, constante, abstracción, aplicación, operación y
; condicional.
(define (prueba-cantidad-de-nodos t)
  (cond ((not (pair? t)) 1)
        ((prueba-abstraccion? t) (+ 1 (prueba-cantidad-de-nodos (caddr t))))
        ((or (prueba-operacion? t) (prueba-condicional? t))
         (apply + 1 (map prueba-cantidad-de-nodos (cdr t))))
        (else (apply + 1 (map prueba-cantidad-de-nodos t)))))
(probar "A: el programa no tiene variables libres"
        (prueba-libres programa-delator) '())
(probar "A: el evaluador correcto llega a un valor"
        (prueba-valor? (prueba-evaluado programa-delator 100)) #t)
(probar "A: el evaluador con el error da otra cosa"
        (equal? (prueba-alfa (prueba-evaluado programa-delator 100))
                (prueba-alfa (prueba-evaluado-con-error programa-delator 100)))
        #f)
(probar "A: tiene a lo sumo 6 nodos"
        (<= (prueba-cantidad-de-nodos programa-delator) 6) #t)
(probar "B: el primer caso del enunciado"
        (evaluado '((λ x ((λ x (+ x 1)) (* x 10))) 2) 20) 21)
(probar "B: el segundo caso del enunciado"
        (evaluado '((λ a ((λ f (f (f a))) (λ a (* a a)))) 3) 20) 81)
(probar "B: el caso que ya estaba bien"
        (evaluado '((λ x ((λ w (+ w 1)) (* x 10))) 2) 20) 21)
(probar "B: la sustitución se detiene en una λ con el mismo parámetro"
        (prueba-alfa (sustituido 1 'x '(λ x (+ x 1))))
        (prueba-alfa '(λ x (+ x 1))))
(probar "B: y sigue entrando en las demás"
        (prueba-alfa (sustituido 5 'x '(λ w (+ x w))))
        (prueba-alfa '(λ w (+ 5 w))))
(probar "B: debajo de dos λ"
        (prueba-alfa (sustituido 7 'x '(λ w (λ x (+ x w)))))
        (prueba-alfa '(λ w (λ x (+ x w)))))
(probar "B: el renombre de la regla 6 sigue en su lugar"
        (prueba-alfa (sustituido 'w 'x '(λ w (x w))))
        (prueba-alfa '(λ w1 (w w1))))
(probar "B: el mismo nombre en tres niveles"
        (evaluado '((((λ x (λ x (λ x x))) 1) 2) 3) 20) 3)
(probar "B: cada programa del ejercicio 9-8-01, como en la referencia"
        (prueba-distintos (lambda (p) (evaluado p 300))
                          (lambda (p) (prueba-evaluado p 300))
                          prueba-programas)
        '())
;;; clasificar
; Cinco líneas del bloque, como están escritas en él. Una está mal.
; opciones: bien, mal
((and (variable? m) (eq? (nombre-de-variable m) x)) n) ; ⇒ bien
; La regla 1: la variable sustituida se cambia por lo que entra.
((eq? (parametro-de m) n) m) ; ⇒ mal
; La regla 4 compara el parámetro con la variable sustituida, x, no con lo que entra, n. Como n es un número o una abstracción, nunca es eq? a un símbolo: la regla 4 no se cumple nunca, y la sustitución sigue de largo por la regla 5.
((not (libre-en? (parametro-de m) n)) (crea-abstraccion (parametro-de m) (sustituido n x (cuerpo-de m)))) ; ⇒ bien
; La mitad de la regla 5 que más se usa: si el parámetro no está libre en lo que entra, no hay captura posible y se sustituye en el cuerpo. Es la línea que hace el daño, pero está bien escrita: el error está antes.
((abstraccion? f) (sustituido a (parametro-de f) (cuerpo-de f))) ; ⇒ bien
; La regla β del paso: el argumento, que ya es un valor, entra en el cuerpo en lugar del parámetro. El orden de los argumentos de sustituido es el de [a/x]M.
((= c 0) (rama-cero-de t)) ; ⇒ bien
; El condicional: con la condición en 0, la primera rama.
