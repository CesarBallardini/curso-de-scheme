; fuentes: FRBA-G3-E2, FRBA-G4-OS1..4, FRBA-M3
;;; propuesto
; Un par hace de tupla de dos valores, (cons 3 "tres"), y una terna es
; una lista de tres elementos. Escribir:
; A. valores-del-par: recibe un par de funciones y un valor x, y
;    devuelve el par de sus valores en x.
; B. par-de-valores: lo mismo, con las dos funciones por separado.
; C. alguno-de-la-terna?: si algún elemento de la terna cumple p.
; D. mejor-valor: el mayor de los valores de f y de g en x.
; E. par-mapeado: el par con f aplicada a cada uno de sus componentes.
; F. Un alumno guarda su criterio de estudio, una función que dice si
;    estudia para una materia. estudia? aplica el criterio guardado;
;    con-criterio devuelve otro alumno, igual pero con el criterio
;    nuevo; (al-menos-temas n) es el criterio de quien estudia solo las
;    materias de n temas o más.
; (valores-del-par (cons cuadrado -) 3)         ; ⇒ (9 . -3)
; (alguno-de-la-terna? even? '(1 5 7))          ; ⇒ #f
; (mejor-valor cuadrado (lambda (x) (* 3 x)) 2) ; ⇒ 6
; (par-mapeado cuadrado (cons 4 -5))            ; ⇒ (16 . 25)

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (par-de (a -> b) (a -> c)) a -> (par-de b c)
(define (valores-del-par funciones x)
  ...)

; firma: (a -> b) (a -> c) a -> (par-de b c)
(define (par-de-valores f g x)
  ...)

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno-de-la-terna? p terna)
  ...)

; firma: (a -> numero) (a -> numero) a -> numero
(define (mejor-valor f g x)
  ...)

; firma: (a -> b) (par-de a a) -> (par-de b b)
(define (par-mapeado f par)
  ...)

; Una materia: (materia nombre temas).
; firma: cadena natural -> materia
(define (crea-materia nombre temas)
  (list 'materia nombre temas))

; firma: materia -> cadena
(define (materia-nombre m) (cadr m))
; firma: materia -> natural
(define (materia-temas m) (caddr m))

; Un alumno: (alumno nombre legajo criterio), y el criterio es una
; función de la materia a un booleano.
; firma: cadena natural (materia -> booleano) -> alumno
(define (crea-alumno nombre legajo criterio)
  (list 'alumno nombre legajo criterio))

; firma: alumno -> cadena
(define (alumno-nombre a) (cadr a))
; firma: alumno -> natural
(define (alumno-legajo a) (caddr a))
; firma: alumno -> (materia -> booleano)
(define (alumno-criterio a) (cadddr a))

; Dos criterios: el de quien estudia para cualquier materia, y el de
; quien estudia solo si el nombre de la materia tiene una cantidad
; impar de letras.
; firma: materia -> booleano
(define (cualquier-materia? m)
  #t)

; firma: materia -> booleano
(define (nombre-impar? m)
  (odd? (string-length (materia-nombre m))))

; firma: alumno materia -> booleano
(define (estudia? alumno materia)
  ...)

; firma: alumno (materia -> booleano) -> alumno
(define (con-criterio alumno criterio)
  ...)

; firma: natural -> (materia -> booleano)
(define (al-menos-temas n)
  ...)
;;; solucion
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (par-de (a -> b) (a -> c)) a -> (par-de b c)
(define (valores-del-par funciones x)
  (cons ((car funciones) x)
        ((cdr funciones) x)))

; firma: (a -> b) (a -> c) a -> (par-de b c)
(define (par-de-valores f g x)
  (cons (f x) (g x)))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno-de-la-terna? p terna)
  (or (p (car terna))
      (p (cadr terna))
      (p (caddr terna))))

; firma: (a -> numero) (a -> numero) a -> numero
(define (mejor-valor f g x)
  (max (f x) (g x)))

; firma: (a -> b) (par-de a a) -> (par-de b b)
(define (par-mapeado f par)
  (cons (f (car par))
        (f (cdr par))))

; firma: cadena natural -> materia
(define (crea-materia nombre temas)
  (list 'materia nombre temas))

; firma: materia -> cadena
(define (materia-nombre m) (cadr m))
; firma: materia -> natural
(define (materia-temas m) (caddr m))

; firma: cadena natural (materia -> booleano) -> alumno
(define (crea-alumno nombre legajo criterio)
  (list 'alumno nombre legajo criterio))

; firma: alumno -> cadena
(define (alumno-nombre a) (cadr a))
; firma: alumno -> natural
(define (alumno-legajo a) (caddr a))
; firma: alumno -> (materia -> booleano)
(define (alumno-criterio a) (cadddr a))

; firma: materia -> booleano
(define (cualquier-materia? m)
  #t)

; firma: materia -> booleano
(define (nombre-impar? m)
  (odd? (string-length (materia-nombre m))))

; El criterio guardado en el alumno, aplicado a la materia.
; firma: alumno materia -> booleano
(define (estudia? alumno materia)
  ((alumno-criterio alumno) materia))

; Un alumno nuevo, con el nombre y el legajo del que se recibe.
; firma: alumno (materia -> booleano) -> alumno
(define (con-criterio alumno criterio)
  (crea-alumno (alumno-nombre alumno)
               (alumno-legajo alumno)
               criterio))

; Una función que devuelve una función: n queda fijo dentro de la lambda.
; firma: natural -> (materia -> booleano)
(define (al-menos-temas n)
  (lambda (m) (>= (materia-temas m) n)))
;;; alternativa reusadas
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: (a -> b) (a -> c) a -> (par-de b c)
(define (par-de-valores f g x)
  (cons (f x) (g x)))

; A es B con las dos funciones sacadas del par.
; firma: (par-de (a -> b) (a -> c)) a -> (par-de b c)
(define (valores-del-par funciones x)
  (par-de-valores (car funciones) (cdr funciones) x))

; La terna es una lista: alguno la recorre, como pertenece? de 3.2.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno-de-la-terna? p terna)
  (and (pair? terna)
       (or (p (car terna))
           (alguno-de-la-terna? p (cdr terna)))))

; firma: (a -> numero) (a -> numero) a -> numero
(define (mejor-valor f g x)
  (let ((de-f (f x))
        (de-g (g x)))
    (if (>= de-f de-g) de-f de-g)))

; E es B con la misma función dos veces, sobre cada componente.
; firma: (a -> b) (par-de a a) -> (par-de b b)
(define (par-mapeado f par)
  (cons (f (car par)) (f (cdr par))))

; firma: cadena natural -> materia
(define (crea-materia nombre temas)
  (list 'materia nombre temas))

; firma: materia -> cadena
(define (materia-nombre m) (cadr m))
; firma: materia -> natural
(define (materia-temas m) (caddr m))

; firma: cadena natural (materia -> booleano) -> alumno
(define (crea-alumno nombre legajo criterio)
  (list 'alumno nombre legajo criterio))

; firma: alumno -> cadena
(define (alumno-nombre a) (cadr a))
; firma: alumno -> natural
(define (alumno-legajo a) (caddr a))
; firma: alumno -> (materia -> booleano)
(define (alumno-criterio a) (cadddr a))

; firma: materia -> booleano
(define (cualquier-materia? m)
  #t)

; firma: materia -> booleano
(define (nombre-impar? m)
  (odd? (string-length (materia-nombre m))))

; firma: alumno materia -> booleano
(define (estudia? alumno materia)
  (let ((criterio (alumno-criterio alumno)))
    (criterio materia)))

; firma: alumno (materia -> booleano) -> alumno
(define (con-criterio alumno criterio)
  (crea-alumno (alumno-nombre alumno) (alumno-legajo alumno) criterio))

; El criterio con nombre, en una definición interna que ve a n.
; firma: natural -> (materia -> booleano)
(define (al-menos-temas n)
  (define (alcanza? m)
    (>= (materia-temas m) n))
  alcanza?)
;;; pruebas
(define (doble x) (* 2 x))
(define fisica (crea-materia "Física" 9))
(define algebra (crea-materia "Álgebra" 6))
(define paradigmas (crea-materia "Paradigmas" 12))
(define lucia (crea-alumno "Lucía" 1504 cualquier-materia?))
(define tomas (crea-alumno "Tomás" 2210 nombre-impar?))
(define exigente (crea-alumno "Iara" 3317 (al-menos-temas 10)))

(probar "A: el ejemplo" (valores-del-par (cons cuadrado -) 3) '(9 . -3))
(probar "A: otras funciones" (valores-del-par (cons doble abs) -4) '(-8 . 4))
(probar "A: valores de tipos distintos" (valores-del-par (cons even? list) 7) '(#f 7))
(probar "A: el orden del par se respeta" (valores-del-par (cons car cdr) '(a b)) '(a b))

(probar "B: el par de dos funciones" (par-de-valores even? doble 12) '(#t . 24))
(probar "B: dos lambdas" (par-de-valores (lambda (x) (+ x 1)) (lambda (x) (- x 1)) 0) '(1 . -1))
(probar "B: la misma función dos veces" (par-de-valores abs abs -6) '(6 . 6))

(probar "C: ninguno cumple" (alguno-de-la-terna? even? '(1 5 7)) #f)
(probar "C: el último cumple" (alguno-de-la-terna? even? '(1 5 8)) #t)
(probar "C: el primero cumple" (alguno-de-la-terna? negative? '(-2 0 3)) #t)
(probar "C: el del medio cumple" (alguno-de-la-terna? symbol? '(1 a "b")) #t)
(probar "C: una lambda" (alguno-de-la-terna? (lambda (x) (> x 100)) '(10 20 30)) #f)

(probar "D: gana g" (mejor-valor cuadrado (lambda (x) (* 3 x)) 2) 6)
(probar "D: gana f" (mejor-valor cuadrado (lambda (x) (* 3 x)) 5) 25)
(probar "D: empatan" (mejor-valor abs - -7) 7)
(probar "D: los dos negativos" (mejor-valor - (lambda (x) (- x 10)) 3) -3)

(probar "E: el cuadrado de cada uno" (par-mapeado cuadrado (cons 4 -5)) '(16 . 25))
(probar "E: otra función" (par-mapeado doble (cons 1 10)) '(2 . 20))
(probar "E: de números a booleanos" (par-mapeado odd? (cons 3 4)) '(#t . #f))

(probar "F: estudia para todas" (list (estudia? lucia fisica) (estudia? lucia algebra)) '(#t #t))
(probar "F: el criterio del nombre impar"
        (list (estudia? tomas fisica) (estudia? tomas algebra) (estudia? tomas paradigmas))
        '(#f #t #f))
(probar "F: al-menos-temas"
        (list ((al-menos-temas 9) fisica) ((al-menos-temas 9) algebra) ((al-menos-temas 0) algebra))
        '(#t #f #t))
(probar "F: un alumno con al-menos-temas"
        (list (estudia? exigente fisica) (estudia? exigente paradigmas))
        '(#f #t))
(probar "F: con-criterio cambia lo que estudia"
        (let ((nueva (con-criterio lucia (al-menos-temas 10))))
          (list (estudia? nueva fisica) (estudia? nueva paradigmas)))
        '(#f #t))
(probar "F: con-criterio conserva nombre y legajo"
        (let ((nuevo (con-criterio tomas cualquier-materia?)))
          (list (alumno-nombre nuevo) (alumno-legajo nuevo)))
        '("Tomás" 2210))
(probar "F: el alumno original no cambia"
        (let ((nuevo (con-criterio tomas cualquier-materia?)))
          (list (estudia? nuevo fisica) (estudia? tomas fisica)))
        '(#t #f))
(probar "F: un criterio escrito con lambda"
        (estudia? (con-criterio lucia (lambda (m) (string=? (materia-nombre m) "Álgebra"))) algebra)
        #t)
(probar-error "F: estudia? necesita un alumno" (estudia? fisica algebra))
