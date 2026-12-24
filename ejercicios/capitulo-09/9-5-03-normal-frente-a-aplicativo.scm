; fuentes: —
;;; contexto
; El reductor de las etapas 9.3 a 9.5, compacto: los mismos casos, sin
; la interfaz, sobre las listas (λ x m) y (m n).
(define (sin-todos x l)
  (cond ((null? l) '())
        ((eq? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))
(define (libres t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (sin-todos (cadr t) (libres (caddr t))))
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
  (cond ((symbol? m) (if (eq? m x) n m))
        ((not (eq? (car m) 'λ))
         (list (sustituido n x (car m)) (sustituido n x (cadr m))))
        ((eq? (cadr m) x) m)
        ((or (not (memq (cadr m) (libres n))) (not (memq x (libres (caddr m)))))
         (list 'λ (cadr m) (sustituido n x (caddr m))))
        (else
         (let ((z (nombre-nuevo (cadr m) (append (libres n) (libres (caddr m))))))
           (list 'λ z (sustituido n x (sustituido z (cadr m) (caddr m))))))))
(define (redex? t)
  (and (pair? t) (not (eq? (car t) 'λ)) (pair? (car t)) (eq? (car (car t)) 'λ)))
(define (reducido r)
  (sustituido (cadr r) (cadr (car r)) (caddr (car r))))
; Un paso en el cuerpo de una λ, o #f.
(define (en-el-cuerpo paso t)
  (let ((c (paso (caddr t))))
    (if c (list 'λ (cadr t) c) #f)))
; Un paso en el operador, si no en el operando, o #f.
(define (en-las-partes paso t)
  (let ((o (paso (car t))))
    (if o
        (list o (cadr t))
        (let ((a (paso (cadr t))))
          (if a (list (car t) a) #f)))))
(define (paso-normal t)
  (cond ((symbol? t) #f)
        ((eq? (car t) 'λ) (en-el-cuerpo paso-normal t))
        ((redex? t) (reducido t))
        (else (en-las-partes paso-normal t))))
(define (paso-aplicativo t)
  (cond ((symbol? t) #f)
        ((eq? (car t) 'λ) (en-el-cuerpo paso-aplicativo t))
        (else (or (en-las-partes paso-aplicativo t)
                  (and (redex? t) (reducido t))))))
(define (forma-normal t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) t)
          ((= tope 0) 'sin-forma-normal)
          (else (forma-normal siguiente paso (- tope 1))))))
; Cuántos pasos da t con paso hasta su forma normal, con a lo sumo tope,
; o sin-forma-normal.
(define (pasos t paso tope)
  (let ((siguiente (paso t)))
    (cond ((not siguiente) 0)
          ((= tope 0) 'sin-forma-normal)
          (else
           (let ((faltan (pasos siguiente paso (- tope 1))))
             (if (number? faltan) (+ 1 faltan) faltan))))))
(define omega '((λ x (x x)) (λ x (x x))))
;;; predecir
(pasos '((λ x (x x)) ((λ y y) a)) paso-normal 100)       ; ⇒ 3
; El orden normal copia el argumento sin reducirlo, ((λy.y a) (λy.y a)), y después reduce cada copia: tres pasos.
(pasos '((λ x (x x)) ((λ y y) a)) paso-aplicativo 100)   ; ⇒ 2
; El aplicativo reduce antes el argumento, que da a, y lo copia ya reducido: (λx.(x x) a) y (a a). Un paso menos.
(pasos '((λ x (x x)) ((λ y y) a)) paso-normal 2)         ; ⇒ sin-forma-normal
; El tope cuenta los pasos permitidos: el orden normal necesita tres, y con dos no llega. Es el símbolo sin-forma-normal, que devuelve el programa, aunque el término sí tiene forma normal.
(pasos '((λ x (x (x x))) ((λ y y) z)) paso-normal 100)   ; ⇒ 4
; Tres copias del argumento, y cada una se reduce aparte: el paso de afuera y tres más.
(pasos '((λ x (x (x x))) ((λ y y) z)) paso-aplicativo 100) ; ⇒ 2
; El argumento se reduce una sola vez, antes de copiarlo: con más copias, la ventaja del aplicativo crece.
(pasos '((λ x a) ((λ y y) b)) paso-normal 100)           ; ⇒ 1
; La función constante no usa su argumento: el orden normal reduce el término entero y el argumento desaparece sin reducirse.
(pasos '((λ x a) ((λ y y) b)) paso-aplicativo 100)       ; ⇒ 2
; El aplicativo reduce el argumento, que después se descarta: un paso de más.
(pasos (list '(λ x a) omega) paso-normal 100)            ; ⇒ 1
; El mismo caso con Ω de argumento: el orden normal lo descarta en un paso.
(pasos (list '(λ x a) omega) paso-aplicativo 100)        ; ⇒ sin-forma-normal
; El aplicativo empieza por reducir Ω, cuyo paso es otra vez Ω: el tope se acaba sin llegar nunca a la función constante.
(pasos omega paso-normal 100)                            ; ⇒ sin-forma-normal
; Ω no tiene forma normal: ningún orden llega, y con cualquier tope la respuesta es sin-forma-normal.
(pasos '((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ g (λ x x))) paso-normal 100) ; ⇒ 3
; Y aplicado a una función que no usa su argumento: (Y F) da (λx.(F (x x)) λx.(F (x x))), después (F (A A)), y F descarta (A A) y deja λx.x.
(pasos '((λ f ((λ x (f (x x))) (λ x (f (x x))))) (λ g (λ x x))) paso-aplicativo 100) ; ⇒ sin-forma-normal
; El aplicativo entra primero en el operador, Y, y reduce la autoaplicación que tiene adentro, que vuelve a aparecer en cada paso: nunca llega a aplicar F.
(pasos '((λ x ((x x) x)) (λ x ((x x) x))) paso-normal 100) ; ⇒ sin-forma-normal
; Como Ω, pero cada paso agrega una copia: el término crece sin fin, y el tope de pasos lo corta igual.
