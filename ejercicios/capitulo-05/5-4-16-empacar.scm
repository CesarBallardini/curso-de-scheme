; fuentes: ST98-Q1-5, ST98-Q1-6, ST98-Q1-7
;;; propuesto
; Una mudanza: los objetos (símbolos) se guardan en contenedores. Un
; contenedor tiene un nombre, una capacidad (cuántos objetos caben) y su
; contenido, la lista de los objetos que ya tiene, el último guardado
; primero. empaque recibe los objetos, una prueba y los contenedores, y
; guarda cada objeto, en orden, en el primer contenedor que la prueba
; acepta; devuelve la lista de dos elementos (sin-ubicar contenedores):
; los objetos que no entraron en ninguno y los contenedores llenos.
; Una prueba es una función de dos argumentos, el objeto y el
; contenedor, que dice si el objeto se puede guardar ahí: su firma,
; simbolo contenedor -> booleano, se abrevia prueba.
; A. con-exceso-de: recibe un natural n y devuelve la prueba que acepta
;    el objeto si, después de guardarlo, el contenedor no pasa su
;    capacidad en más de n objetos.
; B. compatibles-segun: recibe una lista de pares de objetos que no
;    pueden ir juntos, como (lavandina . arroz), y devuelve la prueba que
;    acepta el objeto si ninguno de los que ya están en el contenedor
;    forma con él uno de esos pares, en cualquier orden. Con alguno?.
; C. prueba-conjunta: recibe una lista de pruebas y devuelve la prueba
;    que acepta el objeto si todas las pruebas de la lista lo aceptan.
;    Con todos?.
; D. empaque-sucesivo: como empaque, pero con una lista de pruebas.
;    Empaca con la primera; los objetos que quedan sin ubicar los empaca
;    con la segunda en los contenedores que dejó la primera, y así
;    sigue. Cuando no quedan objetos o no quedan pruebas, devuelve
;    (sin-ubicar contenedores), como empaque.
; E. respeta-la-capacidad?: recibe lo que devuelve empaque y dice si
;    ningún contenedor tiene más objetos que su capacidad.
; ((con-exceso-de 1) 'vasos (crea-contenedor 'chico 2 '(platos tazas)))   ; ⇒ #t
; ((compatibles-segun '((lavandina . arroz))) 'arroz
;  (crea-contenedor 'chico 2 '(lavandina)))                                ; ⇒ #f
; (empaque-sucesivo '(platos vasos) '() contenedores)
; ; ⇒ ((platos vasos) contenedores, sin cambios)

; alguno? y todos?, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; La barrera de los contenedores.
; firma: simbolo natural (lista-de simbolo) -> contenedor
(define (crea-contenedor nombre capacidad contenido)
  (list nombre capacidad contenido))

; firma: contenedor -> simbolo
(define (contenedor-nombre c)
  (car c))

; firma: contenedor -> natural
(define (contenedor-capacidad c)
  (cadr c))

; firma: contenedor -> (lista-de simbolo)
(define (contenedor-contenido c)
  (caddr c))

; El contenedor con un objeto más, guardado adelante.
; firma: simbolo contenedor -> contenedor
(define (con-objeto objeto c)
  (crea-contenedor (contenedor-nombre c)
                   (contenedor-capacidad c)
                   (cons objeto (contenedor-contenido c))))

; La prueba de siempre: hay lugar si todavía no está lleno.
; firma: prueba
(define (dentro-de-la-capacidad? objeto c)
  (< (length (contenedor-contenido c)) (contenedor-capacidad c)))

; Los contenedores con el objeto guardado en el primero que la prueba
; acepta, o #f si ninguno lo acepta.
; firma: simbolo prueba (lista-de contenedor) -> (o-falso (lista-de contenedor))
(define (contenedores-con-el-objeto objeto aceptable? contenedores)
  (cond ((null? contenedores) #f)
        ((aceptable? objeto (car contenedores))
         (cons (con-objeto objeto (car contenedores)) (cdr contenedores)))
        (else
         (let ((resto (contenedores-con-el-objeto objeto aceptable? (cdr contenedores))))
           (and resto (cons (car contenedores) resto))))))

; firma: (lista-de simbolo) prueba (lista-de contenedor) -> empaque
(define (empaque objetos aceptable? contenedores)
  (if (null? objetos)
      (list '() contenedores)
      (let ((guardado (contenedores-con-el-objeto (car objetos) aceptable? contenedores)))
        (if guardado
            (empaque (cdr objetos) aceptable? guardado)
            (let ((resultado (empaque (cdr objetos) aceptable? contenedores)))
              (list (cons (car objetos) (car resultado)) (cadr resultado)))))))

; Datos para probar.
(define contenedores
  (list (crea-contenedor 'chico 2 '())
        (crea-contenedor 'mediano 3 '())
        (crea-contenedor 'grande 4 '(sartenes))))

(define objetos
  '(platos vasos lavandina arroz yerba libros detergente fideos toallas))

(define incompatibles
  '((lavandina . arroz) (lavandina . yerba) (lavandina . vasos) (detergente . fideos)))

; firma: natural -> prueba
(define (con-exceso-de n)
  ...)

; firma: (lista-de (par-de simbolo simbolo)) -> prueba
(define (compatibles-segun pares)
  ...)

; firma: (lista-de prueba) -> prueba
(define (prueba-conjunta pruebas)
  ...)

; firma: (lista-de simbolo) (lista-de prueba) (lista-de contenedor) -> empaque
(define (empaque-sucesivo objetos pruebas contenedores)
  ...)

; firma: empaque -> booleano
(define (respeta-la-capacidad? e)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: simbolo natural (lista-de simbolo) -> contenedor
(define (crea-contenedor nombre capacidad contenido)
  (list nombre capacidad contenido))

; firma: contenedor -> simbolo
(define (contenedor-nombre c)
  (car c))

; firma: contenedor -> natural
(define (contenedor-capacidad c)
  (cadr c))

; firma: contenedor -> (lista-de simbolo)
(define (contenedor-contenido c)
  (caddr c))

; firma: simbolo contenedor -> contenedor
(define (con-objeto objeto c)
  (crea-contenedor (contenedor-nombre c)
                   (contenedor-capacidad c)
                   (cons objeto (contenedor-contenido c))))

; firma: prueba
(define (dentro-de-la-capacidad? objeto c)
  (< (length (contenedor-contenido c)) (contenedor-capacidad c)))

; firma: simbolo prueba (lista-de contenedor) -> (o-falso (lista-de contenedor))
(define (contenedores-con-el-objeto objeto aceptable? contenedores)
  (cond ((null? contenedores) #f)
        ((aceptable? objeto (car contenedores))
         (cons (con-objeto objeto (car contenedores)) (cdr contenedores)))
        (else
         (let ((resto (contenedores-con-el-objeto objeto aceptable? (cdr contenedores))))
           (and resto (cons (car contenedores) resto))))))

; firma: (lista-de simbolo) prueba (lista-de contenedor) -> empaque
(define (empaque objetos aceptable? contenedores)
  (if (null? objetos)
      (list '() contenedores)
      (let ((guardado (contenedores-con-el-objeto (car objetos) aceptable? contenedores)))
        (if guardado
            (empaque (cdr objetos) aceptable? guardado)
            (let ((resultado (empaque (cdr objetos) aceptable? contenedores)))
              (list (cons (car objetos) (car resultado)) (cadr resultado)))))))

; Con el objeto guardado, el contenedor tendría uno más: entra si los
; que ya tiene son menos que la capacidad más n. Con n = 0 es
; dentro-de-la-capacidad?. La prueba recibe el objeto aunque no lo mire:
; empaque la aplica a dos argumentos.
; firma: natural -> prueba
(define (con-exceso-de n)
  (lambda (objeto c)
    (< (length (contenedor-contenido c))
       (+ (contenedor-capacidad c) n))))

; El objeto entra si no hay ningún otro, entre los que ya están, que
; forme con él un par prohibido, en un orden o en el otro.
; firma: (lista-de (par-de simbolo simbolo)) -> prueba
(define (compatibles-segun pares)
  (lambda (objeto c)
    (not (alguno? (lambda (otro)
                    (or (member (cons objeto otro) pares)
                        (member (cons otro objeto) pares)))
                  (contenedor-contenido c)))))

; Todas las pruebas aceptan: la pregunta que se le hace a cada prueba es
; su respuesta para este objeto y este contenedor.
; firma: (lista-de prueba) -> prueba
(define (prueba-conjunta pruebas)
  (lambda (objeto c)
    (todos? (lambda (prueba) (prueba objeto c)) pruebas)))

; Cada vuelta empaca con una prueba y sigue con lo que quedó: los
; objetos sin ubicar y los contenedores ya cargados.
; firma: (lista-de simbolo) (lista-de prueba) (lista-de contenedor) -> empaque
(define (empaque-sucesivo objetos pruebas contenedores)
  (if (or (null? objetos) (null? pruebas))
      (list objetos contenedores)
      (let ((resultado (empaque objetos (car pruebas) contenedores)))
        (empaque-sucesivo (car resultado) (cdr pruebas) (cadr resultado)))))

; Todos los contenedores del empaque tienen a lo sumo su capacidad.
; firma: empaque -> booleano
(define (respeta-la-capacidad? e)
  (todos? (lambda (c)
            (<= (length (contenedor-contenido c)) (contenedor-capacidad c)))
          (cadr e)))
;;; alternativa con-filtrar
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo natural (lista-de simbolo) -> contenedor
(define (crea-contenedor nombre capacidad contenido)
  (list nombre capacidad contenido))

; firma: contenedor -> simbolo
(define (contenedor-nombre c)
  (car c))

; firma: contenedor -> natural
(define (contenedor-capacidad c)
  (cadr c))

; firma: contenedor -> (lista-de simbolo)
(define (contenedor-contenido c)
  (caddr c))

; firma: simbolo contenedor -> contenedor
(define (con-objeto objeto c)
  (crea-contenedor (contenedor-nombre c)
                   (contenedor-capacidad c)
                   (cons objeto (contenedor-contenido c))))

; firma: prueba
(define (dentro-de-la-capacidad? objeto c)
  (< (length (contenedor-contenido c)) (contenedor-capacidad c)))

; firma: simbolo prueba (lista-de contenedor) -> (o-falso (lista-de contenedor))
(define (contenedores-con-el-objeto objeto aceptable? contenedores)
  (cond ((null? contenedores) #f)
        ((aceptable? objeto (car contenedores))
         (cons (con-objeto objeto (car contenedores)) (cdr contenedores)))
        (else
         (let ((resto (contenedores-con-el-objeto objeto aceptable? (cdr contenedores))))
           (and resto (cons (car contenedores) resto))))))

; firma: (lista-de simbolo) prueba (lista-de contenedor) -> empaque
(define (empaque objetos aceptable? contenedores)
  (if (null? objetos)
      (list '() contenedores)
      (let ((guardado (contenedores-con-el-objeto (car objetos) aceptable? contenedores)))
        (if guardado
            (empaque (cdr objetos) aceptable? guardado)
            (let ((resultado (empaque (cdr objetos) aceptable? contenedores)))
              (list (cons (car objetos) (car resultado)) (cadr resultado)))))))

; Con el objeto, el contenedor tendría uno más que ahora.
; firma: natural -> prueba
(define (con-exceso-de n)
  (lambda (objeto c)
    (<= (+ (length (contenedor-contenido c)) 1)
        (+ (contenedor-capacidad c) n))))

; Los que ya están y chocan con el objeto: si no queda ninguno, entra.
; firma: (lista-de (par-de simbolo simbolo)) -> prueba
(define (compatibles-segun pares)
  (lambda (objeto c)
    (null? (filtrar (lambda (otro)
                      (or (member (cons objeto otro) pares)
                          (member (cons otro objeto) pares)))
                    (contenedor-contenido c)))))

; Sin todos?: la conjunción de ninguna prueba acepta siempre, y la de
; una lista es la primera prueba y la conjunción del resto.
; firma: (lista-de prueba) -> prueba
(define (prueba-conjunta pruebas)
  (if (null? pruebas)
      (lambda (objeto c) #t)
      (lambda (objeto c)
        (and ((car pruebas) objeto c)
             ((prueba-conjunta (cdr pruebas)) objeto c)))))

; firma: (lista-de simbolo) (lista-de prueba) (lista-de contenedor) -> empaque
(define (empaque-sucesivo objetos pruebas contenedores)
  (if (or (null? objetos) (null? pruebas))
      (list objetos contenedores)
      (let ((resultado (empaque objetos (car pruebas) contenedores)))
        (empaque-sucesivo (car resultado) (cdr pruebas) (cadr resultado)))))

; Respeta si no hay ningún contenedor excedido.
; firma: empaque -> booleano
(define (respeta-la-capacidad? e)
  (null? (filtrar (lambda (c)
                    (> (length (contenedor-contenido c)) (contenedor-capacidad c)))
                  (cadr e))))
;;; pruebas
(define contenedores
  (list (crea-contenedor 'chico 2 '())
        (crea-contenedor 'mediano 3 '())
        (crea-contenedor 'grande 4 '(sartenes))))

(define objetos
  '(platos vasos lavandina arroz yerba libros detergente fideos toallas))

(define incompatibles
  '((lavandina . arroz) (lavandina . yerba) (lavandina . vasos) (detergente . fideos)))

(define dos-de-dos (crea-contenedor 'chico 2 '(platos tazas)))
(define tres-de-dos (crea-contenedor 'chico 2 '(platos tazas vasos)))

(probar "A: devuelve un procedimiento" (procedure? (con-exceso-de 1)) #t)
(probar "A: uno de más, en un contenedor lleno" ((con-exceso-de 1) 'vasos dos-de-dos) #t)
(probar "A: uno de más, ya con uno de más" ((con-exceso-de 1) 'mate tres-de-dos) #f)
(probar "A: dos de más" ((con-exceso-de 2) 'mate tres-de-dos) #t)
(probar "A: con 0 es dentro-de-la-capacidad?"
        (map (lambda (c) ((con-exceso-de 0) 'mate c))
             (list (crea-contenedor 'a 1 '()) dos-de-dos (crea-contenedor 'b 3 '(x y))))
        '(#t #f #t))
(probar "A: dos pruebas a la vez"
        (let ((justa (con-exceso-de 0)) (holgada (con-exceso-de 3)))
          (list (justa 'mate tres-de-dos) (holgada 'mate tres-de-dos)))
        '(#f #t))
(probar "A: empacar con uno de más"
        (empaque objetos (con-exceso-de 1) contenedores)
        '(() ((chico 2 (lavandina vasos platos))
              (mediano 3 (detergente libros yerba arroz))
              (grande 4 (toallas fideos sartenes)))))
(probar-error "A: la prueba recibe dos argumentos"
              ((con-exceso-de 1) (crea-contenedor 'chico 2 '())))

(probar "B: un par prohibido" ((compatibles-segun incompatibles) 'arroz (crea-contenedor 'c 3 '(platos lavandina))) #f)
(probar "B: el par al revés" ((compatibles-segun incompatibles) 'lavandina (crea-contenedor 'c 3 '(yerba))) #f)
(probar "B: sin pares prohibidos" ((compatibles-segun incompatibles) 'libros (crea-contenedor 'c 3 '(lavandina))) #t)
(probar "B: el contenedor vacío" ((compatibles-segun incompatibles) 'lavandina (crea-contenedor 'c 3 '())) #t)
(probar "B: sin pares, todo entra" ((compatibles-segun '()) 'arroz (crea-contenedor 'c 3 '(lavandina))) #t)
(probar "B: dos pruebas a la vez"
        (let ((estricta (compatibles-segun incompatibles))
              (otra (compatibles-segun '((libros . toallas)))))
          (list (estricta 'arroz (crea-contenedor 'c 3 '(lavandina)))
                (otra 'arroz (crea-contenedor 'c 3 '(lavandina)))
                (otra 'toallas (crea-contenedor 'c 3 '(libros)))))
        '(#f #t #f))
(probar "B: empacar sin mirar la capacidad"
        (empaque objetos (compatibles-segun incompatibles) contenedores)
        '(() ((chico 2 (toallas detergente libros yerba arroz vasos platos))
              (mediano 3 (fideos lavandina))
              (grande 4 (sartenes)))))

(probar "C: las dos pruebas"
        (empaque objetos
                 (prueba-conjunta (list dentro-de-la-capacidad? (compatibles-segun incompatibles)))
                 contenedores)
        '((toallas) ((chico 2 (vasos platos))
                     (mediano 3 (detergente libros lavandina))
                     (grande 4 (fideos yerba arroz sartenes)))))
(probar "C: una sola prueba es esa prueba"
        (map (lambda (c) ((prueba-conjunta (list dentro-de-la-capacidad?)) 'mate c))
             (list dos-de-dos (crea-contenedor 'b 3 '(x y))))
        '(#f #t))
(probar "C: ninguna prueba acepta todo" ((prueba-conjunta '()) 'mate tres-de-dos) #t)
(probar "C: una de las dos rechaza"
        ((prueba-conjunta (list (con-exceso-de 5) (compatibles-segun incompatibles)))
         'arroz
         (crea-contenedor 'c 1 '(lavandina)))
        #f)
(probar "C: las dos aceptan"
        ((prueba-conjunta (list (con-exceso-de 5) (compatibles-segun incompatibles)))
         'arroz
         (crea-contenedor 'c 1 '(platos)))
        #t)

(probar "D: cuatro pruebas, cada una más floja"
        (empaque-sucesivo objetos
                          (list (prueba-conjunta (list dentro-de-la-capacidad? (compatibles-segun incompatibles)))
                                (prueba-conjunta (list (con-exceso-de 1) (compatibles-segun incompatibles)))
                                dentro-de-la-capacidad?
                                (con-exceso-de 1))
                          contenedores)
        '(() ((chico 2 (toallas vasos platos))
              (mediano 3 (detergente libros lavandina))
              (grande 4 (fideos yerba arroz sartenes)))))
(probar "D: sin pruebas, nada cambia"
        (empaque-sucesivo '(platos vasos) '() contenedores)
        (list '(platos vasos) contenedores))
(probar "D: sin objetos" (empaque-sucesivo '() (list dentro-de-la-capacidad?) contenedores) (list '() contenedores))
(probar "D: con una prueba es empaque"
        (empaque-sucesivo objetos (list dentro-de-la-capacidad?) contenedores)
        (empaque objetos dentro-de-la-capacidad? contenedores))
(probar "D: la segunda prueba sigue donde quedó la primera"
        (empaque-sucesivo '(a b c d) (list dentro-de-la-capacidad? (con-exceso-de 1))
                          (list (crea-contenedor 'uno 1 '()) (crea-contenedor 'dos 1 '())))
        '(() ((uno 1 (c a)) (dos 1 (d b)))))

(probar "E: dentro de la capacidad respeta"
        (respeta-la-capacidad? (empaque objetos dentro-de-la-capacidad? contenedores))
        #t)
(probar "E: uno de más no respeta"
        (respeta-la-capacidad? (empaque objetos (con-exceso-de 1) contenedores))
        #f)
(probar "E: sin contenedores" (respeta-la-capacidad? (list '(platos) '())) #t)
(probar "E: justo en la capacidad" (respeta-la-capacidad? (list '() (list dos-de-dos))) #t)
(probar "E: uno pasado" (respeta-la-capacidad? (list '() (list dos-de-dos tres-de-dos))) #f)
;;; clasificar
; Cada fila es una llamada con los datos del bloque. respeta: con
; cualquier dato, si los contenedores empiezan dentro de su capacidad,
; ninguno termina con más objetos que ella. puede pasarse: hay datos con
; los que alguno termina con más. error: con los datos del bloque, la
; llamada da un error.
; opciones: respeta, puede pasarse, error
(empaque objetos dentro-de-la-capacidad? contenedores)            ; ⇒ respeta
; Cada objeto entra solo si el contenedor tiene menos que su capacidad: después de guardarlo tiene, a lo sumo, la capacidad.
(empaque objetos (con-exceso-de 0) contenedores)                  ; ⇒ respeta
; Es la misma prueba que la fila anterior, fabricada.
(empaque objetos (con-exceso-de 2) contenedores)                  ; ⇒ puede pasarse
; Cada contenedor puede terminar con dos objetos más que su capacidad: con los datos del bloque, el chico termina con cuatro.
(empaque objetos (compatibles-segun incompatibles) contenedores)  ; ⇒ puede pasarse
; La prueba solo mira los pares prohibidos, no cuántos hay: con los datos del bloque, el chico termina con siete objetos.
(empaque objetos
         (prueba-conjunta (list (compatibles-segun incompatibles) dentro-de-la-capacidad?))
         contenedores)                                            ; ⇒ respeta
; Las dos pruebas tienen que aceptar, y una de ellas es la de la capacidad: el orden de la lista no importa.
(empaque objetos (prueba-conjunta '()) contenedores)              ; ⇒ puede pasarse
; todos? de la lista vacía es #t: la conjunción de ninguna prueba acepta todo, y el primer contenedor recibe todos los objetos.
(empaque objetos
         (lambda (objeto c)
           (<= (length (contenedor-contenido c)) (contenedor-capacidad c)))
         contenedores)                                            ; ⇒ puede pasarse
; Con <= un contenedor lleno todavía acepta uno más: cada uno puede terminar con uno de más.
(empaque objetos
         (lambda (c)
           (< (length (contenedor-contenido c)) (contenedor-capacidad c)))
         contenedores)                                            ; ⇒ error
; La prueba mira solo el contenedor, y por eso alguien propone sacarle el objeto. Pero empaque aplica la prueba a dos argumentos, el objeto y el contenedor, y una lambda de un parámetro aplicada a dos es un error. Todas las pruebas tienen la misma firma para que cualquiera sirva en lugar de otra, y para combinarlas con prueba-conjunta: compatibles-segun sí mira el objeto.
(empaque objetos con-exceso-de contenedores)                      ; ⇒ error
; con-exceso-de no es una prueba sino la fábrica: recibe un argumento, el exceso, y empaque la aplica a dos.
(empaque objetos (lambda (objeto c) #f) contenedores)             ; ⇒ respeta
; No acepta nada: todos los objetos quedan sin ubicar, y los contenedores, como estaban.
(empaque-sucesivo objetos (list dentro-de-la-capacidad? (con-exceso-de 1)) contenedores)
                                                                  ; ⇒ puede pasarse
; La segunda vuelta deja pasar uno de más en cada contenedor. Que la primera respete no alcanza: el resultado es el de la última que guardó algo.
(empaque-sucesivo objetos
                  (list (con-exceso-de 3) (con-exceso-de 0))
                  contenedores)                                   ; ⇒ puede pasarse
; La primera vuelta ya puede pasar la capacidad; la segunda no guarda nada en un contenedor lleno, pero tampoco saca lo que sobra.
(empaque objetos (prueba-conjunta (list (con-exceso-de 3) (con-exceso-de 0))) contenedores)
                                                                  ; ⇒ respeta
; Las dos tienen que aceptar a la vez: manda la más estricta, que es dentro-de-la-capacidad?.
