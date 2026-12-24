; fuentes: FRSF-guia1-ej4
;;; propuesto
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

; redex?: si t es un redex, una aplicación cuyo operador es una
; abstracción.
;    (redex? '((λ x (x a)) b))     ; ⇒ #t
;    (redex? '(f (λ y y)))         ; ⇒ #f
; firma: termino -> booleano
(define (redex? t)
  ...)

; redexes: la lista de los redex de t, en preorden: un redex va antes
; que los que tiene adentro, y de dos que no se contienen, el de la
; izquierda va primero. Un redex que aparece en dos lugares va dos veces.
;    (redexes '((λ x ((λ y y) x)) ((λ z z) a)))
;    ; ⇒ (((λ x ((λ y y) x)) ((λ z z) a)) ((λ y y) x) ((λ z z) a))
; firma: termino -> (lista-de termino)
(define (redexes t)
  ...)

; cantidad-de-redex: cuántos redex tiene t.
;    (cantidad-de-redex '(λ x (x ((λ y y) x))))   ; ⇒ 1
; firma: termino -> natural
(define (cantidad-de-redex t)
  ...)

; forma-normal?: si t no tiene ningún redex.
;    (forma-normal? '(λ f (λ x (f (f x)))))       ; ⇒ #t
; firma: termino -> booleano
(define (forma-normal? t)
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

; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))

; Un caso por clase de término, como libres en la etapa 9.2: una
; variable no tiene redex; una abstracción tiene los de su cuerpo; una
; aplicación, ella misma si es un redex, y después los de su operador y
; los de su operando.
; firma: termino -> (lista-de termino)
(define (redexes t)
  (cond ((variable? t) '())
        ((abstraccion? t) (redexes (cuerpo-de t)))
        ((redex? t)
         (cons t (append (redexes (operador-de t))
                         (redexes (operando-de t)))))
        (else (append (redexes (operador-de t))
                      (redexes (operando-de t))))))
; firma: termino -> natural
(define (cantidad-de-redex t)
  (length (redexes t)))
; firma: termino -> booleano
(define (forma-normal? t)
  (null? (redexes t)))
;;; alternativa sin-armar-la-lista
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

; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))

; firma: termino -> (lista-de termino)
(define (redexes t)
  (cond ((variable? t) '())
        ((abstraccion? t) (redexes (cuerpo-de t)))
        ((redex? t)
         (cons t (append (redexes (operador-de t))
                         (redexes (operando-de t)))))
        (else (append (redexes (operador-de t))
                      (redexes (operando-de t))))))

; La cantidad, sumando por casos, sin armar la lista.
; firma: termino -> natural
(define (cantidad-de-redex t)
  (cond ((variable? t) 0)
        ((abstraccion? t) (cantidad-de-redex (cuerpo-de t)))
        (else (+ (if (redex? t) 1 0)
                 (cantidad-de-redex (operador-de t))
                 (cantidad-de-redex (operando-de t))))))

; La forma normal, por casos: and deja de mirar en el primer redex.
; firma: termino -> booleano
(define (forma-normal? t)
  (cond ((variable? t) #t)
        ((abstraccion? t) (forma-normal? (cuerpo-de t)))
        (else (and (not (redex? t))
                   (forma-normal? (operador-de t))
                   (forma-normal? (operando-de t))))))
;;; alternativa con-acumulador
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

; firma: termino -> booleano
(define (redex? t)
  (and (aplicacion? t)
       (abstraccion? (operador-de t))))

; redexes-delante: los redex de t, delante de la lista resto. Los del
; operando se ponen delante de resto primero, y los del operador delante
; de esos: no hace falta append.
; firma: termino (lista-de termino) -> (lista-de termino)
(define (redexes-delante t resto)
  (cond ((variable? t) resto)
        ((abstraccion? t) (redexes-delante (cuerpo-de t) resto))
        (else
         (let ((de-las-partes
                (redexes-delante (operador-de t)
                                 (redexes-delante (operando-de t) resto))))
           (if (redex? t)
               (cons t de-las-partes)
               de-las-partes)))))
; firma: termino -> (lista-de termino)
(define (redexes t)
  (redexes-delante t '()))
; firma: termino -> natural
(define (cantidad-de-redex t)
  (length (redexes t)))
; firma: termino -> booleano
(define (forma-normal? t)
  (null? (redexes t)))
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
(define (prueba-todos-los-subterminos coleccion)
  (apply append (map prueba-subterminos coleccion)))
(probar "redex?: una abstracción aplicada" (prueba-si (redex? '((λ x (x a)) b))) #t)
(probar "redex?: el operador es una variable" (prueba-si (redex? '(f (λ y y)))) #f)
(probar "redex?: el operador es un redex, no una abstracción"
        (prueba-si (redex? '(((λ x x) y) z))) #f)
(probar "redex?: una abstracción con un redex adentro"
        (prueba-si (redex? '(λ x ((λ y y) x)))) #f)
(probar "redex?: una variable" (prueba-si (redex? 'x)) #f)
(probar "redex?: Ω" (prueba-si (redex? '((λ x (x x)) (λ x (x x))))) #t)
(probar "redexes: uno dentro del otro, de 6-5-01"
        (redexes '((λ x ((λ y (x y)) a)) b))
        '(((λ x ((λ y (x y)) a)) b) ((λ y (x y)) a)))
(probar "redexes: uno al lado del otro, de 6-5-01"
        (redexes '(((λ x x) (λ y y)) ((λ z z) w)))
        '(((λ x x) (λ y y)) ((λ z z) w)))
(probar "redexes: bajo una λ, de 6-5-01"
        (redexes '(λ x (x ((λ y y) x))))
        '(((λ y y) x)))
(probar "redexes: ninguno" (redexes '(f (g h))) '())
(probar "redexes: el de afuera y su operando, de 6-5-01"
        (redexes '((λ x (x x)) ((λ y y) a)))
        '(((λ x (x x)) ((λ y y) a)) ((λ y y) a)))
(probar "redexes: tres, de 6-5-01"
        (redexes '((λ x ((λ y y) x)) ((λ z z) a)))
        '(((λ x ((λ y y) x)) ((λ z z) a)) ((λ y y) x) ((λ z z) a)))
(probar "redexes: el mismo redex en dos lugares va dos veces"
        (redexes '(((λ x x) a) ((λ x x) a)))
        '(((λ x x) a) ((λ x x) a)))
(probar "redexes: Ω tiene uno" (redexes '((λ x (x x)) (λ x (x x))))
        '(((λ x (x x)) (λ x (x x)))))
(probar "cantidad-de-redex: los términos de 6-5-01"
        (map cantidad-de-redex
             '(((λ x ((λ y (x y)) a)) b)
               (((λ x x) (λ y y)) ((λ z z) w))
               (λ x (x ((λ y y) x)))
               (f (g h))
               ((λ x (x x)) ((λ y y) a))
               ((λ x ((λ y y) x)) ((λ z z) a))))
        '(2 2 1 0 2 3))
(probar "forma-normal?: los términos de 6-5-01"
        (map (lambda (t) (prueba-si (forma-normal? t)))
             '((x (λ y (y y)))
               ((λ x (x a)) b)
               (λ x (f ((λ y y) x)))
               ((f (λ x x)) b)
               (a (b ((λ z z) c)))
               (λ f (λ x (f (f x))))
               (((λ x x) (λ y y)) z)
               (z (λ u (u (λ v v))))))
        '(#t #f #f #t #f #t #f #t))
(probar "redexes: terminos-de-catedra"
        (map redexes terminos-de-catedra) (map prueba-redexes terminos-de-catedra))
(probar "redexes: terminos-codificados"
        (map redexes terminos-codificados) (map prueba-redexes terminos-codificados))
(probar "redexes: terminos-ocultos"
        (map redexes terminos-ocultos) (map prueba-redexes terminos-ocultos))
(probar "redexes: cada subtérmino de terminos-ocultos"
        (map redexes (prueba-todos-los-subterminos terminos-ocultos))
        (map prueba-redexes (prueba-todos-los-subterminos terminos-ocultos)))
(probar "redex?: cada subtérmino de las colecciones"
        (map (lambda (t) (prueba-si (redex? t)))
             (prueba-todos-los-subterminos
              (append terminos-de-catedra terminos-codificados terminos-ocultos)))
        (map prueba-redex?
             (prueba-todos-los-subterminos
              (append terminos-de-catedra terminos-codificados terminos-ocultos))))
(probar "cantidad-de-redex: las tres colecciones"
        (map cantidad-de-redex
             (append terminos-de-catedra terminos-codificados terminos-ocultos))
        (map (lambda (t) (length (prueba-redexes t)))
             (append terminos-de-catedra terminos-codificados terminos-ocultos)))
(probar "forma-normal?: cada subtérmino de las colecciones"
        (map (lambda (t) (prueba-si (forma-normal? t)))
             (prueba-todos-los-subterminos
              (append terminos-de-catedra terminos-codificados terminos-ocultos)))
        (map (lambda (t) (null? (prueba-redexes t)))
             (prueba-todos-los-subterminos
              (append terminos-de-catedra terminos-codificados terminos-ocultos))))
