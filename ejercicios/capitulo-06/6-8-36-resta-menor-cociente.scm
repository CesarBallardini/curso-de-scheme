; fuentes: ML-8.35, ML-8.41, ML-8.42, ML-8.44
; Demostrar propiedades de la resta, de «menor que» y de la división de
; los naturales de MacLennan (ejercicios 6-6-10 y 6-6-11), escritas sobre
; los naturales de Scheme: m − m = 0, a − (b + c) = (a − b) − c, tres
; propiedades de menor y su transitividad, y que el dividendo es el
; divisor por el cociente más el resto. Las propiedades de la suma son las
; del ejercicio 6-8-35.
;;; contexto
; sucesor y predecesor: los de la sección 6.6, sobre los naturales de Scheme.
; firma: natural -> natural
(define (sucesor n) (+ n 1))
; firma: natural -> natural          precondición: n no es 0
(define (predecesor n) (- n 1))

; suma-de-peano: la suma del ejercicio 6-6-04, recursiva sobre el segundo.
; firma: natural natural -> natural
(define (suma-de-peano m n)
  (if (zero? n)
      m
      (sucesor (suma-de-peano m (predecesor n)))))

; producto-de-peano: el producto del ejercicio 6-6-10, recursivo sobre el
; segundo: m · 0 es 0, y m · n es m + m · (n − 1).
; firma: natural natural -> natural
(define (producto-de-peano m n)
  (if (zero? n)
      0
      (suma-de-peano m (producto-de-peano m (predecesor n)))))

; resta-de-peano: la resta del ejercicio 6-6-10, truncada en cero: si n es
; mayor que m, da 0.
; firma: natural natural -> natural
(define (resta-de-peano m n)
  (if (zero? n)
      m
      (if (zero? m)
          0
          (resta-de-peano (predecesor m) (predecesor n)))))

; menor-de-peano?: el menor? del ejercicio 6-6-10.
; firma: natural natural -> booleano
(define (menor-de-peano? m n)
  (if (zero? n)
      #f
      (if (zero? m)
          #t
          (menor-de-peano? (predecesor m) (predecesor n)))))

; cociente-y-resto-de-peano: el cociente-y-resto del ejercicio 6-6-11, con
; un par de Scheme: si m < n, el par (0 . m); si no, la división de m − n
; por n da (q . r), y la de m da ((sucesor q) . r).
; firma: natural natural-positivo -> (par-de natural natural)
(define (cociente-y-resto-de-peano m n)
  (if (menor-de-peano? m n)
      (cons 0 m)
      (let ((anterior (cociente-y-resto-de-peano (resta-de-peano m n) n)))
        (cons (sucesor (car anterior)) (cdr anterior)))))

; Los testigos de las filas «escribir».
(define a 17)
(define b 5)
(define c 3)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; A. m − m = 0, por inducción sobre m, con la hipótesis
; (resta-de-peano (predecesor m) (predecesor m)) = 0; y 0 − n = 0, sin
; inducción.
; opciones: definición de suma-de-peano, definición de resta-de-peano, definición de menor-de-peano?, definición de producto-de-peano, definición de cociente-y-resto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(resta-de-peano 0 0) = 0"                                                 ; ⇒ definición de resta-de-peano
; El caso base: el segundo es 0, y el resultado es el primero, 0.
"(resta-de-peano m m) = (resta-de-peano m 0)"                              ; ⇒ no vale
; Restar m no es restar 0: con m = 5, el lado izquierdo da 0 y el derecho 5.
"(resta-de-peano m m) = (resta-de-peano (predecesor m) (predecesor m))"    ; ⇒ definición de resta-de-peano
; El paso: m no es 0, así que ninguno de los dos argumentos lo es, y la resta baja los dos.
"(resta-de-peano (predecesor m) (predecesor m)) = 0"                       ; ⇒ hipótesis inductiva
; La misma resta con el predecesor.
"(resta-de-peano 0 n) = 0"                                                 ; ⇒ definición de resta-de-peano
; Sin inducción: si n es 0, el resultado es el primero, 0; si no, la segunda pregunta ve el primero en 0 y da 0.
;;; clasificar
; B. a − (b + c) = (a − b) − c:
; (resta-de-peano a (suma-de-peano b c)) = (resta-de-peano (resta-de-peano a b) c),
; por inducción sobre b, para todo a. Hipótesis inductiva, para todo a:
; (resta-de-peano a (suma-de-peano (predecesor b) c)) = (resta-de-peano (resta-de-peano a (predecesor b)) c).
; En el paso hay dos casos: a = 0 y a mayor que 0.
; opciones: definición de suma-de-peano, definición de resta-de-peano, definición de menor-de-peano?, definición de producto-de-peano, definición de cociente-y-resto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(resta-de-peano a (suma-de-peano 0 c)) = (resta-de-peano a c)"            ; ⇒ propiedad ya probada
; El caso base, b = 0: (suma-de-peano 0 c) es c, por el lema A del ejercicio 6-8-35.
"(resta-de-peano a c) = (resta-de-peano (resta-de-peano a 0) c)"           ; ⇒ definición de resta-de-peano
; De derecha a izquierda: restar 0 deja a.
"(resta-de-peano 0 (suma-de-peano b c)) = (resta-de-peano (resta-de-peano 0 b) c)" ; ⇒ propiedad ya probada
; El paso con a = 0: los dos lados valen 0, por la última fila de la tabla A (una vez a la izquierda, dos a la derecha).
"(suma-de-peano b c) = (sucesor (suma-de-peano (predecesor b) c))"         ; ⇒ propiedad ya probada
; El paso con a mayor que 0: b es (sucesor (predecesor b)), y el lema B del ejercicio 6-8-35 saca el sucesor.
"(resta-de-peano a (sucesor (suma-de-peano (predecesor b) c))) = (resta-de-peano (predecesor a) (suma-de-peano (predecesor b) c))" ; ⇒ definición de resta-de-peano
; Ninguno de los dos es 0: la resta baja los dos, y el predecesor del sucesor es lo que había.
"(resta-de-peano (predecesor a) (suma-de-peano (predecesor b) c)) = (resta-de-peano (resta-de-peano (predecesor a) b) c)" ; ⇒ no vale
; La hipótesis baja b a su predecesor, no lo deja igual: con los testigos, el lado izquierdo da 9 y el derecho 8.
"(resta-de-peano (predecesor a) (suma-de-peano (predecesor b) c)) = (resta-de-peano (resta-de-peano (predecesor a) (predecesor b)) c)" ; ⇒ hipótesis inductiva
; Con (predecesor a) en el lugar de a: por eso la hipótesis tiene que valer para todo a.
"(resta-de-peano (resta-de-peano (predecesor a) (predecesor b)) c) = (resta-de-peano (resta-de-peano a b) c)" ; ⇒ definición de resta-de-peano
; De derecha a izquierda, adentro: a y b no son 0.
;;; clasificar
; C. Tres propiedades de menor, sin inducción: 0 < 0 es falso, 0 < 1 es
; verdadero, y sumar 1 a los dos lados no cambia la respuesta.
; opciones: definición de suma-de-peano, definición de resta-de-peano, definición de menor-de-peano?, definición de producto-de-peano, definición de cociente-y-resto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(menor-de-peano? 0 0) = #f"                                               ; ⇒ definición de menor-de-peano?
; El segundo es 0: nada es menor que 0.
"(menor-de-peano? 0 1) = #t"                                               ; ⇒ definición de menor-de-peano?
; El segundo no es 0 y el primero sí.
"(menor-de-peano? (sucesor a) (sucesor b)) = (menor-de-peano? (predecesor (sucesor a)) (predecesor (sucesor b)))" ; ⇒ definición de menor-de-peano?
; Ningún sucesor es 0: la tercera rama.
"(menor-de-peano? (predecesor (sucesor a)) (predecesor (sucesor b))) = (menor-de-peano? a b)" ; ⇒ aritmética
; El predecesor del sucesor es el número.
"(menor-de-peano? (sucesor a) b) = (menor-de-peano? a b)"                  ; ⇒ no vale
; El sucesor tiene que estar en los dos lados: con a = 4 y b = 5, el izquierdo da #f y el derecho #t.
;;; clasificar
; D. menor es transitiva: si (menor-de-peano? a b) y (menor-de-peano? b c)
; son #t, (menor-de-peano? a c) también, por inducción sobre a, para todos
; b y c. Hipótesis inductiva, para todos b y c: si
; (menor-de-peano? (predecesor a) b) y (menor-de-peano? b c) son #t,
; (menor-de-peano? (predecesor a) c) es #t.
; opciones: definición de suma-de-peano, definición de resta-de-peano, definición de menor-de-peano?, definición de producto-de-peano, definición de cociente-y-resto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(menor-de-peano? 0 c) = #t"                                               ; ⇒ definición de menor-de-peano?
; El caso base, a = 0. c no es 0, porque (menor-de-peano? b 0) sería #f; con el segundo distinto de 0 y el primero en 0, la respuesta es #t.
"(menor-de-peano? a b) = (menor-de-peano? (predecesor a) (predecesor b))"  ; ⇒ definición de menor-de-peano?
; El paso, a mayor que 0. b no es 0, porque (menor-de-peano? a 0) sería #f: la tercera rama. Así, (menor-de-peano? (predecesor a) (predecesor b)) es #t.
"(menor-de-peano? b c) = (menor-de-peano? (predecesor b) (predecesor c))"  ; ⇒ definición de menor-de-peano?
; Lo mismo: c no es 0, y b tampoco. Así, (menor-de-peano? (predecesor b) (predecesor c)) es #t.
"(menor-de-peano? (predecesor a) (predecesor c)) = #t"                     ; ⇒ hipótesis inductiva
; Con (predecesor b) y (predecesor c) en el lugar de b y c: las dos filas de arriba son sus dos condiciones.
"(menor-de-peano? (predecesor a) (predecesor c)) = (menor-de-peano? (predecesor a) c)" ; ⇒ no vale
; Bajar solo uno de los dos cambia la respuesta: con a = 4 y c = 4, el lado izquierdo da #f y el derecho #t.
"(menor-de-peano? a c) = (menor-de-peano? (predecesor a) (predecesor c))"  ; ⇒ definición de menor-de-peano?
; a y c no son 0: la tercera rama. Con la fila de la hipótesis, (menor-de-peano? a c) es #t.
;;; clasificar
; E. Un lema para la división: si (menor-de-peano? a b) es #f,
; (suma-de-peano (resta-de-peano a b) b) = a, por inducción sobre b, para
; todo a. Hipótesis inductiva, para todo a: si
; (menor-de-peano? a (predecesor b)) es #f,
; (suma-de-peano (resta-de-peano a (predecesor b)) (predecesor b)) = a.
; opciones: definición de suma-de-peano, definición de resta-de-peano, definición de menor-de-peano?, definición de producto-de-peano, definición de cociente-y-resto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-peano (resta-de-peano a 0) 0) = (resta-de-peano a 0)"            ; ⇒ definición de suma-de-peano
; El caso base, b = 0: sumar 0.
"(resta-de-peano a 0) = a"                                                 ; ⇒ definición de resta-de-peano
; Restar 0.
"(suma-de-peano (resta-de-peano a b) b) = (sucesor (suma-de-peano (resta-de-peano a b) (predecesor b)))" ; ⇒ definición de suma-de-peano
; El paso: b no es 0.
"(resta-de-peano a b) = (resta-de-peano (predecesor a) (predecesor b))"    ; ⇒ definición de resta-de-peano
; a no es 0, porque (menor-de-peano? 0 b) sería #t con b mayor que 0. Por la tabla C, (menor-de-peano? (predecesor a) (predecesor b)) es la misma respuesta que (menor-de-peano? a b): #f.
"(sucesor (suma-de-peano (resta-de-peano (predecesor a) (predecesor b)) (predecesor b))) = (sucesor (predecesor a))" ; ⇒ hipótesis inductiva
; Con (predecesor a) en el lugar de a, que cumple la condición por la fila anterior.
"(sucesor (predecesor a)) = a"                                             ; ⇒ aritmética
; a no es 0.
"(suma-de-peano (resta-de-peano 3 5) 5) = 3"                               ; ⇒ no vale
; Sin la condición del lema no vale: 3 es menor que 5, la resta truncada da 0, y la suma da 5.
;;; clasificar
; F. El dividendo es el divisor por el cociente más el resto: con b mayor
; que 0 y (cociente-y-resto-de-peano a b) igual al par (q . r),
; (suma-de-peano (producto-de-peano b q) r) = a. Por inducción completa
; sobre a: se supone para todos los naturales menores que a. Si a < b, el
; par es (0 . a). Si no, el par es ((sucesor q) . r), con (q . r) el par
; de la división de (resta-de-peano a b) por b.
; opciones: definición de suma-de-peano, definición de resta-de-peano, definición de menor-de-peano?, definición de producto-de-peano, definición de cociente-y-resto-de-peano, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-peano (producto-de-peano b 0) a) = (suma-de-peano 0 a)"          ; ⇒ definición de producto-de-peano
; El caso a < b: el cociente es 0, y b · 0 es 0.
"(suma-de-peano 0 a) = a"                                                  ; ⇒ propiedad ya probada
; El lema A del ejercicio 6-8-35.
"(suma-de-peano (producto-de-peano b (sucesor q)) r) = (suma-de-peano (suma-de-peano b (producto-de-peano b q)) r)" ; ⇒ definición de producto-de-peano
; El otro caso: b · (q + 1) es b + b · q.
"(suma-de-peano (producto-de-peano b (sucesor q)) r) = (sucesor (suma-de-peano (producto-de-peano b q) r))" ; ⇒ no vale
; Un cociente más agrega b, no 1: con a = 17 y b = 5, 17 y 13.
"(suma-de-peano (suma-de-peano b (producto-de-peano b q)) r) = (suma-de-peano b (suma-de-peano (producto-de-peano b q) r))" ; ⇒ propiedad ya probada
; La asociatividad de la suma (ejercicio 6-8-35).
"(suma-de-peano b (suma-de-peano (producto-de-peano b q) r)) = (suma-de-peano b (resta-de-peano a b))" ; ⇒ hipótesis inductiva
; (q . r) es la división de (resta-de-peano a b), que es menor que a porque b no es 0 y a tampoco: la inducción completa lo permite.
"(suma-de-peano b (resta-de-peano a b)) = (suma-de-peano (resta-de-peano a b) b)" ; ⇒ propiedad ya probada
; La conmutatividad de la suma (ejercicio 6-8-35).
"(suma-de-peano (resta-de-peano a b) b) = a"                               ; ⇒ propiedad ya probada
; El lema E: (menor-de-peano? a b) es #f en este caso.
;;; escribir
; Con los testigos del contexto: a es 17, b es 5 y c es 3.
; ? En el paso de B, con a y b mayores que 0, lo que queda de
;   (resta-de-peano a (suma-de-peano b c)) después de sacar el sucesor de la
;   suma y aplicar la definición de resta-de-peano.
(resta-de-peano (predecesor a) (suma-de-peano (predecesor b) c))
; Los dos argumentos bajan uno: 16 − 7 = 9. Si solo baja a, 16 − 8 = 8.
; ? (cociente-y-resto-de-peano a b), escrito con cons, sucesor y la
;   división de (resta-de-peano a b) por b.
(cons (sucesor (car (cociente-y-resto-de-peano (resta-de-peano a b) b)))
      (cdr (cociente-y-resto-de-peano (resta-de-peano a b) b)))
; 17 entre 5: cociente 3 y resto 2, (3 . 2). Sin el sucesor, (2 . 2), la división de 12.
; ? El valor de (suma-de-peano (producto-de-peano b 2) 2), que es lo que la
;   hipótesis inductiva de F dice que reconstruye la división de
;   (resta-de-peano a b) por b, escrito con resta-de-peano.
(resta-de-peano a b)
; 5 · 2 + 2 = 12, que es 17 − 5. Escribir a da 17: es lo que se quiere demostrar, no la hipótesis.
;;; predecir
; Las propiedades, comprobadas en todos los naturales hasta 100 (una
; variable) o hasta 8 (ternas); el divisor va de 1 a 8.
(vale-hasta? (lambda (i) (= (resta-de-peano i i) 0)) 100)                 ; ⇒ #t
; La tabla A en 101 casos.
(vale-hasta? (lambda (i)
               (vale-hasta? (lambda (j)
                              (vale-hasta? (lambda (h)
                                             (= (resta-de-peano i (suma-de-peano j h))
                                                (resta-de-peano (resta-de-peano i j) h)))
                                           8))
                            8))
             8)                                                            ; ⇒ #t
; La tabla B en 729 ternas, con muchas restas truncadas.
(vale-hasta? (lambda (i)
               (vale-hasta? (lambda (j)
                              (vale-hasta? (lambda (h)
                                             (or (not (and (menor-de-peano? i j)
                                                           (menor-de-peano? j h)))
                                                 (menor-de-peano? i h)))
                                           8))
                            8))
             8)                                                            ; ⇒ #t
; La tabla D: en cada terna, o no se cumplen las dos condiciones, o se cumple la conclusión.
(vale-hasta? (lambda (i)
               (vale-hasta? (lambda (j)
                              (let ((division (cociente-y-resto-de-peano i (sucesor j))))
                                (= (suma-de-peano (producto-de-peano (sucesor j) (car division))
                                                  (cdr division))
                                   i)))
                            7))
             40)                                                           ; ⇒ #t
; La tabla F con los dividendos de 0 a 40 y los divisores de 1 a 8. Ninguna comprobación habla del dividendo 41; la inducción completa, sí.
