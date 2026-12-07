; fuentes: ML-5.54, UVA-P1-2
;;; propuesto
; La barrera de las expresiones, con identificadores: usarla siempre,
; sin car ni cdr sobre una expresión.
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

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

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; Las tablas de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Parte A. frecuencias-de-identificadores: la tabla de cada
; identificador con su cantidad de apariciones, en el orden de la
; primera aparición, de izquierda a derecha.
; firma: expresion -> (tabla-de simbolo natural)
(define (frecuencias-de-identificadores e)
  ...)

; Parte B. Un si: (si condicion entonces sino).
; firma: expresion programa programa -> programa
(define (crea-si condicion entonces sino)
  ...)

; firma: programa -> booleano
(define (si? p)
  ...)

; si-condicion, si-entonces, si-sino: escribirlas, con su firma.

; Un para: (para variable desde hasta cuerpo).
; firma: simbolo expresion expresion programa -> programa
(define (crea-para variable desde hasta cuerpo)
  ...)

; para?, para-variable, para-desde, para-hasta, para-cuerpo:
; escribirlas, con su firma.

; simbolos-usados: los símbolos que usa un programa, cada uno una vez,
; en cualquier orden.
; firma: programa -> (conjunto-de simbolo)
(define (simbolos-usados p)
  ...)
;;; solucion
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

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

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; Las tablas de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Parte A. con-mas: la tabla con n apariciones más de x. Si x no
; estaba, sobrescrita pone su par al final, y se conserva el orden de
; aparición.
; firma: simbolo natural (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (con-mas x n tabla)
  (sobrescrita x (+ n (valor-de x tabla 0)) tabla))

; sumadas: t1 con las cuentas de t2 agregadas, par por par.
; firma: (tabla-de simbolo natural) (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (sumadas t1 t2)
  (if (null? t2)
      t1
      (sumadas (con-mas (car (car t2)) (cdr (car t2)) t1)
               (cdr t2))))

; La plantilla con tres casos: constante, variable y operación.
; firma: expresion -> (tabla-de simbolo natural)
(define (frecuencias-de-identificadores e)
  (cond ((constante? e) '())
        ((variable? e) (list (cons e 1)))
        (else (sumadas (frecuencias-de-identificadores (primer-operando e))
                       (frecuencias-de-identificadores (segundo-operando e))))))

; Parte B. Un si: (si condicion entonces sino).
; firma: expresion programa programa -> programa
(define (crea-si condicion entonces sino)
  (list 'si condicion entonces sino))

; firma: programa -> booleano
(define (si? p)
  (and (pair? p) (eq? (car p) 'si)))

; firma: programa -> expresion
(define (si-condicion p)
  (cadr p))

; firma: programa -> programa
(define (si-entonces p)
  (caddr p))

; firma: programa -> programa
(define (si-sino p)
  (cadddr p))

; Un para: (para variable desde hasta cuerpo).
; firma: simbolo expresion expresion programa -> programa
(define (crea-para variable desde hasta cuerpo)
  (list 'para variable desde hasta cuerpo))

; firma: programa -> booleano
(define (para? p)
  (and (pair? p) (eq? (car p) 'para)))

; firma: programa -> simbolo
(define (para-variable p)
  (cadr p))

; firma: programa -> expresion
(define (para-desde p)
  (caddr p))

; firma: programa -> expresion
(define (para-hasta p)
  (cadddr p))

; firma: programa -> programa
(define (para-cuerpo p)
  (car (cddddr p)))

; Los identificadores de una expresión, cada uno una vez.
; firma: expresion -> (conjunto-de simbolo)
(define (simbolos-de-expresion e)
  (cond ((constante? e) '())
        ((variable? e) (list e))
        (else (union (simbolos-de-expresion (primer-operando e))
                     (simbolos-de-expresion (segundo-operando e))))))

; Una cláusula por variante del programa; la última es la expresión.
; firma: programa -> (conjunto-de simbolo)
(define (simbolos-usados p)
  (cond ((si? p)
         (union (simbolos-de-expresion (si-condicion p))
                (union (simbolos-usados (si-entonces p))
                       (simbolos-usados (si-sino p)))))
        ((para? p)
         (agregado (para-variable p)
                   (union (simbolos-de-expresion (para-desde p))
                          (union (simbolos-de-expresion (para-hasta p))
                                 (simbolos-usados (para-cuerpo p))))))
        (else (simbolos-de-expresion p))))
;;; alternativa con-sobre
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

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

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; Las tablas de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Parte A, con un parámetro «sobre». anotada, de la sección 3.9: la
; tabla con una aparición más de x.
; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; La tabla de lo ya visto, a la izquierda de e, con las apariciones de
; e agregadas. El primer operando se recorre antes: su tabla es la que
; recibe el segundo.
; firma: expresion (tabla-de simbolo natural) -> (tabla-de simbolo natural)
(define (frecuencias-sobre e tabla)
  (cond ((constante? e) tabla)
        ((variable? e) (anotada e tabla))
        (else (frecuencias-sobre (segundo-operando e)
                                 (frecuencias-sobre (primer-operando e) tabla)))))

; firma: expresion -> (tabla-de simbolo natural)
(define (frecuencias-de-identificadores e)
  (frecuencias-sobre e '()))

; Parte B. Un si: (si condicion entonces sino).
; firma: expresion programa programa -> programa
(define (crea-si condicion entonces sino)
  (list 'si condicion entonces sino))

; firma: programa -> booleano
(define (si? p)
  (and (pair? p) (eq? (car p) 'si)))

; firma: programa -> expresion
(define (si-condicion p)
  (cadr p))

; firma: programa -> programa
(define (si-entonces p)
  (caddr p))

; firma: programa -> programa
(define (si-sino p)
  (cadddr p))

; Un para: (para variable desde hasta cuerpo).
; firma: simbolo expresion expresion programa -> programa
(define (crea-para variable desde hasta cuerpo)
  (list 'para variable desde hasta cuerpo))

; firma: programa -> booleano
(define (para? p)
  (and (pair? p) (eq? (car p) 'para)))

; firma: programa -> simbolo
(define (para-variable p)
  (cadr p))

; firma: programa -> expresion
(define (para-desde p)
  (caddr p))

; firma: programa -> expresion
(define (para-hasta p)
  (cadddr p))

; firma: programa -> programa
(define (para-cuerpo p)
  (car (cddddr p)))

; Los identificadores de una expresión, cada uno una vez.
; firma: expresion -> (conjunto-de simbolo)
(define (simbolos-de-expresion e)
  (cond ((constante? e) '())
        ((variable? e) (list e))
        (else (union (simbolos-de-expresion (primer-operando e))
                     (simbolos-de-expresion (segundo-operando e))))))

; Una cláusula por variante del programa; la última es la expresión.
; firma: programa -> (conjunto-de simbolo)
(define (simbolos-usados p)
  (cond ((si? p)
         (union (simbolos-de-expresion (si-condicion p))
                (union (simbolos-usados (si-entonces p))
                       (simbolos-usados (si-sino p)))))
        ((para? p)
         (agregado (para-variable p)
                   (union (simbolos-de-expresion (para-desde p))
                          (union (simbolos-de-expresion (para-hasta p))
                                 (simbolos-usados (para-cuerpo p))))))
        (else (simbolos-de-expresion p))))
;;; alternativa con-lista
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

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

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; Parte A, en dos pasos: primero la lista de los identificadores, con
; repeticiones y de izquierda a derecha; después, su tabla de
; frecuencias, como frecuencias-por-conteo de la sección 3.9.
; firma: expresion -> (lista-de simbolo)
(define (identificadores e)
  (cond ((constante? e) '())
        ((variable? e) (list e))
        (else (append (identificadores (primer-operando e))
                      (identificadores (segundo-operando e))))))

; firma: a (lista-de a) -> natural
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; Conserva la primera aparición de cada elemento, en su lugar.
; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (lista-de a) -> (tabla-de a natural)
(define (cuentas distintos l)
  (if (null? distintos)
      '()
      (cons (cons (car distintos) (apariciones (car distintos) l))
            (cuentas (cdr distintos) l))))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias-por-conteo l)
  (cuentas (sin-repetidos l) l))

; firma: expresion -> (tabla-de simbolo natural)
(define (frecuencias-de-identificadores e)
  (frecuencias-por-conteo (identificadores e)))

; Parte B. Un si: (si condicion entonces sino).
; firma: expresion programa programa -> programa
(define (crea-si condicion entonces sino)
  (list 'si condicion entonces sino))

; firma: programa -> booleano
(define (si? p)
  (and (pair? p) (eq? (car p) 'si)))

; firma: programa -> expresion
(define (si-condicion p)
  (cadr p))

; firma: programa -> programa
(define (si-entonces p)
  (caddr p))

; firma: programa -> programa
(define (si-sino p)
  (cadddr p))

; Un para: (para variable desde hasta cuerpo).
; firma: simbolo expresion expresion programa -> programa
(define (crea-para variable desde hasta cuerpo)
  (list 'para variable desde hasta cuerpo))

; firma: programa -> booleano
(define (para? p)
  (and (pair? p) (eq? (car p) 'para)))

; firma: programa -> simbolo
(define (para-variable p)
  (cadr p))

; firma: programa -> expresion
(define (para-desde p)
  (caddr p))

; firma: programa -> expresion
(define (para-hasta p)
  (cadddr p))

; firma: programa -> programa
(define (para-cuerpo p)
  (car (cddddr p)))

; Los identificadores de una expresión, cada uno una vez.
; firma: expresion -> (conjunto-de simbolo)
(define (simbolos-de-expresion e)
  (cond ((constante? e) '())
        ((variable? e) (list e))
        (else (union (simbolos-de-expresion (primer-operando e))
                     (simbolos-de-expresion (segundo-operando e))))))

; Una cláusula por variante del programa; la última es la expresión.
; firma: programa -> (conjunto-de simbolo)
(define (simbolos-usados p)
  (cond ((si? p)
         (union (simbolos-de-expresion (si-condicion p))
                (union (simbolos-usados (si-entonces p))
                       (simbolos-usados (si-sino p)))))
        ((para? p)
         (agregado (para-variable p)
                   (union (simbolos-de-expresion (para-desde p))
                          (union (simbolos-de-expresion (para-hasta p))
                                 (simbolos-usados (para-cuerpo p))))))
        (else (simbolos-de-expresion p))))
;;; pruebas
(define (antes? a b)
  (string<? (symbol->string a) (symbol->string b)))
; (2 × a × x + b) × (2 × a × x + c)
(define cuadratica
  (crea-operacion '*
                  (crea-operacion '+ (crea-operacion '* (crea-operacion '* 2 'a) 'x) 'b)
                  (crea-operacion '+ (crea-operacion '* (crea-operacion '* 2 'a) 'x) 'c)))
(define bucle
  (crea-para 'i 1 'n
             (crea-si (crea-operacion '< 'i 'k)
                      (crea-operacion '* 'i 'i)
                      'k)))
(probar "frecuencias en una constante" (frecuencias-de-identificadores 8) '())
(probar "frecuencias en una variable" (frecuencias-de-identificadores 'z) '((z . 1)))
(probar "frecuencias en una operación"
        (frecuencias-de-identificadores (crea-operacion '- 'y 'y))
        '((y . 2)))
(probar "frecuencias en orden de aparición"
        (frecuencias-de-identificadores (crea-operacion '+ 'b (crea-operacion '* 'a 'b)))
        '((b . 2) (a . 1)))
(probar "frecuencias en la expresión de MacLennan"
        (frecuencias-de-identificadores cuadratica)
        '((a . 2) (x . 2) (b . 1) (c . 1)))
(probar "frecuencias sin identificadores"
        (frecuencias-de-identificadores (crea-operacion '+ 1 2))
        '())
(probar "un si se escribe con su etiqueta"
        (crea-si (crea-operacion '< 'a 3) 'a 0)
        '(si (< a 3) a 0))
(probar "un para se escribe con su etiqueta"
        (crea-para 'j 0 9 (crea-operacion '+ 'j 1))
        '(para j 0 9 (+ j 1)))
(probar "si? de un si" (si? (crea-si 'b 1 2)) #t)
(probar "si? de un para" (si? bucle) #f)
(probar "si? de una constante" (si? 7) #f)
(probar "para? de un para" (para? bucle) #t)
(probar "para? de una expresión" (para? (crea-operacion '+ 1 2)) #f)
(probar "selectores del si"
        (let ((p (crea-si 'c (crea-operacion '- 'x 1) 5)))
          (list (si-condicion p) (si-entonces p) (si-sino p)))
        '(c (- x 1) 5))
(probar "selectores del para"
        (list (para-variable bucle) (para-desde bucle) (para-hasta bucle))
        '(i 1 n))
(probar "cuerpo del para" (para-cuerpo bucle) '(si (< i k) (* i i) k))
(probar "símbolos de una constante" (simbolos-usados 7) '())
(probar "símbolos de una expresión"
        (sort (simbolos-usados (crea-operacion '+ 'b (crea-operacion '* 'a 'b))) antes?)
        '(a b))
(probar "símbolos de un si" (sort (simbolos-usados (crea-si 'b 'x 2)) antes?) '(b x))
(probar "símbolos de un para con un si adentro"
        (sort (simbolos-usados bucle) antes?)
        '(i k n))
(probar "la variable del para cuenta aunque no se use"
        (sort (simbolos-usados (crea-para 'veces 1 3 'total)) antes?)
        '(total veces))
(probar "un símbolo repetido aparece una vez"
        (simbolos-usados (crea-si (crea-operacion '= 'r 0) 'r (crea-operacion '- 'r 1)))
        '(r))
(probar-error "un programa mal formado" (simbolos-usados '(si (< a 1) a)))
