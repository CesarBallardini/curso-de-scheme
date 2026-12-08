; fuentes: BB-ej-5.1, BB-ej-5.3, BB-ej-5.4, PLLC-13.1
;;; propuesto
; Los combinadores i, k y s, como funciones currificadas: reciben un
; argumento por vez. Sus firmas usan la notación del curso, y una función
; currificada se escribe a -> (b -> c).
; A. tuberia: una función de firma (a -> b) -> ((b -> c) -> (a -> c)):
;    recibe f, después g, y da la función que aplica primero f y después
;    g.
; B. recuperada: una función de firma
;    (((a -> b) -> b) -> b) -> (a -> b). La firma alcanza para
;    escribirla: recibe h y da una función de x que tiene que devolver un
;    b, y lo único que da un b es h.
; (((tuberia sucesor) cuadrado) 3)                     ; ⇒ 16
; ((recuperada (lambda (q) (+ 1 (q cuadrado)))) 5)     ; ⇒ 26

; firma: a -> a
(define (i x)
  x)

; firma: a -> (b -> a)
(define (k x)
  (lambda (y) x))

; firma: (a -> (b -> c)) -> ((a -> b) -> (a -> c))
(define (s x)
  (lambda (y) (lambda (z) ((x z) (y z)))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; firma: (a -> b) -> ((b -> c) -> (a -> c))
(define (tuberia f)
  ...)

; firma: (((a -> b) -> b) -> b) -> (a -> b)
(define (recuperada h)
  ...)
;;; solucion
; firma: a -> a
(define (i x)
  x)

; firma: a -> (b -> a)
(define (k x)
  (lambda (y) x))

; firma: (a -> (b -> c)) -> ((a -> b) -> (a -> c))
(define (s x)
  (lambda (y) (lambda (z) ((x z) (y z)))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; Tres argumentos de a uno: f, g y x. El único b sale de f, y el único c,
; de g.
; firma: (a -> b) -> ((b -> c) -> (a -> c))
(define (tuberia f)
  (lambda (g)
    (lambda (x) (g (f x)))))

; Para dar un b, se aplica h; h pide una función que reciba una función
; de a en b y dé un b, y con x a mano, esa es «aplicar a x».
; firma: (((a -> b) -> b) -> b) -> (a -> b)
(define (recuperada h)
  (lambda (x)
    (h (lambda (f) (f x)))))
;;; alternativa con-s-y-k
; tuberia con los combinadores: componer currificado es s (k s) k, y
; tuberia es componer con los dos argumentos cambiados de lugar.
; firma: a -> a
(define (i x)
  x)

; firma: a -> (b -> a)
(define (k x)
  (lambda (y) x))

; firma: (a -> (b -> c)) -> ((a -> b) -> (a -> c))
(define (s x)
  (lambda (y) (lambda (z) ((x z) (y z)))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; ((compuesta g) f) es g después de f: s (k g) f.
; firma: (b -> c) -> ((a -> b) -> (a -> c))
(define compuesta ((s (k s)) k))

; firma: (a -> b) -> ((b -> c) -> (a -> c))
(define (tuberia f)
  (lambda (g) ((compuesta g) f)))

; firma: (((a -> b) -> b) -> b) -> (a -> b)
(define (recuperada h)
  (lambda (x)
    (h (lambda (f) (f x)))))
;;; pruebas
(probar "A: primero sucesor" (((tuberia sucesor) cuadrado) 3) 16)
(probar "A: primero cuadrado" (((tuberia cuadrado) sucesor) 3) 10)
(probar "A: de cadenas a booleanos" (((tuberia string-length) even?) "luna") #t)
(probar "A: con listas" (((tuberia cdr) car) '(a b c)) 'b)
(probar "A: dos a la vez"
        (let ((desde-abs (tuberia abs)) (desde-menos (tuberia -)))
          (list ((desde-abs sucesor) -5) ((desde-menos sucesor) -5)))
        '(6 6))
(probar "A: dos segundas funciones"
        (let ((desde-largo (tuberia length)))
          (list ((desde-largo sucesor) '(1 2)) ((desde-largo cuadrado) '(1 2 3))))
        '(3 9))

(probar "B: el ejemplo" ((recuperada (lambda (q) (+ 1 (q cuadrado)))) 5) 26)
(probar "B: otra función" ((recuperada (lambda (q) (q (lambda (n) (* n 10))))) 4) 40)
(probar "B: con símbolos"
        ((recuperada (lambda (q) (string-append (q symbol->string) "!"))) 'hola)
        "hola!")
(probar "B: dos a la vez"
        (let ((r1 (recuperada (lambda (q) (q sucesor))))
              (r2 (recuperada (lambda (q) (* 2 (q cuadrado))))))
          (list (r1 7) (r2 7)))
        '(8 98))
;;; contexto
; firma: a -> a
(define (i x)
  x)

; firma: a -> (b -> a)
(define (k x)
  (lambda (y) x))

; firma: (a -> (b -> c)) -> ((a -> b) -> (a -> c))
(define (s x)
  (lambda (y) (lambda (z) ((x z) (y z)))))

; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))
;;; predecir
(i 'luna)                                      ; ⇒ luna
; i devuelve lo que recibe.
((k 3) 'sol)                                   ; ⇒ 3
; (k 3) es la función constante 3: el segundo argumento no se usa.
((k i) 5)                                      ; ⇒ procedimiento
; k i ignora el 5 y devuelve i, un procedimiento.
(((k i) 5) 9)                                  ; ⇒ 9
; Es (i 9): k i es la función que, con cualquier argumento, devuelve la identidad.
(((s k) k) 7)                                  ; ⇒ 7
; s k k x = k x (k x) = x: s k k es otra identidad.
(((s k) cuadrado) 7)                           ; ⇒ 7
; s k y x = k x (y x) = x, sea cual sea y: cuadrado ni se aplica a nada que importe.
(((s (k sucesor)) cuadrado) 3)                 ; ⇒ 10
; s (k f) g x = (k f x) (g x) = f (g x): es la composición de sucesor después de cuadrado.
(((s (lambda (x) (lambda (y) (+ x y)))) cuadrado) 4)
                                               ; ⇒ 20
; s f g x = f x (g x): aquí, 4 + 16.
(((s i) i) i)                                  ; ⇒ procedimiento
; s i i x = i x (i x) = x x: aplicada a i, da (i i), que es i.
(((s i) i) sucesor)                            ; ⇒ error
; (sucesor sucesor) intenta sumarle 1 a un procedimiento.
(((s i) i) ((s i) i))                          ; ⇒ no-termina
; s i i aplicada a sí misma da s i i aplicada a sí misma, otra vez: el Ω del cálculo lambda.
;;; escribir
; Cada tipo, el más general, como una lista citada en la notación de las
; firmas: una función currificada es (a -> (b -> c)). Las variables de
; tipo se llaman a, b, c… en el orden en que aparecen por primera vez,
; de izquierda a derecha.
; ? El tipo de i.
'(a -> a)
; i devuelve lo que recibe: el resultado es del tipo del argumento, cualquiera sea.
; ? El tipo de k.
'(a -> (b -> a))
; k recibe x, de tipo a, y devuelve una función que ignora su argumento, de otro tipo b, y devuelve x.
; ? El tipo de s.
'((a -> (b -> c)) -> ((a -> b) -> (a -> c)))
; z es de tipo a; (x z) es una función que recibe (y z), de tipo b, y da c.
; ? El tipo de (s k).
'((a -> b) -> (a -> a))
; En el tipo de s, x es k: a -> (b -> c) tiene que ser el tipo de k, a -> (b -> a), y entonces c es a.
; ? El tipo de (k i).
'(a -> (b -> b))
; k recibe i, de tipo b -> b, y devuelve la función que ignora un argumento de cualquier tipo a y devuelve i.
; ? El tipo de (lambda (y) (lambda (z) z)), la forma a la que se reducen (s k) y (k i).
'(a -> (b -> b))
; Ignora y, de tipo a, y devuelve la identidad sobre el tipo de z.
; ? El tipo de (lambda (x) (lambda (y) ((y x) x))).
'(a -> ((a -> (a -> b)) -> b))
; y recibe x dos veces, de a uno: y es de tipo a -> (a -> b).
; ? El tipo de (lambda (f) (lambda (x) (f (f x)))).
'((a -> a) -> (a -> a))
; f recibe lo que ella misma devuelve: su argumento y su resultado son del mismo tipo.
; ? En (((lambda (x) (lambda (y) (y x))) "sol") string-length), el tipo de x. La firma de string-length es cadena -> natural.
'cadena
; x recibe "sol".
; ? En la misma expresión, el tipo de y.
'(cadena -> natural)
; y recibe string-length.
; ? En la misma expresión, el tipo del valor.
'natural
; El valor es (y x), lo que devuelve string-length: 3.
;;; clasificar
; ¿Se le puede dar al término ese tipo? Tiene ese tipo si el tipo sale
; del más general cambiando sus variables por tipos (las mismas
; variables por el mismo tipo).
; opciones: tiene ese tipo, no tiene ese tipo
"i : (a -> b) -> (a -> b)"                     ; ⇒ tiene ese tipo
; Es a -> a con a cambiada por a -> b.
"k : a -> (a -> a)"                            ; ⇒ tiene ese tipo
; Es a -> (b -> a) con b cambiada por a: las dos variables pueden ser el mismo tipo.
"k : (a -> a) -> a"                            ; ⇒ no tiene ese tipo
; k devuelve una función, y este tipo dice que devuelve un a cualquiera.
"(s k) : (numero -> booleano) -> (numero -> numero)"
                                               ; ⇒ tiene ese tipo
; Es (a -> b) -> (a -> a) con a por numero y b por booleano.
"(s k) : a -> (b -> b)"                        ; ⇒ no tiene ese tipo
; El primer argumento de (s k) tiene que ser una función, y a puede no serlo. Su forma reducida sí tiene este tipo: reducir puede dar tipos nuevos.
"(s k) : (a -> b) -> (b -> b)"                 ; ⇒ no tiene ese tipo
; La función que devuelve recibe y da el tipo del argumento de la que recibe, a, no b.
"(k i) : a -> (b -> b)"                        ; ⇒ tiene ese tipo
; Es su tipo más general.
"(s i) i : a -> a"                             ; ⇒ no tiene ese tipo
; s i i x es x x: x tendría que ser de tipo a -> b y de tipo a a la vez, y ningún tipo cumple eso.
