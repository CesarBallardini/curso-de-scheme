; fuentes: CHI-T11-5..7
;;; propuesto
; Los registros y el árbol curso del ejemplo 4-4-directorios. Los
; nombres de las carpetas no se repiten; los de los archivos sí, en
; carpetas distintas.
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

; A. Buscar: la carpeta con ese nombre en todo el árbol, o #f; el
; archivo con ese nombre en una lista de archivos, o #f.
; firma: cadena carpeta -> carpeta o #f
(define (carpeta-llamada nombre c)
  ...)

; firma: cadena (lista-de carpeta) -> carpeta o #f
(define (carpeta-llamada-lista nombre lc)
  ...)

; firma: cadena (lista-de archivo) -> archivo o #f
(define (archivo-llamado nombre la)
  ...)

; B. Cambiar una carpeta: el árbol nuevo con el archivo a agregado al
; final de los archivos de la carpeta destino, y el árbol nuevo sin el
; archivo llamado nombre en la carpeta origen.
; firma: archivo cadena carpeta -> carpeta
(define (con-archivo-agregado a destino c)
  ...)

; firma: archivo cadena (lista-de carpeta) -> (lista-de carpeta)
(define (con-archivo-agregado-lista a destino lc)
  ...)

; firma: cadena (lista-de archivo) -> (lista-de archivo)
(define (archivos-sin nombre la)
  ...)

; firma: cadena cadena carpeta -> carpeta
(define (sin-archivo nombre origen c)
  ...)

; firma: cadena cadena (lista-de carpeta) -> (lista-de carpeta)
(define (sin-archivo-lista nombre origen lc)
  ...)

; C. Copiar y mover el archivo llamado nombre de la carpeta origen a la
; carpeta destino. Devuelven el árbol nuevo, o el símbolo no-existe (si
; falta alguna de las dos carpetas, o el archivo en el origen) o
; ya-existe (si el destino ya tiene un archivo con ese nombre).
; firma: cadena cadena cadena carpeta -> carpeta o simbolo
(define (con-archivo-copiado nombre origen destino c)
  ...)

; firma: cadena cadena cadena carpeta -> carpeta o simbolo
(define (con-archivo-movido nombre origen destino c)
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

; A. Una búsqueda que devuelve lo encontrado: #f es «no está», y or
; devuelve el primer valor que no es #f.
; firma: cadena carpeta -> carpeta o #f
(define (carpeta-llamada nombre c)
  (if (string=? nombre (carpeta-nombre c))
      c
      (carpeta-llamada-lista nombre (carpeta-subcarpetas c))))

; firma: cadena (lista-de carpeta) -> carpeta o #f
(define (carpeta-llamada-lista nombre lc)
  (and (not (null? lc))
       (or (carpeta-llamada nombre (car lc))
           (carpeta-llamada-lista nombre (cdr lc)))))

; firma: cadena (lista-de archivo) -> archivo o #f
(define (archivo-llamado nombre la)
  (cond ((null? la) #f)
        ((string=? nombre (archivo-nombre (car la))) (car la))
        (else (archivo-llamado nombre (cdr la)))))

; B. Cada función arma una carpeta nueva con el mismo nombre; solo la
; carpeta con el nombre buscado cambia sus archivos.
; firma: archivo cadena carpeta -> carpeta
(define (con-archivo-agregado a destino c)
  (crea-carpeta (carpeta-nombre c)
                (con-archivo-agregado-lista a destino (carpeta-subcarpetas c))
                (if (string=? destino (carpeta-nombre c))
                    (append (carpeta-archivos c) (list a))
                    (carpeta-archivos c))))

; firma: archivo cadena (lista-de carpeta) -> (lista-de carpeta)
(define (con-archivo-agregado-lista a destino lc)
  (if (null? lc)
      '()
      (cons (con-archivo-agregado a destino (car lc))
            (con-archivo-agregado-lista a destino (cdr lc)))))

; firma: cadena (lista-de archivo) -> (lista-de archivo)
(define (archivos-sin nombre la)
  (cond ((null? la) '())
        ((string=? nombre (archivo-nombre (car la)))
         (archivos-sin nombre (cdr la)))
        (else (cons (car la) (archivos-sin nombre (cdr la))))))

; firma: cadena cadena carpeta -> carpeta
(define (sin-archivo nombre origen c)
  (crea-carpeta (carpeta-nombre c)
                (sin-archivo-lista nombre origen (carpeta-subcarpetas c))
                (if (string=? origen (carpeta-nombre c))
                    (archivos-sin nombre (carpeta-archivos c))
                    (carpeta-archivos c))))

; firma: cadena cadena (lista-de carpeta) -> (lista-de carpeta)
(define (sin-archivo-lista nombre origen lc)
  (if (null? lc)
      '()
      (cons (sin-archivo nombre origen (car lc))
            (sin-archivo-lista nombre origen (cdr lc)))))

; C. Primero las preguntas que pueden fallar, en orden; después, el
; árbol nuevo.
; firma: cadena cadena cadena carpeta -> carpeta o simbolo
(define (con-archivo-copiado nombre origen destino c)
  (let ((desde (carpeta-llamada origen c))
        (hasta (carpeta-llamada destino c)))
    (cond ((or (not desde) (not hasta)) 'no-existe)
          ((not (archivo-llamado nombre (carpeta-archivos desde))) 'no-existe)
          ((archivo-llamado nombre (carpeta-archivos hasta)) 'ya-existe)
          (else (con-archivo-agregado (archivo-llamado nombre (carpeta-archivos desde))
                                      destino
                                      c)))))

; Mover es copiar y después borrar del origen; si la copia falla, su
; símbolo es la respuesta.
; firma: cadena cadena cadena carpeta -> carpeta o simbolo
(define (con-archivo-movido nombre origen destino c)
  (let ((copia (con-archivo-copiado nombre origen destino c)))
    (if (symbol? copia)
        copia
        (sin-archivo nombre origen copia))))
;;; alternativa un-solo-recorrido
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

; firma: cadena carpeta -> carpeta o #f
(define (carpeta-llamada nombre c)
  (if (string=? nombre (carpeta-nombre c))
      c
      (carpeta-llamada-lista nombre (carpeta-subcarpetas c))))

; firma: cadena (lista-de carpeta) -> carpeta o #f
(define (carpeta-llamada-lista nombre lc)
  (and (not (null? lc))
       (or (carpeta-llamada nombre (car lc))
           (carpeta-llamada-lista nombre (cdr lc)))))

; firma: cadena (lista-de archivo) -> archivo o #f
(define (archivo-llamado nombre la)
  (cond ((null? la) #f)
        ((string=? nombre (archivo-nombre (car la))) (car la))
        (else (archivo-llamado nombre (cdr la)))))

; firma: cadena (lista-de archivo) -> (lista-de archivo)
(define (archivos-sin nombre la)
  (cond ((null? la) '())
        ((string=? nombre (archivo-nombre (car la)))
         (archivos-sin nombre (cdr la)))
        (else (cons (car la) (archivos-sin nombre (cdr la))))))

; Los archivos de una carpeta después del traslado: sin a si es el
; origen y se borra, con a al final si es el destino.
; firma: archivo cadena cadena booleano carpeta -> (lista-de archivo)
(define (archivos-trasladados a origen destino borrar? c)
  (let ((sin (if (and borrar? (string=? origen (carpeta-nombre c)))
                 (archivos-sin (archivo-nombre a) (carpeta-archivos c))
                 (carpeta-archivos c))))
    (if (string=? destino (carpeta-nombre c))
        (append sin (list a))
        sin)))

; El árbol entero en una sola pasada: cada carpeta se arma de nuevo
; con sus archivos trasladados.
; firma: archivo cadena cadena booleano carpeta -> carpeta
(define (trasladado a origen destino borrar? c)
  (crea-carpeta (carpeta-nombre c)
                (trasladado-lista a origen destino borrar? (carpeta-subcarpetas c))
                (archivos-trasladados a origen destino borrar? c)))

; firma: archivo cadena cadena booleano (lista-de carpeta) -> (lista-de carpeta)
(define (trasladado-lista a origen destino borrar? lc)
  (if (null? lc)
      '()
      (cons (trasladado a origen destino borrar? (car lc))
            (trasladado-lista a origen destino borrar? (cdr lc)))))

; B, como casos del traslado.
; firma: archivo cadena carpeta -> carpeta
(define (con-archivo-agregado a destino c)
  (trasladado a "" destino #f c))

; firma: archivo cadena (lista-de carpeta) -> (lista-de carpeta)
(define (con-archivo-agregado-lista a destino lc)
  (trasladado-lista a "" destino #f lc))

; Sin destino: ninguna carpeta se llama "", así que nada se agrega.
; firma: cadena cadena carpeta -> carpeta
(define (sin-archivo nombre origen c)
  (trasladado (crea-archivo nombre 0) origen "" #t c))

; firma: cadena cadena (lista-de carpeta) -> (lista-de carpeta)
(define (sin-archivo-lista nombre origen lc)
  (trasladado-lista (crea-archivo nombre 0) origen "" #t lc))

; El problema, si lo hay: un símbolo, o #f si se puede trasladar.
; firma: cadena cadena cadena carpeta -> simbolo o #f
(define (problema-del-traslado nombre origen destino c)
  (let ((desde (carpeta-llamada origen c))
        (hasta (carpeta-llamada destino c)))
    (cond ((or (not desde) (not hasta)) 'no-existe)
          ((not (archivo-llamado nombre (carpeta-archivos desde))) 'no-existe)
          ((archivo-llamado nombre (carpeta-archivos hasta)) 'ya-existe)
          (else #f))))

; firma: cadena cadena cadena booleano carpeta -> carpeta o simbolo
(define (con-traslado nombre origen destino borrar? c)
  (or (problema-del-traslado nombre origen destino c)
      (trasladado (archivo-llamado nombre (carpeta-archivos (carpeta-llamada origen c)))
                  origen
                  destino
                  borrar?
                  c)))

; firma: cadena cadena cadena carpeta -> carpeta o simbolo
(define (con-archivo-copiado nombre origen destino c)
  (con-traslado nombre origen destino #f c))

; firma: cadena cadena cadena carpeta -> carpeta o simbolo
(define (con-archivo-movido nombre origen destino c)
  (con-traslado nombre origen destino #t c))
;;; pruebas
; El árbol curso, armado con el crea-carpeta que esté definido al
; llamarla. Los demás árboles de las pruebas también son funciones.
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
(define (figuras)
  (crea-carpeta "figuras"
                '()
                (list (crea-archivo "arbol.svg" 300)
                      (crea-archivo "notas.txt" 40))))
; curso con notas.txt de figuras copiado a pruebas.
(define (con-notas-en-pruebas)
  (crea-carpeta "curso"
                (list (crea-carpeta "capitulos"
                                    (list (crea-carpeta "figuras"
                                                        '()
                                                        (list (crea-archivo "arbol.svg" 300)
                                                              (crea-archivo "notas.txt" 40))))
                                    (list (crea-archivo "cap1.md" 900)
                                          (crea-archivo "cap2.md" 750)))
                      (crea-carpeta "codigo"
                                    (list (crea-carpeta "pruebas"
                                                        '()
                                                        (list (crea-archivo "notas.txt" 40))))
                                    (list (crea-archivo "arbol.scm" 210))))
                (list (crea-archivo "notas.txt" 120))))
; curso con cap1.md movido de capitulos a codigo.
(define (con-cap1-en-codigo)
  (crea-carpeta "curso"
                (list (crea-carpeta "capitulos"
                                    (list (crea-carpeta "figuras"
                                                        '()
                                                        (list (crea-archivo "arbol.svg" 300)
                                                              (crea-archivo "notas.txt" 40))))
                                    (list (crea-archivo "cap2.md" 750)))
                      (crea-carpeta "codigo"
                                    (list (crea-carpeta "pruebas" '() '()))
                                    (list (crea-archivo "arbol.scm" 210)
                                          (crea-archivo "cap1.md" 900))))
                (list (crea-archivo "notas.txt" 120))))
(probar "A: una carpeta dos niveles abajo"
        (carpeta-llamada "figuras" (arbol-curso))
        (figuras))
(probar "A: la raíz"
        (carpeta-llamada "curso" (arbol-curso))
        (arbol-curso))
(probar "A: una carpeta que no está"
        (carpeta-llamada "imagenes" (arbol-curso))
        #f)
(probar "A: el nombre de un archivo no es el de una carpeta"
        (carpeta-llamada "cap1.md" (arbol-curso))
        #f)
(probar "A: un archivo de una lista"
        (archivo-llamado "notas.txt" (list (crea-archivo "a" 1) (crea-archivo "notas.txt" 40)))
        (crea-archivo "notas.txt" 40))
(probar "A: un archivo que no está en la lista"
        (archivo-llamado "b" (list (crea-archivo "a" 1)))
        #f)
(probar "B: agregar un archivo a pruebas"
        (con-archivo-agregado (crea-archivo "notas.txt" 40) "pruebas" (arbol-curso))
        (con-notas-en-pruebas))
(probar "B: agregar en una carpeta que no está deja el árbol igual"
        (con-archivo-agregado (crea-archivo "x" 1) "imagenes" (arbol-curso))
        (arbol-curso))
(probar "B: los archivos sin uno"
        (archivos-sin "b" (list (crea-archivo "a" 1) (crea-archivo "b" 2) (crea-archivo "c" 3)))
        (list (crea-archivo "a" 1) (crea-archivo "c" 3)))
(probar "B: quitar un archivo de pruebas, recién agregado"
        (sin-archivo "notas.txt" "pruebas" (con-notas-en-pruebas))
        (arbol-curso))
(probar "B: quitar solo en el origen: el otro notas.txt se queda"
        (sin-archivo "notas.txt" "figuras" (arbol-curso))
        (crea-carpeta "curso"
                      (list (crea-carpeta "capitulos"
                                          (list (crea-carpeta "figuras"
                                                              '()
                                                              (list (crea-archivo "arbol.svg" 300))))
                                          (list (crea-archivo "cap1.md" 900)
                                                (crea-archivo "cap2.md" 750)))
                            (crea-carpeta "codigo"
                                          (list (crea-carpeta "pruebas" '() '()))
                                          (list (crea-archivo "arbol.scm" 210))))
                      (list (crea-archivo "notas.txt" 120))))
(probar "B: la lista vacía de carpetas"
        (list (con-archivo-agregado-lista (crea-archivo "x" 1) "a" '())
              (sin-archivo-lista "x" "a" '()))
        '(() ()))
(probar "C: copiar notas.txt de figuras a pruebas"
        (con-archivo-copiado "notas.txt" "figuras" "pruebas" (arbol-curso))
        (con-notas-en-pruebas))
(probar "C: mover cap1.md de capitulos a codigo"
        (con-archivo-movido "cap1.md" "capitulos" "codigo" (arbol-curso))
        (con-cap1-en-codigo))
(probar "C: copiar un archivo que no está en el origen"
        (con-archivo-copiado "cap3.md" "capitulos" "codigo" (arbol-curso))
        'no-existe)
(probar "C: copiar desde una carpeta que no está"
        (con-archivo-copiado "cap1.md" "imagenes" "codigo" (arbol-curso))
        'no-existe)
(probar "C: mover a una carpeta que no está"
        (con-archivo-movido "cap1.md" "capitulos" "imagenes" (arbol-curso))
        'no-existe)
(probar "C: copiar a una carpeta que ya tiene ese nombre"
        (con-archivo-copiado "notas.txt" "figuras" "curso" (arbol-curso))
        'ya-existe)
(probar "C: mover un archivo a su propia carpeta"
        (con-archivo-movido "cap1.md" "capitulos" "capitulos" (arbol-curso))
        'ya-existe)
(probar "C: copiar y mover dan la misma carpeta destino"
        (carpeta-llamada "codigo" (con-archivo-copiado "cap1.md" "capitulos" "codigo" (arbol-curso)))
        (carpeta-llamada "codigo" (con-cap1-en-codigo)))
(probar "C: el árbol viejo no cambia"
        (let ((viejo (arbol-curso)))
          (let ((nuevo (con-archivo-movido "cap1.md" "capitulos" "codigo" viejo)))
            (list (equal? viejo (arbol-curso))
                  (equal? nuevo viejo))))
        '(#t #f))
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
        (carpeta-llamada "figuras" (arbol-curso))
        (figuras))
(probar "con otra representación: copiar"
        (con-archivo-copiado "notas.txt" "figuras" "pruebas" (arbol-curso))
        (con-notas-en-pruebas))
(probar "con otra representación: mover"
        (con-archivo-movido "cap1.md" "capitulos" "codigo" (arbol-curso))
        (con-cap1-en-codigo))
(probar "con otra representación: ya-existe"
        (con-archivo-copiado "notas.txt" "figuras" "curso" (arbol-curso))
        'ya-existe)
