; fuentes: L5-ej7, HtDP2e-ej-73, COMP210-S03-HW2-2, UCO-T6-LIBRO, DP-Q4.1-10, MIC-ej-coincidencia-generalizada
; Un registro no se modifica: «cambiar un campo» es construir otro
; registro, con el campo nuevo y los demás copiados con sus selectores.
; El original sigue igual.

; El punto de 4-1-registros.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; punto-escalado: el punto con las dos coordenadas multiplicadas por k.
; firma: punto numero -> punto
(define (punto-escalado p k)
  (crea-punto (* k (punto-x p)) (* k (punto-y p))))

; punto-desplazado: el punto movido dx a la derecha y dy hacia arriba.
; firma: punto numero numero -> punto
(define (punto-desplazado p dx dy)
  (crea-punto (+ (punto-x p) dx) (+ (punto-y p) dy)))

; punto-con-x: el punto con otra abscisa; la ordenada se copia.
; firma: punto numero -> punto
(define (punto-con-x p x)
  (crea-punto x (punto-y p)))

(define a (crea-punto 3 4))

(punto-escalado a 2)                           ; ⇒ (punto 6 8)
(punto-desplazado a -1 5)                      ; ⇒ (punto 2 9)
(punto-con-x a 0)                              ; ⇒ (punto 0 4)
a                                              ; ⇒ (punto 3 4)
(equal? a (crea-punto 3 4))                    ; ⇒ #t

; Un libro: (libro titulo autor paginas).
; firma: cadena cadena natural -> libro
(define (crea-libro titulo autor paginas)
  (list 'libro titulo autor paginas))

; firma: libro -> cadena
(define (libro-titulo l)
  (cadr l))

; firma: libro -> cadena
(define (libro-autor l)
  (caddr l))

; firma: libro -> natural
(define (libro-paginas l)
  (cadddr l))

; libro-con-titulo: el mismo libro con otro título. Llama al
; constructor con el campo nuevo y copia los otros dos.
; firma: libro cadena -> libro
(define (libro-con-titulo l titulo)
  (crea-libro titulo (libro-autor l) (libro-paginas l)))

(define original (crea-libro "Patio de naranjos" "Lucía Ferro" 180))
(define reeditado (libro-con-titulo original "El patio de los naranjos"))

reeditado                                      ; ⇒ (libro "El patio de los naranjos" "Lucía Ferro" 180)
original                                       ; ⇒ (libro "Patio de naranjos" "Lucía Ferro" 180)
(equal? original reeditado)                    ; ⇒ #f

; Los campos que no cambian no se copian letra por letra: el libro nuevo
; tiene la misma cadena del autor que el viejo.
(eq? (libro-autor original) (libro-autor reeditado)) ; ⇒ #t

; Dos cambios seguidos: cada uno devuelve un registro nuevo, y el segundo
; parte del primero.
(punto-desplazado (punto-escalado a 2) 1 1)    ; ⇒ (punto 7 9)
(punto-escalado (punto-desplazado a 1 1) 2)    ; ⇒ (punto 8 10)
