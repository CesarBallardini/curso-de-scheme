; fuentes: 61A-L6.1c, 61A-H6.5
;;; propuesto
; El lenguaje de la etapa, con listas. Se agregan:
; - vacia, la lista vacía, que es un valor;
; - (par m n), el par de los valores de m y n: una lista es vacia o un
;   par cuyo segundo es una lista;
; - primero y resto, dos nombres que el evaluador conoce: (primero m) y
;   (resto m) dan las partes del par que vale m;
; - (si-vacia m n p), que vale n si m da vacia y p si da un par.
;    (evaluado-con-pares '(primero (resto (par 1 (par (+ 1 1) vacia)))) 20)  ; ⇒ 2
;
; mapeo-del-lenguaje: un término del lenguaje, la función que recibe una
; función y después una lista, y da la lista de los resultados.
;    (evaluado-con-pares
;     (list (list mapeo-del-lenguaje '(λ x (* x x))) '(par 1 (par 2 (par 3 vacia))))
;     200)                                    ; ⇒ (par 1 (par 4 (par 9 vacia)))
; La recursión se arma con Z, como el factorial del ejemplo 9-8-iswim:
; (list z '(λ m …)) es la aplicación de Z a una funcional.
; El evaluador de la etapa, compacto, sobre las listas, con pares. Los
; programas son cerrados: lo que entra en una sustitución es un valor
; sin variables libres, ninguna λ puede capturarlo, y alcanzan las
; reglas 1 a 5 de la sustitución.
; firma: valor simbolo natural -> booleano
(define (forma? t palabra largo)
  (and (list? t)
       (= (length t) largo)
       (eq? (car t) palabra)))
; firma: valor -> booleano
(define (operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; Los nombres que el evaluador conoce: no son variables.
; firma: valor -> booleano
(define (conocido? t)
  (pair? (memq t '(vacia primero resto))))
; firma: termino -> booleano
(define (valor? t)
  (or (number? t)
      (conocido? t)
      (forma? t 'λ 3)
      (and (forma? t 'par 3)
           (valor? (cadr t))
           (valor? (caddr t)))))
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((not (pair? m)) m)
        ((eq? (car m) 'λ)
         (if (eq? (cadr m) x)
             m
             (list 'λ (cadr m) (sustituido n x (caddr m)))))
        (else (map (lambda (parte) (sustituido n x parte)) m))))
; firma: simbolo numero numero -> numero
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Las partes, con un paso dado en la primera que no es un valor; #f si
; esa parte no tiene paso.
; firma: (lista-de termino) -> (o-falso (lista-de termino))
(define (con-un-paso partes)
  (if (valor? (car partes))
      (let ((resto (con-un-paso (cdr partes))))
        (if resto
            (cons (car partes) resto)
            #f))
      (let ((s (paso-con-pares (car partes))))
        (if s
            (cons s (cdr partes))
            #f))))
; Un paso por valor, o #f si t es un valor o está trabado.
; firma: termino -> (o-falso termino)
(define (paso-con-pares t)
  (cond ((valor? t) #f)
        ((symbol? t) #f)
        ((operacion? t)
         (cond ((not (and (valor? (cadr t)) (valor? (caddr t))))
                (let ((partes (con-un-paso (cdr t))))
                  (if partes (cons (car t) partes) #f)))
               ((and (number? (cadr t)) (number? (caddr t)))
                (valor-de-operacion (car t) (cadr t) (caddr t)))
               (else #f)))
        ((forma? t 'par 3)
         (let ((partes (con-un-paso (cdr t))))
           (if partes (cons 'par partes) #f)))
        ((or (forma? t 'si0 4) (forma? t 'si-vacia 4))
         (let ((c (cadr t)))
           (cond ((not (valor? c))
                  (let ((s (paso-con-pares c)))
                    (if s (list (car t) s (caddr t) (cadddr t)) #f)))
                 ((and (eq? (car t) 'si0) (number? c))
                  (if (= c 0) (caddr t) (cadddr t)))
                 ((and (eq? (car t) 'si-vacia) (eq? c 'vacia)) (caddr t))
                 ((and (eq? (car t) 'si-vacia) (forma? c 'par 3)) (cadddr t))
                 (else #f))))
        ((not (and (valor? (car t)) (valor? (cadr t))))
         (con-un-paso t))
        ((forma? (car t) 'λ 3)
         (sustituido (cadr t) (cadr (car t)) (caddr (car t))))
        ((and (eq? (car t) 'primero) (forma? (cadr t) 'par 3))
         (cadr (cadr t)))
        ((and (eq? (car t) 'resto) (forma? (cadr t) 'par 3))
         (caddr (cadr t)))
        (else #f)))
; firma: termino natural -> (termino o simbolo)
(define (evaluado-con-pares t tope)
  (let ((s (paso-con-pares t)))
    (cond (s (if (= tope 0)
                 'demasiados-pasos
                 (evaluado-con-pares s (- tope 1))))
          ((valor? t) t)
          (else 'error))))
; Una lista de Scheme, escrita con los pares del lenguaje.
; firma: (lista-de termino) -> termino
(define (lista-en-pares l)
  (if (null? l)
      'vacia
      (list 'par (car l) (lista-en-pares (cdr l)))))
; El combinador Z de la sección 6.7.
(define z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))

(define mapeo-del-lenguaje
  '...)
;;; solucion
; El evaluador de la etapa, compacto, sobre las listas, con pares. Los
; programas son cerrados: lo que entra en una sustitución es un valor
; sin variables libres, ninguna λ puede capturarlo, y alcanzan las
; reglas 1 a 5 de la sustitución.
; firma: valor simbolo natural -> booleano
(define (forma? t palabra largo)
  (and (list? t)
       (= (length t) largo)
       (eq? (car t) palabra)))
; firma: valor -> booleano
(define (operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; Los nombres que el evaluador conoce: no son variables.
; firma: valor -> booleano
(define (conocido? t)
  (pair? (memq t '(vacia primero resto))))
; firma: termino -> booleano
(define (valor? t)
  (or (number? t)
      (conocido? t)
      (forma? t 'λ 3)
      (and (forma? t 'par 3)
           (valor? (cadr t))
           (valor? (caddr t)))))
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((not (pair? m)) m)
        ((eq? (car m) 'λ)
         (if (eq? (cadr m) x)
             m
             (list 'λ (cadr m) (sustituido n x (caddr m)))))
        (else (map (lambda (parte) (sustituido n x parte)) m))))
; firma: simbolo numero numero -> numero
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Las partes, con un paso dado en la primera que no es un valor; #f si
; esa parte no tiene paso.
; firma: (lista-de termino) -> (o-falso (lista-de termino))
(define (con-un-paso partes)
  (if (valor? (car partes))
      (let ((resto (con-un-paso (cdr partes))))
        (if resto
            (cons (car partes) resto)
            #f))
      (let ((s (paso-con-pares (car partes))))
        (if s
            (cons s (cdr partes))
            #f))))
; Un paso por valor, o #f si t es un valor o está trabado.
; firma: termino -> (o-falso termino)
(define (paso-con-pares t)
  (cond ((valor? t) #f)
        ((symbol? t) #f)
        ((operacion? t)
         (cond ((not (and (valor? (cadr t)) (valor? (caddr t))))
                (let ((partes (con-un-paso (cdr t))))
                  (if partes (cons (car t) partes) #f)))
               ((and (number? (cadr t)) (number? (caddr t)))
                (valor-de-operacion (car t) (cadr t) (caddr t)))
               (else #f)))
        ((forma? t 'par 3)
         (let ((partes (con-un-paso (cdr t))))
           (if partes (cons 'par partes) #f)))
        ((or (forma? t 'si0 4) (forma? t 'si-vacia 4))
         (let ((c (cadr t)))
           (cond ((not (valor? c))
                  (let ((s (paso-con-pares c)))
                    (if s (list (car t) s (caddr t) (cadddr t)) #f)))
                 ((and (eq? (car t) 'si0) (number? c))
                  (if (= c 0) (caddr t) (cadddr t)))
                 ((and (eq? (car t) 'si-vacia) (eq? c 'vacia)) (caddr t))
                 ((and (eq? (car t) 'si-vacia) (forma? c 'par 3)) (cadddr t))
                 (else #f))))
        ((not (and (valor? (car t)) (valor? (cadr t))))
         (con-un-paso t))
        ((forma? (car t) 'λ 3)
         (sustituido (cadr t) (cadr (car t)) (caddr (car t))))
        ((and (eq? (car t) 'primero) (forma? (cadr t) 'par 3))
         (cadr (cadr t)))
        ((and (eq? (car t) 'resto) (forma? (cadr t) 'par 3))
         (caddr (cadr t)))
        (else #f)))
; firma: termino natural -> (termino o simbolo)
(define (evaluado-con-pares t tope)
  (let ((s (paso-con-pares t)))
    (cond (s (if (= tope 0)
                 'demasiados-pasos
                 (evaluado-con-pares s (- tope 1))))
          ((valor? t) t)
          (else 'error))))
; Una lista de Scheme, escrita con los pares del lenguaje.
; firma: (lista-de termino) -> termino
(define (lista-en-pares l)
  (if (null? l)
      'vacia
      (list 'par (car l) (lista-en-pares (cdr l)))))
; El combinador Z de la sección 6.7.
(define z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))

; La funcional recibe a m, el propio mapeo; después f y la lista l. Con
; la lista vacía, vacia; con un par, el par de f aplicada al primero y
; del mapeo del resto.
(define mapeo-del-lenguaje
  (list z
        '(λ m (λ f (λ l (si-vacia l
                                  vacia
                                  (par (f (primero l))
                                       ((m f) (resto l)))))))))
;;; alternativa por-autoaplicacion
; El evaluador de la etapa, compacto, sobre las listas, con pares. Los
; programas son cerrados: lo que entra en una sustitución es un valor
; sin variables libres, ninguna λ puede capturarlo, y alcanzan las
; reglas 1 a 5 de la sustitución.
; firma: valor simbolo natural -> booleano
(define (forma? t palabra largo)
  (and (list? t)
       (= (length t) largo)
       (eq? (car t) palabra)))
; firma: valor -> booleano
(define (operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; Los nombres que el evaluador conoce: no son variables.
; firma: valor -> booleano
(define (conocido? t)
  (pair? (memq t '(vacia primero resto))))
; firma: termino -> booleano
(define (valor? t)
  (or (number? t)
      (conocido? t)
      (forma? t 'λ 3)
      (and (forma? t 'par 3)
           (valor? (cadr t))
           (valor? (caddr t)))))
; firma: termino simbolo termino -> termino
(define (sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((not (pair? m)) m)
        ((eq? (car m) 'λ)
         (if (eq? (cadr m) x)
             m
             (list 'λ (cadr m) (sustituido n x (caddr m)))))
        (else (map (lambda (parte) (sustituido n x parte)) m))))
; firma: simbolo numero numero -> numero
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Las partes, con un paso dado en la primera que no es un valor; #f si
; esa parte no tiene paso.
; firma: (lista-de termino) -> (o-falso (lista-de termino))
(define (con-un-paso partes)
  (if (valor? (car partes))
      (let ((resto (con-un-paso (cdr partes))))
        (if resto
            (cons (car partes) resto)
            #f))
      (let ((s (paso-con-pares (car partes))))
        (if s
            (cons s (cdr partes))
            #f))))
; Un paso por valor, o #f si t es un valor o está trabado.
; firma: termino -> (o-falso termino)
(define (paso-con-pares t)
  (cond ((valor? t) #f)
        ((symbol? t) #f)
        ((operacion? t)
         (cond ((not (and (valor? (cadr t)) (valor? (caddr t))))
                (let ((partes (con-un-paso (cdr t))))
                  (if partes (cons (car t) partes) #f)))
               ((and (number? (cadr t)) (number? (caddr t)))
                (valor-de-operacion (car t) (cadr t) (caddr t)))
               (else #f)))
        ((forma? t 'par 3)
         (let ((partes (con-un-paso (cdr t))))
           (if partes (cons 'par partes) #f)))
        ((or (forma? t 'si0 4) (forma? t 'si-vacia 4))
         (let ((c (cadr t)))
           (cond ((not (valor? c))
                  (let ((s (paso-con-pares c)))
                    (if s (list (car t) s (caddr t) (cadddr t)) #f)))
                 ((and (eq? (car t) 'si0) (number? c))
                  (if (= c 0) (caddr t) (cadddr t)))
                 ((and (eq? (car t) 'si-vacia) (eq? c 'vacia)) (caddr t))
                 ((and (eq? (car t) 'si-vacia) (forma? c 'par 3)) (cadddr t))
                 (else #f))))
        ((not (and (valor? (car t)) (valor? (cadr t))))
         (con-un-paso t))
        ((forma? (car t) 'λ 3)
         (sustituido (cadr t) (cadr (car t)) (caddr (car t))))
        ((and (eq? (car t) 'primero) (forma? (cadr t) 'par 3))
         (cadr (cadr t)))
        ((and (eq? (car t) 'resto) (forma? (cadr t) 'par 3))
         (caddr (cadr t)))
        (else #f)))
; firma: termino natural -> (termino o simbolo)
(define (evaluado-con-pares t tope)
  (let ((s (paso-con-pares t)))
    (cond (s (if (= tope 0)
                 'demasiados-pasos
                 (evaluado-con-pares s (- tope 1))))
          ((valor? t) t)
          (else 'error))))
; Una lista de Scheme, escrita con los pares del lenguaje.
; firma: (lista-de termino) -> termino
(define (lista-en-pares l)
  (if (null? l)
      'vacia
      (list 'par (car l) (lista-en-pares (cdr l)))))
; El combinador Z de la sección 6.7.
(define z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))

; Sin Z: la función recibe una copia de sí misma, s, y para llamarse
; escribe (s s), como el factorial autoaplicado de la sección 6.7.
(define mapeo-del-lenguaje
  '((λ s (s s))
    (λ s (λ f (λ l (si-vacia l
                             vacia
                             (par (f (primero l))
                                  (((s s) f) (resto l)))))))))
;;; pruebas
; El evaluador de la etapa, compacto, sobre las listas, con pares. Los
; programas son cerrados: lo que entra en una sustitución es un valor
; sin variables libres, ninguna λ puede capturarlo, y alcanzan las
; reglas 1 a 5 de la sustitución.
; firma: valor simbolo natural -> booleano
(define (prueba-forma? t palabra largo)
  (and (list? t)
       (= (length t) largo)
       (eq? (car t) palabra)))
; firma: valor -> booleano
(define (prueba-operacion? t)
  (and (list? t)
       (= (length t) 3)
       (pair? (memq (car t) '(+ - * =)))))
; Los nombres que el evaluador conoce: no son variables.
; firma: valor -> booleano
(define (prueba-conocido? t)
  (pair? (memq t '(vacia primero resto))))
; firma: termino -> booleano
(define (prueba-valor? t)
  (or (number? t)
      (prueba-conocido? t)
      (prueba-forma? t 'λ 3)
      (and (prueba-forma? t 'par 3)
           (prueba-valor? (cadr t))
           (prueba-valor? (caddr t)))))
; firma: termino simbolo termino -> termino
(define (prueba-sustituido n x m)
  (cond ((symbol? m) (if (eq? m x) n m))
        ((not (pair? m)) m)
        ((eq? (car m) 'λ)
         (if (eq? (cadr m) x)
             m
             (list 'λ (cadr m) (prueba-sustituido n x (caddr m)))))
        (else (map (lambda (parte) (prueba-sustituido n x parte)) m))))
; firma: simbolo numero numero -> numero
(define (prueba-valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
; Las partes, con un paso dado en la primera que no es un valor; #f si
; esa parte no tiene paso.
; firma: (lista-de termino) -> (o-falso (lista-de termino))
(define (prueba-con-un-paso partes)
  (if (prueba-valor? (car partes))
      (let ((resto (prueba-con-un-paso (cdr partes))))
        (if resto
            (cons (car partes) resto)
            #f))
      (let ((s (prueba-paso-con-pares (car partes))))
        (if s
            (cons s (cdr partes))
            #f))))
; Un paso por valor, o #f si t es un valor o está trabado.
; firma: termino -> (o-falso termino)
(define (prueba-paso-con-pares t)
  (cond ((prueba-valor? t) #f)
        ((symbol? t) #f)
        ((prueba-operacion? t)
         (cond ((not (and (prueba-valor? (cadr t)) (prueba-valor? (caddr t))))
                (let ((partes (prueba-con-un-paso (cdr t))))
                  (if partes (cons (car t) partes) #f)))
               ((and (number? (cadr t)) (number? (caddr t)))
                (prueba-valor-de-operacion (car t) (cadr t) (caddr t)))
               (else #f)))
        ((prueba-forma? t 'par 3)
         (let ((partes (prueba-con-un-paso (cdr t))))
           (if partes (cons 'par partes) #f)))
        ((or (prueba-forma? t 'si0 4) (prueba-forma? t 'si-vacia 4))
         (let ((c (cadr t)))
           (cond ((not (prueba-valor? c))
                  (let ((s (prueba-paso-con-pares c)))
                    (if s (list (car t) s (caddr t) (cadddr t)) #f)))
                 ((and (eq? (car t) 'si0) (number? c))
                  (if (= c 0) (caddr t) (cadddr t)))
                 ((and (eq? (car t) 'si-vacia) (eq? c 'vacia)) (caddr t))
                 ((and (eq? (car t) 'si-vacia) (prueba-forma? c 'par 3)) (cadddr t))
                 (else #f))))
        ((not (and (prueba-valor? (car t)) (prueba-valor? (cadr t))))
         (prueba-con-un-paso t))
        ((prueba-forma? (car t) 'λ 3)
         (prueba-sustituido (cadr t) (cadr (car t)) (caddr (car t))))
        ((and (eq? (car t) 'primero) (prueba-forma? (cadr t) 'par 3))
         (cadr (cadr t)))
        ((and (eq? (car t) 'resto) (prueba-forma? (cadr t) 'par 3))
         (caddr (cadr t)))
        (else #f)))
; firma: termino natural -> (termino o simbolo)
(define (prueba-evaluado-con-pares t tope)
  (let ((s (prueba-paso-con-pares t)))
    (cond (s (if (= tope 0)
                 'demasiados-pasos
                 (prueba-evaluado-con-pares s (- tope 1))))
          ((prueba-valor? t) t)
          (else 'error))))
; Una lista de Scheme, escrita con los pares del lenguaje.
; firma: (lista-de termino) -> termino
(define (prueba-lista-en-pares l)
  (if (null? l)
      'vacia
      (list 'par (car l) (prueba-lista-en-pares (cdr l)))))
; El combinador Z de la sección 6.7.
(define prueba-z '(λ f ((λ x (f (λ v ((x x) v)))) (λ x (f (λ v ((x x) v)))))))
; El mapeo del estudiante, aplicado a una función y a una lista del
; lenguaje, evaluado con la referencia. Si con la lista vacía no llega a
; vacia en 100 pasos, no se prueba más: un mapeo que no termina (el
; armado con Y, por ejemplo) haría esperar a cada prueba.
(define prueba-con-la-vacia
  (prueba-evaluado-con-pares (list (list mapeo-del-lenguaje '(λ x x)) 'vacia) 100))
(define (prueba-mapeado f l)
  (if (eq? prueba-con-la-vacia 'vacia)
      (prueba-evaluado-con-pares (list (list mapeo-del-lenguaje f) l) 800)
      'no-da-vacia-con-la-lista-vacia))
(probar "la lista vacía" (prueba-mapeado '(λ x (* x x)) 'vacia) 'vacia)
(probar "un elemento" (prueba-mapeado '(λ x (* x x)) '(par 7 vacia)) '(par 49 vacia))
(probar "los cuadrados de tres números"
        (prueba-mapeado '(λ x (* x x)) '(par 1 (par 2 (par 3 vacia))))
        '(par 1 (par 4 (par 9 vacia))))
(probar "el orden se conserva"
        (prueba-mapeado '(λ x (- x 1)) (prueba-lista-en-pares '(5 3 8 1 9 2)))
        (prueba-lista-en-pares '(4 2 7 0 8 1)))
(probar "los elementos pueden ser expresiones"
        (prueba-mapeado '(λ x (+ x 10)) '(par (+ 1 1) (par (* 2 3) vacia)))
        '(par 12 (par 16 vacia)))
(probar "con un nombre conocido: el primero de cada par"
        (prueba-mapeado 'primero '(par (par 1 (par 2 vacia)) (par (par 3 vacia) vacia)))
        '(par 1 (par 3 vacia)))
(probar "con un nombre conocido: el resto de cada par"
        (prueba-mapeado 'resto '(par (par 1 (par 2 vacia)) (par (par 3 vacia) vacia)))
        '(par (par 2 vacia) (par vacia vacia)))
(probar "una función que arma pares"
        (prueba-mapeado '(λ x (par x (par x vacia))) '(par 1 (par 2 vacia)))
        '(par (par 1 (par 1 vacia)) (par (par 2 (par 2 vacia)) vacia)))
(probar "una lista de funciones"
        (prueba-mapeado '(λ g (g 3)) '(par (λ x (* x x)) (par (λ x (+ x 1)) vacia)))
        '(par 9 (par 4 vacia)))
(probar "un mapeo adentro de otro"
        (prueba-mapeado (list mapeo-del-lenguaje '(λ x (* x 2)))
                        '(par (par 1 (par 2 vacia)) (par vacia (par (par 3 vacia) vacia))))
        '(par (par 2 (par 4 vacia)) (par vacia (par (par 6 vacia) vacia))))
(probar "con un condicional en la función"
        (prueba-mapeado '(λ x (si0 x 100 x)) (prueba-lista-en-pares '(0 1 0 2)))
        (prueba-lista-en-pares '(100 1 100 2)))
(probar "una lista de veinte elementos"
        (prueba-mapeado '(λ x (+ x 1))
                        (prueba-lista-en-pares '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20)))
        (prueba-lista-en-pares '(2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21)))
(probar "aplicado solo a la función, es una función"
        (prueba-forma? (prueba-evaluado-con-pares (list mapeo-del-lenguaje '(λ x x)) 100) 'λ 3)
        #t)
(probar "el error de la función es el error del mapeo"
        (prueba-mapeado '(λ x (x 1)) '(par 1 vacia))
        'error)
;;; clasificar
; El evaluador está escrito en Scheme, y Scheme ya tiene map. Cada frase
; es verdadera o falsa.
; opciones: verdadera, falsa
"Para Scheme, el valor de '(λ x (* x x)) es una lista de tres elementos." ; ⇒ verdadera
; El apóstrofo la deja como dato: el símbolo λ, el símbolo x y la lista (* x x). Para el evaluador del lenguaje es una función; para Scheme, una lista.
"(map '(λ x (* x x)) '(1 2 3)) da (1 4 9) en Scheme."                      ; ⇒ falsa
; map necesita un procedimiento de Scheme, y recibe una lista: es un error. Quien sabe aplicar esa lista a un argumento es el evaluador del lenguaje, no Scheme.
"(map car '((1 2) (3 4))) da (1 3) en Scheme, porque car es un procedimiento de Scheme." ; ⇒ verdadera
; Es el caso que sí resulta: el primer argumento es un procedimiento.
"Si el evaluador guardara, junto al nombre primero, el procedimiento car, podría aplicarlo con map de Scheme a una lista de Scheme de pares." ; ⇒ verdadera
; Un nombre conocido puede tener detrás un procedimiento de Scheme, y map lo acepta. Por eso el map de Scheme sirve para las primitivas y no para las λ del lenguaje.
"Para que map de Scheme acepte una λ del lenguaje, alcanza con quitarle el apóstrofo." ; ⇒ falsa
; Sin el apóstrofo, Scheme evalúa (λ x (* x x)) como una aplicación del nombre λ, que no tiene valor. Y un lambda de Scheme no seguiría las reglas del lenguaje: ni el tope de pasos ni el resultado error.
"(map (lambda (v) (evaluado-con-pares (list f v) 100)) valores), con f una λ del lenguaje, sí da la lista de los resultados." ; ⇒ verdadera
; El procedimiento que recibe map es de Scheme, y adentro llama al evaluador con la aplicación (f v) armada como dato. Así se puede usar map desde afuera del lenguaje.
"Un mapeo escrito como término del lenguaje sirve para las λ del lenguaje y también para primero y resto." ; ⇒ verdadera
; Para el evaluador, aplicar una λ y aplicar un nombre conocido son dos reglas del mismo paso: el mapeo del lenguaje no las distingue.
