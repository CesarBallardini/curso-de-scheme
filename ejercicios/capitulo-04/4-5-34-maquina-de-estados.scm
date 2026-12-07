; fuentes: HtDP2e-mp-22.3
;;; propuesto
; Una configuracion es un elemento control, con el atributo inicial, cuyo
; contenido son reglas. Una regla es un elemento regla, sin contenido,
; con los atributos estado y siguiente, y optativamente entrada: desde
; estado, al leer entrada, la máquina pasa a siguiente. Una regla sin
; entrada vale para cualquier entrada. Los estados y las entradas son
; cadenas.

; Los selectores del ejercicio 4-5-11.
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; valor-de y estado-final, de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

; Tres máquinas. La puerta solo cambia con ciertas entradas.
(define semaforo
  '(control ((inicial "rojo"))
            (regla ((estado "rojo") (siguiente "verde")))
            (regla ((estado "verde") (siguiente "amarillo")))
            (regla ((estado "amarillo") (siguiente "rojo")))))

(define blanco-y-negro
  '(control ((inicial "blanco"))
            (regla ((estado "blanco") (siguiente "negro")))
            (regla ((estado "negro") (siguiente "blanco")))))

(define puerta
  '(control ((inicial "cerrada"))
            (regla ((estado "cerrada") (entrada "abrir") (siguiente "abierta")))
            (regla ((estado "abierta") (entrada "cerrar") (siguiente "cerrada")))
            (regla ((estado "cerrada") (entrada "trabar") (siguiente "trabada")))
            (regla ((estado "trabada") (entrada "destrabar") (siguiente "cerrada")))))

; A. El estado inicial de una configuración.
; (estado-inicial puerta) ; ⇒ "cerrada"
; firma: configuracion -> estado
(define (estado-inicial c)
  ...)

; B. La tabla de transiciones: un par ((estado entrada) . siguiente) por
;    regla, en el orden de las reglas, con #f como entrada de una regla
;    que no la tiene.
; (tabla-de-transiciones blanco-y-negro)
; ⇒ ((("blanco" #f) . "negro") (("negro" #f) . "blanco"))
; firma: configuracion -> (tabla-de (lista estado entrada) estado)
(define (tabla-de-transiciones c)
  ...)

; C. El estado siguiente: el de la regla para ese estado y esa entrada;
;    si no hay, el de la regla para ese estado sin entrada; si tampoco
;    hay, el mismo estado.
; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  ...)

; D. El estado al que llega la máquina después de leer las entradas, y
;    la lista de los estados por los que pasa, el inicial incluido.
; (estado-alcanzado puerta '("abrir" "cerrar" "trabar")) ; ⇒ "trabada"
; (estados-recorridos puerta '("abrir" "cerrar"))        ; ⇒ ("cerrada" "abierta" "cerrada")
; firma: configuracion (lista-de entrada) -> estado
(define (estado-alcanzado c entradas)
  ...)

; firma: configuracion (lista-de entrada) -> (lista-de estado)
(define (estados-recorridos c entradas)
  ...)
;;; solucion
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

(define semaforo
  '(control ((inicial "rojo"))
            (regla ((estado "rojo") (siguiente "verde")))
            (regla ((estado "verde") (siguiente "amarillo")))
            (regla ((estado "amarillo") (siguiente "rojo")))))

(define blanco-y-negro
  '(control ((inicial "blanco"))
            (regla ((estado "blanco") (siguiente "negro")))
            (regla ((estado "negro") (siguiente "blanco")))))

(define puerta
  '(control ((inicial "cerrada"))
            (regla ((estado "cerrada") (entrada "abrir") (siguiente "abierta")))
            (regla ((estado "abierta") (entrada "cerrar") (siguiente "cerrada")))
            (regla ((estado "cerrada") (entrada "trabar") (siguiente "trabada")))
            (regla ((estado "trabada") (entrada "destrabar") (siguiente "cerrada")))))

; A. Un atributo de control.
; firma: configuracion -> estado
(define (estado-inicial c)
  (valor-del-atributo 'inicial (elemento-atributos c)))

; B. Las reglas son el contenido de control; cada una se traduce a un
;    par de la tabla.
; firma: configuracion -> (tabla-de (lista estado entrada) estado)
(define (tabla-de-transiciones c)
  (transiciones (elemento-contenido c)))

; firma: (lista-de regla) -> (tabla-de (lista estado entrada) estado)
(define (transiciones reglas)
  (if (null? reglas)
      '()
      (cons (transicion (car reglas))
            (transiciones (cdr reglas)))))

; Sin el atributo entrada, valor-del-atributo da #f: justo la marca de
; «cualquier entrada».
; firma: regla -> (par-de (lista estado entrada) estado)
(define (transicion r)
  (let ((atributos (elemento-atributos r)))
    (cons (list (valor-del-atributo 'estado atributos)
                (valor-del-atributo 'entrada atributos))
          (valor-del-atributo 'siguiente atributos))))

; C. Dos búsquedas: la segunda es el valor por omisión de la primera, y
;    el estado mismo, el de la segunda.
; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada)
            tabla
            (valor-de (list estado #f) tabla estado)))

; D. La configuración se traduce una vez, y estado-final hace el resto.
; firma: configuracion (lista-de entrada) -> estado
(define (estado-alcanzado c entradas)
  (estado-final (estado-inicial c) entradas (tabla-de-transiciones c)))

; firma: configuracion (lista-de entrada) -> (lista-de estado)
(define (estados-recorridos c entradas)
  (recorrido (estado-inicial c) entradas (tabla-de-transiciones c)))

; El estado actual y después los que siguen desde el próximo.
; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> (lista-de estado)
(define (recorrido estado entradas tabla)
  (if (null? entradas)
      (list estado)
      (cons estado
            (recorrido (estado-siguiente estado (car entradas) tabla)
                       (cdr entradas)
                       tabla))))
;;; alternativa leyendo-las-reglas
; firma: (lista-de atributo) o xml -> booleano
(define (atributos? x)
  (or (null? x)
      (and (pair? x) (pair? (car x)))))

; firma: elemento -> simbolo
(define (elemento-nombre e)
  (car e))

; firma: elemento -> (lista-de atributo)
(define (elemento-atributos e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cadr e))
        (else '())))

; firma: elemento -> (lista-de xml)
(define (elemento-contenido e)
  (cond ((null? (cdr e)) '())
        ((atributos? (cadr e)) (cddr e))
        (else (cdr e))))

; firma: simbolo (lista-de atributo) -> cadena o #f
(define (valor-del-atributo nombre atributos)
  (let ((atributo (assq nombre atributos)))
    (if (pair? atributo)
        (cadr atributo)
        #f)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

(define semaforo
  '(control ((inicial "rojo"))
            (regla ((estado "rojo") (siguiente "verde")))
            (regla ((estado "verde") (siguiente "amarillo")))
            (regla ((estado "amarillo") (siguiente "rojo")))))

(define blanco-y-negro
  '(control ((inicial "blanco"))
            (regla ((estado "blanco") (siguiente "negro")))
            (regla ((estado "negro") (siguiente "blanco")))))

(define puerta
  '(control ((inicial "cerrada"))
            (regla ((estado "cerrada") (entrada "abrir") (siguiente "abierta")))
            (regla ((estado "abierta") (entrada "cerrar") (siguiente "cerrada")))
            (regla ((estado "cerrada") (entrada "trabar") (siguiente "trabada")))
            (regla ((estado "trabada") (entrada "destrabar") (siguiente "cerrada")))))

; firma: configuracion -> estado
(define (estado-inicial c)
  (valor-del-atributo 'inicial (elemento-atributos c)))

; firma: configuracion -> (tabla-de (lista estado entrada) estado)
(define (tabla-de-transiciones c)
  (transiciones (elemento-contenido c)))

; firma: (lista-de regla) -> (tabla-de (lista estado entrada) estado)
(define (transiciones reglas)
  (if (null? reglas)
      '()
      (let ((atributos (elemento-atributos (car reglas))))
        (cons (cons (list (valor-del-atributo 'estado atributos)
                          (valor-del-atributo 'entrada atributos))
                    (valor-del-atributo 'siguiente atributos))
              (transiciones (cdr reglas))))))

; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada)
            tabla
            (valor-de (list estado #f) tabla estado)))

; Sin traducir: en cada paso se buscan las reglas en el xml mismo.
; regla-de: el siguiente de la primera regla de ese estado con esa
; entrada, o #f si no hay ninguna.
; firma: estado (cadena o #f) (lista-de regla) -> estado o #f
(define (regla-de estado entrada reglas)
  (cond ((null? reglas) #f)
        ((and (equal? (valor-del-atributo 'estado (elemento-atributos (car reglas))) estado)
              (equal? (valor-del-atributo 'entrada (elemento-atributos (car reglas))) entrada))
         (valor-del-atributo 'siguiente (elemento-atributos (car reglas))))
        (else (regla-de estado entrada (cdr reglas)))))

; firma: estado entrada configuracion -> estado
(define (siguiente-en-configuracion estado entrada c)
  (or (regla-de estado entrada (elemento-contenido c))
      (regla-de estado #f (elemento-contenido c))
      estado))

; firma: configuracion (lista-de entrada) -> estado
(define (estado-alcanzado c entradas)
  (alcanzado-desde (estado-inicial c) entradas c))

; firma: estado (lista-de entrada) configuracion -> estado
(define (alcanzado-desde estado entradas c)
  (if (null? entradas)
      estado
      (alcanzado-desde (siguiente-en-configuracion estado (car entradas) c)
                       (cdr entradas)
                       c)))

; firma: configuracion (lista-de entrada) -> (lista-de estado)
(define (estados-recorridos c entradas)
  (recorrido-desde (estado-inicial c) entradas c))

; firma: estado (lista-de entrada) configuracion -> (lista-de estado)
(define (recorrido-desde estado entradas c)
  (if (null? entradas)
      (list estado)
      (cons estado
            (recorrido-desde (siguiente-en-configuracion estado (car entradas) c)
                             (cdr entradas)
                             c))))
;;; pruebas
(define semaforo-de-prueba
  '(control ((inicial "rojo"))
            (regla ((estado "rojo") (siguiente "verde")))
            (regla ((estado "verde") (siguiente "amarillo")))
            (regla ((estado "amarillo") (siguiente "rojo")))))
(define blanco-y-negro-de-prueba
  '(control ((inicial "blanco"))
            (regla ((estado "blanco") (siguiente "negro")))
            (regla ((estado "negro") (siguiente "blanco")))))
(define puerta-de-prueba
  '(control ((inicial "cerrada"))
            (regla ((estado "cerrada") (entrada "abrir") (siguiente "abierta")))
            (regla ((estado "abierta") (entrada "cerrar") (siguiente "cerrada")))
            (regla ((estado "cerrada") (entrada "trabar") (siguiente "trabada")))
            (regla ((estado "trabada") (entrada "destrabar") (siguiente "cerrada")))))
; Una luz con una regla para cualquier entrada y otra más precisa, con
; los atributos en otro orden.
(define luz
  '(control ((inicial "apagada"))
            (regla ((siguiente "encendida") (estado "apagada")))
            (regla ((estado "encendida") (entrada "subir") (siguiente "fuerte")))
            (regla ((estado "encendida") (siguiente "apagada")))
            (regla ((entrada "bajar") (estado "fuerte") (siguiente "encendida")))))

(probar "A: el semáforo empieza en rojo" (estado-inicial semaforo-de-prueba) "rojo")
(probar "A: la puerta empieza cerrada" (estado-inicial puerta-de-prueba) "cerrada")
(probar "A: una máquina sin reglas" (estado-inicial '(control ((inicial "quieto")))) "quieto")
(probar "B: blanco y negro"
        (tabla-de-transiciones blanco-y-negro-de-prueba)
        '((("blanco" #f) . "negro") (("negro" #f) . "blanco")))
(probar "B: la puerta"
        (tabla-de-transiciones puerta-de-prueba)
        '((("cerrada" "abrir") . "abierta")
          (("abierta" "cerrar") . "cerrada")
          (("cerrada" "trabar") . "trabada")
          (("trabada" "destrabar") . "cerrada")))
(probar "B: atributos en otro orden"
        (tabla-de-transiciones luz)
        '((("apagada" #f) . "encendida")
          (("encendida" "subir") . "fuerte")
          (("encendida" #f) . "apagada")
          (("fuerte" "bajar") . "encendida")))
(probar "B: sin reglas" (tabla-de-transiciones '(control ((inicial "quieto")))) '())
(probar "C: una regla para cualquier entrada"
        (estado-siguiente "rojo" "x" (tabla-de-transiciones semaforo-de-prueba))
        "verde")
(probar "C: una regla con su entrada"
        (estado-siguiente "cerrada" "trabar" (tabla-de-transiciones puerta-de-prueba))
        "trabada")
(probar "C: sin regla, el mismo estado"
        (estado-siguiente "trabada" "abrir" (tabla-de-transiciones puerta-de-prueba))
        "trabada")
(probar "C: la regla precisa gana"
        (estado-siguiente "encendida" "subir" (tabla-de-transiciones luz))
        "fuerte")
(probar "C: si no, la de cualquier entrada"
        (estado-siguiente "encendida" "bajar" (tabla-de-transiciones luz))
        "apagada")
(probar "C: un estado que no tiene reglas"
        (estado-siguiente "roto" "x" (tabla-de-transiciones luz))
        "roto")
(probar "D: sin entradas, el inicial" (estado-alcanzado semaforo-de-prueba '()) "rojo")
(probar "D: el semáforo, cuatro pasos"
        (estado-alcanzado semaforo-de-prueba '("a" "b" "c" "d"))
        "verde")
(probar "D: blanco y negro, tres pasos"
        (estado-alcanzado blanco-y-negro-de-prueba '("x" "x" "x"))
        "negro")
(probar "D: la puerta queda trabada"
        (estado-alcanzado puerta-de-prueba '("abrir" "cerrar" "trabar" "abrir"))
        "trabada")
(probar "D: la puerta, abierta otra vez"
        (estado-alcanzado puerta-de-prueba '("trabar" "destrabar" "abrir"))
        "abierta")
(probar "D: la luz"
        (estado-alcanzado luz '("prender" "subir" "bajar" "bajar"))
        "apagada")
(probar "D: el recorrido sin entradas" (estados-recorridos puerta-de-prueba '()) '("cerrada"))
(probar "D: el recorrido de la puerta"
        (estados-recorridos puerta-de-prueba '("abrir" "trabar" "cerrar" "trabar"))
        '("cerrada" "abierta" "abierta" "cerrada" "trabada"))
(probar "D: el recorrido del semáforo"
        (estados-recorridos semaforo-de-prueba '("a" "a" "a"))
        '("rojo" "verde" "amarillo" "rojo"))
(probar "D: el recorrido de la luz"
        (estados-recorridos luz '("subir" "subir" "bajar"))
        '("apagada" "encendida" "fuerte" "encendida"))
