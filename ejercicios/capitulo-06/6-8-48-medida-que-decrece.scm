; fuentes: TLS-align
; Un dato es un átomo o una lista de dos datos. alineado reacomoda un
; dato corriendo a la derecha su primer componente mientras sea una
; lista: su argumento no se achica, y no es claro que termine. Encontrar
; una medida que baje en cada llamada recursiva, y demostrar que baja:
; contar los átomos no alcanza; dar el doble de peso al primer
; componente, sí.
;;; contexto
; atomo?, de la sección 1.6, y corrido-a-la-derecha, del ejercicio 4-5-07.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (corrido-a-la-derecha p)
  (list (car (car p))
        (list (car (cdr (car p)))
              (car (cdr p)))))

; alineado: el dato con los mismos átomos, en el mismo orden, en el que
; ningún primer componente es una lista. Es el align de The Little
; Schemer.
; firma: s-expresion -> s-expresion
(define (alineado p)
  (cond ((atomo? p) p)
        ((pair? (car p)) (alineado (corrido-a-la-derecha p)))
        (else (list (car p) (alineado (car (cdr p)))))))

; Las dos medidas: cuántos átomos tiene el dato, y un peso que cuenta dos
; veces el primer componente.
; firma: s-expresion -> natural
(define (cantidad-de-atomos p)
  (if (atomo? p)
      1
      (+ (cantidad-de-atomos (car p))
         (cantidad-de-atomos (car (cdr p))))))

; firma: s-expresion -> natural
(define (peso-ponderado p)
  (if (atomo? p)
      1
      (+ (* 2 (peso-ponderado (car p)))
         (peso-ponderado (car (cdr p))))))

; Los testigos de las filas «escribir»: en la segunda cláusula, el dato
; es (list (list x y) z).
(define x '(a b))
(define y 'c)
(define z '(d e))

; todos?, de la sección 5.4, y datos-con-hojas, para la última tabla.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; combinados: (list i d) para cada i de izquierdos y cada d de derechos.
; firma: (lista-de s-expresion) (lista-de s-expresion) -> (lista-de s-expresion)
(define (combinados izquierdos derechos)
  (if (null? izquierdos)
      '()
      (append (map (lambda (d) (list (car izquierdos) d)) derechos)
              (combinados (cdr izquierdos) derechos))))

; datos-con-hojas: todos los datos con n átomos, todos iguales a h.
; firma: natural -> (lista-de s-expresion)          precondición: n ≥ 1
(define (datos-con-hojas n)
  (if (= n 1)
      '(h)
      (let partes ((k 1))
        (if (= k n)
            '()
            (append (combinados (datos-con-hojas k) (datos-con-hojas (- n k)))
                    (partes (+ k 1)))))))
;;; predecir
; Las dos medidas antes y después de correr a la derecha. Predecir cada
; valor.
(cantidad-de-atomos '((a b) c))                       ; ⇒ 3
; Tres átomos: a, b y c.
(cantidad-de-atomos (corrido-a-la-derecha '((a b) c))) ; ⇒ 3
; El corrimiento da (a (b c)): los mismos tres átomos. Contar átomos no baja, y no sirve para mostrar que alineado termina.
(peso-ponderado '((a b) c))                           ; ⇒ 7
; El primer componente, (a b), pesa 2 · 1 + 1 = 3, y cuenta doble: 2 · 3 + 1 = 7.
(peso-ponderado (corrido-a-la-derecha '((a b) c)))    ; ⇒ 5
; (a (b c)): 2 · 1 + (2 · 1 + 1) = 5. El peso bajó de 7 a 5.
(alineado '(((a b) c) d))                             ; ⇒ (a (b (c d)))
; Dos corrimientos, ((a b) (c d)) y después (a (b (c d))); desde ahí, la tercera cláusula baja por el segundo componente.
(peso-ponderado '(((a b) c) d))                       ; ⇒ 15
; 2 · 7 + 1. Los pesos de los argumentos de alineado en esa cuenta son 15, 9, 5, 3 y 1: bajan en cada llamada.
;;; clasificar
; ¿Qué medida cumple cada afirmación sobre las llamadas recursivas de
; alineado?
; opciones: cantidad-de-atomos, peso-ponderado, las dos, ninguna
"No cambia cuando se corre a la derecha."                               ; ⇒ cantidad-de-atomos
; El corrimiento reacomoda los mismos átomos.
"Baja en la llamada de la segunda cláusula, la del corrimiento."        ; ⇒ peso-ponderado
; Baja en 2 · (peso-ponderado x), que es al menos 2: el primer componente de adentro pasa de contar cuatro veces a contar dos.
"Baja en la llamada de la tercera cláusula, la del segundo componente." ; ⇒ las dos
; El segundo componente es una parte del dato: tiene menos átomos y menos peso.
"Baja en todas las llamadas recursivas, y por eso demuestra que alineado termina." ; ⇒ peso-ponderado
; La cantidad de átomos no baja en la segunda cláusula.
"Es un natural en todo dato, y por eso no puede bajar para siempre."   ; ⇒ las dos
; Una sucesión de naturales que baja en cada paso termina: no hay naturales debajo de 0. Las dos medidas son naturales; solo una baja siempre.
"Baja cuando alineado recibe un átomo."                                 ; ⇒ ninguna
; Con un átomo no hay llamada recursiva: no hay nada que comparar.
;;; clasificar
; Lema: (peso-ponderado p) ≥ 1 para todo dato p, por inducción sobre el
; dato: un caso para el átomo, y otro para la lista de dos datos u y v,
; con una hipótesis para cada componente. Elegir lo que justifica cada
; fila, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de corrido-a-la-derecha, definición de cantidad-de-atomos, definición de peso-ponderado, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(peso-ponderado 'a) = 1"                                               ; ⇒ definición de peso-ponderado
; La primera rama: un átomo pesa 1.
"(peso-ponderado (list u v)) = (+ (* 2 (peso-ponderado u)) (peso-ponderado v))" ; ⇒ definición de peso-ponderado
; La segunda rama: el car es u y el cadr es v.
"(+ (* 2 (peso-ponderado u)) (peso-ponderado v)) ≥ (+ (* 2 1) 1)"      ; ⇒ hipótesis inductiva
; Dos hipótesis, una por componente: cada uno pesa al menos 1.
"(peso-ponderado (list u v)) = (+ (peso-ponderado u) (peso-ponderado v))" ; ⇒ no vale
; Esa es la regla de cantidad-de-atomos: el peso cuenta dos veces el primer componente.
"(+ (* 2 1) 1) ≥ 1"                                                     ; ⇒ aritmética
; 3 ≥ 1.
;;; clasificar
; El peso baja en la segunda cláusula: el dato es (list (list x y) z), y
; la llamada recibe su corrimiento. Elegir lo que justifica cada fila, o
; «no vale».
; opciones: definición de corrido-a-la-derecha, definición de cantidad-de-atomos, definición de peso-ponderado, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(corrido-a-la-derecha (list (list x y) z)) = (list x (list y z))"     ; ⇒ definición de corrido-a-la-derecha
; Los tres car y cdr del cuerpo, sobre el dato armado con list.
"(peso-ponderado (list (list x y) z)) = (+ (* 4 (peso-ponderado x)) (* 2 (peso-ponderado y)) (peso-ponderado z))" ; ⇒ definición de peso-ponderado
; Dos veces, y la aritmética de reunir: 2 · (2 · x + y) + z.
"(peso-ponderado (list x (list y z))) = (+ (* 2 (peso-ponderado x)) (* 2 (peso-ponderado y)) (peso-ponderado z))" ; ⇒ definición de peso-ponderado
; Dos veces: 2 · x + (2 · y + z).
"(+ (* 2 (peso-ponderado x)) (* 2 (peso-ponderado y)) (peso-ponderado z)) < (+ (* 4 (peso-ponderado x)) (* 2 (peso-ponderado y)) (peso-ponderado z))" ; ⇒ propiedad ya probada
; El lema de la tabla anterior: (peso-ponderado x) ≥ 1, así que la diferencia, 2 · (peso-ponderado x), es al menos 2.
"(cantidad-de-atomos (list x (list y z))) < (cantidad-de-atomos (list (list x y) z))" ; ⇒ no vale
; Los dos lados son x + y + z átomos: la cantidad de átomos no baja en esta llamada.
;;; clasificar
; El peso baja en la tercera cláusula: el dato es (list x z) con x un
; átomo, y la llamada recibe z. Elegir lo que justifica cada fila, o
; «no vale».
; opciones: definición de corrido-a-la-derecha, definición de cantidad-de-atomos, definición de peso-ponderado, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(peso-ponderado (list x z)) = (+ (* 2 (peso-ponderado x)) (peso-ponderado z))" ; ⇒ definición de peso-ponderado
; La segunda rama.
"(peso-ponderado z) = (peso-ponderado (list x z))"                     ; ⇒ no vale
; El dato entero pesa además el doble de x, que es al menos 2.
"(peso-ponderado z) < (+ (* 2 (peso-ponderado x)) (peso-ponderado z))"  ; ⇒ propiedad ya probada
; El lema: (peso-ponderado x) ≥ 1.
;;; escribir
; Con los testigos del contexto: x es (a b), y es c, z es (d e).
; ? Cuánto baja el peso con el corrimiento: el peso de (list (list x y) z)
;   menos el de su corrimiento, escrito con peso-ponderado y x.
(* 2 (peso-ponderado x))
; 17 − 11 = 6, que es 2 · 3: el doble del peso de x. Una respuesta con (peso-ponderado x) da 3.
; ? Cuántas veces alineado usa la segunda cláusula, la del corrimiento,
;   con el dato (((a b) c) d).
2
; ((a b) c) es el primer componente: un corrimiento da ((a b) (c d)), y otro, (a (b (c d))). Desde ahí, el primer componente es siempre un átomo.
; ? El resultado de alinear (list (list x y) z), escrito como lista.
'(a (b (c (d e))))
; Los átomos a, b, c, d y e en orden, con cada primer componente un átomo. Las dos cláusulas recursivas reacomodan sin perder ni cambiar de orden ningún átomo.
;;; predecir
; En todos los datos de uno a seis átomos, el peso del argumento de la
; llamada recursiva es menor que el del dato.
(define datos (apply append (map datos-con-hojas '(1 2 3 4 5 6))))
(todos? (lambda (p)
          (or (atomo? p)
              (< (peso-ponderado (if (pair? (car p))
                                     (corrido-a-la-derecha p)
                                     (car (cdr p))))
                 (peso-ponderado p))))
        datos) ; ⇒ #t
; Son 65 formas, todas las de hasta seis átomos, y en todas baja; pero hay datos de cualquier tamaño, y para ellos lo dicen las tablas.
