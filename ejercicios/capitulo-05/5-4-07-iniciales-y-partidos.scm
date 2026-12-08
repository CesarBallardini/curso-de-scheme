; fuentes: MK-PL
;;; propuesto
; Sin recursión: con filtrar, rechazados, map y mapeo-aplanado, que el
; bloque trae escritos con iniciales y sigla.
; A. iniciales-de-las-largas: la cadena de las iniciales de las palabras
;    de más de una letra, tal como están escritas.
; B. sigla-sin-articulos: la sigla de las palabras que no están en la
;    lista articulos.
; C. partidos: los pares (local . visitante) del primer equipo de cada
;    lista, del segundo de cada una, y así, sin los de un equipo contra
;    sí mismo. Las dos listas tienen el mismo largo.
; D. partidos-de-ida-y-vuelta: cada equipo contra cada uno de los otros,
;    como local y como visitante: primero todos los partidos del primer
;    equipo como local, en el orden de la lista, después los del segundo,
;    y así.
; E. pizzas-de: cuántas pizzas enteras de un sabor hay que pedir para
;    cubrir las porciones pedidas de ese sabor. Cada pedido es un par
;    (sabor . porciones), y cada pizza tiene 8 porciones.
; (iniciales-de-las-largas '("sistemas" "y" "redes" "a" "distancia")) ; ⇒ "srd"
; (sigla-sin-articulos '("banco" "de" "la" "nación" "argentina") '("de" "la" "el"))
; ; ⇒ "BNA"
; (partidos '(colon union rafaela) '(union union patronato))
; ; ⇒ ((colon . union) (rafaela . patronato))
; (partidos-de-ida-y-vuelta '(colon union))   ; ⇒ ((colon . union) (union . colon))
; (pizzas-de 'muzza '((muzza . 3) (fugazza . 2) (muzza . 6))) ; ⇒ 2

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 5-4-01: los elementos de l que no cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; De la sección 5.2: aplica f a cada elemento y junta las listas.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; Del ejercicio 5-1-31: las palabras son cadenas no vacías.
; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

; firma: (lista-de cadena) -> cadena
(define (sigla palabras)
  (list->string (map char-upcase (iniciales palabras))))

; firma: (lista-de cadena) -> cadena
(define (iniciales-de-las-largas palabras)
  ...)

; firma: (lista-de cadena) (lista-de cadena) -> cadena
(define (sigla-sin-articulos palabras articulos)
  ...)

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (partidos locales visitantes)
  ...)

; firma: (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (partidos-de-ida-y-vuelta equipos)
  ...)

; firma: simbolo (lista-de (par-de simbolo natural)) -> natural
(define (pizzas-de sabor pedidos)
  ...)
;;; solucion
; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejercicio 5-4-01: los elementos de l que no cumplen p.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; De la sección 5.2: aplica f a cada elemento y junta las listas.
; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; Del ejercicio 5-1-31: las palabras son cadenas no vacías.
; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

; firma: (lista-de cadena) -> cadena
(define (sigla palabras)
  (list->string (map char-upcase (iniciales palabras))))

; Primero se filtra, y después se toman las iniciales.
; firma: (lista-de cadena) -> cadena
(define (iniciales-de-las-largas palabras)
  (list->string
   (iniciales (filtrar (lambda (p) (> (string-length p) 1)) palabras))))

; Se rechazan las palabras que están en articulos.
; firma: (lista-de cadena) (lista-de cadena) -> cadena
(define (sigla-sin-articulos palabras articulos)
  (sigla (rechazados (lambda (p) (member p articulos)) palabras)))

; map de dos listas arma los pares; rechazados quita los de un equipo
; contra sí mismo.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (partidos locales visitantes)
  (rechazados (lambda (partido) (eq? (car partido) (cdr partido)))
              (map cons locales visitantes)))

; Para cada local, sus partidos contra todos los equipos; después se
; quitan los de un equipo contra sí mismo.
; firma: (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (partidos-de-ida-y-vuelta equipos)
  (rechazados (lambda (partido) (eq? (car partido) (cdr partido)))
              (mapeo-aplanado (lambda (local)
                                (map (lambda (visitante) (cons local visitante))
                                     equipos))
                              equipos)))

; Las porciones del sabor, sumadas; y el techo de porciones / 8: el
; cociente, y una pizza más si sobra alguna porción.
; firma: simbolo (lista-de (par-de simbolo natural)) -> natural
(define (pizzas-de sabor pedidos)
  (let ((porciones
         (apply + (map cdr (filtrar (lambda (pedido) (eq? (car pedido) sabor))
                                    pedidos)))))
    (+ (quotient porciones 8)
       (if (= (remainder porciones 8) 0) 0 1))))
;;; alternativa otras-cuentas
; La pregunta al revés con filtrar y not, el map anidado aplanado con
; apply append, y el techo con un solo cociente.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

; firma: (lista-de cadena) -> cadena
(define (sigla palabras)
  (list->string (map char-upcase (iniciales palabras))))

; firma: (lista-de cadena) -> cadena
(define (iniciales-de-las-largas palabras)
  (list->string
   (map (lambda (p) (string-ref p 0))
        (filtrar (lambda (p) (> (string-length p) 1)) palabras))))

; firma: (lista-de cadena) (lista-de cadena) -> cadena
(define (sigla-sin-articulos palabras articulos)
  (sigla (filtrar (lambda (p) (not (member p articulos))) palabras)))

; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (partidos locales visitantes)
  (filtrar (lambda (partido) (not (eq? (car partido) (cdr partido))))
           (map cons locales visitantes)))

; Cada local da la lista de sus partidos contra los otros, ya filtrada;
; apply append junta esas listas.
; firma: (lista-de simbolo) -> (lista-de (par-de simbolo simbolo))
(define (partidos-de-ida-y-vuelta equipos)
  (apply append
         (map (lambda (local)
                (map (lambda (visitante) (cons local visitante))
                     (filtrar (lambda (e) (not (eq? e local))) equipos)))
              equipos)))

; Sumar 7 antes de dividir redondea hacia arriba: 9 porciones son
; (9 + 7) / 8 = 2 pizzas, y 8 porciones son 15 / 8 = 1.
; firma: simbolo (lista-de (par-de simbolo natural)) -> natural
(define (pizzas-de sabor pedidos)
  (quotient (+ (apply + (map cdr (filtrar (lambda (pedido) (eq? (car pedido) sabor))
                                          pedidos)))
               7)
            8))
;;; pruebas
(probar "A: sin las de una letra"
        (iniciales-de-las-largas '("sistemas" "y" "redes" "a" "distancia"))
        "srd")
(probar "A: tal como están escritas" (iniciales-de-las-largas '("Mar" "del" "Plata")) "MdP")
(probar "A: la vacía" (iniciales-de-las-largas '()) "")
(probar "A: todas de una letra" (iniciales-de-las-largas '("a" "y" "o")) "")
(probar "A: una palabra vacía tampoco cuenta" (iniciales-de-las-largas '("" "uno")) "u")
(probar "A: una sola" (iniciales-de-las-largas '("ok")) "o")

(probar "B: sin artículos"
        (sigla-sin-articulos '("banco" "de" "la" "nación" "argentina") '("de" "la" "el"))
        "BNA")
(probar "B: otra lista de artículos"
        (sigla-sin-articulos '("tren" "de" "las" "sierras") '("las"))
        "TDS")
(probar "B: sin artículos que quitar"
        (sigla-sin-articulos '("tren" "de" "las" "sierras") '())
        "TDLS")
(probar "B: todas son artículos" (sigla-sin-articulos '("el" "la") '("la" "el")) "")
(probar "B: la vacía" (sigla-sin-articulos '() '("de")) "")

(probar "C: uno contra sí mismo"
        (partidos '(colon union rafaela) '(union union patronato))
        '((colon . union) (rafaela . patronato)))
(probar "C: ninguno repetido"
        (partidos '(colon rafaela) '(union patronato))
        '((colon . union) (rafaela . patronato)))
(probar "C: todos contra sí mismos" (partidos '(colon union) '(colon union)) '())
(probar "C: las vacías" (partidos '() '()) '())
(probar "C: el mismo equipo en otra posición"
        (partidos '(colon union) '(union colon))
        '((colon . union) (union . colon)))

(probar "D: tres equipos"
        (partidos-de-ida-y-vuelta '(colon union rafaela))
        '((colon . union) (colon . rafaela) (union . colon)
          (union . rafaela) (rafaela . colon) (rafaela . union)))
(probar "D: dos equipos" (partidos-de-ida-y-vuelta '(colon union))
        '((colon . union) (union . colon)))
(probar "D: un equipo no juega" (partidos-de-ida-y-vuelta '(colon)) '())
(probar "D: ninguno" (partidos-de-ida-y-vuelta '()) '())
(probar "D: con cinco equipos, 5 × 4 partidos"
        (length (partidos-de-ida-y-vuelta '(a b c d e)))
        20)

(probar "E: nueve porciones, dos pizzas"
        (pizzas-de 'muzza '((muzza . 3) (fugazza . 2) (muzza . 6)))
        2)
(probar "E: otro sabor" (pizzas-de 'fugazza '((muzza . 3) (fugazza . 2) (muzza . 6))) 1)
(probar "E: un sabor que nadie pidió" (pizzas-de 'napolitana '((muzza . 3))) 0)
(probar "E: justo ocho" (pizzas-de 'muzza '((muzza . 5) (muzza . 3))) 1)
(probar "E: dieciséis" (pizzas-de 'muzza '((muzza . 16))) 2)
(probar "E: diecisiete" (pizzas-de 'muzza '((muzza . 10) (fugazza . 4) (muzza . 7))) 3)
(probar "E: sin pedidos" (pizzas-de 'muzza '()) 0)
