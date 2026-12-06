; fuentes: 61A-H5.3, C211-24-ps6b
;;; propuesto
; Un móvil cuelga del techo: es una varilla con dos ramas, la izquierda y
; la derecha. Cada rama tiene un largo y una carga, que es una pesa (un
; número, su peso) u otro móvil. Los pesos de las varillas no cuentan.
; Un móvil está equilibrado si el momento de la rama izquierda (su largo
; por el peso de su carga) es igual al de la derecha, y además cada
; móvil que cuelga de él está equilibrado.
; Parte A. Con la representación de abajo, ya escrita, escribir usando
; solo sus constructores, selectores y movil?:
; - peso-total: el peso de todas las pesas del móvil;
; - equilibrado?: si el móvil está equilibrado;
; - promedio-de-pesas: el promedio de los pesos de sus pesas;
; - aligerado: el móvil con la misma forma y cada pesa con la mitad de
;   su peso.
; Conviene una función por cada tipo: una para un móvil, otra para una
; carga (pesa o móvil).
; Parte B. Otra representación no lleva etiquetas: un móvil es el par
; (izq . der) y una rama, el par (largo . carga). Escribir para ella
; crea-movil-b, movil-b-izq, movil-b-der, movil-b?, crea-rama-b,
; rama-b-largo y rama-b-carga. Verificar prueba las funciones de A con
; las dos representaciones.
; (define chico (crea-movil (crea-rama 2 6) (crea-rama 3 4)))
; (peso-total chico)        ; ⇒ 10
; (equilibrado? chico)      ; ⇒ #t
; (aligerado chico)         ; ⇒ (movil (rama 2 3) (rama 3 2))
; (crea-movil-b (crea-rama-b 2 6) (crea-rama-b 3 4)) ; ⇒ ((2 . 6) 3 . 4)

; Representación A.
; firma: rama rama -> movil
(define (crea-movil izq der)
  (list 'movil izq der))

; firma: movil -> rama
(define (movil-izq m)
  (cadr m))

; firma: movil -> rama
(define (movil-der m)
  (caddr m))

; Si una carga es un móvil (y no una pesa).
; firma: a -> booleano
(define (movil? x)
  (and (pair? x) (eq? (car x) 'movil)))

; firma: numero carga -> rama
(define (crea-rama largo carga)
  (list 'rama largo carga))

; firma: rama -> numero
(define (rama-largo r)
  (cadr r))

; firma: rama -> carga
(define (rama-carga r)
  (caddr r))

; firma: movil -> numero
(define (peso-total m)
  ...)

; firma: movil -> booleano
(define (equilibrado? m)
  ...)

; firma: movil -> numero
(define (promedio-de-pesas m)
  ...)

; firma: movil -> movil
(define (aligerado m)
  ...)

; Representación B.
; firma: rama rama -> movil
(define (crea-movil-b izq der)
  ...)

; firma: movil -> rama
(define (movil-b-izq m)
  ...)

; firma: movil -> rama
(define (movil-b-der m)
  ...)

; firma: a -> booleano
(define (movil-b? x)
  ...)

; firma: numero carga -> rama
(define (crea-rama-b largo carga)
  ...)

; firma: rama -> numero
(define (rama-b-largo r)
  ...)

; firma: rama -> carga
(define (rama-b-carga r)
  ...)
;;; solucion
; Representación A.
; firma: rama rama -> movil
(define (crea-movil izq der)
  (list 'movil izq der))

; firma: movil -> rama
(define (movil-izq m)
  (cadr m))

; firma: movil -> rama
(define (movil-der m)
  (caddr m))

; firma: a -> booleano
(define (movil? x)
  (and (pair? x) (eq? (car x) 'movil)))

; firma: numero carga -> rama
(define (crea-rama largo carga)
  (list 'rama largo carga))

; firma: rama -> numero
(define (rama-largo r)
  (cadr r))

; firma: rama -> carga
(define (rama-carga r)
  (caddr r))

; El peso de una carga: el de la pesa, o el de todo el móvil.
; firma: carga -> numero
(define (peso-de-carga c)
  (if (movil? c)
      (peso-total c)
      c))

; firma: movil -> numero
(define (peso-total m)
  (+ (peso-de-carga (rama-carga (movil-izq m)))
     (peso-de-carga (rama-carga (movil-der m)))))

; El momento de una rama: su largo por el peso que cuelga de ella.
; firma: rama -> numero
(define (momento r)
  (* (rama-largo r) (peso-de-carga (rama-carga r))))

; Una pesa siempre está equilibrada; un móvil, si cumple la definición.
; firma: carga -> booleano
(define (carga-equilibrada? c)
  (or (not (movil? c))
      (equilibrado? c)))

; firma: movil -> booleano
(define (equilibrado? m)
  (and (= (momento (movil-izq m)) (momento (movil-der m)))
       (carga-equilibrada? (rama-carga (movil-izq m)))
       (carga-equilibrada? (rama-carga (movil-der m)))))

; Cuántas pesas cuelgan de una carga: una, o las del móvil.
; firma: carga -> natural
(define (pesas-de-carga c)
  (if (movil? c)
      (cantidad-de-pesas c)
      1))

; firma: movil -> natural
(define (cantidad-de-pesas m)
  (+ (pesas-de-carga (rama-carga (movil-izq m)))
     (pesas-de-carga (rama-carga (movil-der m)))))

; firma: movil -> numero
(define (promedio-de-pesas m)
  (/ (peso-total m) (cantidad-de-pesas m)))

; firma: carga -> carga
(define (carga-aligerada c)
  (if (movil? c)
      (aligerado c)
      (/ c 2)))

; firma: rama -> rama
(define (rama-aligerada r)
  (crea-rama (rama-largo r) (carga-aligerada (rama-carga r))))

; firma: movil -> movil
(define (aligerado m)
  (crea-movil (rama-aligerada (movil-izq m))
              (rama-aligerada (movil-der m))))

; Representación B: pares sin etiquetas.
; firma: rama rama -> movil
(define (crea-movil-b izq der)
  (cons izq der))

; firma: movil -> rama
(define (movil-b-izq m)
  (car m))

; firma: movil -> rama
(define (movil-b-der m)
  (cdr m))

; Una carga es una pesa (un número) o un móvil (un par).
; firma: a -> booleano
(define (movil-b? x)
  (pair? x))

; firma: numero carga -> rama
(define (crea-rama-b largo carga)
  (cons largo carga))

; firma: rama -> numero
(define (rama-b-largo r)
  (car r))

; firma: rama -> carga
(define (rama-b-carga r)
  (cdr r))
;;; alternativa en-una-pasada
; Representación A.
; firma: rama rama -> movil
(define (crea-movil izq der)
  (list 'movil izq der))

; firma: movil -> rama
(define (movil-izq m)
  (cadr m))

; firma: movil -> rama
(define (movil-der m)
  (caddr m))

; firma: a -> booleano
(define (movil? x)
  (and (pair? x) (eq? (car x) 'movil)))

; firma: numero carga -> rama
(define (crea-rama largo carga)
  (list 'rama largo carga))

; firma: rama -> numero
(define (rama-largo r)
  (cadr r))

; firma: rama -> carga
(define (rama-carga r)
  (caddr r))

; firma: carga -> numero
(define (peso-de-carga c)
  (if (movil? c)
      (peso-total c)
      c))

; firma: movil -> numero
(define (peso-total m)
  (+ (peso-de-carga (rama-carga (movil-izq m)))
     (peso-de-carga (rama-carga (movil-der m)))))

; El peso de una carga si está equilibrada, o #f si no lo está. Cada
; peso se calcula una sola vez: la misma llamada responde las dos
; preguntas.
; firma: carga -> numero o #f
(define (peso-si-equilibrada c)
  (if (movil? c)
      (let ((izq (movil-izq c))
            (der (movil-der c)))
        (let ((peso-izq (peso-si-equilibrada (rama-carga izq)))
              (peso-der (peso-si-equilibrada (rama-carga der))))
          (and peso-izq
               peso-der
               (= (* (rama-largo izq) peso-izq)
                  (* (rama-largo der) peso-der))
               (+ peso-izq peso-der))))
      c))

; firma: movil -> booleano
(define (equilibrado? m)
  (if (peso-si-equilibrada m) #t #f))

; El peso y la cantidad de pesas de una carga, juntos en un par.
; firma: carga -> (par-de numero natural)
(define (peso-y-pesas c)
  (if (movil? c)
      (let ((izq (peso-y-pesas (rama-carga (movil-izq c))))
            (der (peso-y-pesas (rama-carga (movil-der c)))))
        (cons (+ (car izq) (car der))
              (+ (cdr izq) (cdr der))))
      (cons c 1)))

; firma: movil -> numero
(define (promedio-de-pesas m)
  (let ((par (peso-y-pesas m)))
    (/ (car par) (cdr par))))

; firma: carga -> carga
(define (carga-aligerada c)
  (if (movil? c)
      (aligerado c)
      (/ c 2)))

; firma: rama -> rama
(define (rama-aligerada r)
  (crea-rama (rama-largo r) (carga-aligerada (rama-carga r))))

; firma: movil -> movil
(define (aligerado m)
  (crea-movil (rama-aligerada (movil-izq m))
              (rama-aligerada (movil-der m))))

; Representación B: pares sin etiquetas.
; firma: rama rama -> movil
(define (crea-movil-b izq der)
  (cons izq der))

; firma: movil -> rama
(define (movil-b-izq m)
  (car m))

; firma: movil -> rama
(define (movil-b-der m)
  (cdr m))

; firma: a -> booleano
(define (movil-b? x)
  (pair? x))

; firma: numero carga -> rama
(define (crea-rama-b largo carga)
  (cons largo carga))

; firma: rama -> numero
(define (rama-b-largo r)
  (car r))

; firma: rama -> carga
(define (rama-b-carga r)
  (cdr r))
;;; pruebas
(define chico (crea-movil (crea-rama 2 6) (crea-rama 3 4)))
(define grande (crea-movil (crea-rama 4 chico) (crea-rama 5 8)))
(define torcido (crea-movil (crea-rama 1 chico) (crea-rama 1 5)))
(define tramposo
  (crea-movil (crea-rama 2 (crea-movil (crea-rama 1 3) (crea-rama 1 7)))
              (crea-rama 4 5)))
(define impar (crea-movil (crea-rama 1 3) (crea-rama 1 4)))

(probar "peso de un móvil con dos pesas" (peso-total chico) 10)
(probar "peso de un móvil que cuelga de otro" (peso-total grande) 18)
(probar "peso de un móvil con un submóvil a la izquierda" (peso-total tramposo) 15)
(probar "equilibrado: dos pesas con el mismo momento" (equilibrado? chico) #t)
(probar "equilibrado: el submóvil también" (equilibrado? grande) #t)
(probar "no equilibrado arriba" (equilibrado? torcido) #f)
(probar "equilibrado arriba, pero no el submóvil" (equilibrado? tramposo) #f)
(probar "promedio entero" (promedio-de-pesas grande) 6)
(probar "promedio de tres pesas" (promedio-de-pesas tramposo) 5)
(probar "promedio racional" (promedio-de-pesas impar) 7/2)
(probar "aligerado, a la vista" (aligerado chico) '(movil (rama 2 3) (rama 3 2)))
(probar "aligerado de un submóvil"
        (aligerado grande)
        (crea-movil (crea-rama 4 (crea-movil (crea-rama 2 3) (crea-rama 3 2)))
                    (crea-rama 5 4)))
(probar "aligerado: la mitad del peso" (peso-total (aligerado grande)) 9)
(probar "aligerado: sigue equilibrado" (equilibrado? (aligerado grande)) #t)
(probar "aligerado: pesas racionales"
        (aligerado impar)
        (crea-movil (crea-rama 1 3/2) (crea-rama 1 2)))
(probar "el original no cambia"
        (list (peso-total (aligerado chico)) (peso-total chico))
        (list 5 10))

; La representación B, por sus propias leyes.
(probar "B: un móvil a la vista"
        (crea-movil-b (crea-rama-b 2 6) (crea-rama-b 3 4))
        '((2 . 6) 3 . 4))
(probar "B: la rama derecha"
        (movil-b-der (crea-movil-b (crea-rama-b 2 6) (crea-rama-b 3 4)))
        '(3 . 4))
(probar "B: largo y carga"
        (let ((r (crea-rama-b 7 9)))
          (list (rama-b-largo r) (rama-b-carga r)))
        '(7 9))
(probar "B: una pesa no es un móvil" (movil-b? 8) #f)
(probar "B: un móvil es un móvil"
        (movil-b? (crea-movil-b (crea-rama-b 1 2) (crea-rama-b 2 1)))
        #t)

; Las funciones de la parte A, sin cambiar una letra, sobre la
; representación B.
(define crea-movil crea-movil-b)
(define movil-izq movil-b-izq)
(define movil-der movil-b-der)
(define movil? movil-b?)
(define crea-rama crea-rama-b)
(define rama-largo rama-b-largo)
(define rama-carga rama-b-carga)
(define chico (crea-movil (crea-rama 2 6) (crea-rama 3 4)))
(define grande (crea-movil (crea-rama 4 chico) (crea-rama 5 8)))
(define tramposo
  (crea-movil (crea-rama 2 (crea-movil (crea-rama 1 3) (crea-rama 1 7)))
              (crea-rama 4 5)))

(probar "sin etiquetas: la representación cambió" grande '((4 (2 . 6) 3 . 4) 5 . 8))
(probar "sin etiquetas: peso" (peso-total grande) 18)
(probar "sin etiquetas: equilibrado" (equilibrado? grande) #t)
(probar "sin etiquetas: el submóvil no está equilibrado" (equilibrado? tramposo) #f)
(probar "sin etiquetas: promedio" (promedio-de-pesas tramposo) 5)
(probar "sin etiquetas: aligerado"
        (aligerado chico)
        (crea-movil (crea-rama 2 3) (crea-rama 3 2)))
