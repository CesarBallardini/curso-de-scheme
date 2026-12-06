; fuentes: CS2500-S23-Lab3-3, CS2500-S23-Lab3-9, CS2500-S23-Lab3-12, CS2500-S23-Lab3-13, CS2500-S23-Lab3-14, CS2500-S23-Lab3-15
;;; propuesto
; Un animal del zoológico es (animal nombre especie edad comidas): su
; nombre, una cadena; su especie, un símbolo; su edad en años, un
; natural; y la lista de las horas del día en que come, de 0 a 23.
; El constructor, los selectores y el predicado ya están escritos.
; Escribir, con la plantilla de abajo:
; - animal-envejecido: el animal un año después;
; - hora-de-comer?: si el animal come a la hora dada;
; - edad-perruna: su edad en «años de perro», siete por cada año;
; - cria-de: una cría del animal, con el nombre dado: la misma especie
;   y las mismas comidas, y 0 años.
; Ninguna modifica el animal que recibe.
; (animal-envejecido (crea-animal "Tula" 'carpincho 3 '(9 17)))
; ; ⇒ (animal "Tula" carpincho 4 (9 17))
; (hora-de-comer? (crea-animal "Tula" 'carpincho 3 '(9 17)) 17) ; ⇒ #t
;
; La plantilla de una función que recibe un animal:
; (define (f a)
;   (... (animal-nombre a) ... (animal-especie a) ...
;    ... (animal-edad a) ... (animal-comidas a) ...))

; firma: cadena simbolo natural (lista-de natural) -> animal
(define (crea-animal nombre especie edad comidas)
  (list 'animal nombre especie edad comidas))

; firma: animal -> cadena
(define (animal-nombre a)
  (cadr a))

; firma: animal -> simbolo
(define (animal-especie a)
  (caddr a))

; firma: animal -> natural
(define (animal-edad a)
  (cadddr a))

; firma: animal -> (lista-de natural)
(define (animal-comidas a)
  (car (cddddr a)))

; firma: a -> booleano
(define (animal? x)
  (and (pair? x) (eq? (car x) 'animal)))

; firma: animal -> animal
(define (animal-envejecido a)
  ...)

; firma: animal natural -> booleano
(define (hora-de-comer? a hora)
  ...)

; firma: animal -> natural
(define (edad-perruna a)
  ...)

; firma: animal cadena -> animal
(define (cria-de a nombre)
  ...)
;;; solucion
; firma: cadena simbolo natural (lista-de natural) -> animal
(define (crea-animal nombre especie edad comidas)
  (list 'animal nombre especie edad comidas))

; firma: animal -> cadena
(define (animal-nombre a)
  (cadr a))

; firma: animal -> simbolo
(define (animal-especie a)
  (caddr a))

; firma: animal -> natural
(define (animal-edad a)
  (cadddr a))

; firma: animal -> (lista-de natural)
(define (animal-comidas a)
  (car (cddddr a)))

; firma: a -> booleano
(define (animal? x)
  (and (pair? x) (eq? (car x) 'animal)))

; Un animal nuevo: la edad cambia y los otros tres campos se copian.
; firma: animal -> animal
(define (animal-envejecido a)
  (crea-animal (animal-nombre a)
               (animal-especie a)
               (+ (animal-edad a) 1)
               (animal-comidas a)))

; memv devuelve la cola de la lista o #f; el if la vuelve un booleano.
; firma: animal natural -> booleano
(define (hora-de-comer? a hora)
  (if (memv hora (animal-comidas a)) #t #f))

; firma: animal -> natural
(define (edad-perruna a)
  (* 7 (animal-edad a)))

; Dos campos se copian, uno se recibe y otro vuelve a empezar.
; firma: animal cadena -> animal
(define (cria-de a nombre)
  (crea-animal nombre
               (animal-especie a)
               0
               (animal-comidas a)))
;;; alternativa con-actualizadores
; firma: cadena simbolo natural (lista-de natural) -> animal
(define (crea-animal nombre especie edad comidas)
  (list 'animal nombre especie edad comidas))

; firma: animal -> cadena
(define (animal-nombre a)
  (cadr a))

; firma: animal -> simbolo
(define (animal-especie a)
  (caddr a))

; firma: animal -> natural
(define (animal-edad a)
  (cadddr a))

; firma: animal -> (lista-de natural)
(define (animal-comidas a)
  (car (cddddr a)))

; firma: a -> booleano
(define (animal? x)
  (and (pair? x) (eq? (car x) 'animal)))

; Un actualizador por campo que cambia, como libro-con-titulo del texto.
; firma: animal natural -> animal
(define (animal-con-edad a edad)
  (crea-animal (animal-nombre a) (animal-especie a) edad (animal-comidas a)))

; firma: animal cadena -> animal
(define (animal-con-nombre a nombre)
  (crea-animal nombre (animal-especie a) (animal-edad a) (animal-comidas a)))

; firma: animal -> animal
(define (animal-envejecido a)
  (animal-con-edad a (+ (animal-edad a) 1)))

; La pertenencia de la sección 3.2, sobre la lista de comidas.
; firma: animal natural -> booleano
(define (hora-de-comer? a hora)
  (pertenece? hora (animal-comidas a)))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: animal -> natural
(define (edad-perruna a)
  (* 7 (animal-edad a)))

; firma: animal cadena -> animal
(define (cria-de a nombre)
  (animal-con-nombre (animal-con-edad a 0) nombre))
;;; pruebas
(define tula (crea-animal "Tula" 'carpincho 3 '(9 17)))
(define coco (crea-animal "Coco" 'yacare 12 '(14)))

(probar "un año después" (animal-envejecido tula) (crea-animal "Tula" 'carpincho 4 '(9 17)))
(probar "un año después, otro animal" (animal-edad (animal-envejecido coco)) 13)
(probar "el original no cambia"
        (let ((mayor (animal-envejecido tula)))
          (list (animal-edad mayor) (animal-edad tula)))
        '(4 3))
(probar "come a esa hora" (hora-de-comer? tula 17) #t)
(probar "come a la primera hora" (hora-de-comer? tula 9) #t)
(probar "no come a esa hora" (hora-de-comer? tula 12) #f)
(probar "un animal con una sola comida" (hora-de-comer? coco 9) #f)
(probar "un animal que todavía no tiene comidas"
        (hora-de-comer? (crea-animal "Nube" 'nandu 1 '()) 9)
        #f)
(probar "la edad perruna" (edad-perruna tula) 21)
(probar "la edad perruna de un recién nacido" (edad-perruna (crea-animal "Nube" 'nandu 0 '(8))) 0)
(probar "la cría" (cria-de tula "Pancho") (crea-animal "Pancho" 'carpincho 0 '(9 17)))
(probar "la cría es de la misma especie" (animal-especie (cria-de coco "Yaca")) 'yacare)
(probar "la cría es un animal" (animal? (cria-de coco "Yaca")) #t)
(probar "la madre no cambia"
        (let ((cria (cria-de tula "Pancho")))
          (list (animal-nombre cria) (animal-nombre tula) (animal-edad tula)))
        '("Pancho" "Tula" 3))
