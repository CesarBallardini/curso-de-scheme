; fuentes: HtDP2e-ej-238, HtDP2e-ej-250, CS2500-S23-Lab9-1, 61A-MT1-2.P5, C211-24-ps8
;;; propuesto
; Ocho partes. En siete hay un grupo de funciones casi iguales, escritas
; por separado: escribir la abstracción y redefinir las funciones dadas
; con ella, sin recursión propia. La parte G pide una función nueva.
; A. extremo-segun: el elemento de una lista no vacía que es mejor que
;    todos según mejor?; en un empate, el primero. Sin calcular dos
;    veces el extremo del resto.
; B. tabulada: la lista (f n) (f n-1) ... (f 0).
; C. primero-o-defecto: el primer elemento de l que cumple p, o defecto
;    si ninguno lo cumple.
; D. consecutivos-combinados: (op x1 x2) (op x2 x3) ... con cada par de
;    elementos consecutivos de l.
; E. sin-los-que-cumplen: l sin los elementos que cumplen p. Escribir
;    también sin-multiplos-de-tres, en una línea.
; F. unidos: (op x1 (op x2 ... (op xn-1 xn))), para una lista no vacía.
; G. tabla-de-multiplicar: la tabla de los productos de cada par de
;    números de l, con map, sin recursión.
; H. movil-procesado: el patrón de peso, aligerado y agrandado.
; (tabulada (lambda (i) (* 10 i)) 3)        ; ⇒ (30 20 10 0)
; (consecutivos-combinados list '(a b c))   ; ⇒ ((a b) (b c))

; A. El menor y el mayor de una lista no vacía de números.
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (cond ((null? (cdr l)) (car l))
        (else (if (< (car l) (minimo (cdr l)))
                  (car l)
                  (minimo (cdr l))))))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (cond ((null? (cdr l)) (car l))
        (else (if (> (car l) (maximo (cdr l)))
                  (car l)
                  (maximo (cdr l))))))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  ...)

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  ...)

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  ...)

; B. Los cuadrados y las mitades de n, n - 1, ..., 0.
; firma: natural -> (lista-de natural)
(define (tabla-de-cuadrados n)
  (if (= n 0)
      (list (* 0 0))
      (cons (* n n) (tabla-de-cuadrados (- n 1)))))

; firma: natural -> (lista-de numero)
(define (tabla-de-mitades n)
  (if (= n 0)
      (list (/ 0 2))
      (cons (/ n 2) (tabla-de-mitades (- n 1)))))

; firma: (natural -> a) natural -> (lista-de a)
(define (tabulada f n)
  ...)

; firma: natural -> (lista-de natural)
(define (tabla-de-cuadrados n)
  ...)

; firma: natural -> (lista-de numero)
(define (tabla-de-mitades n)
  ...)

; C. El primer par, o 0; la primera cadena de más de cinco
; caracteres, o la cadena vacía.
; firma: (lista-de entero) -> entero
(define (primer-par-o-cero l)
  (cond ((null? l) 0)
        ((even? (car l)) (car l))
        (else (primer-par-o-cero (cdr l)))))

; firma: (lista-de cadena) -> cadena
(define (primera-larga-o-vacia l)
  (cond ((null? l) "")
        ((> (string-length (car l)) 5) (car l))
        (else (primera-larga-o-vacia (cdr l)))))

; firma: (a -> booleano) (lista-de a) a -> a
(define (primero-o-defecto p l defecto)
  ...)

; firma: (lista-de entero) -> entero
(define (primer-par-o-cero l)
  ...)

; firma: (lista-de cadena) -> cadena
(define (primera-larga-o-vacia l)
  ...)

; D. Las diferencias entre números consecutivos, y las palabras
; consecutivas pegadas de a dos.
; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (- (cadr l) (car l))
            (diferencias (cdr l)))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (pegadas-de-a-dos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (string-append (car l) (cadr l))
            (pegadas-de-a-dos (cdr l)))))

; firma: (a a -> b) (lista-de a) -> (lista-de b)
(define (consecutivos-combinados op l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (pegadas-de-a-dos l)
  ...)

; E. Sin los números menores o iguales que 100; sin los positivos.
; firma: (lista-de numero) -> (lista-de numero)
(define (sin-hasta-cien l)
  (cond ((null? l) '())
        ((<= (car l) 100) (sin-hasta-cien (cdr l)))
        (else (cons (car l) (sin-hasta-cien (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-positivos l)
  (cond ((null? l) '())
        ((positive? (car l)) (sin-positivos (cdr l)))
        (else (cons (car l) (sin-positivos (cdr l))))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (sin-los-que-cumplen p l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-hasta-cien l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-positivos l)
  ...)

; firma: (lista-de entero) -> (lista-de entero)
(define (sin-multiplos-de-tres l)
  ...)

; F. Una lista no vacía de cadenas, unidas con comas, y una de figuras
; (listas de renglones de la misma altura, como en el ejemplo
; 5-2-juntar-copias), puestas una al lado de la otra.
; firma: (lista-no-vacia-de cadena) -> cadena
(define (con-comas l)
  (if (null? (cdr l))
      (car l)
      (string-append (car l) "," (con-comas (cdr l)))))

; firma: (lista-no-vacia-de (lista-de cadena)) -> (lista-de cadena)
(define (lado-a-lado l)
  (if (null? (cdr l))
      (car l)
      (map string-append (car l) (lado-a-lado (cdr l)))))

; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  ...)

; firma: (lista-no-vacia-de cadena) -> cadena
(define (con-comas l)
  ...)

; firma: (lista-no-vacia-de (lista-de cadena)) -> (lista-de cadena)
(define (lado-a-lado l)
  ...)

; G. Una fila por cada número x de l, con los productos de x por cada
; número de l.
; firma: (lista-de numero) -> (lista-de (lista-de numero))
(define (tabla-de-multiplicar l)
  ...)

; H. Un móvil de Calder es (hoja peso) o (varilla izq dist-izq dist-der
; der): una varilla de la que cuelgan dos móviles, a las distancias
; dadas del hilo que la sostiene.
; firma: numero -> movil
(define (crea-hoja peso) (list 'hoja peso))
; firma: movil numero numero movil -> movil
(define (crea-varilla izq dist-izq dist-der der)
  (list 'varilla izq dist-izq dist-der der))
; firma: movil -> booleano
(define (hoja? m) (eq? (car m) 'hoja))
; firma: movil -> numero
(define (hoja-peso m) (cadr m))
; firma: movil -> movil
(define (varilla-izq m) (cadr m))
; firma: movil -> numero
(define (varilla-dist-izq m) (caddr m))
; firma: movil -> numero
(define (varilla-dist-der m) (cadddr m))
; firma: movil -> movil
(define (varilla-der m) (list-ref m 4))

; El peso total; el móvil con cada hoja de la mitad de su peso; el
; móvil con todas las distancias multiplicadas por k.
; firma: movil -> numero
(define (peso m)
  (if (hoja? m)
      (hoja-peso m)
      (+ (peso (varilla-izq m)) (peso (varilla-der m)))))

; firma: movil -> movil
(define (aligerado m)
  (if (hoja? m)
      (crea-hoja (/ (hoja-peso m) 2))
      (crea-varilla (aligerado (varilla-izq m))
                    (varilla-dist-izq m)
                    (varilla-dist-der m)
                    (aligerado (varilla-der m)))))

; firma: numero movil -> movil
(define (agrandado k m)
  (if (hoja? m)
      (crea-hoja (hoja-peso m))
      (crea-varilla (agrandado k (varilla-izq m))
                    (* k (varilla-dist-izq m))
                    (* k (varilla-dist-der m))
                    (agrandado k (varilla-der m)))))

; firma: (numero -> a) (a numero numero a -> a) movil -> a
(define (movil-procesado en-hoja en-varilla m)
  ...)

; firma: movil -> numero
(define (peso m)
  ...)

; firma: movil -> movil
(define (aligerado m)
  ...)

; firma: numero movil -> movil
(define (agrandado k m)
  ...)
;;; solucion
; A. La comparación pasa a ser el parámetro mejor?. El extremo del
; resto se calcula una vez y se nombra con let. Con (mejor? r (car l))
; un empate se queda con (car l), el primero.
; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  (if (null? (cdr l))
      (car l)
      (let ((r (extremo-segun mejor? (cdr l))))
        (if (mejor? r (car l))
            r
            (car l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (extremo-segun < l))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (extremo-segun > l))

; B. Lo que cambia es la función que se aplica a cada número.
; firma: (natural -> a) natural -> (lista-de a)
(define (tabulada f n)
  (if (= n 0)
      (list (f 0))
      (cons (f n) (tabulada f (- n 1)))))

; firma: natural -> (lista-de natural)
(define (tabla-de-cuadrados n)
  (tabulada (lambda (i) (* i i)) n))

; firma: natural -> (lista-de numero)
(define (tabla-de-mitades n)
  (tabulada (lambda (i) (/ i 2)) n))

; C. Cambian dos cosas: la pregunta y el valor para cuando no hay
; ninguno. Las dos son parámetros.
; firma: (a -> booleano) (lista-de a) a -> a
(define (primero-o-defecto p l defecto)
  (cond ((null? l) defecto)
        ((p (car l)) (car l))
        (else (primero-o-defecto p (cdr l) defecto))))

; firma: (lista-de entero) -> entero
(define (primer-par-o-cero l)
  (primero-o-defecto even? l 0))

; firma: (lista-de cadena) -> cadena
(define (primera-larga-o-vacia l)
  (primero-o-defecto (lambda (s) (> (string-length s) 5)) l ""))

; D. Cambia la operación con que se combinan dos consecutivos.
; firma: (a a -> b) (lista-de a) -> (lista-de b)
(define (consecutivos-combinados op l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (op (car l) (cadr l))
            (consecutivos-combinados op (cdr l)))))

; La diferencia es el segundo menos el primero: la lambda da vuelta
; los argumentos de -.
; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias l)
  (consecutivos-combinados (lambda (a b) (- b a)) l))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (pegadas-de-a-dos l)
  (consecutivos-combinados string-append l))

; E. Cambia la pregunta de la segunda cláusula.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (sin-los-que-cumplen p l)
  (cond ((null? l) '())
        ((p (car l)) (sin-los-que-cumplen p (cdr l)))
        (else (cons (car l) (sin-los-que-cumplen p (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-hasta-cien l)
  (sin-los-que-cumplen (lambda (x) (<= x 100)) l))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-positivos l)
  (sin-los-que-cumplen positive? l))

; firma: (lista-de entero) -> (lista-de entero)
(define (sin-multiplos-de-tres l)
  (sin-los-que-cumplen (lambda (x) (= (remainder x 3) 0)) l))

; F. Cambia cómo se juntan dos: con una coma en el medio, o renglón a
; renglón.
; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  (if (null? (cdr l))
      (car l)
      (op (car l) (unidos op (cdr l)))))

; firma: (lista-no-vacia-de cadena) -> cadena
(define (con-comas l)
  (unidos (lambda (a b) (string-append a "," b)) l))

; firma: (lista-no-vacia-de (lista-de cadena)) -> (lista-de cadena)
(define (lado-a-lado l)
  (unidos (lambda (f g) (map string-append f g)) l))

; G. Un map por fila y otro por columna; la lambda de adentro ve la x
; de la de afuera.
; firma: (lista-de numero) -> (lista-de (lista-de numero))
(define (tabla-de-multiplicar l)
  (map (lambda (x) (map (lambda (y) (* x y)) l)) l))

; H.
; firma: numero -> movil
(define (crea-hoja peso) (list 'hoja peso))
; firma: movil numero numero movil -> movil
(define (crea-varilla izq dist-izq dist-der der)
  (list 'varilla izq dist-izq dist-der der))
; firma: movil -> booleano
(define (hoja? m) (eq? (car m) 'hoja))
; firma: movil -> numero
(define (hoja-peso m) (cadr m))
; firma: movil -> movil
(define (varilla-izq m) (cadr m))
; firma: movil -> numero
(define (varilla-dist-izq m) (caddr m))
; firma: movil -> numero
(define (varilla-dist-der m) (cadddr m))
; firma: movil -> movil
(define (varilla-der m) (list-ref m 4))

; Las tres recorren igual; cambia qué se hace con una hoja y cómo se
; juntan, en una varilla, los resultados de los dos lados con las dos
; distancias.
; firma: (numero -> a) (a numero numero a -> a) movil -> a
(define (movil-procesado en-hoja en-varilla m)
  (if (hoja? m)
      (en-hoja (hoja-peso m))
      (en-varilla (movil-procesado en-hoja en-varilla (varilla-izq m))
                  (varilla-dist-izq m)
                  (varilla-dist-der m)
                  (movil-procesado en-hoja en-varilla (varilla-der m)))))

; El peso no usa las distancias.
; firma: movil -> numero
(define (peso m)
  (movil-procesado (lambda (p) p)
                   (lambda (izq dist-izq dist-der der) (+ izq der))
                   m))

; Las varillas se vuelven a armar igual: crea-varilla tiene justo los
; cuatro argumentos que recibe en-varilla.
; firma: movil -> movil
(define (aligerado m)
  (movil-procesado (lambda (p) (crea-hoja (/ p 2))) crea-varilla m))

; firma: numero movil -> movil
(define (agrandado k m)
  (movil-procesado crea-hoja
                   (lambda (izq dist-izq dist-der der)
                     (crea-varilla izq (* k dist-izq) (* k dist-der) der))
                   m))
;;; alternativa extremo-con-unidos
; A con la abstracción de F: el extremo de dos es una función de dos
; argumentos, y unidos la extiende a toda la lista. El resto, igual.
; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (unidos op l)
  (if (null? (cdr l))
      (car l)
      (op (car l) (unidos op (cdr l)))))

; firma: (a a -> booleano) (lista-no-vacia-de a) -> a
(define (extremo-segun mejor? l)
  (unidos (lambda (x r) (if (mejor? r x) r x)) l))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (unidos min l))

; firma: (lista-no-vacia-de numero) -> numero
(define (maximo l)
  (unidos max l))

; firma: (natural -> a) natural -> (lista-de a)
(define (tabulada f n)
  (if (= n 0)
      (list (f 0))
      (cons (f n) (tabulada f (- n 1)))))

; firma: natural -> (lista-de natural)
(define (tabla-de-cuadrados n)
  (tabulada (lambda (i) (* i i)) n))

; firma: natural -> (lista-de numero)
(define (tabla-de-mitades n)
  (tabulada (lambda (i) (/ i 2)) n))

; firma: (a -> booleano) (lista-de a) a -> a
(define (primero-o-defecto p l defecto)
  (cond ((null? l) defecto)
        ((p (car l)) (car l))
        (else (primero-o-defecto p (cdr l) defecto))))

; firma: (lista-de entero) -> entero
(define (primer-par-o-cero l)
  (primero-o-defecto even? l 0))

; firma: (lista-de cadena) -> cadena
(define (primera-larga-o-vacia l)
  (primero-o-defecto (lambda (s) (> (string-length s) 5)) l ""))

; D con map de dos listas: cada elemento con el que le sigue. La lista
; de los que siguen es (cdr l), un elemento más corta, y se le saca el
; último a l para que los largos coincidan.
; firma: (lista-de a) -> (lista-de a)
(define (sin-el-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-el-ultimo (cdr l)))))

; firma: (a a -> b) (lista-de a) -> (lista-de b)
(define (consecutivos-combinados op l)
  (if (null? l)
      '()
      (map op (sin-el-ultimo l) (cdr l))))

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias l)
  (consecutivos-combinados (lambda (a b) (- b a)) l))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (pegadas-de-a-dos l)
  (consecutivos-combinados string-append l))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (sin-los-que-cumplen p l)
  (cond ((null? l) '())
        ((p (car l)) (sin-los-que-cumplen p (cdr l)))
        (else (cons (car l) (sin-los-que-cumplen p (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-hasta-cien l)
  (sin-los-que-cumplen (lambda (x) (<= x 100)) l))

; firma: (lista-de numero) -> (lista-de numero)
(define (sin-positivos l)
  (sin-los-que-cumplen positive? l))

; firma: (lista-de entero) -> (lista-de entero)
(define (sin-multiplos-de-tres l)
  (sin-los-que-cumplen (lambda (x) (= (remainder x 3) 0)) l))

; firma: (lista-no-vacia-de cadena) -> cadena
(define (con-comas l)
  (unidos (lambda (a b) (string-append a "," b)) l))

; firma: (lista-no-vacia-de (lista-de cadena)) -> (lista-de cadena)
(define (lado-a-lado l)
  (unidos (lambda (f g) (map string-append f g)) l))

; firma: (lista-de numero) -> (lista-de (lista-de numero))
(define (tabla-de-multiplicar l)
  (map (lambda (x) (map (lambda (y) (* x y)) l)) l))

; firma: numero -> movil
(define (crea-hoja peso) (list 'hoja peso))
; firma: movil numero numero movil -> movil
(define (crea-varilla izq dist-izq dist-der der)
  (list 'varilla izq dist-izq dist-der der))
; firma: movil -> booleano
(define (hoja? m) (eq? (car m) 'hoja))
; firma: movil -> numero
(define (hoja-peso m) (cadr m))
; firma: movil -> movil
(define (varilla-izq m) (cadr m))
; firma: movil -> numero
(define (varilla-dist-izq m) (caddr m))
; firma: movil -> numero
(define (varilla-dist-der m) (cadddr m))
; firma: movil -> movil
(define (varilla-der m) (list-ref m 4))

; firma: (numero -> a) (a numero numero a -> a) movil -> a
(define (movil-procesado en-hoja en-varilla m)
  (if (hoja? m)
      (en-hoja (hoja-peso m))
      (en-varilla (movil-procesado en-hoja en-varilla (varilla-izq m))
                  (varilla-dist-izq m)
                  (varilla-dist-der m)
                  (movil-procesado en-hoja en-varilla (varilla-der m)))))

; firma: movil -> numero
(define (peso m)
  (movil-procesado (lambda (p) p)
                   (lambda (izq dist-izq dist-der der) (+ izq der))
                   m))

; firma: movil -> movil
(define (aligerado m)
  (movil-procesado (lambda (p) (crea-hoja (/ p 2))) crea-varilla m))

; firma: numero movil -> movil
(define (agrandado k m)
  (movil-procesado crea-hoja
                   (lambda (izq dist-izq dist-der der)
                     (crea-varilla izq (* k dist-izq) (* k dist-der) der))
                   m))
;;; pruebas
(define bajando '(25 24 23 22 21 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1))
(define subiendo '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25))
(define movil-chico (crea-varilla (crea-hoja 3) 2 3 (crea-hoja 2)))
(define movil-grande
  (crea-varilla movil-chico 1 5 (crea-varilla (crea-hoja 4) 1 2 (crea-hoja 2))))

(probar "A: extremo-segun con <" (extremo-segun < '(3 1 2)) 1)
(probar "A: extremo-segun con string<?" (extremo-segun string<? '("pera" "banana" "uva")) "banana")
(probar "A: extremo-segun de pares, el empate da el primero"
        (extremo-segun (lambda (a b) (> (cdr a) (cdr b))) '((ana . 7) (luis . 9) (eva . 9) (juan . 2)))
        '(luis . 9))
(probar "A: un solo elemento" (extremo-segun > '(42)) 42)
(probar "A: minimo de una lista larga que baja" (minimo bajando) 1)
(probar "A: minimo de una lista larga que sube" (minimo subiendo) 1)
(probar "A: maximo de una lista larga que baja" (maximo bajando) 25)
(probar "A: maximo de una lista larga que sube" (maximo subiendo) 25)
(probar "A: maximo con negativos y racionales" (maximo '(-3 -1/2 -7)) -1/2)
(probar "B: tabulada" (tabulada (lambda (i) (* 10 i)) 3) '(30 20 10 0))
(probar "B: tabulada en 0" (tabulada even? 0) '(#t))
(probar "B: tabulada con un procedimiento primitivo" (tabulada - 2) '(-2 -1 0))
(probar "B: tabla-de-cuadrados" (tabla-de-cuadrados 4) '(16 9 4 1 0))
(probar "B: tabla-de-mitades" (tabla-de-mitades 3) '(3/2 1 1/2 0))
(probar "C: primero-o-defecto, lo encuentra" (primero-o-defecto even? '(1 3 4 6) 0) 4)
(probar "C: primero-o-defecto, el defecto" (primero-o-defecto even? '(1 3) -1) -1)
(probar "C: primero-o-defecto, la lista vacía" (primero-o-defecto symbol? '() 'nada) 'nada)
(probar "C: primero-o-defecto con pares" (primero-o-defecto (lambda (p) (> (cdr p) 5)) '((a . 2) (b . 8) (c . 9)) '(nadie . 0))
        '(b . 8))
(probar "C: primer-par-o-cero" (primer-par-o-cero '(7 -2 4)) -2)
(probar "C: primer-par-o-cero, ninguno" (primer-par-o-cero '(7 9)) 0)
(probar "C: primera-larga-o-vacia" (primera-larga-o-vacia '("sol" "tormenta" "relampago")) "tormenta")
(probar "C: primera-larga-o-vacia, ninguna" (primera-larga-o-vacia '("nube" "rayo")) "")
(probar "D: consecutivos-combinados con list" (consecutivos-combinados list '(a b c)) '((a b) (b c)))
(probar "D: consecutivos-combinados con +" (consecutivos-combinados + '(1 2 3 4)) '(3 5 7))
(probar "D: un solo elemento" (consecutivos-combinados + '(5)) '())
(probar "D: la lista vacía" (consecutivos-combinados + '()) '())
(probar "D: diferencias" (diferencias '(1 4 9 16)) '(3 5 7))
(probar "D: diferencias que bajan" (diferencias '(10 7 7)) '(-3 0))
(probar "D: pegadas-de-a-dos" (pegadas-de-a-dos '("sol" "y" "luna")) '("soly" "yluna"))
(probar "E: sin-los-que-cumplen" (sin-los-que-cumplen odd? '(1 2 3 4)) '(2 4))
(probar "E: sin-los-que-cumplen, todos" (sin-los-que-cumplen symbol? '(a b)) '())
(probar "E: sin-hasta-cien" (sin-hasta-cien '(50 150 100 101)) '(150 101))
(probar "E: sin-positivos" (sin-positivos '(0 1 -3 2)) '(0 -3))
(probar "E: sin-multiplos-de-tres" (sin-multiplos-de-tres '(3 4 9 10 0 -6 7)) '(4 10 7))
(probar "F: unidos con +" (unidos + '(1 2 3)) 6)
(probar "F: unidos con min" (unidos min '(4 -2 9)) -2)
(probar "F: unidos con list" (unidos list '(a b c)) '(a (b c)))
(probar "F: unidos de un solo elemento" (unidos * '(7)) 7)
(probar "F: con-comas" (con-comas '("agua" "levadura" "harina")) "agua,levadura,harina")
(probar "F: con-comas de una sola" (con-comas '("sal")) "sal")
(probar "F: lado-a-lado" (lado-a-lado '(("ab" "cd") ("x" "y") ("12" "34"))) '("abx12" "cdy34"))
(probar "G: tabla-de-multiplicar" (tabla-de-multiplicar '(2 3 5 10))
        '((4 6 10 20) (6 9 15 30) (10 15 25 50) (20 30 50 100)))
(probar "G: la lista vacía" (tabla-de-multiplicar '()) '())
(probar "G: un solo número" (tabla-de-multiplicar '(-3)) '((9)))
(probar "H: movil-procesado cuenta las hojas"
        (movil-procesado (lambda (p) 1) (lambda (izq di dd der) (+ izq der)) movil-grande) 4)
(probar "H: movil-procesado, la mayor distancia"
        (movil-procesado (lambda (p) 0) (lambda (izq di dd der) (max izq di dd der)) movil-grande) 5)
(probar "H: peso de una hoja" (peso (crea-hoja 6)) 6)
(probar "H: peso" (peso movil-grande) 11)
(probar "H: aligerado" (aligerado movil-chico) '(varilla (hoja 3/2) 2 3 (hoja 1)))
(probar "H: aligerado pesa la mitad" (peso (aligerado movil-grande)) 11/2)
(probar "H: agrandado" (agrandado 10 movil-chico) '(varilla (hoja 3) 20 30 (hoja 2)))
(probar "H: agrandado no cambia el peso" (peso (agrandado 3 movil-grande)) 11)
(probar-error "A: la lista vacía no tiene extremo" (extremo-segun < '()))
