; fuentes: TAPL-6.2.2, TAPL-6.2.5, TAPL-6.2.7
;;; propuesto
; Los términos sin nombres se escriben como en el ejercicio 6-4-20: un
; índice es un natural que cuenta, desde 0, las λ que hay entre la
; variable y la suya; una libre es un símbolo; una abstracción, (λ m).
; En un trozo de término, un índice que está debajo de n λ del trozo y
; vale n o más es libre: apunta a una λ de afuera del trozo. En
; (λ (0 2)), el 0 es de la λ y el 2 es libre. Las libres con nombre no
; cambian ni al desplazar ni al sustituir.
; A. Sin mirar el ejemplo 9-7-de-bruijn, escribir desplazado:
; (desplazado d c t) es t con cada índice k que está debajo de n λ de t
; cambiado así: queda k si k es menor que c + n, y pasa a k + d si no. d
; es un entero, que puede ser negativo, y c un natural.
;    (desplazado 1 0 '(λ (0 (1 z))))  ; ⇒ (λ (0 (2 z)))
;    (desplazado 2 1 '(0 1))          ; ⇒ (0 3)
; B. Escribir sustituido-sin-nombres: (sustituido-sin-nombres s j t) es
; [s/j]t, t con s en lugar de cada índice que, debajo de n λ de t, vale
; j + n. Ahí s entra desplazado en n, (desplazado n 0 s), para que sus
; índices libres sigan apuntando a las mismas λ. Los demás índices
; quedan como están: la sustitución no baja ninguno.
;    (sustituido-sin-nombres 'a 0 '(0 (λ 1)))  ; ⇒ (a (λ a))
;    (sustituido-sin-nombres 0 0 '(λ (1 0)))   ; ⇒ (λ (1 0))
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

; firma: entero natural termino-sin-nombres -> termino-sin-nombres
(define (desplazado d c t)
  ...)

; firma: termino-sin-nombres natural termino-sin-nombres -> termino-sin-nombres
(define (sustituido-sin-nombres s j t)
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
;;; alternativa contando-las-lambda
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

; n cuenta las λ de t que ya se atravesaron: el índice que se busca es
; j + n, y s entra desplazado una sola vez, en n.
; firma: termino-sin-nombres natural natural termino-sin-nombres -> termino-sin-nombres
(define (sustituido-debajo-de s j n t)
  (cond ((indice? t) (if (= t (+ j n)) (desplazado n 0 s) t))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres
          (sustituido-debajo-de s j (+ n 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (sustituido-debajo-de s j n (operador-de t))
                               (sustituido-debajo-de s j n (operando-de t))))))
; firma: termino-sin-nombres natural termino-sin-nombres -> termino-sin-nombres
(define (sustituido-sin-nombres s j t)
  (sustituido-debajo-de s j 0 t))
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
; La sustitución con nombres [n/x]m, pasada a índices con el contexto
; ctx (x en la posición j), tiene que dar lo mismo que la sin nombres.
(define (prueba-coincide? n x m ctx)
  (let loop ((resto ctx) (j 0))
    (if (eq? (car resto) x)
        (equal? (sustituido-sin-nombres (prueba-en-indices n ctx) j (prueba-en-indices m ctx))
                (prueba-en-indices (prueba-sustituido n x m) ctx))
        (loop (cdr resto) (+ j 1)))))
(define (prueba-las-otras n x m)
  (prueba-sin-todos x (prueba-como-conjunto (append (prueba-libres n) (prueba-libres m)))))
; Las ternas de una colección en las que no coinciden, con un contexto
; armado por armar: se espera ninguna.
(define (prueba-no-coinciden coleccion armar)
  (let loop ((ternas (prueba-ternas coleccion)))
    (cond ((null? ternas) '())
          ((let ((n (car (car ternas))) (x (cadr (car ternas))) (m (caddr (car ternas))))
             (prueba-coincide? n x m (armar n x m)))
           (loop (cdr ternas)))
          (else (cons (car ternas) (loop (cdr ternas)))))))
(define (prueba-x-primero n x m) (cons x (prueba-las-otras n x m)))
(define (prueba-x-al-final n x m) (append (prueba-las-otras n x m) (list x)))
; Cada término de las colecciones, con sus libres como índices.
(define (prueba-con-libres t)
  (prueba-en-indices t (prueba-libres t)))
(define prueba-con-alguna-libre
  (let loop ((ts prueba-todos-los-terminos))
    (cond ((null? ts) '())
          ((pair? (prueba-libres (car ts))) (cons (car ts) (loop (cdr ts))))
          (else (loop (cdr ts))))))
(probar "desplazado: una libre con nombre no cambia" (desplazado 3 0 'z) 'z)
(probar "desplazado: un índice solo es libre" (desplazado 3 0 2) 5)
(probar "desplazado: un índice menor que el corte queda" (desplazado 3 1 0) 0)
(probar "desplazado: el 0 es de la λ y el 1 apunta afuera"
        (desplazado 1 0 '(λ (0 (1 z)))) '(λ (0 (2 z))))
(probar "desplazado: dos libres, una λ"
        (desplazado 2 0 '(λ (0 (1 3)))) '(λ (0 (3 5))))
(probar "desplazado: con corte 2, debajo de una λ quedan 0, 1 y 2"
        (desplazado 1 2 '(λ (0 (1 (2 3))))) '(λ (0 (1 (2 4)))))
(probar "desplazado: hacia abajo"
        (desplazado -1 0 '(λ (0 (2 z)))) '(λ (0 (1 z))))
(probar "desplazado: hacia abajo, con corte 1"
        (desplazado -2 1 '((0 3) (λ (1 4)))) '((0 1) (λ (1 2))))
(probar "desplazado: un término sin índices libres no cambia"
        (map (lambda (t) (desplazado 4 0 (prueba-sin-nombres t))) prueba-todos-los-terminos)
        (map prueba-sin-nombres prueba-todos-los-terminos))
(probar "desplazado: subir dos es poner dos nombres al frente del contexto"
        (map (lambda (t) (desplazado 2 0 (prueba-con-libres t))) prueba-todos-los-terminos)
        (map (lambda (t) (prueba-en-indices t (append '(nuevo1 nuevo2) (prueba-libres t))))
             prueba-todos-los-terminos))
(probar "desplazado: con corte 1, los nombres nuevos van después del primero"
        (map (lambda (t) (desplazado 3 1 (prueba-con-libres t))) prueba-con-alguna-libre)
        (map (lambda (t)
               (prueba-en-indices t (append (prueba-primeros (prueba-libres t) 1)
                                            '(nuevo1 nuevo2 nuevo3)
                                            (prueba-sin-primeros (prueba-libres t) 1))))
             prueba-con-alguna-libre))
(probar "desplazado: bajar dos deshace subir dos"
        (map (lambda (t) (desplazado -2 0 (desplazado 2 0 (prueba-con-libres t))))
             prueba-todos-los-terminos)
        (map prueba-con-libres prueba-todos-los-terminos))
(probar "sustituido-sin-nombres: el índice buscado" (sustituido-sin-nombres 'a 0 0) 'a)
(probar "sustituido-sin-nombres: otro índice queda" (sustituido-sin-nombres 'a 0 1) 1)
(probar "sustituido-sin-nombres: una libre con nombre queda" (sustituido-sin-nombres 'a 0 'z) 'z)
(probar "sustituido-sin-nombres: no baja los otros índices"
        (sustituido-sin-nombres 'a 0 '(1 2)) '(1 2))
(probar "sustituido-sin-nombres: el índice 1"
        (sustituido-sin-nombres 'a 1 '(0 1)) '(0 a))
(probar "sustituido-sin-nombres: debajo de una λ se busca el 1"
        (sustituido-sin-nombres 'a 0 '(0 (λ 1))) '(a (λ a)))
(probar "sustituido-sin-nombres: lo que entra debajo de una λ sube uno"
        (sustituido-sin-nombres '(1 (λ 0)) 0 '(λ (1 0))) '(λ ((2 (λ 0)) 0)))
(probar "sustituido-sin-nombres: debajo de dos λ, sube dos"
        (sustituido-sin-nombres '(0 1) 1 '(λ (2 (λ 3)))) '(λ ((1 2) (λ (2 3)))))
(probar "sustituido-sin-nombres: lo que entra no queda capturado"
        (sustituido-sin-nombres 0 0 '(λ (1 0))) '(λ (1 0)))
(probar "sustituido-sin-nombres: [a/x](x λy.λz.x), con x en 0 y a en 1"
        (sustituido-sin-nombres 1 0 '(0 (λ (λ 2)))) '(1 (λ (λ 3))))
(probar "sustituido-sin-nombres: [a/x]λa.(x a), con x en 0 y a en 1"
        (sustituido-sin-nombres 1 0 '(λ (1 0))) '(λ (2 0)))
(probar "sustituido-sin-nombres: lo que entra tiene libres con nombre e índices"
        (sustituido-sin-nombres '(a 0) 0 '(λ (1 (b 0)))) '(λ ((a 1) (b 0))))
(probar "sustituido-sin-nombres: como sustituido, con todas las libres como índices"
        (map (lambda (c) (prueba-no-coinciden c prueba-x-primero))
             (list terminos-de-catedra terminos-codificados))
        '(() ()))
(probar "sustituido-sin-nombres: como sustituido, con x como el último índice libre"
        (prueba-no-coinciden terminos-ocultos prueba-x-al-final)
        '())
;;; escribir
; comparar: alfa
; A. El término desplazado, como lista.
; ? (desplazado 2 0 '(λ (λ (0 (1 2)))))
'(λ (λ (0 (1 4))))
; Debajo de dos λ, los índices 0 y 1 son de ellas; el 2 es libre y sube dos.
; ? (desplazado 3 0 '(λ (0 (1 (λ (0 (1 2)))))))
'(λ (0 (4 (λ (0 (1 5))))))
; Debajo de la primera λ, el 1 es libre: 4. Debajo de las dos, el 0 y el 1 son ligados, y el 2 es libre: 5. El mismo índice libre se escribe distinto a distinta profundidad.
;;; escribir
; comparar: alfa
; B. Las libres se numeran con la lista (x a), como en
; en-indices-con-ligadas: x es el 0 y a el 1. Pasar la sustitución a
; índices, [s/0]t, y escribir lo que da sustituido-sin-nombres.
; ? [a/x](x λy.λz.x)
'(1 (λ (λ 3)))
; t es (0 (λ (λ 2))) y s es 1. Debajo de dos λ se busca el 2, y entra 1 + 2 = 3. Con nombres, (a λy.λz.a): lo mismo con el contexto (x a).
; ? [(a λz.a)/x](x λy.x)
'((1 (λ 2)) (λ (2 (λ 3))))
; t es (0 (λ 1)) y s es (1 (λ 2)): la a de adentro de λz ya es 2. Debajo de λy, s sube uno entero: (2 (λ 3)).
; ? [a/x]λx.(x a)
'(λ (0 2))
; t es (λ (0 2)): la x del cuerpo es de la λx, índice 0. Debajo de la λ se busca el 1, que no está: no cambia nada, como la regla 4 de la cátedra.
; ? [a/x]λa.(x a)
'(λ (2 0))
; t es (λ (1 0)). Debajo de la λ se busca el 1, y entra a subida, 2: no hay captura, porque la a ligada es 0 y la libre es 2. Con nombres hace falta renombrar: λa1.(a a1), que con el contexto (x a) da lo mismo.
