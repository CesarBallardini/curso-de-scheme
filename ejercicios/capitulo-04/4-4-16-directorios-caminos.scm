; fuentes: HtDP2e-ej-342, HtDP2e-ej-343, HtDP2e-ej-344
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

; Ya escritas: ¿hay en la lista un archivo con ese nombre? (4-4-15); cada
; camino con v adelante (4-4-caminos); el último de una lista no vacía
; (3-2-10).
; firma: cadena (lista-de archivo) -> booleano
(define (hay-archivo-llamado? nombre la)
  (and (not (null? la))
       (or (string=? nombre (archivo-nombre (car la)))
           (hay-archivo-llamado? nombre (cdr la)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (con-raiz-adelante v caminos)
  (if (null? caminos)
      '()
      (cons (cons v (car caminos))
            (con-raiz-adelante v (cdr caminos)))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; Un camino es la lista de los nombres de las carpetas desde la raíz,
; terminada en el nombre del archivo. Los archivos de una carpeta van
; antes que los de sus subcarpetas, y las subcarpetas, de izquierda a
; derecha.

; A. El camino hasta el primer archivo llamado nombre, o #f.
; (camino-a-archivo "arbol.scm" curso)  ; ⇒ ("curso" "codigo" "arbol.scm")
; firma: cadena carpeta -> (lista-de cadena) o #f
(define (camino-a-archivo nombre c)
  ...)

; firma: cadena (lista-de carpeta) -> (lista-de cadena) o #f
(define (camino-a-archivo-lista nombre lc)
  ...)

; B. Los caminos a todos los archivos.
; (caminos-de-archivos (list (crea-archivo "a" 1) (crea-archivo "b" 2)))  ; ⇒ (("a") ("b"))
; firma: (lista-de archivo) -> (lista-de (lista-de cadena))
(define (caminos-de-archivos la)
  ...)

; firma: carpeta -> (lista-de (lista-de cadena))
(define (caminos-a-archivos c)
  ...)

; firma: (lista-de carpeta) -> (lista-de (lista-de cadena))
(define (caminos-a-archivos-lista lc)
  ...)

; C. Todos los caminos a los archivos llamados nombre, con B.
; firma: cadena (lista-de (lista-de cadena)) -> (lista-de (lista-de cadena))
(define (caminos-que-terminan-en nombre caminos)
  ...)

; firma: cadena carpeta -> (lista-de (lista-de cadena))
(define (todos-los-caminos-a nombre c)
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

; firma: cadena (lista-de archivo) -> booleano
(define (hay-archivo-llamado? nombre la)
  (and (not (null? la))
       (or (string=? nombre (archivo-nombre (car la)))
           (hay-archivo-llamado? nombre (cdr la)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (con-raiz-adelante v caminos)
  (if (null? caminos)
      '()
      (cons (cons v (car caminos))
            (con-raiz-adelante v (cdr caminos)))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; A. Si el archivo está en la carpeta, el camino es su nombre y el del
; archivo. Si no, se busca en las subcarpetas, y lo que vuelva lleva el
; nombre de la carpeta adelante.
; firma: cadena carpeta -> (lista-de cadena) o #f
(define (camino-a-archivo nombre c)
  (if (hay-archivo-llamado? nombre (carpeta-archivos c))
      (list (carpeta-nombre c) nombre)
      (let ((resto (camino-a-archivo-lista nombre (carpeta-subcarpetas c))))
        (if resto
            (cons (carpeta-nombre c) resto)
            #f))))

; #f es «no está», así que or devuelve el primer camino que encuentra.
; firma: cadena (lista-de carpeta) -> (lista-de cadena) o #f
(define (camino-a-archivo-lista nombre lc)
  (and (not (null? lc))
       (or (camino-a-archivo nombre (car lc))
           (camino-a-archivo-lista nombre (cdr lc)))))

; B. Desde su carpeta, el camino de un archivo es solo su nombre.
; firma: (lista-de archivo) -> (lista-de (lista-de cadena))
(define (caminos-de-archivos la)
  (if (null? la)
      '()
      (cons (list (archivo-nombre (car la)))
            (caminos-de-archivos (cdr la)))))

; firma: carpeta -> (lista-de (lista-de cadena))
(define (caminos-a-archivos c)
  (con-raiz-adelante (carpeta-nombre c)
                     (append (caminos-de-archivos (carpeta-archivos c))
                             (caminos-a-archivos-lista (carpeta-subcarpetas c)))))

; firma: (lista-de carpeta) -> (lista-de (lista-de cadena))
(define (caminos-a-archivos-lista lc)
  (if (null? lc)
      '()
      (append (caminos-a-archivos (car lc))
              (caminos-a-archivos-lista (cdr lc)))))

; C. Un filtro sobre la lista de caminos: un camino lleva al archivo si
; su último nombre es nombre.
; firma: cadena (lista-de (lista-de cadena)) -> (lista-de (lista-de cadena))
(define (caminos-que-terminan-en nombre caminos)
  (cond ((null? caminos) '())
        ((string=? nombre (ultimo (car caminos)))
         (cons (car caminos)
               (caminos-que-terminan-en nombre (cdr caminos))))
        (else (caminos-que-terminan-en nombre (cdr caminos)))))

; firma: cadena carpeta -> (lista-de (lista-de cadena))
(define (todos-los-caminos-a nombre c)
  (caminos-que-terminan-en nombre (caminos-a-archivos c)))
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

; firma: cadena (lista-de archivo) -> booleano
(define (hay-archivo-llamado? nombre la)
  (and (not (null? la))
       (or (string=? nombre (archivo-nombre (car la)))
           (hay-archivo-llamado? nombre (cdr la)))))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (con-raiz-adelante v caminos)
  (if (null? caminos)
      '()
      (cons (cons v (car caminos))
            (con-raiz-adelante v (cdr caminos)))))

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de archivo) -> (lista-de (lista-de cadena))
(define (caminos-de-archivos la)
  (if (null? la)
      '()
      (cons (list (archivo-nombre (car la)))
            (caminos-de-archivos (cdr la)))))

; firma: carpeta -> (lista-de (lista-de cadena))
(define (caminos-a-archivos c)
  (con-raiz-adelante (carpeta-nombre c)
                     (append (caminos-de-archivos (carpeta-archivos c))
                             (caminos-a-archivos-lista (carpeta-subcarpetas c)))))

; firma: (lista-de carpeta) -> (lista-de (lista-de cadena))
(define (caminos-a-archivos-lista lc)
  (if (null? lc)
      '()
      (append (caminos-a-archivos (car lc))
              (caminos-a-archivos-lista (cdr lc)))))

; C directa, sin pasar por B: los caminos de los archivos de la carpeta
; que se llaman nombre, y los de las subcarpetas.
; firma: cadena (lista-de archivo) -> (lista-de (lista-de cadena))
(define (caminos-de-archivos-llamados nombre la)
  (cond ((null? la) '())
        ((string=? nombre (archivo-nombre (car la)))
         (cons (list nombre)
               (caminos-de-archivos-llamados nombre (cdr la))))
        (else (caminos-de-archivos-llamados nombre (cdr la)))))

; firma: cadena carpeta -> (lista-de (lista-de cadena))
(define (todos-los-caminos-a nombre c)
  (con-raiz-adelante (carpeta-nombre c)
                     (append (caminos-de-archivos-llamados nombre (carpeta-archivos c))
                             (todos-los-caminos-a-lista nombre (carpeta-subcarpetas c)))))

; firma: cadena (lista-de carpeta) -> (lista-de (lista-de cadena))
(define (todos-los-caminos-a-lista nombre lc)
  (if (null? lc)
      '()
      (append (todos-los-caminos-a nombre (car lc))
              (todos-los-caminos-a-lista nombre (cdr lc)))))

; firma: cadena (lista-de (lista-de cadena)) -> (lista-de (lista-de cadena))
(define (caminos-que-terminan-en nombre caminos)
  (cond ((null? caminos) '())
        ((string=? nombre (ultimo (car caminos)))
         (cons (car caminos)
               (caminos-que-terminan-en nombre (cdr caminos))))
        (else (caminos-que-terminan-en nombre (cdr caminos)))))

; A por composición: el primero de todos los caminos, si hay alguno.
; firma: cadena carpeta -> (lista-de cadena) o #f
(define (camino-a-archivo nombre c)
  (let ((todos (todos-los-caminos-a nombre c)))
    (if (null? todos)
        #f
        (car todos))))

; firma: cadena (lista-de carpeta) -> (lista-de cadena) o #f
(define (camino-a-archivo-lista nombre lc)
  (let ((todos (todos-los-caminos-a-lista nombre lc)))
    (if (null? todos)
        #f
        (car todos))))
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
(probar "A: un archivo dos carpetas abajo"
        (camino-a-archivo "arbol.svg" (arbol-curso))
        '("curso" "capitulos" "figuras" "arbol.svg"))
(probar "A: un archivo de la raíz"
        (camino-a-archivo "notas.txt" (arbol-curso))
        '("curso" "notas.txt"))
(probar "A: un archivo de la segunda subcarpeta"
        (camino-a-archivo "arbol.scm" (arbol-curso))
        '("curso" "codigo" "arbol.scm"))
(probar "A: el nombre de una carpeta no es un archivo"
        (camino-a-archivo "figuras" (arbol-curso))
        #f)
(probar "A: un archivo que no está"
        (camino-a-archivo "cap3.md" (arbol-curso))
        #f)
(probar "A: en una carpeta vacía"
        (camino-a-archivo "a" (crea-carpeta "vacia" '() '()))
        #f)
(probar "A: el repetido más a la izquierda, entre subcarpetas"
        (camino-a-archivo "x"
                          (crea-carpeta "r"
                                        (list (crea-carpeta "s" '() '())
                                              (crea-carpeta "t" '() (list (crea-archivo "x" 1)))
                                              (crea-carpeta "u" '() (list (crea-archivo "x" 2))))
                                        '()))
        '("r" "t" "x"))
(probar "A: en la lista vacía de carpetas"
        (camino-a-archivo-lista "a" '())
        #f)
(probar "B: los caminos de una lista de archivos"
        (caminos-de-archivos (list (crea-archivo "a" 1) (crea-archivo "b" 2)))
        '(("a") ("b")))
(probar "B: los caminos de la lista vacía de archivos"
        (caminos-de-archivos '())
        '())
(probar "B: el árbol curso"
        (caminos-a-archivos (arbol-curso))
        '(("curso" "notas.txt")
          ("curso" "capitulos" "cap1.md")
          ("curso" "capitulos" "cap2.md")
          ("curso" "capitulos" "figuras" "arbol.svg")
          ("curso" "capitulos" "figuras" "notas.txt")
          ("curso" "codigo" "arbol.scm")))
(probar "B: una carpeta vacía no tiene caminos"
        (caminos-a-archivos (crea-carpeta "vacia" '() '()))
        '())
(probar "B: tantos caminos como archivos"
        (length (caminos-a-archivos (arbol-curso)))
        6)
(probar "B: la lista de las subcarpetas de codigo"
        (caminos-a-archivos-lista (carpeta-subcarpetas (cadr (carpeta-subcarpetas (arbol-curso)))))
        '())
(probar "C: filtrar caminos por el último nombre"
        (caminos-que-terminan-en "b" '(("r" "b") ("r" "s" "a") ("b")))
        '(("r" "b") ("b")))
(probar "C: las dos apariciones de notas.txt"
        (todos-los-caminos-a "notas.txt" (arbol-curso))
        '(("curso" "notas.txt") ("curso" "capitulos" "figuras" "notas.txt")))
(probar "C: un archivo que aparece una vez"
        (todos-los-caminos-a "cap2.md" (arbol-curso))
        '(("curso" "capitulos" "cap2.md")))
(probar "C: un archivo que no está"
        (todos-los-caminos-a "cap3.md" (arbol-curso))
        '())
(define (crea-carpeta nombre subcarpetas archivos)
  (list 'carpeta nombre archivos subcarpetas))
(define (carpeta-subcarpetas c)
  (cadddr c))
(define (carpeta-archivos c)
  (caddr c))
(probar "con otra representación: la carpeta se escribe distinto"
        (crea-carpeta "x" '() (list (crea-archivo "a" 1)))
        '(carpeta "x" ((archivo "a" 1)) ()))
(probar "con otra representación: A"
        (camino-a-archivo "arbol.svg" (arbol-curso))
        '("curso" "capitulos" "figuras" "arbol.svg"))
(probar "con otra representación: B"
        (length (caminos-a-archivos (arbol-curso)))
        6)
(probar "con otra representación: C"
        (todos-los-caminos-a "notas.txt" (arbol-curso))
        '(("curso" "notas.txt") ("curso" "capitulos" "figuras" "notas.txt")))
