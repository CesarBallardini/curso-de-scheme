; fuentes: PLLC-ej-iswim, PLLC-ej-eval-iswim
; Un lenguaje con números. A los términos de la sección 6.4 se agregan
; las constantes (los números), las operaciones (+ m n), (- m n),
; (* m n) y (= m n), y un condicional, (si0 m n p), que vale n si m da
; 0 y p si da otro número. La regla δ calcula una operación cuando sus
; dos argumentos ya son números. Un programa es un término sin
; variables libres, y su valor es un número o una abstracción.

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

; Las formas nuevas se distinguen por el largo y por la primera palabra.
(operacion? '(+ 3 5))                                  ; ⇒ #t
(aplicacion? '(+ 3 5))                                 ; ⇒ #f
(aplicacion? '(f 5))                                   ; ⇒ #t
(condicional? '(si0 n 1 (* n 2)))                      ; ⇒ #t
(valor? 7)                                             ; ⇒ #t
(valor? '(λ x (+ x 1)))                                ; ⇒ #t
(valor? '(+ 3 5))                                      ; ⇒ #f

; La regla δ, sobre números.
(valor-de-operacion '+ 3 5)                            ; ⇒ 8
(valor-de-operacion '- 3 5)                            ; ⇒ -2
(valor-de-operacion '= 4 4)                            ; ⇒ 1
(valor-de-operacion '= 4 5)                            ; ⇒ 0

; Las libres y la sustitución entran en las formas nuevas.
(libres '(λ x (+ x (* y 2))))                          ; ⇒ (y)
(sustituido 3 'x '(si0 x (λ x x) (+ x y)))             ; ⇒ (si0 3 (λ x x) (+ 3 y))

; Un programa, paso a paso y a mano. Por valor: el argumento se calcula
; antes de entrar en la función.
(define cuadrado-de-una-suma '((λ x (* x x)) (+ 1 2)))
(valor? (operando-de cuadrado-de-una-suma))            ; ⇒ #f
; 1. La regla δ en el argumento.
(crea-aplicacion (operador-de cuadrado-de-una-suma)
                 (valor-de-operacion '+ 1 2))          ; ⇒ ((λ x (* x x)) 3)
; 2. El argumento ya es un valor: la regla β.
(sustituido 3 'x '(* x x))                             ; ⇒ (* 3 3)
; 3. Otra vez la regla δ.
(valor-de-operacion '* 3 3)                            ; ⇒ 9

; El valor de un programa, de una vez: un caso por clase de término. No
; entra en las abstracciones, que ya son valores, y evalúa una sola rama
; del condicional. Supone que el programa no se traba: no mira si los
; argumentos de una operación son números ni si lo que se aplica es una
; abstracción.
; firma: termino -> termino
(define (valor-de t)
  (cond ((valor? t) t)
        ((operacion? t)
         (valor-de-operacion (signo-de t)
                             (valor-de (primer-argumento t))
                             (valor-de (segundo-argumento t))))
        ((condicional? t)
         (if (= (valor-de (condicion-de t)) 0)
             (valor-de (rama-cero-de t))
             (valor-de (rama-otro-de t))))
        (else
         (let ((funcion (valor-de (operador-de t)))
               (argumento (valor-de (operando-de t))))
           (valor-de (sustituido argumento
                                 (parametro-de funcion)
                                 (cuerpo-de funcion)))))))
; Lo que se informa a quien corre el programa: el número, o que el valor
; es una función.
; firma: termino -> (numero o simbolo)
(define (resultado t)
  (let ((v (valor-de t)))
    (if (constante? v)
        v
        'funcion)))

(valor-de cuadrado-de-una-suma)                        ; ⇒ 9
(valor-de '(si0 (- 2 2) 10 20))                        ; ⇒ 10
(valor-de '(si0 0 1 (3 4)))                            ; ⇒ 1
(valor-de '(((λ f (λ x (f (f x)))) (λ n (* n 2))) 5))  ; ⇒ 20
(valor-de '((λ x (λ y (+ x y))) (+ 1 2)))              ; ⇒ (λ y (+ 3 y))
(valor-de '(λ x (+ 1 2)))                              ; ⇒ (λ x (+ 1 2))
(resultado '((λ x (λ y (+ x y))) (+ 1 2)))             ; ⇒ funcion
(resultado '(((λ x (λ y (+ x y))) (+ 1 2)) 4))         ; ⇒ 7

; El factorial, con números. El evaluador es por valor, así que la
; recursión se arma con Z, el combinador de punto fijo de la sección 6.7
; para el orden aplicativo.
(define z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))
(define funcional-del-factorial
  '(λ f (λ n (si0 n 1 (* n (f (- n 1)))))))
(define factorial (crea-aplicacion z funcional-del-factorial))
(valor-de (crea-aplicacion factorial 0))               ; ⇒ 1
(valor-de (crea-aplicacion factorial 3))               ; ⇒ 6
(valor-de (crea-aplicacion factorial 4))               ; ⇒ 24
(valor-de (crea-aplicacion factorial 10))              ; ⇒ 3628800
(resultado factorial)                                  ; ⇒ funcion
