; fuentes: HtDP2e-ej-335, HtDP2e-ej-336, HtDP2e-ej-329, HtDP2e-ej-338, HtDP2e-ej-340
; Un árbol de directorios: una carpeta tiene un nombre, una lista de
; subcarpetas y una lista de archivos. Las subcarpetas son un bosque de
; carpetas; los archivos, una lista común.

; Un archivo: su nombre y su tamaño en bytes.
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

; Una carpeta: su nombre, sus subcarpetas y sus archivos.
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

; El árbol del dibujo, escrito a mano.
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

(carpeta-nombre curso)                 ; ⇒ "curso"
(length (carpeta-subcarpetas curso))   ; ⇒ 2
(archivo-nombre (car (carpeta-archivos curso))) ; ⇒ "notas.txt"
(carpeta-nombre (car (carpeta-subcarpetas (cadr (carpeta-subcarpetas curso))))) ; ⇒ "pruebas"

; Cuántos archivos hay en una carpeta y en todas las que cuelgan de
; ella: los suyos, más los de sus subcarpetas.
; firma: carpeta -> natural
(define (cantidad-archivos c)
  (+ (length (carpeta-archivos c))
     (cantidad-archivos-lista (carpeta-subcarpetas c))))

; firma: (lista-de carpeta) -> natural
(define (cantidad-archivos-lista lc)
  (if (null? lc)
      0
      (+ (cantidad-archivos (car lc))
         (cantidad-archivos-lista (cdr lc)))))

(cantidad-archivos curso)              ; ⇒ 6
(cantidad-archivos (car (carpeta-subcarpetas curso))) ; ⇒ 4
(cantidad-archivos (crea-carpeta "vacia" '() '())) ; ⇒ 0
(cantidad-archivos-lista (carpeta-subcarpetas curso)) ; ⇒ 5

; Lo que muestra una carpeta abierta: los nombres de sus subcarpetas y
; después los de sus archivos, sin entrar en las subcarpetas.
; firma: (lista-de carpeta) -> (lista-de cadena)
(define (nombres-de-carpetas lc)
  (if (null? lc)
      '()
      (cons (carpeta-nombre (car lc))
            (nombres-de-carpetas (cdr lc)))))

; firma: (lista-de archivo) -> (lista-de cadena)
(define (nombres-de-archivos la)
  (if (null? la)
      '()
      (cons (archivo-nombre (car la))
            (nombres-de-archivos (cdr la)))))

; firma: carpeta -> (lista-de cadena)
(define (contenido c)
  (append (nombres-de-carpetas (carpeta-subcarpetas c))
          (nombres-de-archivos (carpeta-archivos c))))

(contenido curso)                      ; ⇒ ("capitulos" "codigo" "notas.txt")
(contenido (car (carpeta-subcarpetas curso))) ; ⇒ ("figuras" "cap1.md" "cap2.md")
(contenido (crea-carpeta "vacia" '() '())) ; ⇒ ()
