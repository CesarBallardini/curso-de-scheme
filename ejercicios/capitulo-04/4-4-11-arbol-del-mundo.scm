; fuentes: 61A-N5a, 61A-F1.P3
;;; propuesto
; El árbol del mundo: la raíz es el mundo, sus hijos los países, los
; hijos de cada país sus provincias, y los de cada provincia sus
; ciudades, que son las hojas. Escribir:
; A. ciudades, los nombres de las ciudades de un árbol, de izquierda a
;    derecha, con ciudades-bosque para un bosque;
; B. pais-de, el nombre del país en el que está un lugar (el nodo del
;    nivel 2 en el camino hasta él), o #f si el lugar no está o es el
;    mundo; camino-hasta ya está escrita;
; C. en-mayusculas, una cadena con sus letras en mayúsculas, y
;    arbol-en-mayusculas, el árbol con todos los nombres en mayúsculas,
;    con bosque-en-mayusculas;
; D. completar cada ... de ciudades-san, que devuelve las ciudades cuya
;    primera palabra es «San», con la operación que corresponde.
; (ciudades-san mundo)
;   ; ⇒ ("San Juan" "San Francisco" "San Antonio" "San José de Mayo")

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define mundo
  (crea-nodo
   "Mundo"
   (list (crea-nodo "Argentina"
                    (list (crea-nodo "Santa Fe"
                                     (list (crea-nodo "Rosario" '())
                                           (crea-nodo "Santa Fe" '())
                                           (crea-nodo "Rafaela" '())))
                          (crea-nodo "San Juan"
                                     (list (crea-nodo "San Juan" '())
                                           (crea-nodo "Caucete" '())))
                          (crea-nodo "Córdoba"
                                     (list (crea-nodo "Córdoba" '())
                                           (crea-nodo "San Francisco" '())
                                           (crea-nodo "Río Cuarto" '())))))
         (crea-nodo "Chile"
                    (list (crea-nodo "Valparaíso"
                                     (list (crea-nodo "Valparaíso" '())
                                           (crea-nodo "San Antonio" '())))
                          (crea-nodo "Biobío"
                                     (list (crea-nodo "Concepción" '())))))
         (crea-nodo "Uruguay"
                    (list (crea-nodo "Salto"
                                     (list (crea-nodo "Salto" '())))
                          (crea-nodo "San José"
                                     (list (crea-nodo "San José de Mayo" '())
                                           (crea-nodo "Libertad" '()))))))))

; El camino desde la raíz hasta x, o () si x no está (del ejemplo
; 4-4-caminos).
; firma: a (arbol-nario-de a) -> (lista-de a)
(define (camino-hasta x a)
  (if (equal? x (nodo-valor a))
      (list x)
      (let ((resto (camino-hasta-bosque x (nodo-hijos a))))
        (if (null? resto)
            '()
            (cons (nodo-valor a) resto)))))

; firma: a (bosque-de a) -> (lista-de a)
(define (camino-hasta-bosque x b)
  (if (null? b)
      '()
      (let ((encontrado (camino-hasta x (car b))))
        (if (null? encontrado)
            (camino-hasta-bosque x (cdr b))
            encontrado))))

; ¿La primera palabra del nombre es «San»?
; firma: cadena -> booleano
(define (empieza-con-san? nombre)
  (and (>= (string-length nombre) 4)
       (string=? (substring nombre 0 4) "San ")))

; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades a)
  ...)

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-bosque b)
  ...)

; firma: cadena (arbol-nario-de cadena) -> cadena o #f
(define (pais-de lugar m)
  ...)

; firma: cadena -> cadena
(define (en-mayusculas s)
  ...)

; firma: (arbol-nario-de cadena) -> (arbol-nario-de cadena)
(define (arbol-en-mayusculas a)
  ...)

; firma: (bosque-de cadena) -> (bosque-de cadena)
(define (bosque-en-mayusculas b)
  ...)

; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades-san a)
  (if (null? (... a))
      (if (empieza-con-san? (... a))
          (list (... a))
          '())
      (ciudades-san-bosque (... a))))

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-san-bosque b)
  (if (null? b)
      '()
      (append (ciudades-san (... b))
              (ciudades-san-bosque (... b)))))
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define mundo
  (crea-nodo
   "Mundo"
   (list (crea-nodo "Argentina"
                    (list (crea-nodo "Santa Fe"
                                     (list (crea-nodo "Rosario" '())
                                           (crea-nodo "Santa Fe" '())
                                           (crea-nodo "Rafaela" '())))
                          (crea-nodo "San Juan"
                                     (list (crea-nodo "San Juan" '())
                                           (crea-nodo "Caucete" '())))
                          (crea-nodo "Córdoba"
                                     (list (crea-nodo "Córdoba" '())
                                           (crea-nodo "San Francisco" '())
                                           (crea-nodo "Río Cuarto" '())))))
         (crea-nodo "Chile"
                    (list (crea-nodo "Valparaíso"
                                     (list (crea-nodo "Valparaíso" '())
                                           (crea-nodo "San Antonio" '())))
                          (crea-nodo "Biobío"
                                     (list (crea-nodo "Concepción" '())))))
         (crea-nodo "Uruguay"
                    (list (crea-nodo "Salto"
                                     (list (crea-nodo "Salto" '())))
                          (crea-nodo "San José"
                                     (list (crea-nodo "San José de Mayo" '())
                                           (crea-nodo "Libertad" '()))))))))

; El camino desde la raíz hasta x, o () si x no está (del ejemplo
; 4-4-caminos).
; firma: a (arbol-nario-de a) -> (lista-de a)
(define (camino-hasta x a)
  (if (equal? x (nodo-valor a))
      (list x)
      (let ((resto (camino-hasta-bosque x (nodo-hijos a))))
        (if (null? resto)
            '()
            (cons (nodo-valor a) resto)))))

; firma: a (bosque-de a) -> (lista-de a)
(define (camino-hasta-bosque x b)
  (if (null? b)
      '()
      (let ((encontrado (camino-hasta x (car b))))
        (if (null? encontrado)
            (camino-hasta-bosque x (cdr b))
            encontrado))))

; ¿La primera palabra del nombre es «San»?
; firma: cadena -> booleano
(define (empieza-con-san? nombre)
  (and (>= (string-length nombre) 4)
       (string=? (substring nombre 0 4) "San ")))

; Una ciudad es una hoja: su nombre es la única ciudad. Un nodo con
; hijos tiene las ciudades de su bosque.
; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades a)
  (if (nodo-hoja? a)
      (list (nodo-valor a))
      (ciudades-bosque (nodo-hijos a))))

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-bosque b)
  (if (null? b)
      '()
      (append (ciudades (car b))
              (ciudades-bosque (cdr b)))))

; El camino hasta un lugar empieza en el mundo; su segundo elemento es
; el país. Un camino es una lista común: cadr no toca ningún nodo.
; firma: cadena (arbol-nario-de cadena) -> cadena o #f
(define (pais-de lugar m)
  (let ((camino (camino-hasta lugar m)))
    (if (or (null? camino) (null? (cdr camino)))
        #f
        (cadr camino))))

; firma: cadena -> cadena
(define (en-mayusculas s)
  (list->string (letras-en-mayusculas (string->list s))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (letras-en-mayusculas l)
  (if (null? l)
      '()
      (cons (char-upcase (car l))
            (letras-en-mayusculas (cdr l)))))

; Un árbol nuevo, de la misma forma: el valor cambia, y el bosque se
; arma de nuevo, árbol por árbol.
; firma: (arbol-nario-de cadena) -> (arbol-nario-de cadena)
(define (arbol-en-mayusculas a)
  (crea-nodo (en-mayusculas (nodo-valor a))
             (bosque-en-mayusculas (nodo-hijos a))))

; firma: (bosque-de cadena) -> (bosque-de cadena)
(define (bosque-en-mayusculas b)
  (if (null? b)
      '()
      (cons (arbol-en-mayusculas (car b))
            (bosque-en-mayusculas (cdr b)))))

; Sobre un nodo, los selectores; sobre un bosque, car y cdr.
; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades-san a)
  (if (null? (nodo-hijos a))
      (if (empieza-con-san? (nodo-valor a))
          (list (nodo-valor a))
          '())
      (ciudades-san-bosque (nodo-hijos a))))

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-san-bosque b)
  (if (null? b)
      '()
      (append (ciudades-san (car b))
              (ciudades-san-bosque (cdr b)))))
;;; alternativa pais-por-pais
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define mundo
  (crea-nodo
   "Mundo"
   (list (crea-nodo "Argentina"
                    (list (crea-nodo "Santa Fe"
                                     (list (crea-nodo "Rosario" '())
                                           (crea-nodo "Santa Fe" '())
                                           (crea-nodo "Rafaela" '())))
                          (crea-nodo "San Juan"
                                     (list (crea-nodo "San Juan" '())
                                           (crea-nodo "Caucete" '())))
                          (crea-nodo "Córdoba"
                                     (list (crea-nodo "Córdoba" '())
                                           (crea-nodo "San Francisco" '())
                                           (crea-nodo "Río Cuarto" '())))))
         (crea-nodo "Chile"
                    (list (crea-nodo "Valparaíso"
                                     (list (crea-nodo "Valparaíso" '())
                                           (crea-nodo "San Antonio" '())))
                          (crea-nodo "Biobío"
                                     (list (crea-nodo "Concepción" '())))))
         (crea-nodo "Uruguay"
                    (list (crea-nodo "Salto"
                                     (list (crea-nodo "Salto" '())))
                          (crea-nodo "San José"
                                     (list (crea-nodo "San José de Mayo" '())
                                           (crea-nodo "Libertad" '()))))))))

; El camino desde la raíz hasta x, o () si x no está (del ejemplo
; 4-4-caminos).
; firma: a (arbol-nario-de a) -> (lista-de a)
(define (camino-hasta x a)
  (if (equal? x (nodo-valor a))
      (list x)
      (let ((resto (camino-hasta-bosque x (nodo-hijos a))))
        (if (null? resto)
            '()
            (cons (nodo-valor a) resto)))))

; firma: a (bosque-de a) -> (lista-de a)
(define (camino-hasta-bosque x b)
  (if (null? b)
      '()
      (let ((encontrado (camino-hasta x (car b))))
        (if (null? encontrado)
            (camino-hasta-bosque x (cdr b))
            encontrado))))

; ¿La primera palabra del nombre es «San»?
; firma: cadena -> booleano
(define (empieza-con-san? nombre)
  (and (>= (string-length nombre) 4)
       (string=? (substring nombre 0 4) "San ")))

; Una ciudad es una hoja: su nombre es la única ciudad. Un nodo con
; hijos tiene las ciudades de su bosque.
; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades a)
  (if (nodo-hoja? a)
      (list (nodo-valor a))
      (ciudades-bosque (nodo-hijos a))))

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-bosque b)
  (if (null? b)
      '()
      (append (ciudades (car b))
              (ciudades-bosque (cdr b)))))


; firma: cadena -> cadena
(define (en-mayusculas s)
  (list->string (letras-en-mayusculas (string->list s))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (letras-en-mayusculas l)
  (if (null? l)
      '()
      (cons (char-upcase (car l))
            (letras-en-mayusculas (cdr l)))))

; Un árbol nuevo, de la misma forma: el valor cambia, y el bosque se
; arma de nuevo, árbol por árbol.
; firma: (arbol-nario-de cadena) -> (arbol-nario-de cadena)
(define (arbol-en-mayusculas a)
  (crea-nodo (en-mayusculas (nodo-valor a))
             (bosque-en-mayusculas (nodo-hijos a))))

; firma: (bosque-de cadena) -> (bosque-de cadena)
(define (bosque-en-mayusculas b)
  (if (null? b)
      '()
      (cons (arbol-en-mayusculas (car b))
            (bosque-en-mayusculas (cdr b)))))

; firma: a (arbol-nario-de a) -> booleano
(define (pertenece-nario? x a)
  (or (equal? x (nodo-valor a))
      (pertenece-bosque? x (nodo-hijos a))))

; firma: a (bosque-de a) -> booleano
(define (pertenece-bosque? x b)
  (and (not (null? b))
       (or (pertenece-nario? x (car b))
           (pertenece-bosque? x (cdr b)))))

; El primer país del bosque que contiene el lugar, o #f.
; firma: cadena (bosque-de cadena) -> cadena o #f
(define (pais-entre lugar paises)
  (cond ((null? paises) #f)
        ((pertenece-nario? lugar (car paises)) (nodo-valor (car paises)))
        (else (pais-entre lugar (cdr paises)))))

; Se pregunta país por país; el mundo no es de ningún país.
; firma: cadena (arbol-nario-de cadena) -> cadena o #f
(define (pais-de lugar m)
  (pais-entre lugar (nodo-hijos m)))

; Sobre un nodo, los selectores; sobre un bosque, car y cdr.
; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades-san a)
  (if (null? (nodo-hijos a))
      (if (empieza-con-san? (nodo-valor a))
          (list (nodo-valor a))
          '())
      (ciudades-san-bosque (nodo-hijos a))))

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-san-bosque b)
  (if (null? b)
      '()
      (append (ciudades-san (car b))
              (ciudades-san-bosque (cdr b)))))
;;; alternativa filtrando-ciudades
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

(define mundo
  (crea-nodo
   "Mundo"
   (list (crea-nodo "Argentina"
                    (list (crea-nodo "Santa Fe"
                                     (list (crea-nodo "Rosario" '())
                                           (crea-nodo "Santa Fe" '())
                                           (crea-nodo "Rafaela" '())))
                          (crea-nodo "San Juan"
                                     (list (crea-nodo "San Juan" '())
                                           (crea-nodo "Caucete" '())))
                          (crea-nodo "Córdoba"
                                     (list (crea-nodo "Córdoba" '())
                                           (crea-nodo "San Francisco" '())
                                           (crea-nodo "Río Cuarto" '())))))
         (crea-nodo "Chile"
                    (list (crea-nodo "Valparaíso"
                                     (list (crea-nodo "Valparaíso" '())
                                           (crea-nodo "San Antonio" '())))
                          (crea-nodo "Biobío"
                                     (list (crea-nodo "Concepción" '())))))
         (crea-nodo "Uruguay"
                    (list (crea-nodo "Salto"
                                     (list (crea-nodo "Salto" '())))
                          (crea-nodo "San José"
                                     (list (crea-nodo "San José de Mayo" '())
                                           (crea-nodo "Libertad" '()))))))))

; El camino desde la raíz hasta x, o () si x no está (del ejemplo
; 4-4-caminos).
; firma: a (arbol-nario-de a) -> (lista-de a)
(define (camino-hasta x a)
  (if (equal? x (nodo-valor a))
      (list x)
      (let ((resto (camino-hasta-bosque x (nodo-hijos a))))
        (if (null? resto)
            '()
            (cons (nodo-valor a) resto)))))

; firma: a (bosque-de a) -> (lista-de a)
(define (camino-hasta-bosque x b)
  (if (null? b)
      '()
      (let ((encontrado (camino-hasta x (car b))))
        (if (null? encontrado)
            (camino-hasta-bosque x (cdr b))
            encontrado))))

; ¿La primera palabra del nombre es «San»?
; firma: cadena -> booleano
(define (empieza-con-san? nombre)
  (and (>= (string-length nombre) 4)
       (string=? (substring nombre 0 4) "San ")))

; Una ciudad es una hoja: su nombre es la única ciudad. Un nodo con
; hijos tiene las ciudades de su bosque.
; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades a)
  (if (nodo-hoja? a)
      (list (nodo-valor a))
      (ciudades-bosque (nodo-hijos a))))

; firma: (bosque-de cadena) -> (lista-de cadena)
(define (ciudades-bosque b)
  (if (null? b)
      '()
      (append (ciudades (car b))
              (ciudades-bosque (cdr b)))))

; El camino hasta un lugar empieza en el mundo; su segundo elemento es
; el país. Un camino es una lista común: cadr no toca ningún nodo.
; firma: cadena (arbol-nario-de cadena) -> cadena o #f
(define (pais-de lugar m)
  (let ((camino (camino-hasta lugar m)))
    (if (or (null? camino) (null? (cdr camino)))
        #f
        (cadr camino))))

; firma: cadena -> cadena
(define (en-mayusculas s)
  (list->string (letras-en-mayusculas (string->list s))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (letras-en-mayusculas l)
  (if (null? l)
      '()
      (cons (char-upcase (car l))
            (letras-en-mayusculas (cdr l)))))

; Un árbol nuevo, de la misma forma: el valor cambia, y el bosque se
; arma de nuevo, árbol por árbol.
; firma: (arbol-nario-de cadena) -> (arbol-nario-de cadena)
(define (arbol-en-mayusculas a)
  (crea-nodo (en-mayusculas (nodo-valor a))
             (bosque-en-mayusculas (nodo-hijos a))))

; firma: (bosque-de cadena) -> (bosque-de cadena)
(define (bosque-en-mayusculas b)
  (if (null? b)
      '()
      (cons (arbol-en-mayusculas (car b))
            (bosque-en-mayusculas (cdr b)))))

; Las de la lista que empiezan con «San», con la plantilla de filtrar
; del capítulo 3.
; firma: (lista-de cadena) -> (lista-de cadena)
(define (solo-san l)
  (cond ((null? l) '())
        ((empieza-con-san? (car l)) (cons (car l) (solo-san (cdr l))))
        (else (solo-san (cdr l)))))

; firma: (arbol-nario-de cadena) -> (lista-de cadena)
(define (ciudades-san a)
  (solo-san (ciudades a)))
;;; pruebas
(define mundo
  (crea-nodo
   "Mundo"
   (list (crea-nodo "Argentina"
                    (list (crea-nodo "Santa Fe"
                                     (list (crea-nodo "Rosario" '())
                                           (crea-nodo "Santa Fe" '())
                                           (crea-nodo "Rafaela" '())))
                          (crea-nodo "San Juan"
                                     (list (crea-nodo "San Juan" '())
                                           (crea-nodo "Caucete" '())))
                          (crea-nodo "Córdoba"
                                     (list (crea-nodo "Córdoba" '())
                                           (crea-nodo "San Francisco" '())
                                           (crea-nodo "Río Cuarto" '())))))
         (crea-nodo "Chile"
                    (list (crea-nodo "Valparaíso"
                                     (list (crea-nodo "Valparaíso" '())
                                           (crea-nodo "San Antonio" '())))
                          (crea-nodo "Biobío"
                                     (list (crea-nodo "Concepción" '())))))
         (crea-nodo "Uruguay"
                    (list (crea-nodo "Salto"
                                     (list (crea-nodo "Salto" '())))
                          (crea-nodo "San José"
                                     (list (crea-nodo "San José de Mayo" '())
                                           (crea-nodo "Libertad" '()))))))))
(define cuyo
  (crea-nodo "San Juan"
             (list (crea-nodo "San Juan" '())
                   (crea-nodo "Caucete" '()))))
(probar "ciudades: las catorce del mundo, de izquierda a derecha"
        (ciudades mundo)
        '("Rosario" "Santa Fe" "Rafaela" "San Juan" "Caucete" "Córdoba"
          "San Francisco" "Río Cuarto" "Valparaíso" "San Antonio" "Concepción"
          "Salto" "San José de Mayo" "Libertad"))
(probar "ciudades: las de una provincia"
        (ciudades cuyo)
        '("San Juan" "Caucete"))
(probar "ciudades: una ciudad sola es su única ciudad"
        (ciudades (crea-nodo "Rafaela" '()))
        '("Rafaela"))
(probar "ciudades-bosque: el bosque vacío no tiene ciudades"
        (ciudades-bosque '())
        '())
(probar "pais-de: Rosario está en la Argentina"
        (pais-de "Rosario" mundo)
        "Argentina")
(probar "pais-de: Libertad está en el Uruguay"
        (pais-de "Libertad" mundo)
        "Uruguay")
(probar "pais-de: una provincia también tiene país"
        (pais-de "Biobío" mundo)
        "Chile")
(probar "pais-de: el país de un país es él mismo"
        (pais-de "Chile" mundo)
        "Chile")
(probar "pais-de: el mundo no está en ningún país"
        (pais-de "Mundo" mundo)
        #f)
(probar "pais-de: un lugar que no está"
        (pais-de "Lima" mundo)
        #f)
(probar "en-mayusculas: con tildes"
        (en-mayusculas "Río Cuarto")
        "RÍO CUARTO")
(probar "en-mayusculas: la cadena vacía"
        (en-mayusculas "")
        "")
(probar "arbol-en-mayusculas: una provincia"
        (arbol-en-mayusculas cuyo)
        (crea-nodo "SAN JUAN"
                   (list (crea-nodo "SAN JUAN" '())
                         (crea-nodo "CAUCETE" '()))))
(probar "arbol-en-mayusculas: el árbol tiene las mismas ciudades, en mayúsculas"
        (ciudades (arbol-en-mayusculas mundo))
        '("ROSARIO" "SANTA FE" "RAFAELA" "SAN JUAN" "CAUCETE" "CÓRDOBA"
          "SAN FRANCISCO" "RÍO CUARTO" "VALPARAÍSO" "SAN ANTONIO" "CONCEPCIÓN"
          "SALTO" "SAN JOSÉ DE MAYO" "LIBERTAD"))
(probar "arbol-en-mayusculas: el país de una ciudad en el árbol nuevo"
        (pais-de "SALTO" (arbol-en-mayusculas mundo))
        "URUGUAY")
(probar "ciudades-san: las del mundo; Santa Fe no cuenta"
        (ciudades-san mundo)
        '("San Juan" "San Francisco" "San Antonio" "San José de Mayo"))
(probar "ciudades-san: una provincia «San» sin ciudades «San»"
        (ciudades-san (crea-nodo "San José" (list (crea-nodo "Libertad" '()))))
        '())
(probar "ciudades-san: una ciudad sola"
        (ciudades-san (crea-nodo "San Antonio" '()))
        '("San Antonio"))
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(define chico
  (crea-nodo "Mundo"
             (list (crea-nodo "Chile"
                              (list (crea-nodo "Valparaíso"
                                               (list (crea-nodo "San Antonio" '())
                                                     (crea-nodo "Valparaíso" '())))))
                   (crea-nodo "Uruguay"
                              (list (crea-nodo "Salto"
                                               (list (crea-nodo "Salto" '()))))))))
(probar "con otra representación: el árbol se escribe distinto"
        (crea-nodo "Salto" (list (crea-nodo "Salto" '())))
        '("Salto" (("Salto" ()))))
(probar "con otra representación: ciudades"
        (ciudades chico)
        '("San Antonio" "Valparaíso" "Salto"))
(probar "con otra representación: pais-de"
        (pais-de "Salto" chico)
        "Uruguay")
(probar "con otra representación: arbol-en-mayusculas"
        (arbol-en-mayusculas (crea-nodo "Salto" (list (crea-nodo "Salto" '()))))
        (crea-nodo "SALTO" (list (crea-nodo "SALTO" '()))))
(probar "con otra representación: ciudades-san"
        (ciudades-san chico)
        '("San Antonio"))
