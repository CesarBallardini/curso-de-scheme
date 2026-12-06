; fuentes: HtDP2e-ej-84, HtDP2e-ej-87, HtDP2e-ej-177, HtDP2e-ej-179, C211-24-ps5
;;; propuesto
; Un editor de una línea es el texto que está antes del cursor y el que
; está después. Su interfaz: (crea-editor antes despues) lo arma desde
; dos cadenas, y editor-antes y editor-despues las devuelven.
; Una tecla es un carácter, que se escribe en el cursor, o uno de los
; símbolos izquierda, derecha y borrar (borra el carácter anterior al
; cursor). Una tecla que no se puede aplicar, como izquierda con el
; cursor al principio, deja el editor igual.
; Parte A. Con la representación A, (editor antes despues), ya escrita,
; escribir editado: el editor después de una tecla, usando solo
; crea-editor, editor-antes y editor-despues.
; Parte B. Otra representación guarda el texto entero y la posición del
; cursor: "hola mundo" con el cursor después de "hola" es
; (editor-b "hola mundo" 4). Escribir su constructor y sus selectores:
; crea-editor-b, editor-b-antes y editor-b-despues (con substring).
; Una tercera representación, C, ya está escrita: guarda los caracteres
; anteriores al cursor al revés, en una lista, y los posteriores en
; orden, en otra, como el ejercicio 3-3-19. Verificar prueba editado con
; las tres.
; Parte C. Escribir editado-c, que hace lo mismo que editado pero
; directamente sobre las dos listas de la representación C, con
; editor-c-de-listas, editor-c-izquierda y editor-c-derecha, sin pasar
; por cadenas.
; Parte D. Un domicilio es (domicilio calle numero ciudad provincia
; codigo). Escribir de-la-provincia?, domicilio-como-texto (como
; "San Martín 2345, 3000 Santa Fe (Santa Fe)") y menor-codigo-postal, el
; menor código postal de una lista no vacía de domicilios.
; (editado (crea-editor "hol" "") #\a) ; ⇒ (editor "hola" "")
; (editado (crea-editor "hola" "") 'izquierda) ; ⇒ (editor "hol" "a")
; (crea-editor-b "hola" " mundo") ; ⇒ (editor-b "hola mundo" 4)

; Representación A: dos cadenas.
; firma: cadena cadena -> editor
(define (crea-editor antes despues)
  (list 'editor antes despues))

; firma: editor -> cadena
(define (editor-antes e)
  (cadr e))

; firma: editor -> cadena
(define (editor-despues e)
  (caddr e))

; firma: editor tecla -> editor
(define (editado e tecla)
  ...)

; Representación B: el texto entero y la posición del cursor.
; firma: cadena cadena -> editor
(define (crea-editor-b antes despues)
  ...)

; firma: editor -> cadena
(define (editor-b-antes e)
  ...)

; firma: editor -> cadena
(define (editor-b-despues e)
  ...)

; Representación C: la izquierda al revés y la derecha en orden, como
; listas de caracteres.
; firma: (lista-de caracter) (lista-de caracter) -> editor
(define (editor-c-de-listas izquierda derecha)
  (list 'editor-c izquierda derecha))

; firma: editor -> (lista-de caracter)
(define (editor-c-izquierda e)
  (cadr e))

; firma: editor -> (lista-de caracter)
(define (editor-c-derecha e)
  (caddr e))

; La interfaz de C.
; firma: cadena cadena -> editor
(define (crea-editor-c antes despues)
  (editor-c-de-listas (reverse (string->list antes)) (string->list despues)))

; firma: editor -> cadena
(define (editor-c-antes e)
  (list->string (reverse (editor-c-izquierda e))))

; firma: editor -> cadena
(define (editor-c-despues e)
  (list->string (editor-c-derecha e)))

; firma: editor tecla -> editor
(define (editado-c e tecla)
  ...)

; firma: cadena natural cadena cadena natural -> domicilio
(define (crea-domicilio calle numero ciudad provincia codigo)
  (list 'domicilio calle numero ciudad provincia codigo))

; firma: domicilio -> cadena
(define (domicilio-calle d)
  (cadr d))

; firma: domicilio -> natural
(define (domicilio-numero d)
  (caddr d))

; firma: domicilio -> cadena
(define (domicilio-ciudad d)
  (cadddr d))

; firma: domicilio -> cadena
(define (domicilio-provincia d)
  (car (cddddr d)))

; firma: domicilio -> natural
(define (domicilio-codigo d)
  (cadr (cddddr d)))

; firma: domicilio cadena -> booleano
(define (de-la-provincia? d provincia)
  ...)

; firma: domicilio -> cadena
(define (domicilio-como-texto d)
  ...)

; firma: (lista-de domicilio) -> natural
(define (menor-codigo-postal domicilios)
  ...)
;;; solucion
; firma: cadena cadena -> editor
(define (crea-editor antes despues)
  (list 'editor antes despues))

; firma: editor -> cadena
(define (editor-antes e)
  (cadr e))

; firma: editor -> cadena
(define (editor-despues e)
  (caddr e))

; Cuatro auxiliares sobre cadenas no vacías: el primer carácter, el
; último, y lo que queda sin cada uno. Devuelven cadenas.
; firma: cadena -> cadena
(define (primero-de s)
  (substring s 0 1))

; firma: cadena -> cadena
(define (sin-el-primero s)
  (substring s 1 (string-length s)))

; firma: cadena -> cadena
(define (ultimo-de s)
  (substring s (- (string-length s) 1) (string-length s)))

; firma: cadena -> cadena
(define (sin-el-ultimo s)
  (substring s 0 (- (string-length s) 1)))

; firma: cadena -> booleano
(define (vacia? s)
  (= (string-length s) 0))

; Una cláusula por clase de tecla. Las que no se pueden aplicar devuelven
; el mismo editor.
; firma: editor tecla -> editor
(define (editado e tecla)
  (let ((antes (editor-antes e))
        (despues (editor-despues e)))
    (cond ((char? tecla) (crea-editor (string-append antes (string tecla)) despues))
          ((eq? tecla 'borrar)
           (if (vacia? antes) e (crea-editor (sin-el-ultimo antes) despues)))
          ((eq? tecla 'izquierda)
           (if (vacia? antes)
               e
               (crea-editor (sin-el-ultimo antes) (string-append (ultimo-de antes) despues))))
          ((eq? tecla 'derecha)
           (if (vacia? despues)
               e
               (crea-editor (string-append antes (primero-de despues)) (sin-el-primero despues))))
          (else e))))

; B: el texto y la posición, que es el largo de lo que está antes.
; firma: cadena cadena -> editor
(define (crea-editor-b antes despues)
  (list 'editor-b (string-append antes despues) (string-length antes)))

; firma: editor -> cadena
(define (editor-b-antes e)
  (substring (cadr e) 0 (caddr e)))

; firma: editor -> cadena
(define (editor-b-despues e)
  (substring (cadr e) (caddr e) (string-length (cadr e))))

; firma: (lista-de caracter) (lista-de caracter) -> editor
(define (editor-c-de-listas izquierda derecha)
  (list 'editor-c izquierda derecha))

; firma: editor -> (lista-de caracter)
(define (editor-c-izquierda e)
  (cadr e))

; firma: editor -> (lista-de caracter)
(define (editor-c-derecha e)
  (caddr e))

; firma: cadena cadena -> editor
(define (crea-editor-c antes despues)
  (editor-c-de-listas (reverse (string->list antes)) (string->list despues)))

; firma: editor -> cadena
(define (editor-c-antes e)
  (list->string (reverse (editor-c-izquierda e))))

; firma: editor -> cadena
(define (editor-c-despues e)
  (list->string (editor-c-derecha e)))

; En C, cada tecla toca solo el principio de las listas: el carácter más
; cercano al cursor es el car de cada una.
; firma: editor tecla -> editor
(define (editado-c e tecla)
  (let ((izq (editor-c-izquierda e))
        (der (editor-c-derecha e)))
    (cond ((char? tecla) (editor-c-de-listas (cons tecla izq) der))
          ((eq? tecla 'borrar)
           (if (null? izq) e (editor-c-de-listas (cdr izq) der)))
          ((eq? tecla 'izquierda)
           (if (null? izq) e (editor-c-de-listas (cdr izq) (cons (car izq) der))))
          ((eq? tecla 'derecha)
           (if (null? der) e (editor-c-de-listas (cons (car der) izq) (cdr der))))
          (else e))))

; firma: cadena natural cadena cadena natural -> domicilio
(define (crea-domicilio calle numero ciudad provincia codigo)
  (list 'domicilio calle numero ciudad provincia codigo))

; firma: domicilio -> cadena
(define (domicilio-calle d)
  (cadr d))

; firma: domicilio -> natural
(define (domicilio-numero d)
  (caddr d))

; firma: domicilio -> cadena
(define (domicilio-ciudad d)
  (cadddr d))

; firma: domicilio -> cadena
(define (domicilio-provincia d)
  (car (cddddr d)))

; firma: domicilio -> natural
(define (domicilio-codigo d)
  (cadr (cddddr d)))

; firma: domicilio cadena -> booleano
(define (de-la-provincia? d provincia)
  (string=? (domicilio-provincia d) provincia))

; firma: domicilio -> cadena
(define (domicilio-como-texto d)
  (string-append (domicilio-calle d) " " (number->string (domicilio-numero d))
                 ", " (number->string (domicilio-codigo d))
                 " " (domicilio-ciudad d)
                 " (" (domicilio-provincia d) ")"))

; El mínimo de una lista no vacía: el de uno solo es su código; si hay
; más, el menor entre el primero y el mínimo del resto.
; firma: (lista-de domicilio) -> natural
(define (menor-codigo-postal domicilios)
  (if (null? (cdr domicilios))
      (domicilio-codigo (car domicilios))
      (min (domicilio-codigo (car domicilios))
           (menor-codigo-postal (cdr domicilios)))))
;;; alternativa por-tecla
; firma: cadena cadena -> editor
(define (crea-editor antes despues)
  (list 'editor antes despues))

; firma: editor -> cadena
(define (editor-antes e)
  (cadr e))

; firma: editor -> cadena
(define (editor-despues e)
  (caddr e))

; Una función por tecla, cada una sobre el editor entero; editado solo
; despacha.
; firma: editor caracter -> editor
(define (con-caracter e c)
  (crea-editor (string-append (editor-antes e) (string c)) (editor-despues e)))

; firma: editor -> editor
(define (sin-caracter e)
  (let ((antes (editor-antes e)))
    (if (= (string-length antes) 0)
        e
        (crea-editor (substring antes 0 (- (string-length antes) 1)) (editor-despues e)))))

; firma: editor -> editor
(define (cursor-a-la-izquierda e)
  (let* ((antes (editor-antes e))
         (n (string-length antes)))
    (if (= n 0)
        e
        (crea-editor (substring antes 0 (- n 1))
                     (string-append (substring antes (- n 1) n) (editor-despues e))))))

; firma: editor -> editor
(define (cursor-a-la-derecha e)
  (let* ((despues (editor-despues e))
         (n (string-length despues)))
    (if (= n 0)
        e
        (crea-editor (string-append (editor-antes e) (substring despues 0 1))
                     (substring despues 1 n)))))

; firma: editor tecla -> editor
(define (editado e tecla)
  (cond ((char? tecla) (con-caracter e tecla))
        ((eq? tecla 'borrar) (sin-caracter e))
        ((eq? tecla 'izquierda) (cursor-a-la-izquierda e))
        ((eq? tecla 'derecha) (cursor-a-la-derecha e))
        (else e)))

; B con un registro de dos campos y sus propios selectores internos.
; firma: cadena cadena -> editor
(define (crea-editor-b antes despues)
  (list 'editor-b (string-append antes despues) (string-length antes)))

; firma: editor -> cadena
(define (editor-b-texto e)
  (cadr e))

; firma: editor -> natural
(define (editor-b-cursor e)
  (caddr e))

; firma: editor -> cadena
(define (editor-b-antes e)
  (substring (editor-b-texto e) 0 (editor-b-cursor e)))

; firma: editor -> cadena
(define (editor-b-despues e)
  (substring (editor-b-texto e) (editor-b-cursor e) (string-length (editor-b-texto e))))

; firma: (lista-de caracter) (lista-de caracter) -> editor
(define (editor-c-de-listas izquierda derecha)
  (list 'editor-c izquierda derecha))

; firma: editor -> (lista-de caracter)
(define (editor-c-izquierda e)
  (cadr e))

; firma: editor -> (lista-de caracter)
(define (editor-c-derecha e)
  (caddr e))

; firma: cadena cadena -> editor
(define (crea-editor-c antes despues)
  (editor-c-de-listas (reverse (string->list antes)) (string->list despues)))

; firma: editor -> cadena
(define (editor-c-antes e)
  (list->string (reverse (editor-c-izquierda e))))

; firma: editor -> cadena
(define (editor-c-despues e)
  (list->string (editor-c-derecha e)))

; firma: editor tecla -> editor
(define (editado-c e tecla)
  (let ((izq (editor-c-izquierda e))
        (der (editor-c-derecha e)))
    (cond ((char? tecla) (editor-c-de-listas (cons tecla izq) der))
          ((and (eq? tecla 'borrar) (pair? izq)) (editor-c-de-listas (cdr izq) der))
          ((and (eq? tecla 'izquierda) (pair? izq))
           (editor-c-de-listas (cdr izq) (cons (car izq) der)))
          ((and (eq? tecla 'derecha) (pair? der))
           (editor-c-de-listas (cons (car der) izq) (cdr der)))
          (else e))))

; firma: cadena natural cadena cadena natural -> domicilio
(define (crea-domicilio calle numero ciudad provincia codigo)
  (list 'domicilio calle numero ciudad provincia codigo))

; firma: domicilio -> cadena
(define (domicilio-calle d)
  (cadr d))

; firma: domicilio -> natural
(define (domicilio-numero d)
  (caddr d))

; firma: domicilio -> cadena
(define (domicilio-ciudad d)
  (cadddr d))

; firma: domicilio -> cadena
(define (domicilio-provincia d)
  (car (cddddr d)))

; firma: domicilio -> natural
(define (domicilio-codigo d)
  (cadr (cddddr d)))

; firma: domicilio cadena -> booleano
(define (de-la-provincia? d provincia)
  (string=? (domicilio-provincia d) provincia))

; firma: domicilio -> cadena
(define (domicilio-como-texto d)
  (string-append (domicilio-calle d) " " (number->string (domicilio-numero d))
                 ", " (number->string (domicilio-codigo d))
                 " " (domicilio-ciudad d)
                 " (" (domicilio-provincia d) ")"))

; Con acumulador: el menor visto hasta ahora.
; firma: (lista-de domicilio) natural -> natural
(define (menor-desde domicilios menor)
  (cond ((null? domicilios) menor)
        ((< (domicilio-codigo (car domicilios)) menor)
         (menor-desde (cdr domicilios) (domicilio-codigo (car domicilios))))
        (else (menor-desde (cdr domicilios) menor))))

; firma: (lista-de domicilio) -> natural
(define (menor-codigo-postal domicilios)
  (menor-desde (cdr domicilios) (domicilio-codigo (car domicilios))))
;;; pruebas
(probar "escribir al final" (editado (crea-editor "hol" "") #\a) (crea-editor "hola" ""))
(probar "escribir en el medio"
        (editado (crea-editor "hola" "undo") #\space)
        (crea-editor "hola " "undo"))
(probar "escribir al principio" (editado (crea-editor "" "ola") #\h) (crea-editor "h" "ola"))
(probar "borrar" (editado (crea-editor "holas" " mundo") 'borrar) (crea-editor "hola" " mundo"))
(probar "borrar al principio no hace nada" (editado (crea-editor "" "hola") 'borrar) (crea-editor "" "hola"))
(probar "a la izquierda" (editado (crea-editor "hola" "") 'izquierda) (crea-editor "hol" "a"))
(probar "a la izquierda al principio" (editado (crea-editor "" "sol") 'izquierda) (crea-editor "" "sol"))
(probar "a la derecha" (editado (crea-editor "ho" "la") 'derecha) (crea-editor "hol" "a"))
(probar "a la derecha al final" (editado (crea-editor "sol" "") 'derecha) (crea-editor "sol" ""))
(probar "una tecla desconocida" (editado (crea-editor "a" "b") 'arriba) (crea-editor "a" "b"))
(probar "varias teclas"
        (editado (editado (editado (crea-editor "mar" "") 'izquierda) 'izquierda) #\e)
        (crea-editor "me" "ar"))
(probar "el original no cambia"
        (let ((e (crea-editor "sol" "")))
          (list (editor-antes (editado e 'borrar)) (editor-antes e)))
        '("so" "sol"))

(probar "B: el registro" (crea-editor-b "hola" " mundo") '(editor-b "hola mundo" 4))
(probar "B: lo de antes" (editor-b-antes (crea-editor-b "hola" " mundo")) "hola")
(probar "B: lo de después" (editor-b-despues (crea-editor-b "hola" " mundo")) " mundo")
(probar "B: el cursor al principio"
        (list (editor-b-antes (crea-editor-b "" "sol")) (editor-b-despues (crea-editor-b "" "sol")))
        '("" "sol"))
(probar "B: el cursor al final"
        (list (editor-b-antes (crea-editor-b "sol" "")) (editor-b-despues (crea-editor-b "sol" "")))
        '("sol" ""))

(probar "C directo: escribir" (editado-c (crea-editor-c "hol" " mundo") #\a) (crea-editor-c "hola" " mundo"))
(probar "C directo: las listas" (editado-c (crea-editor-c "ho" "") #\l) '(editor-c (#\l #\o #\h) ()))
(probar "C directo: borrar" (editado-c (crea-editor-c "holas" "") 'borrar) (crea-editor-c "hola" ""))
(probar "C directo: borrar al principio" (editado-c (crea-editor-c "" "x") 'borrar) (crea-editor-c "" "x"))
(probar "C directo: a la izquierda" (editado-c (crea-editor-c "hola" "") 'izquierda) (crea-editor-c "hol" "a"))
(probar "C directo: a la izquierda al principio" (editado-c (crea-editor-c "" "a") 'izquierda) (crea-editor-c "" "a"))
(probar "C directo: a la derecha" (editado-c (crea-editor-c "ho" "la") 'derecha) (crea-editor-c "hol" "a"))
(probar "C directo: a la derecha al final" (editado-c (crea-editor-c "ho" "") 'derecha) (crea-editor-c "ho" ""))
(probar "C directo: varias teclas"
        (editado-c (editado-c (editado-c (crea-editor-c "mar" "") 'izquierda) 'izquierda) #\e)
        (crea-editor-c "me" "ar"))

(define casa (crea-domicilio "San Martín" 2345 "Santa Fe" "Santa Fe" 3000))
(define taller (crea-domicilio "Belgrano" 80 "Rafaela" "Santa Fe" 2300))
(define oficina (crea-domicilio "Colón" 1200 "Córdoba" "Córdoba" 5000))

(probar "de la provincia" (de-la-provincia? taller "Santa Fe") #t)
(probar "de otra provincia" (de-la-provincia? oficina "Santa Fe") #f)
(probar "el domicilio como texto" (domicilio-como-texto casa) "San Martín 2345, 3000 Santa Fe (Santa Fe)")
(probar "otro domicilio como texto" (domicilio-como-texto taller) "Belgrano 80, 2300 Rafaela (Santa Fe)")
(probar "el menor código postal" (menor-codigo-postal (list casa oficina taller)) 2300)
(probar "el menor, primero" (menor-codigo-postal (list taller casa)) 2300)
(probar "un solo domicilio" (menor-codigo-postal (list oficina)) 5000)

; La parte A, sin cambiar una letra, con la representación B.
(define crea-editor crea-editor-b)
(define editor-antes editor-b-antes)
(define editor-despues editor-b-despues)

(probar "con texto y posición: la representación cambió" (crea-editor "hola" "") '(editor-b "hola" 4))
(probar "con texto y posición: escribir" (editado (crea-editor "hol" "") #\a) (crea-editor "hola" ""))
(probar "con texto y posición: borrar" (editado (crea-editor "holas" " mundo") 'borrar) (crea-editor "hola" " mundo"))
(probar "con texto y posición: a la izquierda" (editado (crea-editor "hola" "") 'izquierda) (crea-editor "hol" "a"))
(probar "con texto y posición: a la izquierda al principio" (editado (crea-editor "" "sol") 'izquierda) (crea-editor "" "sol"))
(probar "con texto y posición: a la derecha" (editado (crea-editor "ho" "la") 'derecha) (crea-editor "hol" "a"))
(probar "con texto y posición: a la derecha al final" (editado (crea-editor "sol" "") 'derecha) (crea-editor "sol" ""))
(probar "con texto y posición: varias teclas"
        (editado (editado (editado (crea-editor "mar" "") 'izquierda) 'izquierda) #\e)
        (crea-editor "me" "ar"))

; Y con la representación C.
(define crea-editor crea-editor-c)
(define editor-antes editor-c-antes)
(define editor-despues editor-c-despues)

(probar "con lista invertida: la representación cambió" (crea-editor "sol" "") '(editor-c (#\l #\o #\s) ()))
(probar "con lista invertida: escribir" (editado (crea-editor "hol" "") #\a) (crea-editor "hola" ""))
(probar "con lista invertida: borrar" (editado (crea-editor "holas" " mundo") 'borrar) (crea-editor "hola" " mundo"))
(probar "con lista invertida: borrar al principio" (editado (crea-editor "" "hola") 'borrar) (crea-editor "" "hola"))
(probar "con lista invertida: a la izquierda" (editado (crea-editor "hola" "") 'izquierda) (crea-editor "hol" "a"))
(probar "con lista invertida: a la derecha" (editado (crea-editor "ho" "la") 'derecha) (crea-editor "hol" "a"))
(probar "con lista invertida: varias teclas"
        (editado (editado (editado (crea-editor "mar" "") 'izquierda) 'izquierda) #\e)
        (crea-editor "me" "ar"))
