; fuentes: ML-6.150, WFM-ej-plegar-arbol, WFM-ej-instancias-plegar-arbol
;;; propuesto
; Una biblioteca de funciones de orden superior para los árboles
; n-arios de la sección 4.4. Sin recursión sobre la lista de hijos: la
; recorren map o un plegado.
; A. arbol-mapeo: el árbol de la misma forma, con f aplicada a cada valor.
; B. plegar-arbol-nario: f recibe el valor del nodo y la lista de los
;    resultados de plegar cada hijo.
; C. plegar-preorden: plegar-izquierda sobre los valores del árbol en
;    preorden (el nodo, después sus hijos de izquierda a derecha), sin
;    armar la lista de los valores. f recibe lo acumulado y el valor.
; D. plegar-postorden: lo mismo en postorden (los hijos, después el nodo).
; E. Con la biblioteca, sin recursión, para el árbol de carpetas:
;    bytes-totales, los bytes de todos los archivos; nombres-en-postorden,
;    los nombres de las carpetas en postorden; y arbol-de-nombres, el
;    árbol de la misma forma con el nombre de cada carpeta.
; (plegar-preorden (lambda (acumulado x) (cons x acumulado)) '() numeros)
; ; ⇒ (7 6 8 2 4 1 3 5)
; (bytes-totales carpetas)          ; ⇒ 2320

; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; El árbol n-ario de la sección 4.4.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

; Las carpetas del ejemplo 4-4-directorios.
; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> natural
(define (archivo-bytes a)
  (caddr a))

; firma: cadena (lista-de carpeta) (lista-de archivo) -> carpeta
(define (crea-carpeta nombre subcarpetas archivos)
  (list 'carpeta nombre subcarpetas archivos))

; firma: carpeta -> cadena
(define (carpeta-nombre c)
  (cadr c))

; firma: carpeta -> (lista-de carpeta)
(define (carpeta-subcarpetas c)
  (caddr c))

; firma: carpeta -> (lista-de archivo)
(define (carpeta-archivos c)
  (cadddr c))

(define curso
  (crea-carpeta "curso"
                (list (crea-carpeta "capitulos"
                                    (list (crea-carpeta "figuras"
                                                        '()
                                                        (list (crea-archivo "arbol.svg" 300)
                                                              (crea-archivo "notas.txt" 40))))
                                    (list (crea-archivo "cap1.md" 900)
                                          (crea-archivo "cap2.md" 750)))
                      (crea-carpeta "codigo"
                                    (list (crea-carpeta "pruebas" '() '()))
                                    (list (crea-archivo "arbol.scm" 210))))
                (list (crea-archivo "notas.txt" 120))))

; La carpeta como árbol n-ario: el valor de cada nodo es el par
; (nombre . archivos), y sus hijos, las subcarpetas.
; firma: carpeta -> (arbol-nario-de (par-de cadena (lista-de archivo)))
(define (arbol-de-carpetas c)
  (crea-nodo (cons (carpeta-nombre c) (carpeta-archivos c))
             (map arbol-de-carpetas (carpeta-subcarpetas c))))

(define carpetas (arbol-de-carpetas curso))

; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  ...)

; firma: (a (lista-de b) -> b) (arbol-nario-de a) -> b
(define (plegar-arbol-nario f a)
  ...)

; firma: (b a -> b) b (arbol-nario-de a) -> b
(define (plegar-preorden f inicial a)
  ...)

; firma: (b a -> b) b (arbol-nario-de a) -> b
(define (plegar-postorden f inicial a)
  ...)

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> natural
(define (bytes-totales a)
  ...)

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> (lista-de cadena)
(define (nombres-en-postorden a)
  ...)

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> (arbol-nario-de cadena)
(define (arbol-de-nombres a)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> natural
(define (archivo-bytes a)
  (caddr a))

; firma: cadena (lista-de carpeta) (lista-de archivo) -> carpeta
(define (crea-carpeta nombre subcarpetas archivos)
  (list 'carpeta nombre subcarpetas archivos))

; firma: carpeta -> cadena
(define (carpeta-nombre c)
  (cadr c))

; firma: carpeta -> (lista-de carpeta)
(define (carpeta-subcarpetas c)
  (caddr c))

; firma: carpeta -> (lista-de archivo)
(define (carpeta-archivos c)
  (cadddr c))

(define curso
  (crea-carpeta "curso"
                (list (crea-carpeta "capitulos"
                                    (list (crea-carpeta "figuras"
                                                        '()
                                                        (list (crea-archivo "arbol.svg" 300)
                                                              (crea-archivo "notas.txt" 40))))
                                    (list (crea-archivo "cap1.md" 900)
                                          (crea-archivo "cap2.md" 750)))
                      (crea-carpeta "codigo"
                                    (list (crea-carpeta "pruebas" '() '()))
                                    (list (crea-archivo "arbol.scm" 210))))
                (list (crea-archivo "notas.txt" 120))))

; firma: carpeta -> (arbol-nario-de (par-de cadena (lista-de archivo)))
(define (arbol-de-carpetas c)
  (crea-nodo (cons (carpeta-nombre c) (carpeta-archivos c))
             (map arbol-de-carpetas (carpeta-subcarpetas c))))

(define carpetas (arbol-de-carpetas curso))

; La del ejercicio 5-2-01.
; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  (crea-nodo (f (nodo-valor a))
             (map (lambda (hijo) (arbol-mapeo f hijo))
                  (nodo-hijos a))))

; La del ejemplo 5-6-plegar-arbol.
; firma: (a (lista-de b) -> b) (arbol-nario-de a) -> b
(define (plegar-arbol-nario f a)
  (f (nodo-valor a)
     (map (lambda (hijo) (plegar-arbol-nario f hijo))
          (nodo-hijos a))))

; Primero el nodo: su valor se junta con lo acumulado. Después cada hijo,
; de izquierda a derecha, recibe lo que dejó el anterior: un plegado por
; la izquierda sobre los hijos, que pliega cada uno en preorden.
; firma: (b a -> b) b (arbol-nario-de a) -> b
(define (plegar-preorden f inicial a)
  (plegar-izquierda (lambda (acumulado hijo) (plegar-preorden f acumulado hijo))
                    (f inicial (nodo-valor a))
                    (nodo-hijos a)))

; Primero los hijos, con lo acumulado hasta aquí; al final, el nodo.
; firma: (b a -> b) b (arbol-nario-de a) -> b
(define (plegar-postorden f inicial a)
  (f (plegar-izquierda (lambda (acumulado hijo) (plegar-postorden f acumulado hijo))
                       inicial
                       (nodo-hijos a))
     (nodo-valor a)))

; Los bytes de los archivos del nodo, más los totales de los hijos.
; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> natural
(define (bytes-totales a)
  (plegar-arbol-nario (lambda (valor totales)
                        (+ (plegar-derecha + 0 (map archivo-bytes (cdr valor)))
                           (plegar-derecha + 0 totales)))
                      a))

; Por la izquierda, cons deja la lista al revés: se acumula al revés y
; se da vuelta al final.
; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> (lista-de cadena)
(define (nombres-en-postorden a)
  (reverse (plegar-postorden (lambda (acumulado valor) (cons (car valor) acumulado))
                             '()
                             a)))

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> (arbol-nario-de cadena)
(define (arbol-de-nombres a)
  (arbol-mapeo car a))
;;; alternativa todo-con-plegar-arbol-nario
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> natural
(define (archivo-bytes a)
  (caddr a))

; firma: cadena (lista-de carpeta) (lista-de archivo) -> carpeta
(define (crea-carpeta nombre subcarpetas archivos)
  (list 'carpeta nombre subcarpetas archivos))

; firma: carpeta -> cadena
(define (carpeta-nombre c)
  (cadr c))

; firma: carpeta -> (lista-de carpeta)
(define (carpeta-subcarpetas c)
  (caddr c))

; firma: carpeta -> (lista-de archivo)
(define (carpeta-archivos c)
  (cadddr c))

(define curso
  (crea-carpeta "curso"
                (list (crea-carpeta "capitulos"
                                    (list (crea-carpeta "figuras"
                                                        '()
                                                        (list (crea-archivo "arbol.svg" 300)
                                                              (crea-archivo "notas.txt" 40))))
                                    (list (crea-archivo "cap1.md" 900)
                                          (crea-archivo "cap2.md" 750)))
                      (crea-carpeta "codigo"
                                    (list (crea-carpeta "pruebas" '() '()))
                                    (list (crea-archivo "arbol.scm" 210))))
                (list (crea-archivo "notas.txt" 120))))

; firma: carpeta -> (arbol-nario-de (par-de cadena (lista-de archivo)))
(define (arbol-de-carpetas c)
  (crea-nodo (cons (carpeta-nombre c) (carpeta-archivos c))
             (map arbol-de-carpetas (carpeta-subcarpetas c))))

(define carpetas (arbol-de-carpetas curso))

; El plegado es la única función que recorre el árbol.
; firma: (a (lista-de b) -> b) (arbol-nario-de a) -> b
(define (plegar-arbol-nario f a)
  (f (nodo-valor a)
     (map (lambda (hijo) (plegar-arbol-nario f hijo))
          (nodo-hijos a))))

; El map es un plegado que rearma cada nodo con el valor cambiado.
; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  (plegar-arbol-nario (lambda (valor hijos) (crea-nodo (f valor) hijos)) a))

; Los recorridos, como listas: el nodo delante de los de sus hijos, o
; detrás.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden a)
  (plegar-arbol-nario (lambda (valor listas) (cons valor (plegar-derecha append '() listas))) a))

; firma: (arbol-nario-de a) -> (lista-de a)
(define (postorden a)
  (plegar-arbol-nario (lambda (valor listas) (append (plegar-derecha append '() listas) (list valor))) a))

; Las acumulaciones pliegan esas listas por la izquierda.
; firma: (b a -> b) b (arbol-nario-de a) -> b
(define (plegar-preorden f inicial a)
  (plegar-izquierda f inicial (preorden a)))

; firma: (b a -> b) b (arbol-nario-de a) -> b
(define (plegar-postorden f inicial a)
  (plegar-izquierda f inicial (postorden a)))

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> natural
(define (bytes-totales a)
  (plegar-preorden (lambda (total valor)
                     (plegar-izquierda (lambda (t archivo) (+ t (archivo-bytes archivo)))
                                       total
                                       (cdr valor)))
                   0
                   a))

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> (lista-de cadena)
(define (nombres-en-postorden a)
  (map car (postorden a)))

; firma: (arbol-nario-de (par-de cadena (lista-de archivo))) -> (arbol-nario-de cadena)
(define (arbol-de-nombres a)
  (arbol-mapeo car a))
;;; pruebas
(probar "A: los cuadrados"
        (arbol-mapeo (lambda (x) (* x x)) (crea-nodo 2 (list (crea-nodo 3 '()) (crea-nodo -1 '()))))
        '(4 (9) (1)))
(probar "A: una hoja sola" (arbol-mapeo - (crea-nodo 9 '())) '(-9))
(probar "A: la misma forma" (arbol-mapeo (lambda (x) 0) numeros) '(0 (0 (0) (0) (0)) (0) (0 (0))))
(probar "B: la cantidad de nodos"
        (plegar-arbol-nario (lambda (v rs) (+ 1 (plegar-derecha + 0 rs))) numeros)
        8)
(probar "B: la suma"
        (plegar-arbol-nario (lambda (v rs) (+ v (plegar-derecha + 0 rs))) numeros)
        36)
(probar "B: f recibe la lista de resultados"
        (plegar-arbol-nario (lambda (v rs) (cons v rs)) numeros)
        numeros)
(probar "B: una hoja recibe la lista vacía"
        (plegar-arbol-nario (lambda (v rs) (list v rs)) (crea-nodo 'h '()))
        '(h ()))
(probar "C: el preorden, al revés"
        (plegar-preorden (lambda (acumulado x) (cons x acumulado)) '() numeros)
        '(7 6 8 2 4 1 3 5))
(probar "C: list muestra el orden de los argumentos"
        (plegar-preorden list 'inicio (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()))))
        '(((inicio 1) 2) 3))
(probar "C: la resta desde 100" (plegar-preorden - 100 numeros) 64)
(probar "C: una hoja sola" (plegar-preorden + 0 (crea-nodo 9 '())) 9)
(probar "D: el postorden, al revés"
        (plegar-postorden (lambda (acumulado x) (cons x acumulado)) '() numeros)
        '(5 6 7 8 3 2 4 1))
(probar "D: list muestra el orden de los argumentos"
        (plegar-postorden list 'inicio (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()))))
        '(((inicio 2) 3) 1))
(probar "D: una hoja sola" (plegar-postorden * 1 (crea-nodo 9 '())) 9)
(probar "E: bytes-totales" (bytes-totales carpetas) 2320)
(probar "E: bytes de una carpeta vacía"
        (bytes-totales (arbol-de-carpetas (crea-carpeta "vacia" '() '())))
        0)
(probar "E: nombres-en-postorden"
        (nombres-en-postorden carpetas)
        '("figuras" "capitulos" "pruebas" "codigo" "curso"))
(probar "E: arbol-de-nombres"
        (arbol-de-nombres carpetas)
        '("curso" ("capitulos" ("figuras")) ("codigo" ("pruebas"))))
