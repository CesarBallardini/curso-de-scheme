; fuentes: FRBA-G3-E5, CS2500-F14-Ex1-3a, CS2500-F14-Ex1-3b
;;; propuesto
; Las notas de un alumno en una materia son las de dos parciales y las de
; sus dos recuperatorios: (notas (p1 p2) (r1 r2)). Una nota va de 1 a
; 10, y no-rindio (-1) dice que esa instancia no se rindió. Un parcial
; se aprueba con 6 o más. Si se rindió el recuperatorio de un parcial,
; su nota reemplaza a la del parcial, aunque sea menor.
; El constructor y los selectores ya están escritos: (nota-de-parcial n
; k) y (nota-de-recuperatorio n k) dan la nota del parcial o del
; recuperatorio k (1 o 2). Usar solo ellos para leer las notas.
; Escribir:
; - nota-final: la nota que queda para el parcial k;
; - recursa?: si algún parcial quedó desaprobado;
; - recupero?: si aprobó un recuperatorio de un parcial desaprobado;
; - recupero-de-gusto?: si rindió el recuperatorio de un parcial que ya
;   tenía aprobado;
; - recursantes: los nombres de los alumnos de una lista que recursan.
; (nota-final (crea-notas 4 8 7 no-rindio) 1) ; ⇒ 7
; (recursa? (crea-notas 4 8 5 no-rindio)) ; ⇒ #t
; (recupero-de-gusto? (crea-notas 6 9 8 no-rindio)) ; ⇒ #t

(define no-rindio -1)

; firma: nota nota nota nota -> notas
(define (crea-notas p1 p2 r1 r2)
  (list 'notas (list p1 p2) (list r1 r2)))

; firma: notas natural -> nota
(define (nota-de-parcial n k)
  (if (= k 1) (car (cadr n)) (cadr (cadr n))))

; firma: notas natural -> nota
(define (nota-de-recuperatorio n k)
  (if (= k 1) (car (caddr n)) (cadr (caddr n))))

; Un alumno: (alumno nombre notas).
; firma: cadena notas -> alumno
(define (crea-alumno nombre notas)
  (list 'alumno nombre notas))

; firma: alumno -> cadena
(define (alumno-nombre a)
  (cadr a))

; firma: alumno -> notas
(define (alumno-notas a)
  (caddr a))

; firma: notas natural -> nota
(define (nota-final n k)
  ...)

; firma: notas -> booleano
(define (recursa? n)
  ...)

; firma: notas -> booleano
(define (recupero? n)
  ...)

; firma: notas -> booleano
(define (recupero-de-gusto? n)
  ...)

; firma: (lista-de alumno) -> (lista-de cadena)
(define (recursantes alumnos)
  ...)
;;; solucion
(define no-rindio -1)

; firma: nota nota nota nota -> notas
(define (crea-notas p1 p2 r1 r2)
  (list 'notas (list p1 p2) (list r1 r2)))

; firma: notas natural -> nota
(define (nota-de-parcial n k)
  (if (= k 1) (car (cadr n)) (cadr (cadr n))))

; firma: notas natural -> nota
(define (nota-de-recuperatorio n k)
  (if (= k 1) (car (caddr n)) (cadr (caddr n))))

; firma: cadena notas -> alumno
(define (crea-alumno nombre notas)
  (list 'alumno nombre notas))

; firma: alumno -> cadena
(define (alumno-nombre a)
  (cadr a))

; firma: alumno -> notas
(define (alumno-notas a)
  (caddr a))

; firma: nota -> booleano
(define (rindio? nota)
  (not (= nota no-rindio)))

; firma: nota -> booleano
(define (aprobada? nota)
  (>= nota 6))

; firma: notas natural -> nota
(define (nota-final n k)
  (if (rindio? (nota-de-recuperatorio n k))
      (nota-de-recuperatorio n k)
      (nota-de-parcial n k)))

; Un parcial ausente sin recuperatorio queda con nota final no-rindio,
; que no está aprobada: aprobada? pregunta por 6 o más.
; firma: notas -> booleano
(define (recursa? n)
  (or (not (aprobada? (nota-final n 1)))
      (not (aprobada? (nota-final n 2)))))

; firma: notas natural -> booleano
(define (recupero-el-parcial? n k)
  (and (not (aprobada? (nota-de-parcial n k)))
       (rindio? (nota-de-recuperatorio n k))
       (aprobada? (nota-de-recuperatorio n k))))

; firma: notas -> booleano
(define (recupero? n)
  (or (recupero-el-parcial? n 1) (recupero-el-parcial? n 2)))

; firma: notas natural -> booleano
(define (de-gusto? n k)
  (and (aprobada? (nota-de-parcial n k))
       (rindio? (nota-de-recuperatorio n k))))

; firma: notas -> booleano
(define (recupero-de-gusto? n)
  (or (de-gusto? n 1) (de-gusto? n 2)))

; El molde «filtrar» de la sección 3.5, con el nombre en lugar del
; alumno entero.
; firma: (lista-de alumno) -> (lista-de cadena)
(define (recursantes alumnos)
  (cond ((null? alumnos) '())
        ((recursa? (alumno-notas (car alumnos)))
         (cons (alumno-nombre (car alumnos)) (recursantes (cdr alumnos))))
        (else (recursantes (cdr alumnos)))))
;;; alternativa con-variante
; Sin centinela: una instancia no rendida es el registro (ausente), y una
; rendida es (nota n). Las funciones preguntan por la variante con
; ausente?, en lugar de comparar con -1. El constructor crea-notas sigue
; recibiendo -1, y lo traduce.
(define no-rindio -1)

; firma: natural -> instancia
(define (crea-instancia valor)
  (if (= valor no-rindio) (list 'ausente) (list 'nota valor)))

; firma: instancia -> booleano
(define (ausente? i)
  (eq? (car i) 'ausente))

; firma: instancia -> nota
(define (instancia-valor i)
  (cadr i))

; firma: nota nota nota nota -> notas
(define (crea-notas p1 p2 r1 r2)
  (list 'notas
        (list (crea-instancia p1) (crea-instancia p2))
        (list (crea-instancia r1) (crea-instancia r2))))

; Los selectores devuelven ahora una instancia, no un número.
; firma: notas natural -> instancia
(define (instancia-de-parcial n k)
  (if (= k 1) (car (cadr n)) (cadr (cadr n))))

; firma: notas natural -> instancia
(define (instancia-de-recuperatorio n k)
  (if (= k 1) (car (caddr n)) (cadr (caddr n))))

; firma: cadena notas -> alumno
(define (crea-alumno nombre notas)
  (list 'alumno nombre notas))

; firma: alumno -> cadena
(define (alumno-nombre a)
  (cadr a))

; firma: alumno -> notas
(define (alumno-notas a)
  (caddr a))

; aprobada?: una instancia ausente nunca está aprobada.
; firma: instancia -> booleano
(define (aprobada? i)
  (and (not (ausente? i)) (>= (instancia-valor i) 6)))

; firma: notas natural -> instancia
(define (instancia-final n k)
  (if (ausente? (instancia-de-recuperatorio n k))
      (instancia-de-parcial n k)
      (instancia-de-recuperatorio n k)))

; nota-final devuelve un número, como pide el enunciado: no-rindio si
; la instancia final es ausente.
; firma: notas natural -> nota
(define (nota-final n k)
  (let ((i (instancia-final n k)))
    (if (ausente? i) no-rindio (instancia-valor i))))

; firma: notas -> booleano
(define (recursa? n)
  (not (and (aprobada? (instancia-final n 1))
            (aprobada? (instancia-final n 2)))))

; firma: notas natural -> booleano
(define (recupero-el-parcial? n k)
  (and (not (aprobada? (instancia-de-parcial n k)))
       (aprobada? (instancia-de-recuperatorio n k))))

; firma: notas -> booleano
(define (recupero? n)
  (or (recupero-el-parcial? n 1) (recupero-el-parcial? n 2)))

; firma: notas natural -> booleano
(define (de-gusto? n k)
  (and (aprobada? (instancia-de-parcial n k))
       (not (ausente? (instancia-de-recuperatorio n k)))))

; firma: notas -> booleano
(define (recupero-de-gusto? n)
  (or (de-gusto? n 1) (de-gusto? n 2)))

; firma: (lista-de alumno) -> (lista-de cadena)
(define (recursantes alumnos)
  (cond ((null? alumnos) '())
        ((recursa? (alumno-notas (car alumnos)))
         (cons (alumno-nombre (car alumnos)) (recursantes (cdr alumnos))))
        (else (recursantes (cdr alumnos)))))
;;; pruebas
(define directa (crea-notas 7 8 no-rindio no-rindio))
(define recuperada (crea-notas 4 8 7 no-rindio))
(define perdida (crea-notas 4 8 5 no-rindio))
(define de-gusto (crea-notas 6 9 8 no-rindio))
(define ausente (crea-notas no-rindio 7 no-rindio no-rindio))
(define bajo-de-gusto (crea-notas 7 6 no-rindio 3))

(probar "nota final sin recuperatorio" (nota-final directa 2) 8)
(probar "nota final del recuperatorio" (nota-final recuperada 1) 7)
(probar "el recuperatorio reemplaza aunque baje" (nota-final bajo-de-gusto 2) 3)
(probar "nota final de un ausente" (nota-final ausente 1) no-rindio)
(probar "no recursa quien aprobó los dos" (recursa? directa) #f)
(probar "no recursa quien recuperó" (recursa? recuperada) #f)
(probar "recursa quien desaprobó el recuperatorio" (recursa? perdida) #t)
(probar "recursa quien faltó y no recuperó" (recursa? ausente) #t)
(probar "recursa quien bajó la nota de gusto" (recursa? bajo-de-gusto) #t)
(probar "recuperó" (recupero? recuperada) #t)
(probar "no recuperó sin recuperatorio" (recupero? directa) #f)
(probar "no recuperó con un recuperatorio desaprobado" (recupero? perdida) #f)
(probar "un recuperatorio de gusto no es recuperar" (recupero? de-gusto) #f)
(probar "recuperó un ausente"
        (recupero? (crea-notas no-rindio 7 9 no-rindio))
        #t)
(probar "recuperó de gusto" (recupero-de-gusto? de-gusto) #t)
(probar "de gusto en el segundo parcial" (recupero-de-gusto? bajo-de-gusto) #t)
(probar "recuperar un desaprobado no es de gusto" (recupero-de-gusto? recuperada) #f)
(probar "sin recuperatorios no hay gusto" (recupero-de-gusto? directa) #f)
(probar "los recursantes, en orden"
        (recursantes (list (crea-alumno "Inés" directa)
                           (crea-alumno "Joaquín" perdida)
                           (crea-alumno "Lara" recuperada)
                           (crea-alumno "Mateo" ausente)))
        '("Joaquín" "Mateo"))
(probar "ningún recursante" (recursantes (list (crea-alumno "Inés" directa))) '())
(probar "una lista vacía" (recursantes '()) '())
