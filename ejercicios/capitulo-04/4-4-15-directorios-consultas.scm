; fuentes: HtDP2e-ej-334, HtDP2e-ej-339, HtDP2e-ej-341
;;; propuesto
; Los registros y el árbol curso del ejemplo 4-4-directorios.
; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> cadena
(define (archivo-nombre a)
  (cadr a))

; firma: archivo -> natural
(define (archivo-bytes a)
  (caddr a))

; firma: a -> booleano
(define (archivo? x)
  (and (pair? x) (eq? (car x) 'archivo)))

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

; firma: a -> booleano
(define (carpeta? x)
  (and (pair? x) (eq? (car x) 'carpeta)))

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

; A. La suma de los bytes de una lista de archivos, y la de todos los
; archivos de una carpeta y de las que cuelgan de ella.
; (bytes-totales curso)  ; ⇒ 2320
; firma: (lista-de archivo) -> natural
(define (bytes-de-archivos la)
  ...)

; firma: carpeta -> natural
(define (bytes-totales c)
  ...)

; firma: (lista-de carpeta) -> natural
(define (bytes-totales-lista lc)
  ...)

; B. Lo mismo, contando además 1 byte por cada carpeta.
; (espacio-ocupado curso)  ; ⇒ 2325
; firma: carpeta -> natural
(define (espacio-ocupado c)
  ...)

; firma: (lista-de carpeta) -> natural
(define (espacio-ocupado-lista lc)
  ...)

; C. ¿Hay en la lista un archivo con ese nombre? ¿Y en la carpeta o en
; alguna de las que cuelgan de ella?
; (aparece-archivo? "arbol.svg" curso)  ; ⇒ #t
; firma: cadena (lista-de archivo) -> booleano
(define (hay-archivo-llamado? nombre la)
  ...)

; firma: cadena carpeta -> booleano
(define (aparece-archivo? nombre c)
  ...)

; firma: cadena (lista-de carpeta) -> booleano
(define (aparece-archivo-lista? nombre lc)
  ...)

; D. Un directorio: nombre, tamaño propio en bytes, si otros usuarios
; lo pueden leer, subdirectorios y archivos.
; firma: cadena natural booleano (lista-de directorio) (lista-de archivo) -> directorio
(define (crea-directorio nombre bytes legible subdirectorios archivos)
  ...)

; firma: directorio -> cadena
(define (directorio-nombre d)
  ...)

; firma: directorio -> natural
(define (directorio-bytes d)
  ...)

; firma: directorio -> booleano
(define (directorio-legible? d)
  ...)

; firma: directorio -> (lista-de directorio)
(define (directorio-subdirectorios d)
  ...)

; firma: directorio -> (lista-de archivo)
(define (directorio-archivos d)
  ...)

; firma: a -> booleano
(define (directorio? x)
  ...)

; Los bytes que ve otro usuario: nada si el directorio no es legible;
; si lo es, su tamaño propio, el de sus archivos y lo que ve de cada
; subdirectorio.
; firma: directorio -> natural
(define (bytes-visibles d)
  ...)

; firma: (lista-de directorio) -> natural
(define (bytes-visibles-lista ld)
  ...)
;;; solucion
; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> cadena
(define (archivo-nombre a)
  (cadr a))

; firma: archivo -> natural
(define (archivo-bytes a)
  (caddr a))

; firma: a -> booleano
(define (archivo? x)
  (and (pair? x) (eq? (car x) 'archivo)))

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

; firma: a -> booleano
(define (carpeta? x)
  (and (pair? x) (eq? (car x) 'carpeta)))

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

; A. Una lista de archivos es una lista común: no hay nada recursivo
; adentro de un archivo.
; firma: (lista-de archivo) -> natural
(define (bytes-de-archivos la)
  (if (null? la)
      0
      (+ (archivo-bytes (car la))
         (bytes-de-archivos (cdr la)))))

; firma: carpeta -> natural
(define (bytes-totales c)
  (+ (bytes-de-archivos (carpeta-archivos c))
     (bytes-totales-lista (carpeta-subcarpetas c))))

; firma: (lista-de carpeta) -> natural
(define (bytes-totales-lista lc)
  (if (null? lc)
      0
      (+ (bytes-totales (car lc))
         (bytes-totales-lista (cdr lc)))))

; B. El 1 de la carpeta va en la función de la carpeta: una vez por
; cada una.
; firma: carpeta -> natural
(define (espacio-ocupado c)
  (+ 1
     (bytes-de-archivos (carpeta-archivos c))
     (espacio-ocupado-lista (carpeta-subcarpetas c))))

; firma: (lista-de carpeta) -> natural
(define (espacio-ocupado-lista lc)
  (if (null? lc)
      0
      (+ (espacio-ocupado (car lc))
         (espacio-ocupado-lista (cdr lc)))))

; C. Tres búsquedas: en una lista de archivos, en una carpeta y en una
; lista de carpetas. or deja de buscar en cuanto encuentra.
; firma: cadena (lista-de archivo) -> booleano
(define (hay-archivo-llamado? nombre la)
  (and (not (null? la))
       (or (string=? nombre (archivo-nombre (car la)))
           (hay-archivo-llamado? nombre (cdr la)))))

; firma: cadena carpeta -> booleano
(define (aparece-archivo? nombre c)
  (or (hay-archivo-llamado? nombre (carpeta-archivos c))
      (aparece-archivo-lista? nombre (carpeta-subcarpetas c))))

; firma: cadena (lista-de carpeta) -> booleano
(define (aparece-archivo-lista? nombre lc)
  (and (not (null? lc))
       (or (aparece-archivo? nombre (car lc))
           (aparece-archivo-lista? nombre (cdr lc)))))

; D. Un registro de la sección 4.1 con cinco campos.
; firma: cadena natural booleano (lista-de directorio) (lista-de archivo) -> directorio
(define (crea-directorio nombre bytes legible subdirectorios archivos)
  (list 'directorio nombre bytes legible subdirectorios archivos))

; firma: directorio -> cadena
(define (directorio-nombre d)
  (list-ref d 1))

; firma: directorio -> natural
(define (directorio-bytes d)
  (list-ref d 2))

; firma: directorio -> booleano
(define (directorio-legible? d)
  (list-ref d 3))

; firma: directorio -> (lista-de directorio)
(define (directorio-subdirectorios d)
  (list-ref d 4))

; firma: directorio -> (lista-de archivo)
(define (directorio-archivos d)
  (list-ref d 5))

; firma: a -> booleano
(define (directorio? x)
  (and (pair? x) (eq? (car x) 'directorio)))

; Un directorio que no es legible no muestra nada, ni lo que cuelga de
; él: la recursión no baja.
; firma: directorio -> natural
(define (bytes-visibles d)
  (if (directorio-legible? d)
      (+ (directorio-bytes d)
         (bytes-de-archivos (directorio-archivos d))
         (bytes-visibles-lista (directorio-subdirectorios d)))
      0))

; firma: (lista-de directorio) -> natural
(define (bytes-visibles-lista ld)
  (if (null? ld)
      0
      (+ (bytes-visibles (car ld))
         (bytes-visibles-lista (cdr ld)))))
;;; alternativa por-composicion
; firma: cadena natural -> archivo
(define (crea-archivo nombre bytes)
  (list 'archivo nombre bytes))

; firma: archivo -> cadena
(define (archivo-nombre a)
  (cadr a))

; firma: archivo -> natural
(define (archivo-bytes a)
  (caddr a))

; firma: a -> booleano
(define (archivo? x)
  (and (pair? x) (eq? (car x) 'archivo)))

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

; firma: a -> booleano
(define (carpeta? x)
  (and (pair? x) (eq? (car x) 'carpeta)))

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

; firma: (lista-de archivo) -> natural
(define (bytes-de-archivos la)
  (if (null? la)
      0
      (+ (archivo-bytes (car la))
         (bytes-de-archivos (cdr la)))))

; firma: carpeta -> natural
(define (bytes-totales c)
  (+ (bytes-de-archivos (carpeta-archivos c))
     (bytes-totales-lista (carpeta-subcarpetas c))))

; firma: (lista-de carpeta) -> natural
(define (bytes-totales-lista lc)
  (if (null? lc)
      0
      (+ (bytes-totales (car lc))
         (bytes-totales-lista (cdr lc)))))

; La carpeta y todas las que cuelgan de ella.
; firma: carpeta -> natural
(define (cantidad-carpetas c)
  (+ 1 (cantidad-carpetas-lista (carpeta-subcarpetas c))))

; firma: (lista-de carpeta) -> natural
(define (cantidad-carpetas-lista lc)
  (if (null? lc)
      0
      (+ (cantidad-carpetas (car lc))
         (cantidad-carpetas-lista (cdr lc)))))

; B como composición: los bytes de los archivos más 1 por carpeta.
; firma: carpeta -> natural
(define (espacio-ocupado c)
  (+ (bytes-totales c) (cantidad-carpetas c)))

; firma: (lista-de carpeta) -> natural
(define (espacio-ocupado-lista lc)
  (+ (bytes-totales-lista lc) (cantidad-carpetas-lista lc)))

; C con if en lugar de and y or.
; firma: cadena (lista-de archivo) -> booleano
(define (hay-archivo-llamado? nombre la)
  (cond ((null? la) #f)
        ((string=? nombre (archivo-nombre (car la))) #t)
        (else (hay-archivo-llamado? nombre (cdr la)))))

; firma: cadena carpeta -> booleano
(define (aparece-archivo? nombre c)
  (if (hay-archivo-llamado? nombre (carpeta-archivos c))
      #t
      (aparece-archivo-lista? nombre (carpeta-subcarpetas c))))

; firma: cadena (lista-de carpeta) -> booleano
(define (aparece-archivo-lista? nombre lc)
  (cond ((null? lc) #f)
        ((aparece-archivo? nombre (car lc)) #t)
        (else (aparece-archivo-lista? nombre (cdr lc)))))

; D con otra representación: una lista etiquetada con los dos campos
; nuevos al final, como si se hubieran agregado a la carpeta.
; firma: cadena natural booleano (lista-de directorio) (lista-de archivo) -> directorio
(define (crea-directorio nombre bytes legible subdirectorios archivos)
  (list 'directorio nombre subdirectorios archivos bytes legible))

; firma: directorio -> cadena
(define (directorio-nombre d)
  (list-ref d 1))

; firma: directorio -> natural
(define (directorio-bytes d)
  (list-ref d 4))

; firma: directorio -> booleano
(define (directorio-legible? d)
  (list-ref d 5))

; firma: directorio -> (lista-de directorio)
(define (directorio-subdirectorios d)
  (list-ref d 2))

; firma: directorio -> (lista-de archivo)
(define (directorio-archivos d)
  (list-ref d 3))

; firma: a -> booleano
(define (directorio? x)
  (and (pair? x) (eq? (car x) 'directorio)))

; firma: directorio -> natural
(define (bytes-visibles d)
  (if (directorio-legible? d)
      (+ (directorio-bytes d)
         (bytes-de-archivos (directorio-archivos d))
         (bytes-visibles-lista (directorio-subdirectorios d)))
      0))

; firma: (lista-de directorio) -> natural
(define (bytes-visibles-lista ld)
  (if (null? ld)
      0
      (+ (bytes-visibles (car ld))
         (bytes-visibles-lista (cdr ld)))))
;;; pruebas
; El árbol curso, armado con el crea-carpeta que esté definido al
; llamarla.
(define (arbol-curso)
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
(define (capitulos) (car (carpeta-subcarpetas (arbol-curso))))
(define (codigo) (cadr (carpeta-subcarpetas (arbol-curso))))
(probar "A: la lista de archivos vacía"
        (bytes-de-archivos '())
        0)
(probar "A: los archivos de capitulos"
        (bytes-de-archivos (carpeta-archivos (capitulos)))
        1650)
(probar "A: el árbol curso"
        (bytes-totales (arbol-curso))
        2320)
(probar "A: la carpeta capitulos"
        (bytes-totales (capitulos))
        1990)
(probar "A: una carpeta vacía"
        (bytes-totales (crea-carpeta "vacia" '() '()))
        0)
(probar "A: la lista de las subcarpetas de curso"
        (bytes-totales-lista (carpeta-subcarpetas (arbol-curso)))
        2200)
(probar "B: el árbol curso, con sus cinco carpetas"
        (espacio-ocupado (arbol-curso))
        2325)
(probar "B: una carpeta vacía ocupa 1"
        (espacio-ocupado (crea-carpeta "vacia" '() '()))
        1)
(probar "B: la carpeta codigo, con pruebas adentro"
        (espacio-ocupado (codigo))
        212)
(probar "B: la lista vacía de carpetas"
        (espacio-ocupado-lista '())
        0)
(probar "C: un archivo de la raíz"
        (aparece-archivo? "notas.txt" (arbol-curso))
        #t)
(probar "C: un archivo dos niveles abajo"
        (aparece-archivo? "arbol.svg" (arbol-curso))
        #t)
(probar "C: el nombre de una carpeta no es el de un archivo"
        (aparece-archivo? "figuras" (arbol-curso))
        #f)
(probar "C: un archivo que no está"
        (aparece-archivo? "cap3.md" (arbol-curso))
        #f)
(probar "C: arbol.scm no está en capitulos"
        (aparece-archivo? "arbol.scm" (capitulos))
        #f)
(probar "C: en una lista de archivos"
        (hay-archivo-llamado? "cap2.md" (carpeta-archivos (capitulos)))
        #t)
(probar "C: en la lista vacía de carpetas"
        (aparece-archivo-lista? "notas.txt" '())
        #f)
(define (casa)
  (crea-directorio
   "casa" 4 #t
   (list (crea-directorio
          "fotos" 4 #t
          (list (crea-directorio "privadas" 4 #f '() (list (crea-archivo "playa.jpg" 800))))
          (list (crea-archivo "perro.jpg" 500)))
         (crea-directorio "claves" 4 #f '() (list (crea-archivo "banco.txt" 30))))
   (list (crea-archivo "leeme.txt" 60))))
(probar "D: los selectores"
        (list (directorio-nombre (casa))
              (directorio-bytes (casa))
              (directorio-legible? (casa))
              (length (directorio-subdirectorios (casa)))
              (archivo-nombre (car (directorio-archivos (casa)))))
        '("casa" 4 #t 2 "leeme.txt"))
(probar "D: un directorio cerrado"
        (directorio-legible? (cadr (directorio-subdirectorios (casa))))
        #f)
(probar "D: el predicado"
        (list (directorio? (casa)) (directorio? (crea-archivo "x" 1)) (directorio? '()))
        '(#t #f #f))
(probar "D: lo que ve otro usuario de casa"
        (bytes-visibles (casa))
        568)
(probar "D: un directorio cerrado no muestra nada"
        (bytes-visibles (crea-directorio "claves" 4 #f '() (list (crea-archivo "banco.txt" 30))))
        0)
(probar "D: un directorio abierto y vacío muestra su tamaño"
        (bytes-visibles (crea-directorio "x" 2 #t '() '()))
        2)
(probar "D: la lista vacía de directorios"
        (bytes-visibles-lista '())
        0)
(define (crea-carpeta nombre subcarpetas archivos)
  (list 'carpeta nombre archivos subcarpetas))
(define (carpeta-subcarpetas c)
  (cadddr c))
(define (carpeta-archivos c)
  (caddr c))
(probar "con otra representación: la carpeta se escribe distinto"
        (crea-carpeta "x" '() (list (crea-archivo "a" 1)))
        '(carpeta "x" ((archivo "a" 1)) ()))
(probar "con otra representación: A con el árbol curso"
        (bytes-totales (arbol-curso))
        2320)
(probar "con otra representación: B con el árbol curso"
        (espacio-ocupado (arbol-curso))
        2325)
(probar "con otra representación: C con el árbol curso"
        (list (aparece-archivo? "arbol.svg" (arbol-curso))
              (aparece-archivo? "figuras" (arbol-curso)))
        '(#t #f))
