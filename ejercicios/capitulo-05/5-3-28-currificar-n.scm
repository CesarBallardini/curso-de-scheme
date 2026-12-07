; fuentes: PY-fa21-final.Q4b, PY-sp21-ep09.k-curry
;;; propuesto
; A. currificado-n: de una función f de n argumentos, la que los recibe
; de a uno, en n llamadas. Después de la última, aplica f a todos, en el
; orden en que llegaron. Con n = 0 no espera ninguno: da (f).
; ((((currificado-n list 3) 'a) 'b) 'c)          ; ⇒ (a b c)
; Sugerencia: un auxiliar que recibe los argumentos ya recibidos y
; cuántos faltan.
; firma: (a ... -> b) natural -> (a -> ... (a -> b)), un nivel por argumento
(define (currificado-n f n)
  ...)

; B. parcialmente-aplicada: de una función f, una lista de posiciones
; (contando desde 0, en orden creciente) y una lista de valores, la
; función que recibe los argumentos que faltan y aplica f con cada valor
; en su posición y los recibidos en las demás, en orden.
; ((parcialmente-aplicada list '(1 3) '(b d)) 'a 'c 'e)
; ; ⇒ (a b c d e)
; firma: (a ... -> b) (lista-de natural) (lista-de a) -> (a ... -> b)
(define (parcialmente-aplicada f posiciones valores)
  ...)
;;; solucion
; currificado-con: con los argumentos recibidos hasta ahora, en orden, y
; k que faltan. Si no falta ninguno, aplica f; si no, devuelve la
; función que espera el siguiente y lo agrega al final.
; firma: (a ... -> b) natural -> (a -> ... (a -> b)), un nivel por argumento
(define (currificado-n f n)
  (define (currificado-con recibidos k)
    (if (= k 0)
        (apply f recibidos)
        (lambda (x)
          (currificado-con (append recibidos (list x)) (- k 1)))))
  (currificado-con '() n))

; intercalados: la lista de todos los argumentos. i es la posición que
; se está llenando: si es la próxima de ps, va su valor; si no, el
; próximo de los libres.
; firma: (a ... -> b) (lista-de natural) (lista-de a) -> (a ... -> b)
(define (parcialmente-aplicada f posiciones valores)
  (define (intercalados libres ps vs i)
    (cond ((null? ps) libres)
          ((= (car ps) i)
           (cons (car vs) (intercalados libres (cdr ps) (cdr vs) (+ i 1))))
          (else
           (cons (car libres) (intercalados (cdr libres) ps vs (+ i 1))))))
  (lambda libres
    (apply f (intercalados libres posiciones valores 0))))
;;; alternativa al-reves
; Los recibidos se guardan al revés, con cons, que no recorre la lista
; como append; se dan vuelta una sola vez, al aplicar f.
; firma: (a ... -> b) natural -> (a -> ... (a -> b)), un nivel por argumento
(define (currificado-n f n)
  (define (currificado-con al-reves k)
    (if (= k 0)
        (apply f (reverse al-reves))
        (lambda (x)
          (currificado-con (cons x al-reves) (- k 1)))))
  (currificado-con '() n))

; firma: (a ... -> b) (lista-de natural) (lista-de a) -> (a ... -> b)
(define (parcialmente-aplicada f posiciones valores)
  (define (intercalados libres ps vs i)
    (cond ((null? ps) libres)
          ((= (car ps) i)
           (cons (car vs) (intercalados libres (cdr ps) (cdr vs) (+ i 1))))
          (else
           (cons (car libres) (intercalados (cdr libres) ps vs (+ i 1))))))
  (lambda libres
    (apply f (intercalados libres posiciones valores 0))))
;;; alternativa fijando-el-primero
; A sin auxiliar: el primer argumento que llega se fija en f, que pasa a
; ser una función de un argumento menos, y se currifica esa con n - 1.
; B como en la fuente: en lugar de llevar la posición i, cada paso le
; resta 1 a todas las posiciones que faltan; la que llega a 0 es la de
; adelante.
; firma: (a ... -> b) natural -> (a -> ... (a -> b)), un nivel por argumento
(define (currificado-n f n)
  (if (= n 0)
      (f)
      (lambda (x)
        (currificado-n (lambda resto (apply f x resto)) (- n 1)))))

; firma: (a ... -> b) (lista-de natural) (lista-de a) -> (a ... -> b)
(define (parcialmente-aplicada f posiciones valores)
  (define (anteriores ps)
    (map (lambda (p) (- p 1)) ps))
  (define (intercalados libres ps vs)
    (cond ((null? ps) libres)
          ((= (car ps) 0)
           (cons (car vs) (intercalados libres (anteriores (cdr ps)) (cdr vs))))
          (else
           (cons (car libres) (intercalados (cdr libres) (anteriores ps) vs)))))
  (lambda libres
    (apply f (intercalados libres posiciones valores))))
;;; pruebas
(probar "currificado-n con + y 3" ((((currificado-n + 3) 1) 2) 3) 6)
(probar "currificado-n respeta el orden" ((((currificado-n list 3) 'a) 'b) 'c) '(a b c))
(probar "currificado-n con - y 2" (((currificado-n - 2) 10) 3) 7)
(probar "currificado-n con una lambda de cuatro"
        (((((currificado-n (lambda (a b c d) (- (* a b) (* c d))) 4) 5) 6) 2) 3) 24)
(probar "currificado-n con 1" ((currificado-n abs 1) -5) 5)
(probar "currificado-n con 0 aplica f sin argumentos" (currificado-n + 0) 0)
(probar "currificado-n con 0 y list" (currificado-n list 0) '())
(probar "currificado-n a medias da un procedimiento" (procedure? ((currificado-n + 3) 1)) #t)
(probar "dos a medias a la vez"
        (let ((f ((currificado-n list 3) 1))
              (g ((currificado-n list 3) 2)))
          (list ((f 'x) 'y) ((g 'z) 'w)))
        '((1 x y) (2 z w)))
(probar "una a medias, usada dos veces"
        (let ((desde-cien ((currificado-n - 2) 100)))
          (list (desde-cien 1) (desde-cien 50)))
        '(99 50))
(probar-error "currificado-n con dos argumentos juntos" (((currificado-n + 2) 1) 2 3))
(probar "parcialmente-aplicada fija el segundo, como seccion-derecha"
        ((parcialmente-aplicada - '(1) '(10)) 50) 40)
(probar "parcialmente-aplicada fija el primero, como seccion-izquierda"
        ((parcialmente-aplicada - '(0) '(10)) 50) -40)
(probar "parcialmente-aplicada intercala en orden"
        ((parcialmente-aplicada list '(1 3) '(b d)) 'a 'c 'e) '(a b c d e))
(probar "parcialmente-aplicada con una función de cuatro"
        ((parcialmente-aplicada (lambda (a b c d) (- (+ a c) (+ b d))) '(1 3) '(5 2)) 9 4) 6)
(probar "parcialmente-aplicada con posiciones seguidas al principio"
        ((parcialmente-aplicada list '(0 1) '(x y)) 'z) '(x y z))
(probar "parcialmente-aplicada con todas fijas"
        ((parcialmente-aplicada list '(0 1) '(x y))) '(x y))
(probar "parcialmente-aplicada sin posiciones"
        ((parcialmente-aplicada list '() '()) 1 2) '(1 2))
(probar "parcialmente-aplicada con valor-de"
        ((parcialmente-aplicada (lambda (clave tabla por-omision)
                                  (let ((par (assoc clave tabla)))
                                    (if par (cdr par) por-omision)))
                                '(0 2) '(mate no-hay))
         '((pan . 1600) (mate . 950)))
        950)
(probar "dos parcialmente aplicadas a la vez"
        (let ((menos-diez (parcialmente-aplicada - '(1) '(10)))
              (diez-menos (parcialmente-aplicada - '(0) '(10))))
          (list (menos-diez 3) (diez-menos 3)))
        '(-7 7))
(probar-error "parcialmente-aplicada con argumentos de menos"
              ((parcialmente-aplicada list '(2) '(c)) 'a))
(probar-error "parcialmente-aplicada con argumentos de más"
              ((parcialmente-aplicada expt '(1) '(2)) 3 4))
