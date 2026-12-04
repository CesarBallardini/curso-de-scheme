; fuentes: HtDP2e-ej-211, HtDP2e-ej-201
;;; propuesto
; en-el-diccionario: las palabras de una lista que figuran en el
; diccionario, en el mismo orden, con sus repeticiones.
; albumes: los álbumes de una colección de canciones, cada uno una vez,
; en el orden de su primera aparición. Cada canción es una lista
; (titulo album).
; pertenece? y sin-repetidos (3-8-01) ya están escritas.
; (en-el-diccionario '("gato" "gatto" "perro") diccionario) ; ⇒ ("gato" "perro")

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

(define diccionario '("casa" "gato" "perro" "sol" "luna" "mar"))

; firma: (lista-de cadena) (conjunto-de cadena) -> (lista-de cadena)
(define (en-el-diccionario palabras dic)
  ...)

; firma: (lista-de (lista cadena cadena)) -> (conjunto-de cadena)
(define (albumes canciones)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

(define diccionario '("casa" "gato" "perro" "sol" "luna" "mar"))

; El molde «filtrar», con la pertenencia al diccionario como pregunta.
; firma: (lista-de cadena) (conjunto-de cadena) -> (lista-de cadena)
(define (en-el-diccionario palabras dic)
  (cond ((null? palabras) '())
        ((pertenece? (car palabras) dic)
         (cons (car palabras) (en-el-diccionario (cdr palabras) dic)))
        (else (en-el-diccionario (cdr palabras) dic))))

; album-de-cada-una: el álbum de cada canción, con repeticiones. Es el
; molde «transformar».
; firma: (lista-de (lista cadena cadena)) -> (lista-de cadena)
(define (album-de-cada-una canciones)
  (if (null? canciones)
      '()
      (cons (car (cdr (car canciones)))
            (album-de-cada-una (cdr canciones)))))

; firma: (lista-de (lista cadena cadena)) -> (conjunto-de cadena)
(define (albumes canciones)
  (sin-repetidos (album-de-cada-una canciones)))
;;; pruebas
(probar "una mal escrita" (en-el-diccionario '("gato" "gatto" "perro") diccionario) '("gato" "perro"))
(probar "con repetidas" (en-el-diccionario '("sol" "y" "sol" "mar") diccionario) '("sol" "sol" "mar"))
(probar "ninguna" (en-el-diccionario '("hola" "chau") diccionario) '())
(probar "sin palabras" (en-el-diccionario '() diccionario) '())
(probar "otro diccionario" (en-el-diccionario '("a" "b" "c") '("c" "a")) '("a" "c"))
(probar "dos álbumes"
        (albumes '(("Bajo el puente" "Ríos") ("La orilla" "Ríos") ("Norte" "Viento")))
        '("Ríos" "Viento"))
(probar "álbumes salteados"
        (albumes '(("Uno" "A") ("Dos" "B") ("Tres" "A") ("Cuatro" "C") ("Cinco" "B")))
        '("A" "B" "C"))
(probar "sin canciones" (albumes '()) '())
