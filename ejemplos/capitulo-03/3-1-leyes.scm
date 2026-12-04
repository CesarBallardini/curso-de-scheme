; fuentes: ML-2-ej3, ML-2-ej4, TLS-ley-car, TLS-ley-cdr, TLS-ley-cons, TLS-ley-null, TLS-ley-eq, L5-ej11, CS2500-S23-Lab5-mp2, C211-24-Lec14, FT96-PS3-T, RFSE-ej-primitivas, ML-2.19
; Las cinco operaciones de una secuencia, con nombres propios. Son las
; primitivas de Scheme con otro nombre: una interfaz.
(define vacia '())

; firma: a (lista-de a) -> (lista-de a)
(define (anteponer x l)
  (cons x l))

; firma: (lista-de a) -> a          precondición: l no es vacía
(define (primero l)
  (car l))

; firma: (lista-de a) -> (lista-de a)   precondición: l no es vacía
(define (resto l)
  (cdr l))

; firma: (lista-de a) -> booleano
(define (vacia? l)
  (null? l))

(define frutas (anteponer 'mora (anteponer 'pera vacia)))
frutas                                         ; ⇒ (mora pera)

; Las leyes, comprobadas con unos valores:
;   (primero (anteponer x l)) = x
;   (resto (anteponer x l))   = l
;   (vacia? vacia)            = #t
;   (vacia? (anteponer x l))  = #f
(primero (anteponer 'kiwi frutas))             ; ⇒ kiwi
(resto (anteponer 'kiwi frutas))               ; ⇒ (mora pera)
(vacia? vacia)                                 ; ⇒ #t
(vacia? (anteponer 'kiwi frutas))              ; ⇒ #f

; Y una que va al revés: una lista no vacía se rearma con su primero y su
; resto.
(equal? (anteponer (primero frutas) (resto frutas)) frutas) ; ⇒ #t

; segundo, por composición: el primero del resto.
; firma: (lista-de a) -> a          precondición: l tiene dos elementos o más
(define (segundo l)
  (primero (resto l)))
(segundo frutas)                               ; ⇒ pera

; Lo que dice R5RS, al lado de cada ley.
; cons acepta cualquier segundo argumento; si no es una lista, arma un par
; con punto.
(cons 'mora 'pera)                             ; ⇒ (mora . pera)
(list? (cons 'mora 'pera))                     ; ⇒ #f
; car y cdr valen para cualquier par, y el cdr de un par con punto no es
; una lista.
(car '(mora . pera))                           ; ⇒ mora
(cdr '(mora . pera))                           ; ⇒ pera
; null? acepta cualquier valor, y responde #t solo para la vacía.
(null? 'mora)                                  ; ⇒ #f
(null? 0)                                      ; ⇒ #f
; car y cdr de la vacía no tienen valor.
(car '())                                      ; ⇒ error
(cdr '())                                      ; ⇒ error
; eq? compara símbolos; para números se usa eqv? o =.
(eq? 'mora 'mora)                              ; ⇒ #t
(eqv? 2.5 2.5)                                 ; ⇒ #t
(= 2 2.0)                                      ; ⇒ #t

; Tres maneras de juntar dos listas: append, cons y list.
(define a '(1 2))
(define b '(3 4))
(append a b)                                   ; ⇒ (1 2 3 4)
(cons a b)                                     ; ⇒ ((1 2) 3 4)
(list a b)                                     ; ⇒ ((1 2) (3 4))

; Otra representación, con las mismas leyes: una lista hecha a mano, con
; la vacía como el símbolo nada y cada par como una lista (par x l).
(define otra-vacia 'nada)

(define (otro-anteponer x l)
  (list 'par x l))

(define (otro-primero l)
  (car (cdr l)))

(define (otro-resto l)
  (car (cdr (cdr l))))

(define (otra-vacia? l)
  (eq? l 'nada))

(define otras-frutas (otro-anteponer 'mora (otro-anteponer 'pera otra-vacia)))
otras-frutas                                   ; ⇒ (par mora (par pera nada))
(otro-primero (otro-anteponer 'kiwi otras-frutas)) ; ⇒ kiwi
(otro-resto (otro-anteponer 'kiwi otras-frutas))   ; ⇒ (par mora (par pera nada))
(otra-vacia? otra-vacia)                       ; ⇒ #t
(otra-vacia? otras-frutas)                     ; ⇒ #f
