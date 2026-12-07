; fuentes: HtDP2e-ej-314, HtDP2e-ej-337
;;; propuesto
; Este ejercicio se trabaja después de la sección 5.4: usa filtrar y
; alguno?, que esa sección presenta. Aquí van ya escritos.
;
; Sin recursión sobre la lista de subcarpetas ni sobre la lista de
; hijos: la recorren map, filtrar o alguno?.
; A. cantidad-archivos: cuántos archivos hay en la carpeta c y en todas
;    las que cuelgan de ella, con map y apply.
; B. aparece-archivo?: ¿hay un archivo llamado nombre en c o en alguna
;    de las que cuelgan de ella?, con alguno?.
; C. nombres-de-archivos-grandes: los nombres de los archivos de c y de
;    las que cuelgan de ella que tienen más de n bytes. Primero los de
;    la carpeta, en su orden, y después los de cada subcarpeta, en el
;    orden de las subcarpetas. Con map, filtrar y apply.
; D. apariciones, del ejercicio 4-4-06: cuántas veces aparece x como
;    valor de un nodo de un árbol n-ario, comparando con equal?.
; (nombres-de-archivos-grandes 3000 musica) ; ⇒ ("zamba.ogg" "la-vieja.ogg")

; De la sección 5.4: los elementos de l que cumplen p, en su orden.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.4: ¿algún elemento de l cumple p?
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; Los archivos y las carpetas del ejemplo 4-4-directorios.
; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> cadena
(define (archivo-nombre a)
  (cadr a))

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

(define musica
  (crea-carpeta "musica"
                (list (crea-carpeta "folklore"
                                    (list (crea-carpeta "chacareras"
                                                        '()
                                                        (list (crea-archivo "la-vieja.ogg" 4100)
                                                              (crea-archivo "letras.txt" 60))))
                                    (list (crea-archivo "zamba.ogg" 3800)))
                      (crea-carpeta "tango"
                                    '()
                                    (list (crea-archivo "milonga.ogg" 2900)
                                          (crea-archivo "letras.txt" 85)))
                      (crea-carpeta "borradores" '() '()))
                (list (crea-archivo "lista.txt" 25))))

; La barrera de los árboles n-arios de la sección 4.4.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: carpeta -> natural
(define (cantidad-archivos c)
  ...)

; firma: cadena carpeta -> booleano
(define (aparece-archivo? nombre c)
  ...)

; firma: natural carpeta -> (lista-de cadena)
(define (nombres-de-archivos-grandes n c)
  ...)

; firma: a (arbol-nario-de a) -> natural
(define (apariciones x a)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> cadena
(define (archivo-nombre a)
  (cadr a))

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

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; Los archivos propios, más la suma de las cantidades de cada
; subcarpeta.
; firma: carpeta -> natural
(define (cantidad-archivos c)
  (+ (length (carpeta-archivos c))
     (apply + (map cantidad-archivos (carpeta-subcarpetas c)))))

; Está entre los archivos propios, o aparece en alguna subcarpeta.
; firma: cadena carpeta -> booleano
(define (aparece-archivo? nombre c)
  (or (alguno? (lambda (a) (string=? (archivo-nombre a) nombre))
               (carpeta-archivos c))
      (alguno? (lambda (s) (aparece-archivo? nombre s))
               (carpeta-subcarpetas c))))

; Los nombres de los archivos propios que pasan n, y después las
; listas de cada subcarpeta, pegadas.
; firma: natural carpeta -> (lista-de cadena)
(define (nombres-de-archivos-grandes n c)
  (append (map archivo-nombre
               (filtrar (lambda (a) (> (archivo-bytes a) n))
                        (carpeta-archivos c)))
          (apply append
                 (map (lambda (s) (nombres-de-archivos-grandes n s))
                      (carpeta-subcarpetas c)))))

; La raíz cuenta 1 si es x, más la suma de las apariciones de cada hijo.
; firma: a (arbol-nario-de a) -> natural
(define (apariciones x a)
  (+ (if (equal? x (nodo-valor a)) 1 0)
     (apply + (map (lambda (h) (apariciones x h)) (nodo-hijos a)))))
;;; alternativa con-todos-los-archivos
; Primero, la lista de todos los archivos del árbol, en el orden del
; enunciado; después, cada pregunta es una pregunta sobre una lista.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> cadena
(define (archivo-nombre a)
  (cadr a))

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

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: carpeta -> (lista-de archivo)
(define (todos-los-archivos c)
  (append (carpeta-archivos c)
          (apply append (map todos-los-archivos (carpeta-subcarpetas c)))))

; firma: carpeta -> natural
(define (cantidad-archivos c)
  (length (todos-los-archivos c)))

; firma: cadena carpeta -> booleano
(define (aparece-archivo? nombre c)
  (alguno? (lambda (a) (string=? (archivo-nombre a) nombre))
           (todos-los-archivos c)))

; firma: natural carpeta -> (lista-de cadena)
(define (nombres-de-archivos-grandes n c)
  (map archivo-nombre
       (filtrar (lambda (a) (> (archivo-bytes a) n))
                (todos-los-archivos c))))

; Lo mismo con los valores del árbol: el preorden, y los que son x.
; firma: (arbol-nario-de a) -> (lista-de a)
(define (preorden-nario a)
  (cons (nodo-valor a)
        (apply append (map preorden-nario (nodo-hijos a)))))

; firma: a (arbol-nario-de a) -> natural
(define (apariciones x a)
  (length (filtrar (lambda (v) (equal? v x)) (preorden-nario a))))
;;; pruebas
(define musica
  (crea-carpeta "musica"
                (list (crea-carpeta "folklore"
                                    (list (crea-carpeta "chacareras"
                                                        '()
                                                        (list (crea-archivo "la-vieja.ogg" 4100)
                                                              (crea-archivo "letras.txt" 60))))
                                    (list (crea-archivo "zamba.ogg" 3800)))
                      (crea-carpeta "tango"
                                    '()
                                    (list (crea-archivo "milonga.ogg" 2900)
                                          (crea-archivo "letras.txt" 85)))
                      (crea-carpeta "borradores" '() '()))
                (list (crea-archivo "lista.txt" 25))))

; El árbol del ejemplo 4-4-directorios.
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

(define vacia (crea-carpeta "vacia" '() '()))

(define cielo
  (crea-nodo 'sol
             (list (crea-nodo 'luna (list (crea-nodo 'sol '())))
                   (crea-nodo 'nube '())
                   (crea-nodo 'sol (list (crea-nodo 'sol '())
                                         (crea-nodo 'luna '()))))))

(probar "A: musica" (cantidad-archivos musica) 6)
(probar "A: una subcarpeta" (cantidad-archivos (car (carpeta-subcarpetas musica))) 3)
(probar "A: el árbol curso" (cantidad-archivos curso) 6)
(probar "A: una carpeta vacía" (cantidad-archivos vacia) 0)
(probar "A: solo subcarpetas vacías"
        (cantidad-archivos (crea-carpeta "x" (list vacia vacia) '())) 0)
(probar "B: en la carpeta de arriba" (aparece-archivo? "lista.txt" musica) #t)
(probar "B: dos niveles abajo" (aparece-archivo? "la-vieja.ogg" musica) #t)
(probar "B: en la última subcarpeta con archivos" (aparece-archivo? "milonga.ogg" musica) #t)
(probar "B: no está" (aparece-archivo? "bolero.ogg" musica) #f)
(probar "B: una carpeta no es un archivo" (aparece-archivo? "tango" musica) #f)
(probar "B: en curso" (aparece-archivo? "arbol.svg" curso) #t)
(probar "B: una carpeta vacía" (aparece-archivo? "lista.txt" vacia) #f)
(probar "C: el ejemplo" (nombres-de-archivos-grandes 3000 musica) '("zamba.ogg" "la-vieja.ogg"))
(probar "C: todos, en orden" (nombres-de-archivos-grandes 0 musica)
        '("lista.txt" "zamba.ogg" "la-vieja.ogg" "letras.txt" "milonga.ogg" "letras.txt"))
(probar "C: más de, no igual" (nombres-de-archivos-grandes 4100 musica) '())
(probar "C: uno solo" (nombres-de-archivos-grandes 4099 musica) '("la-vieja.ogg"))
(probar "C: en curso" (nombres-de-archivos-grandes 200 curso)
        '("cap1.md" "cap2.md" "arbol.svg" "arbol.scm"))
(probar "C: una carpeta vacía" (nombres-de-archivos-grandes 0 vacia) '())
(probar "D: cuatro veces" (apariciones 'sol cielo) 4)
(probar "D: dos veces" (apariciones 'luna cielo) 2)
(probar "D: no aparece" (apariciones 'mar cielo) 0)
(probar "D: una hoja" (apariciones 7 (crea-nodo 7 '())) 1)
(probar "D: con equal?" (apariciones "a" (crea-nodo "a" (list (crea-nodo "b" '()) (crea-nodo "a" '()))))
        2)
