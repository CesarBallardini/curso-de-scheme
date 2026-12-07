; fuentes: CS2500-S23-Lab7-mp1, CS2500-S23-Lab7-mp2, CS2500-S23-Lab7-1, CS2500-S23-Lab7-2, CS2500-S23-Lab7-3, RFSE-ej-equal
;;; propuesto
; Un valor JSON es uno de estos:
;   un número, una cadena o un booleano;
;   un arreglo, la lista (arreglo v ...), con cada v un valor JSON;
;   un objeto, la lista (objeto (nombre . v) ...), con cada nombre una
;   cadena y cada v un valor JSON. Cada (nombre . v) es un par JSON.
;
; La plantilla: una función por cada definición, que se llaman entre sí
; como se nombran las definiciones.
; (define (f-json j)
;   (cond ((number? j) ...)
;         ((string? j) ...)
;         ((boolean? j) ...)
;         ((json-arreglo? j) (... (f-valores (cdr j)) ...))
;         ((json-objeto? j) (... (f-pares (cdr j)) ...))))
; (define (f-valores vs)
;   (cond ((null? vs) ...)
;         (else (... (f-json (car vs)) ... (f-valores (cdr vs)) ...))))
; (define (f-pares ps)
;   (cond ((null? ps) ...)
;         (else (... (f-par (car ps)) ... (f-pares (cdr ps)) ...))))
; (define (f-par p)
;   (... (car p) ... (f-json (cdr p)) ...))

; A. Tres valores JSON distintos. Uno es un arreglo, otro un objeto, y
; entre los tres aparecen, en algún nivel, un número, una cadena y un
; booleano, y un arreglo o un objeto adentro de otro.
(define ejemplos-json
  (list ...))

; B. Un predicado por clase de dato. Cada uno revisa todo lo que hay
; adentro: (arreglo 1 x) no es un arreglo JSON, porque x es un símbolo.
; (json? '(objeto ("dias" . (arreglo "lunes" "martes")))) ; ⇒ #t
; (json-objeto? '(objeto ("x" . y)))                      ; ⇒ #f

; firma: valor -> booleano
(define (json? x)
  ...)

; firma: valor -> booleano
(define (json-arreglo? x)
  ...)

; firma: valor -> booleano
(define (json-objeto? x)
  ...)

; firma: valor -> booleano
(define (json-par? x)
  ...)

; C. Si dos valores JSON son iguales: los números con =, las cadenas con
; string=?, los booleanos con eq?; dos arreglos, si tienen valores
; iguales uno a uno; dos objetos, si tienen pares con el mismo nombre y
; valores iguales, uno a uno y en el mismo orden. Sin equal?.
; (json-iguales? '(arreglo 1 "a") '(arreglo 1 "a")) ; ⇒ #t
; (json-iguales? 1/2 0.5)                           ; ⇒ #t

; firma: json json -> booleano
(define (json-iguales? a b)
  ...)

; D. El primer valor asociado a nombre, a cualquier profundidad, en
; preorden y de izquierda a derecha; #f si no está.
; (valor-asociado "b" '(objeto ("a" . (objeto ("b" . 1))) ("b" . 2))) ; ⇒ 1

; firma: cadena json -> json o #f
(define (valor-asociado nombre j)
  ...)
;;; solucion
(define ejemplos-json
  (list 42
        '(arreglo "mate" #t (arreglo 1 2))
        '(objeto ("ciudad" . "Paraná")
                 ("barrios" . (arreglo "Centro" "Bajada Grande"))
                 ("puerto" . (objeto ("calado" . 7) ("activo" . #f))))))

; Un valor JSON: tres clases simples y dos compuestas.
; firma: valor -> booleano
(define (json? x)
  (or (number? x)
      (string? x)
      (boolean? x)
      (json-arreglo? x)
      (json-objeto? x)))

; firma: valor -> booleano
(define (json-arreglo? x)
  (and (pair? x)
       (eq? (car x) 'arreglo)
       (valores-json? (cdr x))))

; firma: valor -> booleano
(define (json-objeto? x)
  (and (pair? x)
       (eq? (car x) 'objeto)
       (pares-json? (cdr x))))

; firma: valor -> booleano
(define (json-par? x)
  (and (pair? x)
       (string? (car x))
       (json? (cdr x))))

; Una lista de valores JSON: la vacía, o un valor seguido de una lista
; de valores.
; firma: valor -> booleano
(define (valores-json? l)
  (or (null? l)
      (and (pair? l)
           (json? (car l))
           (valores-json? (cdr l)))))

; firma: valor -> booleano
(define (pares-json? l)
  (or (null? l)
      (and (pair? l)
           (json-par? (car l))
           (pares-json? (cdr l)))))

; La plantilla con dos datos: las tres clases simples se comparan con su
; igualdad, y las dos compuestas, con la función de su lista.
; firma: json json -> booleano
(define (json-iguales? a b)
  (cond ((and (number? a) (number? b)) (= a b))
        ((and (string? a) (string? b)) (string=? a b))
        ((and (boolean? a) (boolean? b)) (eq? a b))
        ((and (json-arreglo? a) (json-arreglo? b))
         (valores-iguales? (cdr a) (cdr b)))
        ((and (json-objeto? a) (json-objeto? b))
         (pares-iguales? (cdr a) (cdr b)))
        (else #f)))

; firma: (lista-de json) (lista-de json) -> booleano
(define (valores-iguales? vs ws)
  (cond ((and (null? vs) (null? ws)) #t)
        ((or (null? vs) (null? ws)) #f)
        (else (and (json-iguales? (car vs) (car ws))
                   (valores-iguales? (cdr vs) (cdr ws))))))

; firma: (lista-de (par-de cadena json)) (lista-de (par-de cadena json)) -> booleano
(define (pares-iguales? ps qs)
  (cond ((and (null? ps) (null? qs)) #t)
        ((or (null? ps) (null? qs)) #f)
        (else (and (string=? (car (car ps)) (car (car qs)))
                   (json-iguales? (cdr (car ps)) (cdr (car qs)))
                   (pares-iguales? (cdr ps) (cdr qs))))))

; En un objeto, cada par se mira antes que su valor, y su valor antes
; que los pares siguientes: es el preorden. or devuelve el primer
; resultado que no es #f.
; firma: cadena json -> json o #f
(define (valor-asociado nombre j)
  (cond ((json-arreglo? j) (valor-asociado-en-valores nombre (cdr j)))
        ((json-objeto? j) (valor-asociado-en-pares nombre (cdr j)))
        (else #f)))

; firma: cadena (lista-de json) -> json o #f
(define (valor-asociado-en-valores nombre vs)
  (if (null? vs)
      #f
      (or (valor-asociado nombre (car vs))
          (valor-asociado-en-valores nombre (cdr vs)))))

; firma: cadena (lista-de (par-de cadena json)) -> json o #f
(define (valor-asociado-en-pares nombre ps)
  (cond ((null? ps) #f)
        ((string=? (car (car ps)) nombre) (cdr (car ps)))
        (else (or (valor-asociado nombre (cdr (car ps)))
                  (valor-asociado-en-pares nombre (cdr ps))))))
;;; alternativa una-sola-expresion
(define ejemplos-json
  (list "hola"
        '(objeto ("nombre" . "Ana") ("edad" . 20) ("socia" . #t))
        '(arreglo (objeto ("x" . 1)) (arreglo) 3/4)))

; firma: valor -> booleano
(define (json? x)
  (or (number? x)
      (string? x)
      (boolean? x)
      (json-arreglo? x)
      (json-objeto? x)))

; firma: valor -> booleano
(define (json-arreglo? x)
  (and (pair? x)
       (eq? (car x) 'arreglo)
       (valores-json? (cdr x))))

; firma: valor -> booleano
(define (json-objeto? x)
  (and (pair? x)
       (eq? (car x) 'objeto)
       (pares-json? (cdr x))))

; firma: valor -> booleano
(define (json-par? x)
  (and (pair? x)
       (string? (car x))
       (json? (cdr x))))

; firma: valor -> booleano
(define (valores-json? l)
  (or (null? l)
      (and (pair? l)
           (json? (car l))
           (valores-json? (cdr l)))))

; firma: valor -> booleano
(define (pares-json? l)
  (or (null? l)
      (and (pair? l)
           (json-par? (car l))
           (pares-json? (cdr l)))))

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: atomo atomo -> booleano
(define (atomos-iguales? a b)
  (cond ((and (number? a) (number? b)) (= a b))
        ((and (string? a) (string? b)) (string=? a b))
        (else (eqv? a b))))

; Como la igualdad de McCarthy: dos átomos iguales, o dos pares con el
; car igual y el cdr igual. Un valor JSON es una S-expresión, y las
; etiquetas arreglo y objeto son átomos como los demás.
; firma: json json -> booleano
(define (json-iguales? a b)
  (or (and (atomo? a) (atomo? b) (atomos-iguales? a b))
      (and (pair? a)
           (pair? b)
           (json-iguales? (car a) (car b))
           (json-iguales? (cdr a) (cdr b)))))

; firma: cadena json -> json o #f
(define (valor-asociado nombre j)
  (cond ((json-arreglo? j) (valor-asociado-en-valores nombre (cdr j)))
        ((json-objeto? j) (valor-asociado-en-pares nombre (cdr j)))
        (else #f)))

; firma: cadena (lista-de json) -> json o #f
(define (valor-asociado-en-valores nombre vs)
  (if (null? vs)
      #f
      (or (valor-asociado nombre (car vs))
          (valor-asociado-en-valores nombre (cdr vs)))))

; firma: cadena (lista-de (par-de cadena json)) -> json o #f
(define (valor-asociado-en-pares nombre ps)
  (cond ((null? ps) #f)
        ((string=? (car (car ps)) nombre) (cdr (car ps)))
        (else (or (valor-asociado nombre (cdr (car ps)))
                  (valor-asociado-en-pares nombre (cdr ps))))))
;;; pruebas
; Un verificador propio, para no depender del json? que se escribe.
(define (prueba-json? x)
  (cond ((or (number? x) (string? x) (boolean? x)) #t)
        ((and (pair? x) (eq? (car x) 'arreglo)) (prueba-valores? (cdr x)))
        ((and (pair? x) (eq? (car x) 'objeto)) (prueba-pares? (cdr x)))
        (else #f)))
(define (prueba-valores? l)
  (cond ((null? l) #t)
        ((pair? l) (and (prueba-json? (car l)) (prueba-valores? (cdr l))))
        (else #f)))
(define (prueba-pares? l)
  (cond ((null? l) #t)
        ((pair? l) (and (pair? (car l))
                        (string? (car (car l)))
                        (prueba-json? (cdr (car l)))
                        (prueba-pares? (cdr l))))
        (else #f)))
(define (prueba-compuesto? x)
  (and (pair? x) (or (eq? (car x) 'arreglo) (eq? (car x) 'objeto))))
; Si algún valor de j, a cualquier profundidad, cumple la condición.
(define (prueba-aparece? cumple? j)
  (or (cumple? j)
      (and (prueba-compuesto? j)
           (prueba-aparece-en? cumple? (cdr j) (eq? (car j) 'objeto)))))
(define (prueba-aparece-en? cumple? l de-pares?)
  (and (pair? l)
       (or (prueba-aparece? cumple? (if de-pares? (cdr (car l)) (car l)))
           (prueba-aparece-en? cumple? (cdr l) de-pares?))))
(define (prueba-en-alguno? cumple? l)
  (and (pair? l)
       (or (prueba-aparece? cumple? (car l))
           (prueba-en-alguno? cumple? (cdr l)))))
(define (prueba-anidado? j)
  (and (prueba-compuesto? j)
       (prueba-aparece-en? prueba-compuesto? (cdr j) (eq? (car j) 'objeto))))
(probar "A: son tres" (length ejemplos-json) 3)
(probar "A: los tres son valores JSON"
        (and (prueba-json? (car ejemplos-json))
             (prueba-json? (cadr ejemplos-json))
             (prueba-json? (caddr ejemplos-json)))
        #t)
(probar "A: distintos entre sí"
        (and (not (equal? (car ejemplos-json) (cadr ejemplos-json)))
             (not (equal? (car ejemplos-json) (caddr ejemplos-json)))
             (not (equal? (cadr ejemplos-json) (caddr ejemplos-json))))
        #t)
(probar "A: uno es un arreglo"
        (or (and (pair? (car ejemplos-json)) (eq? (car (car ejemplos-json)) 'arreglo))
            (and (pair? (cadr ejemplos-json)) (eq? (car (cadr ejemplos-json)) 'arreglo))
            (and (pair? (caddr ejemplos-json)) (eq? (car (caddr ejemplos-json)) 'arreglo)))
        #t)
(probar "A: uno es un objeto"
        (or (and (pair? (car ejemplos-json)) (eq? (car (car ejemplos-json)) 'objeto))
            (and (pair? (cadr ejemplos-json)) (eq? (car (cadr ejemplos-json)) 'objeto))
            (and (pair? (caddr ejemplos-json)) (eq? (car (caddr ejemplos-json)) 'objeto)))
        #t)
(probar "A: aparecen un número, una cadena y un booleano"
        (and (prueba-en-alguno? number? ejemplos-json)
             (prueba-en-alguno? string? ejemplos-json)
             (prueba-en-alguno? boolean? ejemplos-json))
        #t)
(probar "A: un compuesto adentro de otro"
        (or (prueba-anidado? (car ejemplos-json))
            (prueba-anidado? (cadr ejemplos-json))
            (prueba-anidado? (caddr ejemplos-json)))
        #t)
(probar "B: un número" (json? 7) #t)
(probar "B: una cadena" (json? "siete") #t)
(probar "B: un booleano" (json? #f) #t)
(probar "B: un símbolo no es JSON" (json? 'siete) #f)
(probar "B: la lista vacía no es JSON" (json? '()) #f)
(probar "B: un objeto anidado"
        (json? '(objeto ("dias" . (arreglo "lunes" "martes"))))
        #t)
(probar "B: el arreglo vacío" (json-arreglo? '(arreglo)) #t)
(probar "B: un arreglo con un símbolo adentro" (json-arreglo? '(arreglo 1 x)) #f)
(probar "B: un arreglo con un error en lo más hondo"
        (json-arreglo? '(arreglo (objeto ("a" . (arreglo 1 (objeto (b . 2)))))))
        #f)
(probar "B: un objeto no es un arreglo" (json-arreglo? '(objeto)) #f)
(probar "B: el objeto vacío" (json-objeto? '(objeto)) #t)
(probar "B: un objeto con un valor que no es JSON" (json-objeto? '(objeto ("x" . y))) #f)
(probar "B: un objeto con un nombre que no es cadena" (json-objeto? '(objeto (x . 1))) #f)
(probar "B: un par" (json-par? '("edad" . 20)) #t)
(probar "B: un par con un arreglo" (json-par? '("notas" arreglo 7 9)) #t)
(probar "B: un par sin nombre" (json-par? '(20 . "edad")) #f)
(probar "C: dos arreglos iguales" (json-iguales? '(arreglo 1 "a") '(arreglo 1 "a")) #t)
(probar "C: el mismo número escrito de dos maneras" (json-iguales? 1/2 0.5) #t)
(probar "C: dos cadenas distintas" (json-iguales? "mate" "te") #f)
(probar "C: un número y una cadena" (json-iguales? 1 "1") #f)
(probar "C: dos booleanos" (json-iguales? #f #f) #t)
(probar "C: un arreglo y un objeto vacíos" (json-iguales? '(arreglo) '(objeto)) #f)
(probar "C: dos objetos anidados iguales"
        (json-iguales? '(objeto ("a" . (arreglo 1 (objeto ("b" . #t)))))
                       '(objeto ("a" . (arreglo 1 (objeto ("b" . #t))))))
        #t)
(probar "C: distintos en lo más hondo"
        (json-iguales? '(objeto ("a" . (arreglo 1 (objeto ("b" . #t)))))
                       '(objeto ("a" . (arreglo 1 (objeto ("b" . #f))))))
        #f)
(probar "C: los mismos pares en otro orden"
        (json-iguales? '(objeto ("a" . 1) ("b" . 2)) '(objeto ("b" . 2) ("a" . 1)))
        #f)
(probar "C: un arreglo más largo" (json-iguales? '(arreglo 1 2) '(arreglo 1 2 3)) #f)
(probar "C: un nombre distinto" (json-iguales? '(objeto ("a" . 1)) '(objeto ("A" . 1))) #f)
(probar "D: en el primer nivel"
        (valor-asociado "edad" '(objeto ("nombre" . "Ana") ("edad" . 20)))
        20)
(probar "D: el primero en preorden"
        (valor-asociado "b" '(objeto ("a" . (objeto ("b" . 1))) ("b" . 2)))
        1)
(probar "D: un nombre de afuera antes que uno de adentro de un par posterior"
        (valor-asociado "b" '(objeto ("b" . 2) ("a" . (objeto ("b" . 1)))))
        2)
(probar "D: adentro de un arreglo"
        (valor-asociado "x" '(arreglo 1 (arreglo (objeto ("x" . "hondo")))))
        "hondo")
(probar "D: el valor puede ser compuesto"
        (valor-asociado "notas" '(objeto ("notas" . (arreglo 7 9))))
        '(arreglo 7 9))
(probar "D: no está" (valor-asociado "z" '(objeto ("a" . 1) ("b" . (arreglo 2)))) #f)
(probar "D: un valor simple no tiene nombres" (valor-asociado "a" 5) #f)
(probar "D: una cadena igual al nombre no es un nombre"
        (valor-asociado "a" '(arreglo "a" (objeto ("b" . "a"))))
        #f)
