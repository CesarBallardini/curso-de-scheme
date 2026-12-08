; fuentes: 61A-MT2-3.P2, FT98-PS2-C14
;;; propuesto
; Sin recursión, salvo en plegar-linea.
; A. Con plegar-profundo, del ejercicio 5-6-18, en una línea cada una,
;    las funciones de la sección 4.5: cantidad-atomos, cuántos átomos
;    hay en l; apariciones-profundas, cuántas veces aparece x en l;
;    aplanada, los átomos de l en una lista plana; y profundidad, 1 para
;    la vacía y para una lista plana, y uno más por cada nivel de
;    sublistas. Para atomo?, la vacía de adentro de una lista es un átomo.
; B. La línea de ensamblado del ejercicio 4-4-17. plegar-linea suma el
;    valor de la estación e a los resultados de sus ramas, juntados con
;    combinar desde 0; los resultados de las ramas se calculan con
;    plegar-linea. Con plegar-linea, en una línea cada una:
;    horas-en-serie, cantidad-estaciones y horas-en-paralelo.
; C. La lista de materiales del ejercicio 4-4-30: agrupada, la tabla que
;    suma las cantidades de los pares con la misma clave, con
;    plegar-derecha y sumada; materias-primas, los productos de la tabla
;    cuya lista de líneas es vacía, en el orden de la tabla, con filtrar
;    y map.
; (aplanada '(1 (2 (3 4)) 5))          ; ⇒ (1 2 3 4 5)
; (horas-en-paralelo bicicleta)        ; ⇒ 9
; (materias-primas fabrica)            ; ⇒ (tabla liston tornillo barniz)

; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 4.5.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Del ejercicio 5-6-18.
; firma: (atomo -> b) (b b -> b) b (lista-de s-expresion) -> b
(define (plegar-profundo hoja combinar inicial l)
  (cond ((null? l) inicial)
        ((atomo? (car l))
         (combinar (hoja (car l))
                   (plegar-profundo hoja combinar inicial (cdr l))))
        (else (combinar (plegar-profundo hoja combinar inicial (car l))
                        (plegar-profundo hoja combinar inicial (cdr l))))))

; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  ...)

; firma: s-expresion (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  ...)

; firma: (lista-de s-expresion) -> (lista-de atomo)
(define (aplanada l)
  ...)

; firma: (lista-de s-expresion) -> natural
(define (profundidad l)
  ...)

; La estación del ejercicio 4-4-17: (estacion nombre horas ramas).
; firma: cadena numero (lista-de estacion) -> estacion
(define (crea-estacion nombre horas ramas)
  (list 'estacion nombre horas ramas))

; firma: estacion -> cadena
(define (estacion-nombre e)
  (cadr e))

; firma: estacion -> numero
(define (estacion-horas e)
  (caddr e))

; firma: estacion -> (lista-de estacion)
(define (estacion-ramas e)
  (cadddr e))

(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))

; firma: (estacion -> numero) (numero numero -> numero) estacion -> numero
(define (plegar-linea valor combinar e)
  ...)

; firma: estacion -> numero
(define (horas-en-serie e)
  ...)

; firma: estacion -> natural
(define (cantidad-estaciones e)
  ...)

; firma: estacion -> numero
(define (horas-en-paralelo e)
  ...)

; La lista de materiales del ejercicio 4-4-30: cada producto, con la
; lista de sus líneas (componente y cantidad); una materia prima tiene
; la lista vacía.
; firma: simbolo numero -> linea
(define (crea-linea componente cantidad)
  (list 'linea componente cantidad))

(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))

; Las tablas de la sección 3.9, y sumada, del ejercicio 4-4-30.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: simbolo numero (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (sumada clave cantidad tabla)
  (sobrescrita clave (+ cantidad (valor-de clave tabla 0)) tabla))

; firma: (lista-de (par-de simbolo numero)) -> (tabla-de simbolo numero)
(define (agrupada pares)
  ...)

; firma: (tabla-de simbolo (lista-de linea)) -> (lista-de simbolo)
(define (materias-primas t)
  ...)
;;; solucion
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 4.5.
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Del ejercicio 5-6-18.
; firma: (atomo -> b) (b b -> b) b (lista-de s-expresion) -> b
(define (plegar-profundo hoja combinar inicial l)
  (cond ((null? l) inicial)
        ((atomo? (car l))
         (combinar (hoja (car l))
                   (plegar-profundo hoja combinar inicial (cdr l))))
        (else (combinar (plegar-profundo hoja combinar inicial (car l))
                        (plegar-profundo hoja combinar inicial (cdr l))))))

; Cada átomo aporta 1.
; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  (plegar-profundo (lambda (a) 1) + 0 l))

; Cada átomo aporta 1 si es x, y 0 si no.
; firma: s-expresion (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (plegar-profundo (lambda (a) (if (equal? a x) 1 0)) + 0 l))

; Cada átomo es una lista de un elemento, y append las pega.
; firma: (lista-de s-expresion) -> (lista-de atomo)
(define (aplanada l)
  (plegar-profundo list append '() l))

; Un átomo no agrega niveles: vale 0. Lo que da el primero está un nivel
; más adentro que el resto: compite, con uno más, contra el resto.
; firma: (lista-de s-expresion) -> natural
(define (profundidad l)
  (plegar-profundo (lambda (a) 0)
                   (lambda (primero resto) (max (+ primero 1) resto))
                   1
                   l))

; firma: cadena numero (lista-de estacion) -> estacion
(define (crea-estacion nombre horas ramas)
  (list 'estacion nombre horas ramas))

; firma: estacion -> cadena
(define (estacion-nombre e)
  (cadr e))

; firma: estacion -> numero
(define (estacion-horas e)
  (caddr e))

; firma: estacion -> (lista-de estacion)
(define (estacion-ramas e)
  (cadddr e))

(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))

; map calcula el resultado de cada rama; plegar-derecha los junta con
; combinar, y el valor de la estación se suma al final.
; firma: (estacion -> numero) (numero numero -> numero) estacion -> numero
(define (plegar-linea valor combinar e)
  (+ (valor e)
     (plegar-derecha combinar
                     0
                     (map (lambda (rama) (plegar-linea valor combinar rama))
                          (estacion-ramas e)))))

; firma: estacion -> numero
(define (horas-en-serie e)
  (plegar-linea estacion-horas + e))

; firma: estacion -> natural
(define (cantidad-estaciones e)
  (plegar-linea (lambda (estacion) 1) + e))

; firma: estacion -> numero
(define (horas-en-paralelo e)
  (plegar-linea estacion-horas max e))

; firma: simbolo numero -> linea
(define (crea-linea componente cantidad)
  (list 'linea componente cantidad))

(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: simbolo numero (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (sumada clave cantidad tabla)
  (sobrescrita clave (+ cantidad (valor-de clave tabla 0)) tabla))

; La recursión de 4-4-30 era un plegado: la tabla vacía para la lista
; vacía, y cada par se suma a la tabla que dejó el resto.
; firma: (lista-de (par-de simbolo numero)) -> (tabla-de simbolo numero)
(define (agrupada pares)
  (plegar-derecha (lambda (par tabla) (sumada (car par) (cdr par) tabla))
                  '()
                  pares))

; Una fila de la tabla es (producto . lineas): queda si no tiene líneas,
; y de las que quedan se toma el producto.
; firma: (tabla-de simbolo (lista-de linea)) -> (lista-de simbolo)
(define (materias-primas t)
  (map car (filtrar (lambda (fila) (null? (cdr fila))) t)))
;;; alternativa plegado-general
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Del ejercicio 5-6-18.
; firma: (atomo -> b) (b b -> b) b (lista-de s-expresion) -> b
(define (plegar-profundo hoja combinar inicial l)
  (cond ((null? l) inicial)
        ((atomo? (car l))
         (combinar (hoja (car l))
                   (plegar-profundo hoja combinar inicial (cdr l))))
        (else (combinar (plegar-profundo hoja combinar inicial (car l))
                        (plegar-profundo hoja combinar inicial (cdr l))))))

; Las cuentas de A, con una sola idea: contar es sumar unos, y aplanar
; es pegar listas de un elemento.
; firma: (lista-de s-expresion) -> natural
(define (cantidad-atomos l)
  (length (aplanada l)))

; firma: s-expresion (lista-de s-expresion) -> natural
(define (apariciones-profundas x l)
  (length (filtrar (lambda (a) (equal? a x)) (aplanada l))))

; firma: (lista-de s-expresion) -> (lista-de atomo)
(define (aplanada l)
  (plegar-profundo list append '() l))

; firma: (lista-de s-expresion) -> natural
(define (profundidad l)
  (plegar-profundo (lambda (a) 0)
                   (lambda (primero resto) (max (+ primero 1) resto))
                   1
                   l))

; firma: cadena numero (lista-de estacion) -> estacion
(define (crea-estacion nombre horas ramas)
  (list 'estacion nombre horas ramas))

; firma: estacion -> cadena
(define (estacion-nombre e)
  (cadr e))

; firma: estacion -> numero
(define (estacion-horas e)
  (caddr e))

; firma: estacion -> (lista-de estacion)
(define (estacion-ramas e)
  (cadddr e))

(define bicicleta
  (crea-estacion
   "armado" 2
   (list (crea-estacion "cuadro" 3
                        (list (crea-estacion "caños" 4 '())
                              (crea-estacion "horquilla" 2 '())))
         (crea-estacion "ruedas" 1
                        (list (crea-estacion "llantas" 3 '())
                              (crea-estacion "rayos" 5 '())
                              (crea-estacion "cubiertas" 1 '())))
         (crea-estacion "manubrio" 1 '()))))

; El plegado general de la línea, como plegar-arbol-nario del ejemplo
; 5-6-plegar-arbol: f recibe la estación y la lista de los resultados
; de sus ramas, y decide todo lo demás.
; firma: (estacion (lista-de b) -> b) estacion -> b
(define (plegar-estaciones f e)
  (f e (map (lambda (rama) (plegar-estaciones f rama))
            (estacion-ramas e))))

; plegar-linea es un caso: suma el valor al plegado de los resultados.
; firma: (estacion -> numero) (numero numero -> numero) estacion -> numero
(define (plegar-linea valor combinar e)
  (plegar-estaciones (lambda (estacion resultados)
                       (+ (valor estacion)
                          (plegar-derecha combinar 0 resultados)))
                     e))

; firma: estacion -> numero
(define (horas-en-serie e)
  (plegar-linea estacion-horas + e))

; firma: estacion -> natural
(define (cantidad-estaciones e)
  (plegar-linea (lambda (estacion) 1) + e))

; firma: estacion -> numero
(define (horas-en-paralelo e)
  (plegar-linea estacion-horas max e))

; firma: simbolo numero -> linea
(define (crea-linea componente cantidad)
  (list 'linea componente cantidad))

(define fabrica
  (list (cons 'mesa (list (crea-linea 'tapa 1)
                          (crea-linea 'pata 4)
                          (crea-linea 'tornillo 8)))
        (cons 'tapa (list (crea-linea 'tabla 3)
                          (crea-linea 'tornillo 6)
                          (crea-linea 'barniz 1/4)))
        (cons 'pata (list (crea-linea 'liston 1)
                          (crea-linea 'tornillo 2)
                          (crea-linea 'barniz 1/20)))
        (cons 'tabla '())
        (cons 'liston '())
        (cons 'tornillo '())
        (cons 'barniz '())))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: simbolo numero (tabla-de simbolo numero) -> (tabla-de simbolo numero)
(define (sumada clave cantidad tabla)
  (sobrescrita clave (+ cantidad (valor-de clave tabla 0)) tabla))

; De la sección 5.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; Por la izquierda: la tabla viaja de par en par, como el parámetro
; sobre de la otra solución de 4-4-30. Las claves quedan en el orden en
; que aparecen por primera vez.
; firma: (lista-de (par-de simbolo numero)) -> (tabla-de simbolo numero)
(define (agrupada pares)
  (plegar-izquierda (lambda (tabla par) (sumada (car par) (cdr par) tabla))
                    '()
                    pares))

; firma: (tabla-de simbolo (lista-de linea)) -> (lista-de simbolo)
(define (materias-primas t)
  (map car (filtrar (lambda (fila) (null? (cdr fila))) t)))
;;; pruebas
(probar "A: cantidad-atomos" (cantidad-atomos '((a b) c (d (e f)))) 6)
(probar "A: cantidad-atomos de la vacía" (cantidad-atomos '()) 0)
(probar "A: cantidad-atomos, la vacía de adentro cuenta" (cantidad-atomos '(a () (b))) 3)
(probar "A: apariciones-profundas"
        (apariciones-profundas 'mate '((mate cocido) (te (mate)) mate))
        3)
(probar "A: apariciones-profundas, ninguna" (apariciones-profundas 'yerba '((mate) te)) 0)
(probar "A: apariciones-profundas de un número" (apariciones-profundas 2 '(1 (2 (2)) 3)) 2)
(probar "A: aplanada" (aplanada '(1 (2 (3 4)) 5)) '(1 2 3 4 5))
(probar "A: aplanada de una muy anidada" (aplanada '(((sol)))) '(sol))
(probar "A: aplanada conserva la vacía de adentro" (aplanada '(sol () mar)) '(sol () mar))
(probar "A: profundidad de la vacía" (profundidad '()) 1)
(probar "A: profundidad de una plana" (profundidad '(a b c)) 1)
(probar "A: profundidad" (profundidad '(a (b (c)) d)) 3)
(probar "A: profundidad, la sublista más honda al final" (profundidad '((a) b ((c)))) 3)
(probar "B: horas-en-serie" (horas-en-serie bicicleta) 22)
(probar "B: cantidad-estaciones" (cantidad-estaciones bicicleta) 9)
(probar "B: horas-en-paralelo" (horas-en-paralelo bicicleta) 9)
(probar "B: un puesto solo"
        (list (horas-en-serie (crea-estacion "corte" 4 '()))
              (cantidad-estaciones (crea-estacion "corte" 4 '()))
              (horas-en-paralelo (crea-estacion "corte" 4 '())))
        '(4 1 4))
(probar "B: plegar-linea cuenta los puestos"
        (plegar-linea (lambda (e) (if (null? (estacion-ramas e)) 1 0)) + bicicleta)
        6)
(probar "B: plegar-linea cuenta los niveles"
        (plegar-linea (lambda (e) 1) max bicicleta)
        3)
(probar "B: plegar-linea pliega las ramas por la derecha"
        (plegar-linea estacion-horas (lambda (r acumulado) (- r acumulado))
                      (crea-estacion "x" 0 (list (crea-estacion "a" 10 '())
                                                 (crea-estacion "b" 4 '())
                                                 (crea-estacion "c" 3 '()))))
        9)
(probar "B: plegar-linea con el valor de cada estación"
        (plegar-linea (lambda (e) (* 10 (estacion-horas e))) +
                      (crea-estacion "x" 1 (list (crea-estacion "a" 2 '()))))
        30)
(probar "C: materias-primas, en orden" (materias-primas fabrica) '(tabla liston tornillo barniz))
(probar "C: materias-primas de la tabla vacía" (materias-primas '()) '())
(probar "C: sin materias primas"
        (materias-primas (list (cons 'mesa (list (crea-linea 'tapa 1)))))
        '())
(probar "C: agrupada suma la misma clave"
        (valor-de 'a (agrupada '((a . 1) (b . 2) (a . 3))) 0)
        4)
(probar "C: agrupada deja una fila por clave"
        (length (agrupada '((a . 1) (b . 2) (a . 3) (b . 1/2) (c . 0))))
        3)
(probar "C: agrupada, otra clave" (valor-de 'b (agrupada '((a . 1) (b . 2) (a . 3) (b . 1/2))) 0) 5/2)
(probar "C: agrupada de la vacía" (agrupada '()) '())
