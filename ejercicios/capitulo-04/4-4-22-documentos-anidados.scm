; fuentes: HtDP1e-ext-10, CS2500-F16-Ex2-4
;;; propuesto
; Una página: un encabezado y un cuerpo. El cuerpo es una lista cuyos
; elementos son palabras (cadenas) y páginas anidadas.
; firma: cadena (lista-de (cadena o pagina)) -> pagina
(define (crea-pagina encabezado cuerpo)
  (list 'pagina encabezado cuerpo))

; firma: pagina -> cadena
(define (pagina-encabezado p)
  (cadr p))

; firma: pagina -> (lista-de (cadena o pagina))
(define (pagina-cuerpo p)
  (caddr p))

; firma: a -> booleano
(define (pagina? x)
  (and (pair? x) (eq? (car x) 'pagina)))

; A. Cuántas palabras hay en los cuerpos de la página y de todas las
; anidadas; los encabezados no cuentan.
; (cantidad-de-palabras
;   (crea-pagina "Tema" (list "uno" (crea-pagina "Sub" (list "dos" "tres")))))  ; ⇒ 3
; firma: pagina -> natural
(define (cantidad-de-palabras p)
  ...)

; firma: (lista-de (cadena o pagina)) -> natural
(define (cantidad-de-palabras-cuerpo cu)
  ...)

; B. Los encabezados de la página y de todas las anidadas, cada página
; antes que las que tiene adentro, en el orden del cuerpo.
; firma: pagina -> (lista-de cadena)
(define (encabezados p)
  ...)

; firma: (lista-de (cadena o pagina)) -> (lista-de cadena)
(define (encabezados-cuerpo cu)
  ...)

; Una enumeración: una lista de ítems, con viñetas (punteada) o con
; números (numerada). Un ítem es una lista de palabras, y una palabra es
; una cadena o una enumeración anidada.
; firma: (lista-de item) -> enumeracion
(define (crea-punteada items)
  (list 'punteada items))

; firma: (lista-de item) -> enumeracion
(define (crea-numerada items)
  (list 'numerada items))

; firma: a -> booleano
(define (punteada? x)
  (and (pair? x) (eq? (car x) 'punteada)))

; firma: a -> booleano
(define (numerada? x)
  (and (pair? x) (eq? (car x) 'numerada)))

; firma: a -> booleano
(define (enumeracion? x)
  (or (punteada? x) (numerada? x)))

; firma: enumeracion -> (lista-de item)
(define (enumeracion-items e)
  (cadr e))

; firma: (lista-de (cadena o enumeracion)) -> item
(define (crea-item palabras)
  (list 'item palabras))

; firma: item -> (lista-de (cadena o enumeracion))
(define (item-palabras i)
  (cadr i))

; C. La enumeración sin ninguna aparición de la palabra prohibida, a
; cualquier profundidad, con la misma forma en todo lo demás.
; firma: cadena enumeracion -> enumeracion
(define (depurada prohibida e)
  ...)

; firma: cadena (lista-de item) -> (lista-de item)
(define (items-depurados prohibida li)
  ...)

; firma: cadena item -> item
(define (item-depurado prohibida i)
  ...)

; firma: cadena (lista-de (cadena o enumeracion)) -> (lista-de (cadena o enumeracion))
(define (palabras-depuradas prohibida lp)
  ...)
;;; solucion
; firma: cadena (lista-de (cadena o pagina)) -> pagina
(define (crea-pagina encabezado cuerpo)
  (list 'pagina encabezado cuerpo))

; firma: pagina -> cadena
(define (pagina-encabezado p)
  (cadr p))

; firma: pagina -> (lista-de (cadena o pagina))
(define (pagina-cuerpo p)
  (caddr p))

; firma: a -> booleano
(define (pagina? x)
  (and (pair? x) (eq? (car x) 'pagina)))

; A. Una página tiene las palabras de su cuerpo.
; firma: pagina -> natural
(define (cantidad-de-palabras p)
  (cantidad-de-palabras-cuerpo (pagina-cuerpo p)))

; El cuerpo mezcla dos clases: string? dice cuál es el primero.
; firma: (lista-de (cadena o pagina)) -> natural
(define (cantidad-de-palabras-cuerpo cu)
  (cond ((null? cu) 0)
        ((string? (car cu))
         (+ 1 (cantidad-de-palabras-cuerpo (cdr cu))))
        (else
         (+ (cantidad-de-palabras (car cu))
            (cantidad-de-palabras-cuerpo (cdr cu))))))

; B. El encabezado de la página, y después los de su cuerpo.
; firma: pagina -> (lista-de cadena)
(define (encabezados p)
  (cons (pagina-encabezado p)
        (encabezados-cuerpo (pagina-cuerpo p))))

; Una palabra no aporta encabezados; una página, los suyos.
; firma: (lista-de (cadena o pagina)) -> (lista-de cadena)
(define (encabezados-cuerpo cu)
  (cond ((null? cu) '())
        ((string? (car cu))
         (encabezados-cuerpo (cdr cu)))
        (else
         (append (encabezados (car cu))
                 (encabezados-cuerpo (cdr cu))))))

; firma: (lista-de item) -> enumeracion
(define (crea-punteada items)
  (list 'punteada items))

; firma: (lista-de item) -> enumeracion
(define (crea-numerada items)
  (list 'numerada items))

; firma: a -> booleano
(define (punteada? x)
  (and (pair? x) (eq? (car x) 'punteada)))

; firma: a -> booleano
(define (numerada? x)
  (and (pair? x) (eq? (car x) 'numerada)))

; firma: a -> booleano
(define (enumeracion? x)
  (or (punteada? x) (numerada? x)))

; firma: enumeracion -> (lista-de item)
(define (enumeracion-items e)
  (cadr e))

; firma: (lista-de (cadena o enumeracion)) -> item
(define (crea-item palabras)
  (list 'item palabras))

; firma: item -> (lista-de (cadena o enumeracion))
(define (item-palabras i)
  (cadr i))

; C. Cuatro clases de datos, cuatro funciones. La enumeración conserva
; su variante: una punteada sigue punteada.
; firma: cadena enumeracion -> enumeracion
(define (depurada prohibida e)
  (if (punteada? e)
      (crea-punteada (items-depurados prohibida (enumeracion-items e)))
      (crea-numerada (items-depurados prohibida (enumeracion-items e)))))

; firma: cadena (lista-de item) -> (lista-de item)
(define (items-depurados prohibida li)
  (if (null? li)
      '()
      (cons (item-depurado prohibida (car li))
            (items-depurados prohibida (cdr li)))))

; firma: cadena item -> item
(define (item-depurado prohibida i)
  (crea-item (palabras-depuradas prohibida (item-palabras i))))

; Tres casos: la palabra prohibida se saltea, otra cadena se queda, y
; una enumeración anidada se depura.
; firma: cadena (lista-de (cadena o enumeracion)) -> (lista-de (cadena o enumeracion))
(define (palabras-depuradas prohibida lp)
  (cond ((null? lp) '())
        ((not (string? (car lp)))
         (cons (depurada prohibida (car lp))
               (palabras-depuradas prohibida (cdr lp))))
        ((string=? prohibida (car lp))
         (palabras-depuradas prohibida (cdr lp)))
        (else
         (cons (car lp)
               (palabras-depuradas prohibida (cdr lp))))))
;;; alternativa sobre
; firma: cadena (lista-de (cadena o pagina)) -> pagina
(define (crea-pagina encabezado cuerpo)
  (list 'pagina encabezado cuerpo))

; firma: pagina -> cadena
(define (pagina-encabezado p)
  (cadr p))

; firma: pagina -> (lista-de (cadena o pagina))
(define (pagina-cuerpo p)
  (caddr p))

; firma: a -> booleano
(define (pagina? x)
  (and (pair? x) (eq? (car x) 'pagina)))

; A, preguntando primero si es una página.
; firma: pagina -> natural
(define (cantidad-de-palabras p)
  (cantidad-de-palabras-cuerpo (pagina-cuerpo p)))

; firma: (lista-de (cadena o pagina)) -> natural
(define (cantidad-de-palabras-cuerpo cu)
  (if (null? cu)
      0
      (+ (if (pagina? (car cu))
             (cantidad-de-palabras (car cu))
             1)
         (cantidad-de-palabras-cuerpo (cdr cu)))))

; B sin append: cada función pone sus encabezados delante de resto,
; como preorden-sobre de la sección 4.2.
; firma: pagina (lista-de cadena) -> (lista-de cadena)
(define (encabezados-sobre p resto)
  (cons (pagina-encabezado p)
        (encabezados-cuerpo-sobre (pagina-cuerpo p) resto)))

; firma: (lista-de (cadena o pagina)) (lista-de cadena) -> (lista-de cadena)
(define (encabezados-cuerpo-sobre cu resto)
  (cond ((null? cu) resto)
        ((pagina? (car cu))
         (encabezados-sobre (car cu)
                            (encabezados-cuerpo-sobre (cdr cu) resto)))
        (else (encabezados-cuerpo-sobre (cdr cu) resto))))

; firma: pagina -> (lista-de cadena)
(define (encabezados p)
  (encabezados-sobre p '()))

; firma: (lista-de (cadena o pagina)) -> (lista-de cadena)
(define (encabezados-cuerpo cu)
  (encabezados-cuerpo-sobre cu '()))

; firma: (lista-de item) -> enumeracion
(define (crea-punteada items)
  (list 'punteada items))

; firma: (lista-de item) -> enumeracion
(define (crea-numerada items)
  (list 'numerada items))

; firma: a -> booleano
(define (punteada? x)
  (and (pair? x) (eq? (car x) 'punteada)))

; firma: a -> booleano
(define (numerada? x)
  (and (pair? x) (eq? (car x) 'numerada)))

; firma: a -> booleano
(define (enumeracion? x)
  (or (punteada? x) (numerada? x)))

; firma: enumeracion -> (lista-de item)
(define (enumeracion-items e)
  (cadr e))

; firma: (lista-de (cadena o enumeracion)) -> item
(define (crea-item palabras)
  (list 'item palabras))

; firma: item -> (lista-de (cadena o enumeracion))
(define (item-palabras i)
  (cadr i))

; C con la variante elegida en un solo lugar: los ítems se depuran una
; vez, y el if solo decide el constructor.
; firma: cadena enumeracion -> enumeracion
(define (depurada prohibida e)
  (let ((items (items-depurados prohibida (enumeracion-items e))))
    (if (punteada? e)
        (crea-punteada items)
        (crea-numerada items))))

; firma: cadena (lista-de item) -> (lista-de item)
(define (items-depurados prohibida li)
  (if (null? li)
      '()
      (cons (item-depurado prohibida (car li))
            (items-depurados prohibida (cdr li)))))

; firma: cadena item -> item
(define (item-depurado prohibida i)
  (crea-item (palabras-depuradas prohibida (item-palabras i))))

; firma: cadena (lista-de (cadena o enumeracion)) -> (lista-de (cadena o enumeracion))
(define (palabras-depuradas prohibida lp)
  (cond ((null? lp) '())
        ((enumeracion? (car lp))
         (cons (depurada prohibida (car lp))
               (palabras-depuradas prohibida (cdr lp))))
        ((string=? prohibida (car lp))
         (palabras-depuradas prohibida (cdr lp)))
        (else
         (cons (car lp)
               (palabras-depuradas prohibida (cdr lp))))))
;;; pruebas
; La guía, armada con el crea-pagina que esté definido al llamarla.
(define (guia)
  (crea-pagina "Guía de viaje"
               (list "Mendoza" "tiene" "vino"
                     (crea-pagina "Clima" (list "seco" "y" "soleado"))
                     "y" "montañas"
                     (crea-pagina "Transporte"
                                  (list "micro"
                                        (crea-pagina "Horarios" (list "cada" "hora"))
                                        "o" "auto")))))
(probar "A: la guía"
        (cantidad-de-palabras (guia))
        13)
(probar "A: una página sin cuerpo"
        (cantidad-de-palabras (crea-pagina "Vacía" '()))
        0)
(probar "A: solo páginas anidadas, sin palabras"
        (cantidad-de-palabras
         (crea-pagina "A" (list (crea-pagina "B" '()) (crea-pagina "C" '()))))
        0)
(probar "A: el cuerpo vacío"
        (cantidad-de-palabras-cuerpo '())
        0)
(probar "A: un cuerpo de palabras sueltas"
        (cantidad-de-palabras-cuerpo (list "a" "b" "c" "d"))
        4)
(probar "B: la guía"
        (encabezados (guia))
        '("Guía de viaje" "Clima" "Transporte" "Horarios"))
(probar "B: una página sin anidadas"
        (encabezados (crea-pagina "Sola" (list "una" "palabra")))
        '("Sola"))
(probar "B: dos niveles de anidadas"
        (encabezados
         (crea-pagina "A" (list (crea-pagina "B" (list (crea-pagina "C" '())))
                                (crea-pagina "D" '()))))
        '("A" "B" "C" "D"))
(probar "B: un cuerpo sin páginas"
        (encabezados-cuerpo (list "x" "y"))
        '())
(define (receta)
  (crea-numerada
   (list (crea-item (list "hervir" "agua"))
         (crea-item (list "agregar" "sal"
                          (crea-punteada (list (crea-item (list "fina"))
                                               (crea-item (list "gruesa" "sal"))))))
         (crea-item (list "servir")))))
(probar "C: una palabra en dos niveles"
        (depurada "sal" (receta))
        (crea-numerada
         (list (crea-item (list "hervir" "agua"))
               (crea-item (list "agregar"
                                (crea-punteada (list (crea-item (list "fina"))
                                                     (crea-item (list "gruesa"))))))
               (crea-item (list "servir")))))
(probar "C: una palabra que no está deja todo igual"
        (depurada "pimienta" (receta))
        (receta))
(probar "C: una punteada sigue punteada"
        (depurada "no"
                  (crea-punteada (list (crea-item (list "no" "si" "no")))))
        (crea-punteada (list (crea-item (list "si")))))
(probar "C: un ítem que se queda sin palabras"
        (depurada "x" (crea-numerada (list (crea-item (list "x")) (crea-item (list "y")))))
        (crea-numerada (list (crea-item '()) (crea-item (list "y")))))
(probar "C: una enumeración sin ítems"
        (depurada "x" (crea-punteada '()))
        (crea-punteada '()))
(probar "C: la lista de palabras, con una enumeración adentro"
        (palabras-depuradas "b"
                            (list "a" "b" (crea-numerada (list (crea-item (list "b" "c"))))))
        (list "a" (crea-numerada (list (crea-item (list "c"))))))
(probar "C: un ítem"
        (item-depurado "b" (crea-item (list "b" "a" "b")))
        (crea-item (list "a")))
(define (crea-pagina encabezado cuerpo)
  (list 'pagina cuerpo encabezado))
(define (pagina-encabezado p)
  (caddr p))
(define (pagina-cuerpo p)
  (cadr p))
(probar "con otra representación: la página se escribe distinto"
        (crea-pagina "T" (list "a"))
        '(pagina ("a") "T"))
(probar "con otra representación: A con la guía"
        (cantidad-de-palabras (guia))
        13)
(probar "con otra representación: B con la guía"
        (encabezados (guia))
        '("Guía de viaje" "Clima" "Transporte" "Horarios"))
