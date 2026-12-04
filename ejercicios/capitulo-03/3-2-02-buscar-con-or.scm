; fuentes: HtDP2e-ej-132, HtDP2e-ej-133, HtDP2e-ej-135
; Las dos versiones de pertenece? de la sección, sobre una lista de árboles.
;;; contexto
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
(define (pertenece-con-or? x l)
  (cond ((null? l) #f)
        (else (or (equal? (car l) x)
                  (pertenece-con-or? x (cdr l))))))
(define arboles '(ceibo tala ombu))
;;; predecir
(pertenece? 'tala arboles)                     ; ⇒ #t
; El segundo elemento es tala: la búsqueda termina en la segunda llamada.
(pertenece? 'pino arboles)                     ; ⇒ #f
; Se recorre la lista entera y se llega a la vacía, que responde #f.
(pertenece? 'ceibo '())                        ; ⇒ #f
; La vacía no tiene ningún elemento: la primera cláusula responde enseguida.
(pertenece? '(tala) arboles)                   ; ⇒ #f
; La lista (tala) no es ninguno de los tres símbolos: equal? compara el valor entero.
(pertenece? 'tala '((tala) ombu))              ; ⇒ #f
; El primer elemento es la lista (tala), no el símbolo tala: pertenece? no entra en los elementos.
(pertenece-con-or? 'ombu arboles)              ; ⇒ #t
; El or de la tercera llamada encuentra ombu en el car.
(pertenece-con-or? 'pino arboles)              ; ⇒ #f
; Cada or pregunta por el resto, hasta la vacía, que da #f; el or de afuera devuelve ese #f.
(pertenece? 'ombu '(tala ombu))                ; ⇒ #t
; Es la segunda llamada de (pertenece? 'ombu arboles): cada paso de la búsqueda vale lo mismo que la llamada original.
(pertenece? 'ombu '(ombu))                     ; ⇒ #t
; La tercera llamada: aquí el car es ombu, y la respuesta sube sin cambios.
;;; clasificar
; ¿Dan las dos versiones el mismo valor para cualquier x y cualquier lista l?
; opciones: sí, no: difieren con la vacía, no: difieren cuando x no está
"pertenece? y pertenece-con-or?"               ; ⇒ sí
; Las dos responden #f con la vacía, y en un cons, el or vale #t si el car es x y si no vale lo que vale la búsqueda en el resto: es la misma cuenta que hacen las dos últimas cláusulas del cond.
;;; clasificar
; ¿Cuántas llamadas a pertenece? hace en total cada búsqueda, contando la primera?
; opciones: 1, 2, 3, 4
"(pertenece? 'tala arboles)"                   ; ⇒ 2
; Una con (ceibo tala ombu), que mira ceibo, y otra con (tala ombu), que encuentra tala.
"(pertenece? 'pino arboles)"                   ; ⇒ 4
; Una por cada elemento, tres, y una más con la vacía: buscar lo que no está recorre toda la lista.
"(pertenece? 'ceibo arboles)"                  ; ⇒ 1
; ceibo es el primero: la primera llamada lo encuentra.
