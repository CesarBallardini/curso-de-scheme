; fuentes: TAPL-6.3.1
;;; propuesto
; Un reductor sin nombres: el de las etapas 9.4 y 9.5, sobre términos
; escritos como en el ejercicio 6-4-20. El bloque trae desplazado y
; sustituido-sin-nombres del ejercicio 9-7-02.
; A. reducido-sin-nombres: la regla β sin nombres sobre un redex
; ((λ m) n). Sube n uno, lo pone en lugar del 0 en m y baja uno el
; resultado.
;    (reducido-sin-nombres '((λ (0 0)) (λ 0)))      ; ⇒ ((λ 0) (λ 0))
;    (reducido-sin-nombres '((λ (λ (1 (0 2)))) 0))  ; ⇒ (λ (1 (0 1)))
; B. paso-normal-sin-nombres: un paso en orden normal, en el mismo lugar
; que paso-normal de la etapa 9.4: el redex de más afuera y, entre dos
; que no se contienen, el de la izquierda, entrando en las λ. #f si el
; término no tiene redex. Un redex es una aplicación cuyo operador es
; una abstracción.
; C. forma-normal-sin-nombres: (forma-normal-sin-nombres t tope) es la
; forma normal de t en orden normal, o el símbolo sin-forma-normal si
; no llega en a lo sumo tope pasos, como forma-normal de la etapa 9.5.
;    (forma-normal-sin-nombres '((λ (λ 1)) a) 5)              ; ⇒ (λ a)
;    (forma-normal-sin-nombres '((λ (0 0)) (λ (0 0))) 5)      ; ⇒ sin-forma-normal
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

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> termino-sin-nombres
(define (en-indices-con-ligadas t ligadas)
  (cond ((variable? t)
         (let ((indice (indice-de-ligadura t ligadas)))
           (if indice indice t)))
        ((abstraccion? t)
         (list 'λ (en-indices-con-ligadas (cuerpo-de t)
                                          (cons (parametro-de t) ligadas))))
        (else
         (list (en-indices-con-ligadas (operador-de t) ligadas)
               (en-indices-con-ligadas (operando-de t) ligadas)))))
; firma: termino -> termino-sin-nombres
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))

; indice?, abstraccion-sin-nombres?, cuerpo-sin-nombres y
; crea-abstraccion-sin-nombres, del ejemplo 9-7-de-bruijn (dadas).
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; desplazado y sustituido-sin-nombres, del ejercicio 9-7-02 (dadas).
; desplazado: t con sus índices libres corridos en d. Debajo de c λ de
; t, los índices menores que c apuntan a esas λ y quedan como están; los
; otros apuntan afuera de t y suben d (bajan, si d es negativo). c crece
; en uno al entrar en una λ.
; firma: entero natural termino-sin-nombres -> termino-sin-nombres
(define (desplazado d c t)
  (cond ((indice? t) (if (< t c) t (+ t d)))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres (desplazado d (+ c 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (desplazado d c (operador-de t))
                               (desplazado d c (operando-de t))))))
; sustituido-sin-nombres: [s/j]t, s en lugar del índice j. Al entrar en
; una λ, el índice que se busca es j + 1, y s sube uno: sus índices
; libres apuntan a λ de afuera, que ahora están una más lejos.
; firma: termino-sin-nombres natural termino-sin-nombres -> termino-sin-nombres
(define (sustituido-sin-nombres s j t)
  (cond ((indice? t) (if (= t j) s t))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres
          (sustituido-sin-nombres (desplazado 1 0 s) (+ j 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (sustituido-sin-nombres s j (operador-de t))
                               (sustituido-sin-nombres s j (operando-de t))))))

; firma: termino-sin-nombres -> termino-sin-nombres
(define (reducido-sin-nombres r)
  ...)

; firma: termino-sin-nombres -> (o-falso termino-sin-nombres)
(define (paso-normal-sin-nombres t)
  ...)

; firma: termino-sin-nombres natural -> (termino-sin-nombres o simbolo)
(define (forma-normal-sin-nombres t tope)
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

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> termino-sin-nombres
(define (en-indices-con-ligadas t ligadas)
  (cond ((variable? t)
         (let ((indice (indice-de-ligadura t ligadas)))
           (if indice indice t)))
        ((abstraccion? t)
         (list 'λ (en-indices-con-ligadas (cuerpo-de t)
                                          (cons (parametro-de t) ligadas))))
        (else
         (list (en-indices-con-ligadas (operador-de t) ligadas)
               (en-indices-con-ligadas (operando-de t) ligadas)))))
; firma: termino -> termino-sin-nombres
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))

; indice?, abstraccion-sin-nombres?, cuerpo-sin-nombres y
; crea-abstraccion-sin-nombres, del ejemplo 9-7-de-bruijn (dadas).
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; desplazado y sustituido-sin-nombres, del ejercicio 9-7-02 (dadas).
; desplazado: t con sus índices libres corridos en d. Debajo de c λ de
; t, los índices menores que c apuntan a esas λ y quedan como están; los
; otros apuntan afuera de t y suben d (bajan, si d es negativo). c crece
; en uno al entrar en una λ.
; firma: entero natural termino-sin-nombres -> termino-sin-nombres
(define (desplazado d c t)
  (cond ((indice? t) (if (< t c) t (+ t d)))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres (desplazado d (+ c 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (desplazado d c (operador-de t))
                               (desplazado d c (operando-de t))))))
; sustituido-sin-nombres: [s/j]t, s en lugar del índice j. Al entrar en
; una λ, el índice que se busca es j + 1, y s sube uno: sus índices
; libres apuntan a λ de afuera, que ahora están una más lejos.
; firma: termino-sin-nombres natural termino-sin-nombres -> termino-sin-nombres
(define (sustituido-sin-nombres s j t)
  (cond ((indice? t) (if (= t j) s t))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres
          (sustituido-sin-nombres (desplazado 1 0 s) (+ j 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (sustituido-sin-nombres s j (operador-de t))
                               (sustituido-sin-nombres s j (operando-de t))))))

; La regla β sin nombres: el argumento sube uno, porque entra debajo de
; la λ del redex; después de sustituir, esa λ ya no está, y el
; resultado baja uno.
; firma: termino-sin-nombres -> termino-sin-nombres
(define (reducido-sin-nombres r)
  (desplazado -1 0 (sustituido-sin-nombres (desplazado 1 0 (operando-de r))
                                           0
                                           (cuerpo-sin-nombres (operador-de r)))))

; firma: valor -> booleano
(define (redex-sin-nombres? t)
  (and (aplicacion? t)
       (abstraccion-sin-nombres? (operador-de t))))
; En una abstracción, el paso está en el cuerpo. En una aplicación, la
; aplicación misma si es un redex; si no, un paso en el operador, y si
; el operador no tiene, uno en el operando. Como paso-normal.
; firma: termino-sin-nombres -> (o-falso termino-sin-nombres)
(define (paso-normal-sin-nombres t)
  (cond ((or (indice? t) (variable? t)) #f)
        ((abstraccion-sin-nombres? t)
         (let ((cuerpo (paso-normal-sin-nombres (cuerpo-sin-nombres t))))
           (if cuerpo
               (crea-abstraccion-sin-nombres cuerpo)
               #f)))
        ((redex-sin-nombres? t) (reducido-sin-nombres t))
        (else
         (let ((operador (paso-normal-sin-nombres (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-normal-sin-nombres (operando-de t))))
                 (if operando
                     (crea-aplicacion (operador-de t) operando)
                     #f)))))))
; Como forma-normal de la etapa 9.5: tope cuenta los pasos que quedan.
; firma: termino-sin-nombres natural -> (termino-sin-nombres o simbolo)
(define (forma-normal-sin-nombres t tope)
  (let ((siguiente (paso-normal-sin-nombres t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal-sin-nombres siguiente (- tope 1))))))
;;; alternativa en-una-pasada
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

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> termino-sin-nombres
(define (en-indices-con-ligadas t ligadas)
  (cond ((variable? t)
         (let ((indice (indice-de-ligadura t ligadas)))
           (if indice indice t)))
        ((abstraccion? t)
         (list 'λ (en-indices-con-ligadas (cuerpo-de t)
                                          (cons (parametro-de t) ligadas))))
        (else
         (list (en-indices-con-ligadas (operador-de t) ligadas)
               (en-indices-con-ligadas (operando-de t) ligadas)))))
; firma: termino -> termino-sin-nombres
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))

; indice?, abstraccion-sin-nombres?, cuerpo-sin-nombres y
; crea-abstraccion-sin-nombres, del ejemplo 9-7-de-bruijn (dadas).
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; desplazado y sustituido-sin-nombres, del ejercicio 9-7-02 (dadas).
; desplazado: t con sus índices libres corridos en d. Debajo de c λ de
; t, los índices menores que c apuntan a esas λ y quedan como están; los
; otros apuntan afuera de t y suben d (bajan, si d es negativo). c crece
; en uno al entrar en una λ.
; firma: entero natural termino-sin-nombres -> termino-sin-nombres
(define (desplazado d c t)
  (cond ((indice? t) (if (< t c) t (+ t d)))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres (desplazado d (+ c 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (desplazado d c (operador-de t))
                               (desplazado d c (operando-de t))))))
; sustituido-sin-nombres: [s/j]t, s en lugar del índice j. Al entrar en
; una λ, el índice que se busca es j + 1, y s sube uno: sus índices
; libres apuntan a λ de afuera, que ahora están una más lejos.
; firma: termino-sin-nombres natural termino-sin-nombres -> termino-sin-nombres
(define (sustituido-sin-nombres s j t)
  (cond ((indice? t) (if (= t j) s t))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres
          (sustituido-sin-nombres (desplazado 1 0 s) (+ j 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (sustituido-sin-nombres s j (operador-de t))
                               (sustituido-sin-nombres s j (operando-de t))))))

; instanciado: n en lugar del índice j de m, y los índices que apuntan
; más afuera que la λ del redex bajan uno en el mismo recorrido. Debajo
; de j λ de m, n entra desplazado en j: la λ del redex se va y quedan
; esas j. Hace lo mismo que las tres operaciones de la regla β juntas.
; firma: termino-sin-nombres natural termino-sin-nombres -> termino-sin-nombres
(define (instanciado n j m)
  (cond ((indice? m)
         (cond ((= m j) (desplazado j 0 n))
               ((> m j) (- m 1))
               (else m)))
        ((variable? m) m)
        ((abstraccion-sin-nombres? m)
         (crea-abstraccion-sin-nombres (instanciado n (+ j 1) (cuerpo-sin-nombres m))))
        (else (crea-aplicacion (instanciado n j (operador-de m))
                               (instanciado n j (operando-de m))))))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (reducido-sin-nombres r)
  (instanciado (operando-de r) 0 (cuerpo-sin-nombres (operador-de r))))

; firma: valor -> booleano
(define (redex-sin-nombres? t)
  (and (aplicacion? t)
       (abstraccion-sin-nombres? (operador-de t))))
; En una abstracción, el paso está en el cuerpo. En una aplicación, la
; aplicación misma si es un redex; si no, un paso en el operador, y si
; el operador no tiene, uno en el operando. Como paso-normal.
; firma: termino-sin-nombres -> (o-falso termino-sin-nombres)
(define (paso-normal-sin-nombres t)
  (cond ((or (indice? t) (variable? t)) #f)
        ((abstraccion-sin-nombres? t)
         (let ((cuerpo (paso-normal-sin-nombres (cuerpo-sin-nombres t))))
           (if cuerpo
               (crea-abstraccion-sin-nombres cuerpo)
               #f)))
        ((redex-sin-nombres? t) (reducido-sin-nombres t))
        (else
         (let ((operador (paso-normal-sin-nombres (operador-de t))))
           (if operador
               (crea-aplicacion operador (operando-de t))
               (let ((operando (paso-normal-sin-nombres (operando-de t))))
                 (if operando
                     (crea-aplicacion (operador-de t) operando)
                     #f)))))))
; Como forma-normal de la etapa 9.5: tope cuenta los pasos que quedan.
; firma: termino-sin-nombres natural -> (termino-sin-nombres o simbolo)
(define (forma-normal-sin-nombres t tope)
  (let ((siguiente (paso-normal-sin-nombres t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal-sin-nombres siguiente (- tope 1))))))
;;; pruebas
(define terminos-de-catedra
  '(x
    (λ x (x y))
    ((λ x x) (λ y y))
    (λ f (λ x (f (f x))))
    ((λ x (λ y (x y))) y)
    ((λ x ((λ y y) x)) ((λ z z) w))
    (((λ x (λ y x)) a) b)
    ((λ f (f a)) (λ x ((λ y y) x)))
    (λ x ((λ y (y x)) (λ z z)))
    ((λ x (λ y ((x y) z))) (λ w (w y)))))
(define terminos-codificados
  '((λ x (λ y x))
    (λ x (λ y y))
    (λ p ((p (λ x (λ y y))) (λ x (λ y x))))
    (λ p (λ q ((p q) (λ x (λ y y)))))
    (λ a (λ b (λ s ((s a) b))))
    (λ p (p (λ x (λ y x))))
    (λ f (λ x x))
    (λ f (λ x (f x)))
    (λ f (λ x (f (f (f x)))))
    (λ n (λ f (λ x (f ((n f) x)))))
    (λ m (λ n (λ f (λ x ((m f) ((n f) x))))))
    (((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x (f (f x)))))
     (λ f (λ x (f (f (f x))))))
    ((λ x (x x)) (λ x (x x)))
    (λ f ((λ x (f (x x))) (λ x (f (x x)))))))
(define terminos-ocultos
  '(x1
    (λ x1 (x1 y2))
    ((λ y (λ y1 (y y1))) y1)
    (λ abc12 (λ q7 (q7 abc12)))
    ((λ x ((x x) x)) (λ x ((x x) x)))
    (λ a (λ b (λ c (λ d (λ e (λ f (λ g (λ h (h (g (f (e (d (c (b a)))))))))))))))
    (((((f a) b) c) d) e)
    (λ punto (λ abre (abre punto)))
    (λ x (λ x x))
    (x (λ x (λ y ((x y) (λ x (z x))))))))
(define (prueba-pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (prueba-pertenece? x (cdr l)))))
(define (prueba-sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (prueba-sin-todos x (cdr l)))
        (else (cons (car l) (prueba-sin-todos x (cdr l))))))
(define (prueba-sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (prueba-sin-repetidos (prueba-sin-todos (car l) (cdr l))))))
(define (prueba-anterior? a b)
  (string<? (symbol->string a) (symbol->string b)))
; Un conjunto se compara sin orden y sin repetidos: ordenado.
(define (prueba-como-conjunto l)
  (sort (prueba-sin-repetidos l) prueba-anterior?))
; Las libres de t, con las declaradas de alrededor.
(define (prueba-libres-entre t declaradas)
  (cond ((symbol? t) (if (prueba-pertenece? t declaradas) '() (list t)))
        ((eq? (car t) 'λ) (prueba-libres-entre (caddr t) (cons (cadr t) declaradas)))
        (else (append (prueba-libres-entre (car t) declaradas)
                      (prueba-libres-entre (cadr t) declaradas)))))
(define (prueba-libres t)
  (prueba-como-conjunto (prueba-libres-entre t '())))
; Todos los nombres de t: parámetros y apariciones.
(define (prueba-nombres-en t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (cons (cadr t) (prueba-nombres-en (caddr t))))
        (else (append (prueba-nombres-en (car t)) (prueba-nombres-en (cadr t))))))
(define (prueba-nombres t)
  (prueba-como-conjunto (prueba-nombres-en t)))
; t y todos sus subtérminos, en preorden.
(define (prueba-subterminos t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (cons t (prueba-subterminos (caddr t))))
        (else (cons t (append (prueba-subterminos (car t)) (prueba-subterminos (cadr t)))))))
; La aplicación de todos los nombres de t, a izquierda: un n que choca
; con cada λ de t.
(define (prueba-provocador t)
  (let loop ((acumulado (car (prueba-nombres t)))
             (resto (cdr (prueba-nombres t))))
    (if (null? resto)
        acumulado
        (loop (list acumulado (car resto)) (cdr resto)))))
; Los índices de De Bruijn de 6-4-20: dos términos son α-equivalentes si
; sus formas sin nombres son iguales (6-4-21).
(define (prueba-indice x ligadas k)
  (cond ((null? ligadas) x)
        ((eq? x (car ligadas)) k)
        (else (prueba-indice x (cdr ligadas) (+ k 1)))))
(define (prueba-en-indices t ligadas)
  (cond ((symbol? t) (prueba-indice t ligadas 0))
        ((eq? (car t) 'λ) (list 'λ (prueba-en-indices (caddr t) (cons (cadr t) ligadas))))
        (else (list (prueba-en-indices (car t) ligadas)
                    (prueba-en-indices (cadr t) ligadas)))))
(define (prueba-sin-nombres t)
  (prueba-en-indices t '()))
; La sustitución de referencia, la de beta.ts.
(define (prueba-cifra? c)
  (and (char<=? #\0 c) (char<=? c #\9)))
(define (prueba-sin-cifras cs)
  (cond ((null? cs) '())
        ((prueba-cifra? (car cs)) (prueba-sin-cifras (cdr cs)))
        (else cs)))
(define (prueba-nombre-nuevo x tomados)
  (let ((raiz (list->string
               (reverse (prueba-sin-cifras (reverse (string->list (symbol->string x))))))))
    (let loop ((k 1))
      (let ((candidato (string->symbol (string-append raiz (number->string k)))))
        (if (prueba-pertenece? candidato tomados)
            (loop (+ k 1))
            candidato)))))
(define (prueba-sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((eq? (car m) 'λ)
         (let ((y (cadr m))
               (cuerpo (caddr m)))
           (cond ((eq? y x) m)
                 ((or (not (prueba-pertenece? y (prueba-libres n)))
                      (not (prueba-pertenece? x (prueba-libres cuerpo))))
                  (list 'λ y (prueba-sustituido n x cuerpo)))
                 (else
                  (let ((z (prueba-nombre-nuevo
                            y (append (prueba-libres n) (prueba-libres cuerpo)))))
                    (list 'λ z (prueba-sustituido n x (prueba-sustituido z y cuerpo))))))))
        (else (list (prueba-sustituido n x (car m))
                    (prueba-sustituido n x (cadr m))))))
; Las libres que tiene que tener [n/x]m.
(define (prueba-libres-esperadas n x m)
  (if (prueba-pertenece? x (prueba-libres m))
      (prueba-como-conjunto (append (prueba-sin-todos x (prueba-libres m)) (prueba-libres n)))
      (prueba-libres m)))
; Las ternas (n x m) de una colección: cada subtérmino de cada término,
; cada nombre del término y uno que no está, con el n que choca.
(define (prueba-ternas coleccion)
  (apply append
         (map (lambda (t)
                (apply append
                       (map (lambda (m)
                              (map (lambda (x) (list (prueba-provocador t) x m))
                                   (cons 'q (prueba-nombres t))))
                            (prueba-subterminos t))))
              coleccion)))
(define (prueba-redex? t)
  (and (pair? t)
       (not (eq? (car t) 'λ))
       (pair? (car t))
       (eq? (car (car t)) 'λ)))
(define (prueba-redexes t)
  (cond ((symbol? t) '())
        ((eq? (car t) 'λ) (prueba-redexes (caddr t)))
        (else
         (let ((resto (append (prueba-redexes (car t)) (prueba-redexes (cadr t)))))
           (if (prueba-redex? t) (cons t resto) resto)))))
(define (prueba-reducido r)
  (prueba-sustituido (cadr r) (cadr (car r)) (caddr (car r))))
(define (prueba-valor? t)
  (or (symbol? t) (and (pair? t) (eq? (car t) 'λ))))
(define (prueba-cualquiera t)
  #t)
; El paso según una lista de lugares, como en el ejercicio 9-4-03.
(define (prueba-paso-segun lugares listo?)
  (letrec ((paso
            (lambda (t)
              (cond ((symbol? t) #f)
                    ((eq? (car t) 'λ)
                     (if (memq 'cuerpo lugares)
                         (let ((c (paso (caddr t))))
                           (if c (list 'λ (cadr t) c) #f))
                         #f))
                    (else
                     (let probar-lugares ((quedan lugares))
                       (cond ((null? quedan) #f)
                             ((and (eq? (car quedan) 'redex)
                                   (prueba-redex? t)
                                   (listo? (cadr t)))
                              (prueba-reducido t))
                             ((eq? (car quedan) 'operador)
                              (let ((o (paso (car t))))
                                (if o (list o (cadr t)) (probar-lugares (cdr quedan)))))
                             ((eq? (car quedan) 'operando)
                              (let ((a (paso (cadr t))))
                                (if a (list (car t) a) (probar-lugares (cdr quedan)))))
                             (else (probar-lugares (cdr quedan))))))))))
    paso))
(define prueba-paso-normal
  (prueba-paso-segun '(redex operador operando cuerpo) prueba-cualquiera))
(define prueba-paso-aplicativo
  (prueba-paso-segun '(operador operando redex cuerpo) prueba-cualquiera))
; Los primeros pasos de t, hasta k, con un paso dado: la lista de los
; términos, desde t, que se corta cuando el paso da #f.
(define (prueba-pasos paso t k)
  (if (= k 0)
      (list t)
      (let ((siguiente (paso t)))
        (if siguiente
            (cons t (prueba-pasos paso siguiente (- k 1)))
            (list t)))))
(define (prueba-pasos-de paso coleccion)
  (map (lambda (t) (prueba-pasos paso t 6)) coleccion))
(define (prueba-si x)
  (if x #t #f))
(define (prueba-forma-normal t paso tope)
  (let ((s (paso t)))
    (cond ((not s) t)
          ((= tope 0) 'sin-forma-normal)
          (else (prueba-forma-normal s paso (- tope 1))))))
; Un término salvo α, o el símbolo sin-forma-normal tal cual.
(define (prueba-alfa x)
  (prueba-sin-nombres x))
; Una reducción salvo α: la lista, término por término.
(define (prueba-reduccion-alfa r)
  (if (list? r) (map prueba-alfa r) r))
; Cada término de l sale del anterior por un paso de paso, salvo α, y el
; último no tiene paso.
(define (prueba-sigue-por? paso l)
  (let ((s (paso (car l))))
    (if (null? (cdr l))
        (not s)
        (and s
             (equal? (prueba-alfa s) (prueba-alfa (cadr l)))
             (prueba-sigue-por? paso (cdr l))))))
; La propiedad de la reducción: si t no llega en tope pasos, el símbolo;
; si llega, una lista que empieza en t, sigue por paso, termina en una
; forma normal y no tiene más de tope + 1 términos.
(define (prueba-reduccion-bien? r t paso tope)
  (if (eq? (prueba-forma-normal t paso tope) 'sin-forma-normal)
      (eq? r 'sin-forma-normal)
      (and (pair? r)
           (list? r)
           (equal? (prueba-alfa (car r)) (prueba-alfa t))
           (<= (length r) (+ tope 1))
           (prueba-sigue-por? paso r))))
(define (prueba-todos-verdaderos l)
  (map (lambda (x) #t) l))
(define (prueba-todos-verdaderos l)
  (map (lambda (x) #t) l))
(define prueba-todos-los-terminos
  (append terminos-de-catedra terminos-codificados terminos-ocultos))
(define (prueba-desplazado d c t)
  (cond ((number? t) (if (< t c) t (+ t d)))
        ((symbol? t) t)
        ((eq? (car t) 'λ) (list 'λ (prueba-desplazado d (+ c 1) (cadr t))))
        (else (list (prueba-desplazado d c (car t)) (prueba-desplazado d c (cadr t))))))
; Un término con nombres bien escrito: sin números, cada λ con un símbolo.
(define (prueba-con-nombres? t)
  (cond ((symbol? t) (not (eq? t 'λ)))
        ((not (list? t)) #f)
        ((and (= (length t) 3) (eq? (car t) 'λ))
         (and (symbol? (cadr t)) (not (eq? (cadr t) 'λ)) (prueba-con-nombres? (caddr t))))
        ((= (length t) 2)
         (and (not (eq? (car t) 'λ)) (prueba-con-nombres? (car t)) (prueba-con-nombres? (cadr t))))
        (else #f)))
; Los parámetros de un término con nombres.
(define (prueba-parametros t)
  (cond ((symbol? t) '())
        ((eq? (car t) 'λ) (cons (cadr t) (prueba-parametros (caddr t))))
        (else (append (prueba-parametros (car t)) (prueba-parametros (cadr t))))))
; La aplicación de los símbolos de l, a izquierda.
(define (prueba-aplicados l)
  (let loop ((acumulado (car l)) (resto (cdr l)))
    (if (null? resto)
        acumulado
        (loop (list acumulado (car resto)) (cdr resto)))))
; s con cada hoja h cambiada por (h p): p, la aplicación de los nombres,
; queda libre debajo de todas las λ de s.
(define (prueba-provocado s nombres)
  (let ((p (prueba-aplicados nombres)))
    (let cambiado ((t s))
      (cond ((or (number? t) (symbol? t)) (list t p))
            ((eq? (car t) 'λ) (list 'λ (cambiado (cadr t))))
            (else (list (cambiado (car t)) (cambiado (cadr t))))))))
(define (prueba-primeros l k)
  (if (or (= k 0) (null? l)) '() (cons (car l) (prueba-primeros (cdr l) (- k 1)))))
(define (prueba-sin-primeros l k)
  (if (or (= k 0) (null? l)) l (prueba-sin-primeros (cdr l) (- k 1))))
(define (prueba-pasos-sin-nombres coleccion)
  (map (lambda (t) (prueba-pasos paso-normal-sin-nombres (prueba-sin-nombres t) 6)) coleccion))
(define (prueba-pasos-con-nombres coleccion)
  (map (lambda (t) (map prueba-sin-nombres (prueba-pasos prueba-paso-normal t 6))) coleccion))
(define (prueba-formas-sin-nombres coleccion tope)
  (map (lambda (t) (forma-normal-sin-nombres (prueba-sin-nombres t) tope)) coleccion))
(define (prueba-formas-con-nombres coleccion tope)
  (map (lambda (t) (prueba-alfa (prueba-forma-normal t prueba-paso-normal tope))) coleccion))
(define prueba-omega '((λ (0 0)) (λ (0 0))))
(define prueba-suma-dos-tres
  (prueba-sin-nombres
   '(((λ m (λ n (λ f (λ x ((m f) ((n f) x)))))) (λ f (λ x (f (f x)))))
     (λ f (λ x (f (f (f x))))))))
(define prueba-cinco '(λ (λ (1 (1 (1 (1 (1 0))))))))
(probar "reducido-sin-nombres: la identidad" (reducido-sin-nombres '((λ 0) a)) 'a)
(probar "reducido-sin-nombres: la autoaplicación"
        (reducido-sin-nombres '((λ (0 0)) (λ 0))) '((λ 0) (λ 0)))
(probar "reducido-sin-nombres: la constante"
        (reducido-sin-nombres '((λ (λ 1)) a)) '(λ a))
(probar "reducido-sin-nombres: un argumento cerrado debajo de una λ"
        (reducido-sin-nombres '((λ (λ (1 0))) (λ 0))) '(λ ((λ 0) 0)))
(probar "reducido-sin-nombres: un argumento que es un índice libre"
        (reducido-sin-nombres '((λ 0) 0)) 0)
(probar "reducido-sin-nombres: el argumento sube y el resultado baja"
        (reducido-sin-nombres '((λ (λ (1 (0 2)))) 0)) '(λ (1 (0 1))))
(probar "reducido-sin-nombres: índices que apuntan afuera del redex bajan"
        (reducido-sin-nombres '((λ ((0 2) 1)) (λ 0))) '(((λ 0) 1) 0))
(probar "reducido-sin-nombres: λx.((λy.(x y)) x), por dentro"
        (reducido-sin-nombres '((λ (1 0)) 0)) '(0 0))
(probar "paso-normal-sin-nombres: sin redex" (paso-normal-sin-nombres '(λ (0 (a 0)))) #f)
(probar "paso-normal-sin-nombres: un índice" (paso-normal-sin-nombres 0) #f)
(probar "paso-normal-sin-nombres: el de afuera primero"
        (paso-normal-sin-nombres '((λ (0 0)) ((λ 0) a))) '(((λ 0) a) ((λ 0) a)))
(probar "paso-normal-sin-nombres: entra en las λ"
        (paso-normal-sin-nombres '(λ ((λ (0 1)) 0))) '(λ (0 0)))
(probar "paso-normal-sin-nombres: el operador antes que el operando"
        (paso-normal-sin-nombres '(a (((λ 0) b) ((λ 0) c)))) '(a (b ((λ 0) c))))
(probar "paso-normal-sin-nombres: los pasos de la colección de la cátedra"
        (prueba-pasos-sin-nombres terminos-de-catedra)
        (prueba-pasos-con-nombres terminos-de-catedra))
(probar "paso-normal-sin-nombres: los pasos de los términos codificados"
        (prueba-pasos-sin-nombres terminos-codificados)
        (prueba-pasos-con-nombres terminos-codificados))
(probar "paso-normal-sin-nombres: los pasos de los términos ocultos"
        (prueba-pasos-sin-nombres terminos-ocultos)
        (prueba-pasos-con-nombres terminos-ocultos))
(probar "forma-normal-sin-nombres: una forma normal se queda"
        (forma-normal-sin-nombres '(λ (λ (1 0))) 0) '(λ (λ (1 0))))
(probar "forma-normal-sin-nombres: la suma de dos y tres llega en 6 pasos"
        (forma-normal-sin-nombres prueba-suma-dos-tres 6) prueba-cinco)
(probar "forma-normal-sin-nombres: con 5 pasos no llega"
        (forma-normal-sin-nombres prueba-suma-dos-tres 5) 'sin-forma-normal)
(probar "forma-normal-sin-nombres: Ω" (forma-normal-sin-nombres prueba-omega 50) 'sin-forma-normal)
(probar "forma-normal-sin-nombres: la constante aplicada a Ω"
        (forma-normal-sin-nombres (list '(λ a) prueba-omega) 50) 'a)
(probar "forma-normal-sin-nombres: la de 9.5 en la colección de la cátedra"
        (prueba-formas-sin-nombres terminos-de-catedra 30)
        (prueba-formas-con-nombres terminos-de-catedra 30))
(probar "forma-normal-sin-nombres: la de 9.5 en los términos codificados"
        (prueba-formas-sin-nombres terminos-codificados 30)
        (prueba-formas-con-nombres terminos-codificados 30))
(probar "forma-normal-sin-nombres: la de 9.5 en los términos ocultos"
        (prueba-formas-sin-nombres terminos-ocultos 30)
        (prueba-formas-con-nombres terminos-ocultos 30))
;;; clasificar
; ¿Puede el desplazamiento hacia abajo de la regla β dejar un índice
; negativo? Cada frase habla de reducir ((λ m) n) con la regla β sin
; nombres, en un término sin índices negativos.
; opciones: verdadera, falsa
"Después de sustituir, ningún índice del resultado apunta a la λ del redex."     ; ⇒ verdadera
; Los índices que apuntaban a ella son los que valían j + n debajo de n λ de m, y la sustitución los cambió todos por el argumento.
"Por eso, bajar uno el resultado nunca da un índice negativo."                  ; ⇒ verdadera
; Debajo de n λ del resultado, cada índice libre vale n + 1 o más: los de m que apuntan más afuera que el redex, y los del argumento, que subió uno antes de entrar. Bajado, vale n o más.
"La bajada corre también los índices ligados adentro del resultado."            ; ⇒ falsa
; El corte crece en uno en cada λ: los índices de las λ del resultado quedan como están.
"Sin subir el argumento antes de sustituir, la bajada puede dar −1: en λ.((λ.0) 0), por ejemplo." ; ⇒ verdadera
; El argumento 0 entra tal cual en lugar del 0 del cuerpo, y la bajada lo deja en −1. Subido, entra como 1 y baja a 0: λ.0, que es λz.z.
"Sin la bajada final, el resultado apunta a las λ de afuera una más lejos de lo que debe." ; ⇒ verdadera
; En λ.((λ.(0 1)) 0), sin bajar queda λ.(1 1): los dos 1 apuntan afuera del término. Bajado, λ.(0 0), que es λz.(z z).
"Si el redex no está debajo de ninguna λ, en un término que salió de en-indices-de-bruijn, los dos desplazamientos no cambian nada." ; ⇒ verdadera
; El argumento no tiene índices libres, así que subirlo no lo cambia; y los únicos índices de m que apuntan afuera de m son los del redex, que se sustituyen.
"El orden normal no necesita los desplazamientos, porque nunca reduce debajo de una λ." ; ⇒ falsa
; El orden normal de la etapa 9.4 entra en las λ: λx.(λy.y x) da λx.x. Debajo de una λ, el argumento puede tener índices libres, y ahí los desplazamientos cambian el resultado.
