; fuentes: CS3-sp92-mt1-P4a
; member sobre una lista fija de tres meses.
;;; contexto
(define meses '(marzo abril mayo))
;;; predecir
(member 'marzo meses)                          ; ⇒ (marzo abril mayo)
; marzo es el primero: la cola que empieza en él es la lista entera.
(member 'abril meses)                          ; ⇒ (abril mayo)
; La cola que empieza en abril: lo que viene antes no se devuelve.
(member 'mayo meses)                           ; ⇒ (mayo)
; El último: la cola es la lista de un elemento.
(member 'junio meses)                          ; ⇒ #f
; junio no está: member recorre la lista entera y devuelve #f.
(member '(abril) meses)                        ; ⇒ #f
; La lista (abril) no es ninguno de los elementos, que son símbolos.
(car (member 'abril meses))                    ; ⇒ abril
; El car de la cola encontrada es siempre el buscado.
(cdr (member 'mayo meses))                     ; ⇒ ()
; Lo que sigue a mayo: nada.
(member 'abril '())                            ; ⇒ #f
; En la vacía no hay nada que encontrar.
;;; clasificar
; ¿Cuántos valores distintos puede devolver (member x meses), para todos los x posibles?
; opciones: 2, 3, 4, infinitos
"(member x meses)"                             ; ⇒ 4
; Una cola por cada mes, tres, y #f para cualquier otro valor: cuatro.
