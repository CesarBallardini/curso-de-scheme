; fuentes: HtDP2e-ej-330, HtDP2e-ej-331, HtDP2e-ej-332, HtDP2e-ej-333
;;; propuesto
; Modelo 1: una carpeta es una lista cuyos elementos son archivos y
; carpetas; un archivo es su nombre, una cadena. Las carpetas no tienen
; nombre.
;   Una carpeta-v1 es una de:
;   - ()
;   - (cons cadena carpeta-v1)       un archivo y el resto
;   - (cons carpeta-v1 carpeta-v1)   una subcarpeta y el resto
; Escribir cantidad-archivos-v1, cuántos archivos hay en una carpeta-v1
; y en todas las que cuelgan de ella.
; (cantidad-archivos-v1 '(("a.txt" "b.txt") "c.txt"))  ; ⇒ 3

; firma: carpeta-v1 -> natural
(define (cantidad-archivos-v1 d)
  ...)

; Modelo 2: una carpeta tiene un nombre y una sola lista de contenido,
; con archivos (cadenas) y carpetas mezclados.
;   Una carpeta-v2 es (carpeta-v2 nombre contenido).
;   Un contenido es una lista cuyos elementos son cadenas o carpetas-v2.
; firma: cadena (lista-de (cadena o carpeta-v2)) -> carpeta-v2
(define (crea-carpeta-v2 nombre contenido)
  (list 'carpeta-v2 nombre contenido))

; firma: carpeta-v2 -> cadena
(define (carpeta-v2-nombre c)
  (cadr c))

; firma: carpeta-v2 -> (lista-de (cadena o carpeta-v2))
(define (carpeta-v2-contenido c)
  (caddr c))

; firma: a -> booleano
(define (carpeta-v2? x)
  (and (pair? x) (eq? (car x) 'carpeta-v2)))

; Escribir cantidad-archivos-v2, cuántos archivos hay en una carpeta-v2,
; con cantidad-archivos-contenido para una lista de contenido.
; (cantidad-archivos-v2
;   (crea-carpeta-v2 "x" (list "a.txt" (crea-carpeta-v2 "y" (list "b.txt")))))  ; ⇒ 2

; firma: carpeta-v2 -> natural
(define (cantidad-archivos-v2 c)
  ...)

; firma: (lista-de (cadena o carpeta-v2)) -> natural
(define (cantidad-archivos-contenido l)
  ...)
;;; solucion
; Tres casos, como en la definición de datos: la carpeta vacía, un
; archivo adelante y una subcarpeta adelante.
; firma: carpeta-v1 -> natural
(define (cantidad-archivos-v1 d)
  (cond ((null? d) 0)
        ((string? (car d))
         (+ 1 (cantidad-archivos-v1 (cdr d))))
        (else
         (+ (cantidad-archivos-v1 (car d))
            (cantidad-archivos-v1 (cdr d))))))

; firma: cadena (lista-de (cadena o carpeta-v2)) -> carpeta-v2
(define (crea-carpeta-v2 nombre contenido)
  (list 'carpeta-v2 nombre contenido))

; firma: carpeta-v2 -> cadena
(define (carpeta-v2-nombre c)
  (cadr c))

; firma: carpeta-v2 -> (lista-de (cadena o carpeta-v2))
(define (carpeta-v2-contenido c)
  (caddr c))

; firma: a -> booleano
(define (carpeta-v2? x)
  (and (pair? x) (eq? (car x) 'carpeta-v2)))

; Una carpeta tiene los archivos de su contenido.
; firma: carpeta-v2 -> natural
(define (cantidad-archivos-v2 c)
  (cantidad-archivos-contenido (carpeta-v2-contenido c)))

; El contenido mezcla dos clases de datos: string? pregunta cuál es el
; primero.
; firma: (lista-de (cadena o carpeta-v2)) -> natural
(define (cantidad-archivos-contenido l)
  (cond ((null? l) 0)
        ((string? (car l))
         (+ 1 (cantidad-archivos-contenido (cdr l))))
        (else
         (+ (cantidad-archivos-v2 (car l))
            (cantidad-archivos-contenido (cdr l))))))
;;; alternativa por-elemento
; El modelo 1 leído como árbol y bosque: una carpeta es una lista de
; elementos, y un elemento es un archivo o una carpeta. Dos funciones,
; una por clase.
; firma: carpeta-v1 -> natural
(define (cantidad-archivos-v1 d)
  (if (null? d)
      0
      (+ (archivos-del-elemento (car d))
         (cantidad-archivos-v1 (cdr d)))))

; firma: (cadena o carpeta-v1) -> natural
(define (archivos-del-elemento e)
  (if (string? e)
      1
      (cantidad-archivos-v1 e)))

; firma: cadena (lista-de (cadena o carpeta-v2)) -> carpeta-v2
(define (crea-carpeta-v2 nombre contenido)
  (list 'carpeta-v2 nombre contenido))

; firma: carpeta-v2 -> cadena
(define (carpeta-v2-nombre c)
  (cadr c))

; firma: carpeta-v2 -> (lista-de (cadena o carpeta-v2))
(define (carpeta-v2-contenido c)
  (caddr c))

; firma: a -> booleano
(define (carpeta-v2? x)
  (and (pair? x) (eq? (car x) 'carpeta-v2)))

; Lo mismo en el modelo 2, preguntando primero si es una carpeta.
; firma: carpeta-v2 -> natural
(define (cantidad-archivos-v2 c)
  (cantidad-archivos-contenido (carpeta-v2-contenido c)))

; firma: (lista-de (cadena o carpeta-v2)) -> natural
(define (cantidad-archivos-contenido l)
  (if (null? l)
      0
      (+ (if (carpeta-v2? (car l))
             (cantidad-archivos-v2 (car l))
             1)
         (cantidad-archivos-contenido (cdr l)))))
;;; pruebas
(probar "modelo 1: la carpeta vacía"
        (cantidad-archivos-v1 '())
        0)
(probar "modelo 1: tres archivos sueltos"
        (cantidad-archivos-v1 '("a.txt" "b.txt" "c.txt"))
        3)
(probar "modelo 1: carpetas vacías adentro de carpetas"
        (cantidad-archivos-v1 '(() (() ())))
        0)
(probar "modelo 1: un archivo muy adentro"
        (cantidad-archivos-v1 '(((("hondo.txt")))))
        1)
(probar "modelo 1: el árbol curso"
        (cantidad-archivos-v1
         '((("arbol.svg" "notas.txt") "cap1.md" "cap2.md") (() "arbol.scm") "notas.txt"))
        6)
(probar "modelo 1: la carpeta capitulos"
        (cantidad-archivos-v1 '(("arbol.svg" "notas.txt") "cap1.md" "cap2.md"))
        4)
(define curso-v2
  (crea-carpeta-v2 "curso"
                   (list (crea-carpeta-v2 "capitulos"
                                          (list (crea-carpeta-v2 "figuras"
                                                                 (list "arbol.svg" "notas.txt"))
                                                "cap1.md"
                                                "cap2.md"))
                         (crea-carpeta-v2 "codigo"
                                          (list (crea-carpeta-v2 "pruebas" '())
                                                "arbol.scm"))
                         "notas.txt")))
(probar "modelo 2: una carpeta vacía"
        (cantidad-archivos-v2 (crea-carpeta-v2 "vacia" '()))
        0)
(probar "modelo 2: el árbol curso"
        (cantidad-archivos-v2 curso-v2)
        6)
(probar "modelo 2: la carpeta codigo"
        (cantidad-archivos-v2 (cadr (carpeta-v2-contenido curso-v2)))
        1)
(probar "modelo 2: una carpeta con un solo archivo"
        (cantidad-archivos-v2 (crea-carpeta-v2 "x" (list "a.txt")))
        1)
(probar "modelo 2: el contenido vacío"
        (cantidad-archivos-contenido '())
        0)
(probar "modelo 2: un contenido mezclado"
        (cantidad-archivos-contenido
         (list "a.txt" (crea-carpeta-v2 "b" (list "c.txt" "d.txt")) "e.txt"))
        4)
(probar "modelo 2: un archivo que se llama como una carpeta"
        (cantidad-archivos-contenido
         (list "figuras" (crea-carpeta-v2 "figuras" (list "figuras"))))
        2)
(define (crea-carpeta-v2 nombre contenido)
  (list 'carpeta-v2 contenido nombre))
(define (carpeta-v2-nombre c)
  (caddr c))
(define (carpeta-v2-contenido c)
  (cadr c))
(probar "con otra representación: la carpeta se escribe distinto"
        (crea-carpeta-v2 "x" (list "a.txt"))
        '(carpeta-v2 ("a.txt") "x"))
(probar "con otra representación: el árbol curso"
        (cantidad-archivos-v2
         (crea-carpeta-v2 "curso"
                          (list (crea-carpeta-v2 "capitulos"
                                                 (list (crea-carpeta-v2 "figuras"
                                                                        (list "arbol.svg" "notas.txt"))
                                                       "cap1.md"
                                                       "cap2.md"))
                                (crea-carpeta-v2 "codigo"
                                                 (list (crea-carpeta-v2 "pruebas" '())
                                                       "arbol.scm"))
                                "notas.txt")))
        6)
(probar "con otra representación: un contenido mezclado"
        (cantidad-archivos-contenido
         (list "a.txt" (crea-carpeta-v2 "b" (list "c.txt" "d.txt"))))
        3)
;;; contexto
; firma: cadena (lista-de (cadena o carpeta-v2)) -> carpeta-v2
(define (crea-carpeta-v2 nombre contenido)
  (list 'carpeta-v2 nombre contenido))
;;; escribir
; El árbol curso de la sección, escrito en cada modelo. Las carpetas y
; los archivos de cada carpeta van en el orden del dibujo: primero las
; subcarpetas y después los archivos.
; ? El árbol curso en el modelo 1, como lista citada.
'((("arbol.svg" "notas.txt") "cap1.md" "cap2.md") (() "arbol.scm") "notas.txt")
; La carpeta curso es una lista de tres elementos: capitulos, codigo y el archivo "notas.txt". La carpeta capitulos es la lista de figuras, que es ("arbol.svg" "notas.txt"), y de sus dos archivos. La carpeta codigo tiene la carpeta vacía pruebas, que es (), y el archivo "arbol.scm". Los nombres de las carpetas no aparecen en ningún lado: el modelo 1 no los guarda.
; ? El árbol curso en el modelo 2, con crea-carpeta-v2.
(crea-carpeta-v2 "curso"
                 (list (crea-carpeta-v2 "capitulos"
                                        (list (crea-carpeta-v2 "figuras"
                                                               (list "arbol.svg" "notas.txt"))
                                              "cap1.md"
                                              "cap2.md"))
                       (crea-carpeta-v2 "codigo"
                                        (list (crea-carpeta-v2 "pruebas" '())
                                              "arbol.scm"))
                       "notas.txt"))
; Cada carpeta es un registro con su nombre y su contenido, en el que los archivos son cadenas sueltas. La carpeta vacía pruebas es (crea-carpeta-v2 "pruebas" '()): tiene nombre aunque no tenga nada adentro.
;;; clasificar
; Con cada modelo de carpeta: el 1 (listas de nombres de archivos), el
; 2 (nombre y contenido mezclado) y el 3 de la sección (nombre,
; subcarpetas y archivos con su tamaño).
; opciones: los tres modelos, los modelos 2 y 3, solo el modelo 3, ninguno
"Cuántos archivos hay en total" ; ⇒ los tres modelos
; Los tres guardan cada archivo una vez, y cantidad-archivos-v1, cantidad-archivos-v2 y cantidad-archivos lo cuentan.
"Si hay un archivo llamado notas.txt en algún lugar" ; ⇒ los tres modelos
; Los tres guardan el nombre de cada archivo.
"Los nombres de las subcarpetas de curso" ; ⇒ los modelos 2 y 3
; En el modelo 1 una carpeta es solo una lista: no tiene nombre que mostrar.
"El camino de carpetas que lleva hasta arbol.scm" ; ⇒ los modelos 2 y 3
; Un camino es una lista de nombres de carpetas, y el modelo 1 no los tiene.
"Cuántos bytes ocupan todos los archivos" ; ⇒ solo el modelo 3
; Solo el modelo 3 guarda el tamaño de un archivo; en los otros, un archivo es su nombre.
"Quién creó cada archivo y cuándo" ; ⇒ ninguno
; Ningún modelo guarda esos datos. Para responderlo, habría que refinar otra vez el registro de un archivo, como hizo el modelo 3 al agregar el tamaño.
