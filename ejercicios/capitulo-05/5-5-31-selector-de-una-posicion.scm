; fuentes: 61A-F2.P10, 61A-H9.X2
;;; propuesto
; Una estructura es una lista con listas adentro, a cualquier
; profundidad (sección 4.5).
; A. selector-del-valor: recibe un valor y una estructura que lo tiene (una sola
;    vez), y devuelve el selector de esa posición: la composición de car
;    y cdr que, aplicada a la estructura, da el valor, y que sirve igual
;    con cualquier otra estructura de la misma forma. Si el valor no
;    está, #f. Se compara con equal?.
; B. arbol-de-caminos: recibe un natural n y una cadena camino, y da el
;    árbol de pares de profundidad n cuyas hojas son cadenas: a la hoja a
;    la que se llega aplicando, en ese orden, car o cdr, le toca camino
;    seguido de una letra por cada paso, a por car y d por cdr.
; C. nombre-de-cxr: recibe una función hecha de entre 1 y 8 car y cdr
;    compuestos, y da su nombre como símbolo, como los de R5RS: cadr es
;    car después de cdr. La función no se puede mirar por dentro: se la
;    aplica a (arbol-de-caminos 8 "") y se lee el resultado. Si es una
;    hoja, la hoja dice el camino; si es un subárbol, su hoja de más a
;    la izquierda empieza con el camino, y su profundidad dice cuántas
;    letras sobran.
; ((selector-del-valor 5 '(1 2 (3 4 5) 6 7)) '(a b (c d e) f g))   ; ⇒ e
; (selector-del-valor 9 '(1 2 3))                                 ; ⇒ #f
; (arbol-de-caminos 1 "")                                  ; ⇒ ("a" . "d")
; (nombre-de-cxr cadr)                                     ; ⇒ cadr
; (nombre-de-cxr (lambda (x) (caar (cddr x))))             ; ⇒ caaddr

; componer, de la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: a s-expresion -> (o-falso (s-expresion -> s-expresion))
(define (selector-del-valor valor estructura)
  ...)

; firma: natural cadena -> arbol-de-pares
(define (arbol-de-caminos n camino)
  ...)

; firma: (arbol-de-pares -> arbol-de-pares) -> simbolo
(define (nombre-de-cxr f)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Si la estructura es el valor, el selector es la identidad. Si es un
; par, se busca en el car: si está, primero car y después el selector
; que lo encontró adentro; si no, lo mismo con el cdr.
; firma: a s-expresion -> (o-falso (s-expresion -> s-expresion))
(define (selector-del-valor valor estructura)
  (cond ((equal? valor estructura) (lambda (x) x))
        ((pair? estructura)
         (let ((en-el-car (selector-del-valor valor (car estructura))))
           (if en-el-car
               (componer en-el-car car)
               (let ((en-el-cdr (selector-del-valor valor (cdr estructura))))
                 (if en-el-cdr
                     (componer en-el-cdr cdr)
                     #f)))))
        (else #f)))

; firma: natural cadena -> arbol-de-pares
(define (arbol-de-caminos n camino)
  (if (= n 0)
      camino
      (cons (arbol-de-caminos (- n 1) (string-append camino "a"))
            (arbol-de-caminos (- n 1) (string-append camino "d")))))

; firma: cadena -> cadena
(define (cadena-invertida s)
  (list->string (reverse (string->list s))))

; Bajando por los car hasta una hoja: la hoja y cuántos pasos se dieron.
; firma: arbol-de-pares -> (par-de cadena natural)
(define (hoja-izquierda arbol)
  (if (pair? arbol)
      (let ((abajo (hoja-izquierda (car arbol))))
        (cons (car abajo) (+ 1 (cdr abajo))))
      (cons arbol 0)))

; El camino son las primeras 8 - h letras de la hoja de más a la
; izquierda, si el resultado tiene profundidad h. En el nombre, las
; letras van al revés: la primera que se aplica es la última.
; firma: (arbol-de-pares -> arbol-de-pares) -> simbolo
(define (nombre-de-cxr f)
  (let* ((resultado (hoja-izquierda (f (arbol-de-caminos 8 ""))))
         (camino (substring (car resultado) 0 (- 8 (cdr resultado)))))
    (string->symbol (string-append "c" (cadena-invertida camino) "r"))))
;;; alternativa con-el-camino
; A en dos pasos: primero el camino, la lista de car y cdr en el orden
; en que se aplican, y después la función que los aplica en ese orden,
; la encadenada del ejercicio 5-5-01. C lee la hoja de otra manera: el
; resultado es la hoja, o un árbol cuya profundidad se cuenta aparte.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (if (null? fs)
      (lambda (x) x)
      (componer (encadenada (cdr fs)) (car fs))))

; El camino de la estructura al valor, o #f si no está.
; firma: a s-expresion -> (o-falso (lista-de (s-expresion -> s-expresion)))
(define (camino-a valor estructura)
  (cond ((equal? valor estructura) '())
        ((pair? estructura)
         (let ((en-el-car (camino-a valor (car estructura))))
           (if en-el-car
               (cons car en-el-car)
               (let ((en-el-cdr (camino-a valor (cdr estructura))))
                 (if en-el-cdr
                     (cons cdr en-el-cdr)
                     #f)))))
        (else #f)))

; firma: a s-expresion -> (o-falso (s-expresion -> s-expresion))
(define (selector-del-valor valor estructura)
  (let ((camino (camino-a valor estructura)))
    (if camino
        (encadenada camino)
        #f)))

; firma: natural cadena -> arbol-de-pares
(define (arbol-de-caminos n camino)
  (if (= n 0)
      camino
      (cons (arbol-de-caminos (- n 1) (string-append camino "a"))
            (arbol-de-caminos (- n 1) (string-append camino "d")))))

; Cuántos car hay que dar para llegar a una hoja.
; firma: arbol-de-pares -> natural
(define (profundidad arbol)
  (if (pair? arbol)
      (+ 1 (profundidad (car arbol)))
      0))

; La hoja de más a la izquierda.
; firma: arbol-de-pares -> cadena
(define (primera-hoja arbol)
  (if (pair? arbol)
      (primera-hoja (car arbol))
      arbol))

; firma: (arbol-de-pares -> arbol-de-pares) -> simbolo
(define (nombre-de-cxr f)
  (let* ((resultado (f (arbol-de-caminos 8 "")))
         (letras (string->list (primera-hoja resultado)))
         (camino (reverse (list-tail (reverse letras) (profundidad resultado)))))
    (string->symbol (list->string (append (list #\c) (reverse camino) (list #\r))))))
;;; pruebas
(probar "A: el ejemplo" ((selector-del-valor 5 '(1 2 (3 4 5) 6 7)) '(a b (c d e) f g)) 'e)
(probar "A: el primero" ((selector-del-valor 'sol '(sol luna)) '(1 2)) 1)
(probar "A: en una lista adentro de otra"
        ((selector-del-valor 'x '((a (b x)) c)) '((1 (2 3)) 4))
        3)
(probar "A: en el cdr de un par con punto" ((selector-del-valor 9 '((1 . 9) 2)) '((a . b) c)) 'b)
(probar "A: la sublista entera" ((selector-del-valor '(3 4) '(1 (3 4) 5)) '(a (b c) d)) '(b c))
(probar "A: no está" (selector-del-valor 9 '(1 (2 3))) #f)
(probar "A: no está en un átomo" (selector-del-valor 9 7) #f)
(probar "A: dos selectores a la vez"
        (let ((primero (selector-del-valor 'p '(p q r))) (tercero (selector-del-valor 'r '(p q r))))
          (list (primero '(10 20 30)) (tercero '(10 20 30))))
        '(10 30))

(probar "B: profundidad 0" (arbol-de-caminos 0 "ad") "ad")
(probar "B: profundidad 1" (arbol-de-caminos 1 "") (cons "a" "d"))
(probar "B: profundidad 2"
        (arbol-de-caminos 2 "")
        (cons (cons "aa" "ad") (cons "da" "dd")))
(probar "B: car después de cdr" (car (cdr (arbol-de-caminos 3 ""))) (cons "daa" "dad"))

(probar "C: las de R5RS" (map nombre-de-cxr (list car cdr cadr cddr caar caddr cdadr))
        '(car cdr cadr cddr caar caddr cdadr))
(probar "C: cuatro letras" (map nombre-de-cxr (list caaddr cdddar cadadr)) '(caaddr cdddar cadadr))
(probar "C: una composición" (nombre-de-cxr (lambda (x) (caar (cddr x)))) 'caaddr)
(probar "C: ocho letras" (nombre-de-cxr (lambda (x) (cddr (cadar (cdadr x))))) 'cddadadadr)
(probar "C: ocho car" (nombre-de-cxr (lambda (x) (caaar (caaar (caar x))))) 'caaaaaaaar)
(probar "C: el selector de A"
        (nombre-de-cxr (selector-del-valor 5 '(1 2 (3 4 5) 6 7)))
        'caddaddr)
