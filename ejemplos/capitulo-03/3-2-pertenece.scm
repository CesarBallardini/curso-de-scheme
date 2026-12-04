; fuentes: FRSF-rkt01-molde2, FRSF-guia2-ej5, TLS-member?, PDR-RES-003, ML-3.17, HtDP2e-mp-8.3, HtDP2e-ej-134, NAV-9.10, TEC-T1-2.3, TSPL-2.8-ej4, L13-ej6, RFSE-ej-among, DP-3.2-3, DP-5.2-9, SICP-ej-conjuntos-en-listas, MIC-ej-listas
; El molde «buscar»: para la vacía, #f; para un cons, si el car es el
; buscado se termina, y si no, se sigue buscando en el cdr.

; pertenece?: si x es uno de los elementos de l. Tres cláusulas, una por
; caso: la vacía, el car es x, el car no es x.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define contactos '("Ana" "Bruno" "Carla" "Dario"))

(pertenece? "Carla" contactos)                 ; ⇒ #t
(pertenece? "Elena" contactos)                 ; ⇒ #f
(pertenece? "Ana" '())                         ; ⇒ #f
(pertenece? '(1 2) '((0 0) (1 2)))             ; ⇒ #t

; La misma función con las dos últimas cláusulas fundidas en un or: el
; car es x, o x está en el resto.
; firma: a (lista-de a) -> booleano
(define (pertenece-con-or? x l)
  (cond ((null? l) #f)
        (else (or (equal? (car l) x)
                  (pertenece-con-or? x (cdr l))))))

(pertenece-con-or? "Carla" contactos)          ; ⇒ #t
(pertenece-con-or? "Elena" contactos)          ; ⇒ #f

; primer-mayor: el primer elemento mayor que n, o #f si no hay ninguno.
; El mismo molde: lo que se busca es una propiedad, no un valor.
; firma: numero (lista-de numero) -> numero o #f
(define (primer-mayor n l)
  (cond ((null? l) #f)
        ((> (car l) n) (car l))
        (else (primer-mayor n (cdr l)))))

(primer-mayor 10 '(4 12 7 30))                 ; ⇒ 12
(primer-mayor 50 '(4 12 7 30))                 ; ⇒ #f

; cola-desde: la parte de l que empieza en la primera aparición de x, o #f.
; Es lo que hace member, de la sección 1.6.
; firma: a (lista-de a) -> (lista-de a) o #f
(define (cola-desde x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) l)
        (else (cola-desde x (cdr l)))))

(cola-desde "Bruno" contactos)                 ; ⇒ ("Bruno" "Carla" "Dario")
(cola-desde "Elena" contactos)                 ; ⇒ #f
(member "Bruno" contactos)                     ; ⇒ ("Bruno" "Carla" "Dario")

; Todo valor que no es #f cuenta como verdadero en un if o un cond: la
; cola encontrada sirve de respuesta afirmativa.
(if (cola-desde "Dario" contactos) 'esta 'no-esta) ; ⇒ esta
(if (cola-desde "Elena" contactos) 'esta 'no-esta) ; ⇒ no-esta
