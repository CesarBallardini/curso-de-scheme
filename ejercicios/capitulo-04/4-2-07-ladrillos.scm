; fuentes: CS2500-S23-HW8-1, CS2500-S23-HW8-2, CS2500-S23-HW8-3, CS2500-S23-HW8-4, CS2500-S23-HW8-5, CS2500-S23-HW8-6
;;; propuesto
; Un ladrillo tiene un número y un color. Un edificio es el suelo, o un
; ladrillo apoyado sobre dos edificios, a su izquierda y a su derecha.
; Cada ladrillo mide 10 de alto. Los constructores, los selectores, los
; predicados, suelo y suelo? ya están escritos. Usándolos, escribir:
; - cantidad-ladrillos: cuántos ladrillos tiene un edificio;
; - altura-de-edificio: su altura, la de la columna de ladrillos más alta;
; - hay-ladrillo-de-color?: si tiene algún ladrillo del color dado;
; - ladrillo-de-color: algún ladrillo del color dado (el ladrillo, no el
;   edificio), o #f si no hay ninguno, sin recorrer dos veces una parte
;   del edificio y sin seguir buscando después de encontrarlo.
; (cantidad-ladrillos muro)               ; ⇒ 4
; (altura-de-edificio muro)               ; ⇒ 30
; (ladrillo-de-color 'azul muro)          ; ⇒ (ladrillo 2 azul)
;
; La plantilla de una función sobre otro árbol, uno con cadenas en las
; hojas (un árbol de cadenas es una cadena, o un nodo con dos árboles de
; cadenas):
; (define (f a)
;   (cond ((string? a) ... a ...)
;         (else (... (f (nodo-izq a)) ... (f (nodo-der a)) ...))))
; Antes de las funciones, escribir la plantilla de un edificio: dónde
; está su caso base, y qué partes de un ladrillo apoyado se usan.

(define altura-de-ladrillo 10)

; firma: natural simbolo -> ladrillo
(define (crea-ladrillo numero color)
  (list 'ladrillo numero color))

; firma: ladrillo -> natural
(define (ladrillo-numero l)
  (cadr l))

; firma: ladrillo -> simbolo
(define (ladrillo-color l)
  (caddr l))

; firma: a -> booleano
(define (ladrillo? x)
  (and (pair? x) (eq? (car x) 'ladrillo)))

; El edificio sin ladrillos.
(define suelo 'suelo)

; firma: edificio -> booleano
(define (suelo? e)
  (eq? e 'suelo))

; Un ladrillo apoyado sobre dos edificios, el de su izquierda y el de
; su derecha.
; firma: ladrillo edificio edificio -> edificio
(define (crea-edificio ladrillo izq der)
  (list 'edificio ladrillo izq der))

; firma: edificio -> ladrillo
(define (edificio-ladrillo e)
  (cadr e))

; firma: edificio -> edificio
(define (edificio-izq e)
  (caddr e))

; firma: edificio -> edificio
(define (edificio-der e)
  (cadddr e))

; firma: a -> booleano
(define (edificio? x)
  (and (pair? x) (eq? (car x) 'edificio)))

; Cuatro ladrillos: el 1, rojo, arriba de todo; debajo, a la izquierda,
; el 2, azul, que se apoya en el suelo y en el 3, rojo; a la derecha, el
; 4, gris.
(define muro
  (crea-edificio (crea-ladrillo 1 'rojo)
                 (crea-edificio (crea-ladrillo 2 'azul)
                                suelo
                                (crea-edificio (crea-ladrillo 3 'rojo)
                                               suelo suelo))
                 (crea-edificio (crea-ladrillo 4 'gris) suelo suelo)))

; firma: edificio -> natural
(define (cantidad-ladrillos e)
  ...)

; firma: edificio -> natural
(define (altura-de-edificio e)
  ...)

; firma: simbolo edificio -> booleano
(define (hay-ladrillo-de-color? color e)
  ...)

; firma: simbolo edificio -> ladrillo o #f
(define (ladrillo-de-color color e)
  ...)
;;; solucion
(define altura-de-ladrillo 10)

; firma: natural simbolo -> ladrillo
(define (crea-ladrillo numero color)
  (list 'ladrillo numero color))

; firma: ladrillo -> natural
(define (ladrillo-numero l)
  (cadr l))

; firma: ladrillo -> simbolo
(define (ladrillo-color l)
  (caddr l))

; firma: a -> booleano
(define (ladrillo? x)
  (and (pair? x) (eq? (car x) 'ladrillo)))

; El edificio sin ladrillos.
(define suelo 'suelo)

; firma: edificio -> booleano
(define (suelo? e)
  (eq? e 'suelo))

; Un ladrillo apoyado sobre dos edificios, el de su izquierda y el de
; su derecha.
; firma: ladrillo edificio edificio -> edificio
(define (crea-edificio ladrillo izq der)
  (list 'edificio ladrillo izq der))

; firma: edificio -> ladrillo
(define (edificio-ladrillo e)
  (cadr e))

; firma: edificio -> edificio
(define (edificio-izq e)
  (caddr e))

; firma: edificio -> edificio
(define (edificio-der e)
  (cadddr e))

; firma: a -> booleano
(define (edificio? x)
  (and (pair? x) (eq? (car x) 'edificio)))

; Cuatro ladrillos: el 1, rojo, arriba de todo; debajo, a la izquierda,
; el 2, azul, que se apoya en el suelo y en el 3, rojo; a la derecha, el
; 4, gris.
(define muro
  (crea-edificio (crea-ladrillo 1 'rojo)
                 (crea-edificio (crea-ladrillo 2 'azul)
                                suelo
                                (crea-edificio (crea-ladrillo 3 'rojo)
                                               suelo suelo))
                 (crea-edificio (crea-ladrillo 4 'gris) suelo suelo)))

; La plantilla de un edificio:
; (define (f e)
;   (cond ((suelo? e) ...)
;         (else (... (edificio-ladrillo e)
;                    (f (edificio-izq e))
;                    (f (edificio-der e)) ...))))

; firma: edificio -> natural
(define (cantidad-ladrillos e)
  (if (suelo? e)
      0
      (+ 1
         (cantidad-ladrillos (edificio-izq e))
         (cantidad-ladrillos (edificio-der e)))))

; firma: edificio -> natural
(define (altura-de-edificio e)
  (if (suelo? e)
      0
      (+ altura-de-ladrillo
         (max (altura-de-edificio (edificio-izq e))
              (altura-de-edificio (edificio-der e))))))

; firma: simbolo edificio -> booleano
(define (hay-ladrillo-de-color? color e)
  (and (not (suelo? e))
       (or (eq? color (ladrillo-color (edificio-ladrillo e)))
           (hay-ladrillo-de-color? color (edificio-izq e))
           (hay-ladrillo-de-color? color (edificio-der e)))))

; or devuelve el primer valor que no es #f: el ladrillo de arriba, o el
; que encuentre la búsqueda a la izquierda, o el de la derecha, o #f.
; firma: simbolo edificio -> ladrillo o #f
(define (ladrillo-de-color color e)
  (cond ((suelo? e) #f)
        ((eq? color (ladrillo-color (edificio-ladrillo e)))
         (edificio-ladrillo e))
        (else (or (ladrillo-de-color color (edificio-izq e))
                  (ladrillo-de-color color (edificio-der e))))))
;;; alternativa con-let
(define altura-de-ladrillo 10)

; firma: natural simbolo -> ladrillo
(define (crea-ladrillo numero color)
  (list 'ladrillo numero color))

; firma: ladrillo -> natural
(define (ladrillo-numero l)
  (cadr l))

; firma: ladrillo -> simbolo
(define (ladrillo-color l)
  (caddr l))

; firma: a -> booleano
(define (ladrillo? x)
  (and (pair? x) (eq? (car x) 'ladrillo)))

; El edificio sin ladrillos.
(define suelo 'suelo)

; firma: edificio -> booleano
(define (suelo? e)
  (eq? e 'suelo))

; Un ladrillo apoyado sobre dos edificios, el de su izquierda y el de
; su derecha.
; firma: ladrillo edificio edificio -> edificio
(define (crea-edificio ladrillo izq der)
  (list 'edificio ladrillo izq der))

; firma: edificio -> ladrillo
(define (edificio-ladrillo e)
  (cadr e))

; firma: edificio -> edificio
(define (edificio-izq e)
  (caddr e))

; firma: edificio -> edificio
(define (edificio-der e)
  (cadddr e))

; firma: a -> booleano
(define (edificio? x)
  (and (pair? x) (eq? (car x) 'edificio)))

; Cuatro ladrillos: el 1, rojo, arriba de todo; debajo, a la izquierda,
; el 2, azul, que se apoya en el suelo y en el 3, rojo; a la derecha, el
; 4, gris.
(define muro
  (crea-edificio (crea-ladrillo 1 'rojo)
                 (crea-edificio (crea-ladrillo 2 'azul)
                                suelo
                                (crea-edificio (crea-ladrillo 3 'rojo)
                                               suelo suelo))
                 (crea-edificio (crea-ladrillo 4 'gris) suelo suelo)))

; firma: edificio -> natural
(define (cantidad-ladrillos e)
  (if (suelo? e)
      0
      (+ 1
         (cantidad-ladrillos (edificio-izq e))
         (cantidad-ladrillos (edificio-der e)))))

; Cuántos ladrillos tiene la columna más alta; la altura es eso por 10.
; firma: edificio -> natural
(define (pisos-de-edificio e)
  (if (suelo? e)
      0
      (+ 1
         (max (pisos-de-edificio (edificio-izq e))
              (pisos-de-edificio (edificio-der e))))))

; firma: edificio -> natural
(define (altura-de-edificio e)
  (* altura-de-ladrillo (pisos-de-edificio e)))

; La búsqueda, con un if por cada pregunta y let para no buscar dos
; veces a la izquierda.
; firma: simbolo edificio -> ladrillo o #f
(define (ladrillo-de-color color e)
  (if (suelo? e)
      #f
      (let ((arriba (edificio-ladrillo e)))
        (if (eq? color (ladrillo-color arriba))
            arriba
            (let ((a-la-izquierda (ladrillo-de-color color (edificio-izq e))))
              (if (ladrillo? a-la-izquierda)
                  a-la-izquierda
                  (ladrillo-de-color color (edificio-der e))))))))

; Hay un ladrillo del color si la búsqueda encuentra uno.
; firma: simbolo edificio -> booleano
(define (hay-ladrillo-de-color? color e)
  (ladrillo? (ladrillo-de-color color e)))
;;; pruebas
(define muro
  (crea-edificio (crea-ladrillo 1 'rojo)
                 (crea-edificio (crea-ladrillo 2 'azul)
                                suelo
                                (crea-edificio (crea-ladrillo 3 'rojo)
                                               suelo suelo))
                 (crea-edificio (crea-ladrillo 4 'gris) suelo suelo)))
(define pila
  (crea-edificio (crea-ladrillo 7 'blanco)
                 suelo
                 (crea-edificio (crea-ladrillo 8 'blanco)
                                suelo
                                (crea-edificio (crea-ladrillo 9 'negro)
                                               suelo suelo))))
(probar "ladrillos: el suelo"
        (cantidad-ladrillos suelo) 0)
(probar "ladrillos: uno solo"
        (cantidad-ladrillos (crea-edificio (crea-ladrillo 5 'gris) suelo suelo))
        1)
(probar "ladrillos: el muro"
        (cantidad-ladrillos muro) 4)
(probar "ladrillos: una pila de tres"
        (cantidad-ladrillos pila) 3)
(probar "altura: el suelo"
        (altura-de-edificio suelo) 0)
(probar "altura: un ladrillo"
        (altura-de-edificio (crea-edificio (crea-ladrillo 5 'gris) suelo suelo))
        10)
(probar "altura: el muro, por la columna del ladrillo 3"
        (altura-de-edificio muro) 30)
(probar "altura: la pila"
        (altura-de-edificio pila) 30)
(probar "altura: solo la columna más alta"
        (altura-de-edificio (edificio-der muro)) 10)
(probar "hay: el suelo no tiene ladrillos"
        (hay-ladrillo-de-color? 'rojo suelo) #f)
(probar "hay: arriba de todo"
        (hay-ladrillo-de-color? 'rojo muro) #t)
(probar "hay: abajo a la derecha"
        (hay-ladrillo-de-color? 'gris muro) #t)
(probar "hay: en el fondo de la pila"
        (hay-ladrillo-de-color? 'negro pila) #t)
(probar "hay: ninguno verde"
        (hay-ladrillo-de-color? 'verde muro) #f)
(probar "buscar: en el suelo no hay"
        (ladrillo-de-color 'rojo suelo) #f)
(probar "buscar: el único azul"
        (ladrillo-de-color 'azul muro) (crea-ladrillo 2 'azul))
(probar "buscar: el único gris"
        (ladrillo-de-color 'gris muro) (crea-ladrillo 4 'gris))
(probar "buscar: el único negro, en el fondo"
        (ladrillo-de-color 'negro pila) (crea-ladrillo 9 'negro))
(probar "buscar: ninguno verde"
        (ladrillo-de-color 'verde muro) #f)
(probar "buscar: con dos rojos, uno de los dos"
        (let ((encontrado (ladrillo-de-color 'rojo muro)))
          (and (ladrillo? encontrado)
               (eq? (ladrillo-color encontrado) 'rojo)
               (if (memv (ladrillo-numero encontrado) '(1 3)) #t #f)))
        #t)
(probar "buscar: con dos blancos, uno de los dos"
        (let ((encontrado (ladrillo-de-color 'blanco pila)))
          (and (ladrillo? encontrado)
               (if (memv (ladrillo-numero encontrado) '(7 8)) #t #f)))
        #t)
(define suelo '())
(define (suelo? e)
  (null? e))
(define torre
  (crea-edificio (crea-ladrillo 1 'gris)
                 (crea-edificio (crea-ladrillo 2 'azul) suelo suelo)
                 suelo))
(probar "con el suelo como lista vacía: el edificio se escribe distinto"
        torre
        '(edificio (ladrillo 1 gris) (edificio (ladrillo 2 azul) () ()) ()))
(probar "con el suelo como lista vacía: ladrillos y altura"
        (list (cantidad-ladrillos torre) (altura-de-edificio torre))
        '(2 20))
(probar "con el suelo como lista vacía: buscar"
        (list (hay-ladrillo-de-color? 'azul torre)
              (ladrillo-de-color 'azul torre)
              (ladrillo-de-color 'rojo torre))
        '(#t (ladrillo 2 azul) #f))
