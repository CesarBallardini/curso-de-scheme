; fuentes: HtDP2e-ej-103, HtDP2e-ej-104, HtDP2e-ej-113, CS2500-S23-HW4-2, CS2500-F17-Ex1-3, CS2500-F16-Ex1-4, C211-24-ps6a
;;; propuesto
; Cinco tipos con variantes. Todos los registros ya están escritos, y
; etiqueta da la etiqueta de cualquiera de ellos.
; A. Un animal del zoológico es un elefante, una boa o una tortuga. Cada
;    uno necesita un lugar: el elefante, su volumen; la boa, su largo por
;    su grosor por su grosor; la tortuga, el cubo del largo de su
;    caparazón. cabe?: si el animal cabe en una jaula del volumen dado.
; B. animal?, vehiculo? y programa?: si un valor cualquiera es un animal,
;    un vehículo de la flota (auto, camioneta o colectivo) o un programa
;    de televisión (película o serie).
; C. Una película del videoclub es común o clásica. La común pierde
;    rebaja-anual pesos de su precio base por cada año desde el estreno,
;    pero nunca baja del piso; la clásica tiene un precio fijo.
;    precio-de-pelicula: su precio en el año dado.
; D. texto-de-mensaje ya está escrita. Escribir casos-de-texto-de-mensaje,
;    una lista de casos (mensaje resultado), con uno al menos por variante.
; E. minutos-de-programa: cuánto dura un programa (una serie, todos sus
;    episodios). sueldo-actual: el sueldo al final de una historia laboral.
; (cabe? (crea-boa 300 4) 5000) ; ⇒ #t
; (precio-de-pelicula (crea-comun "Niebla" 5000 2020) 2026) ; ⇒ 3200
; (sueldo-actual (crea-ascenso 50000 (crea-recorte 10 500000))) ; ⇒ 500000

; firma: a -> simbolo
(define (etiqueta x) (car x))

; A. Animales.
; firma: natural -> animal
(define (crea-elefante volumen) (list 'elefante volumen))
; firma: animal -> natural
(define (elefante-volumen a) (cadr a))
; firma: natural natural -> animal
(define (crea-boa largo grosor) (list 'boa largo grosor))
; firma: animal -> natural
(define (boa-largo a) (cadr a))
; firma: animal -> natural
(define (boa-grosor a) (caddr a))
; firma: natural -> animal
(define (crea-tortuga caparazon) (list 'tortuga caparazon))
; firma: animal -> natural
(define (tortuga-caparazon a) (cadr a))

; firma: animal natural -> booleano
(define (cabe? a jaula)
  ...)

; B. Vehículos de una flota (y los animales de A y los programas de E).
; firma: cadena natural -> vehiculo
(define (crea-auto patente pasajeros) (list 'auto patente pasajeros))
; firma: cadena natural -> vehiculo
(define (crea-camioneta patente carga) (list 'camioneta patente carga))
; firma: cadena natural -> vehiculo
(define (crea-colectivo patente linea) (list 'colectivo patente linea))

; firma: a -> booleano
(define (animal? x)
  ...)

; firma: a -> booleano
(define (vehiculo? x)
  ...)

; firma: a -> booleano
(define (programa? x)
  ...)

; C. Películas del videoclub.
(define piso 1000)
(define rebaja-anual 300)
; firma: cadena natural natural -> pelicula
(define (crea-comun titulo precio-base estreno) (list 'comun titulo precio-base estreno))
; firma: pelicula -> cadena
(define (comun-titulo p) (cadr p))
; firma: pelicula -> natural
(define (comun-precio-base p) (caddr p))
; firma: pelicula -> natural
(define (comun-estreno p) (cadddr p))
; firma: cadena natural -> pelicula
(define (crea-clasica titulo precio) (list 'clasica titulo precio))
; firma: pelicula -> cadena
(define (clasica-titulo p) (cadr p))
; firma: pelicula -> natural
(define (clasica-precio p) (caddr p))

; firma: pelicula natural -> natural
(define (precio-de-pelicula p actual)
  ...)

; D. Mensajes de un chat: un escrito, un saludo o una foto.
; firma: cadena -> mensaje
(define (crea-escrito contenido) (list 'escrito contenido))
; firma: mensaje -> cadena
(define (escrito-contenido m) (cadr m))
; firma: cadena -> mensaje
(define (crea-saludo nombre) (list 'saludo nombre))
; firma: mensaje -> cadena
(define (saludo-nombre m) (cadr m))
; firma: natural natural -> mensaje
(define (crea-foto ancho alto) (list 'foto ancho alto))
; firma: mensaje -> natural
(define (foto-ancho m) (cadr m))
; firma: mensaje -> natural
(define (foto-alto m) (caddr m))

; firma: mensaje -> cadena
(define (texto-de-mensaje m)
  (case (etiqueta m)
    ((escrito) (escrito-contenido m))
    ((saludo) (string-append "¡Hola, " (saludo-nombre m) "!"))
    ((foto) (string-append "[foto de " (number->string (foto-ancho m))
                           "x" (number->string (foto-alto m)) "]"))))

(define casos-de-texto-de-mensaje
  (list (list (crea-escrito "nos vemos") "nos vemos")
        ...))

; E. Programas de televisión.
; firma: cadena natural -> programa
(define (crea-pelicula titulo minutos) (list 'pelicula titulo minutos))
; firma: programa -> cadena
(define (pelicula-titulo p) (cadr p))
; firma: programa -> natural
(define (pelicula-minutos p) (caddr p))
; firma: cadena natural natural -> programa
(define (crea-serie titulo episodios duracion) (list 'serie titulo episodios duracion))
; firma: programa -> cadena
(define (serie-titulo p) (cadr p))
; firma: programa -> natural
(define (serie-episodios p) (caddr p))
; firma: programa -> natural
(define (serie-duracion p) (cadddr p))

; firma: programa -> natural
(define (minutos-de-programa p)
  ...)

; Una historia laboral es un número, el sueldo de ingreso, o un recorte
; de un porcentaje sobre una historia anterior, o un ascenso que suma un
; aumento a una historia anterior.
; firma: natural historia -> historia
(define (crea-recorte porcentaje anterior) (list 'recorte porcentaje anterior))
; firma: a -> booleano
(define (recorte? x) (and (pair? x) (eq? (car x) 'recorte)))
; firma: historia -> natural
(define (recorte-porcentaje h) (cadr h))
; firma: historia -> historia
(define (recorte-anterior h) (caddr h))
; firma: natural historia -> historia
(define (crea-ascenso aumento anterior) (list 'ascenso aumento anterior))
; firma: a -> booleano
(define (ascenso? x) (and (pair? x) (eq? (car x) 'ascenso)))
; firma: historia -> natural
(define (ascenso-aumento h) (cadr h))
; firma: historia -> historia
(define (ascenso-anterior h) (caddr h))

; La plantilla de una función que consume una historia:
; (define (f h)
;   (cond ((number? h) ...)
;         ((recorte? h) (... (recorte-porcentaje h) ... (f (recorte-anterior h)) ...))
;         ((ascenso? h) (... (ascenso-aumento h) ... (f (ascenso-anterior h)) ...))))
; firma: historia -> numero
(define (sueldo-actual h)
  ...)
;;; solucion
; firma: a -> simbolo
(define (etiqueta x) (car x))

; firma: natural -> animal
(define (crea-elefante volumen) (list 'elefante volumen))
; firma: animal -> natural
(define (elefante-volumen a) (cadr a))
; firma: natural natural -> animal
(define (crea-boa largo grosor) (list 'boa largo grosor))
; firma: animal -> natural
(define (boa-largo a) (cadr a))
; firma: animal -> natural
(define (boa-grosor a) (caddr a))
; firma: natural -> animal
(define (crea-tortuga caparazon) (list 'tortuga caparazon))
; firma: animal -> natural
(define (tortuga-caparazon a) (cadr a))

; A. Lo que cada variante necesita, en una función aparte; cabe? solo
; compara.
; firma: animal -> natural
(define (lugar-necesario a)
  (case (etiqueta a)
    ((elefante) (elefante-volumen a))
    ((boa) (* (boa-largo a) (boa-grosor a) (boa-grosor a)))
    ((tortuga) (* (tortuga-caparazon a) (tortuga-caparazon a) (tortuga-caparazon a)))))

; firma: animal natural -> booleano
(define (cabe? a jaula)
  (<= (lugar-necesario a) jaula))

; firma: cadena natural -> vehiculo
(define (crea-auto patente pasajeros) (list 'auto patente pasajeros))
; firma: cadena natural -> vehiculo
(define (crea-camioneta patente carga) (list 'camioneta patente carga))
; firma: cadena natural -> vehiculo
(define (crea-colectivo patente linea) (list 'colectivo patente linea))

; B. Un valor cualquiera puede no ser un par: se pregunta eso primero.
; Después, una cláusula de case con todas las etiquetas del tipo.
; firma: a -> booleano
(define (animal? x)
  (and (pair? x)
       (case (car x)
         ((elefante boa tortuga) #t)
         (else #f))))

; firma: a -> booleano
(define (vehiculo? x)
  (and (pair? x)
       (case (car x)
         ((auto camioneta colectivo) #t)
         (else #f))))

; firma: a -> booleano
(define (programa? x)
  (and (pair? x)
       (case (car x)
         ((pelicula serie) #t)
         (else #f))))

(define piso 1000)
(define rebaja-anual 300)
; firma: cadena natural natural -> pelicula
(define (crea-comun titulo precio-base estreno) (list 'comun titulo precio-base estreno))
; firma: pelicula -> cadena
(define (comun-titulo p) (cadr p))
; firma: pelicula -> natural
(define (comun-precio-base p) (caddr p))
; firma: pelicula -> natural
(define (comun-estreno p) (cadddr p))
; firma: cadena natural -> pelicula
(define (crea-clasica titulo precio) (list 'clasica titulo precio))
; firma: pelicula -> cadena
(define (clasica-titulo p) (cadr p))
; firma: pelicula -> natural
(define (clasica-precio p) (caddr p))

; C. max pone el piso: si la rebaja deja el precio por debajo, vale el
; piso.
; firma: pelicula natural -> natural
(define (precio-de-pelicula p actual)
  (case (etiqueta p)
    ((comun)
     (max piso
          (- (comun-precio-base p)
             (* rebaja-anual (- actual (comun-estreno p))))))
    ((clasica) (clasica-precio p))))

; firma: cadena -> mensaje
(define (crea-escrito contenido) (list 'escrito contenido))
; firma: mensaje -> cadena
(define (escrito-contenido m) (cadr m))
; firma: cadena -> mensaje
(define (crea-saludo nombre) (list 'saludo nombre))
; firma: mensaje -> cadena
(define (saludo-nombre m) (cadr m))
; firma: natural natural -> mensaje
(define (crea-foto ancho alto) (list 'foto ancho alto))
; firma: mensaje -> natural
(define (foto-ancho m) (cadr m))
; firma: mensaje -> natural
(define (foto-alto m) (caddr m))

; firma: mensaje -> cadena
(define (texto-de-mensaje m)
  (case (etiqueta m)
    ((escrito) (escrito-contenido m))
    ((saludo) (string-append "¡Hola, " (saludo-nombre m) "!"))
    ((foto) (string-append "[foto de " (number->string (foto-ancho m))
                           "x" (number->string (foto-alto m)) "]"))))

; D. Uno por variante, y un escrito vacío, el borde de las cadenas.
(define casos-de-texto-de-mensaje
  (list (list (crea-escrito "nos vemos") "nos vemos")
        (list (crea-escrito "") "")
        (list (crea-saludo "Rosa") "¡Hola, Rosa!")
        (list (crea-foto 640 480) "[foto de 640x480]")))

; firma: cadena natural -> programa
(define (crea-pelicula titulo minutos) (list 'pelicula titulo minutos))
; firma: programa -> cadena
(define (pelicula-titulo p) (cadr p))
; firma: programa -> natural
(define (pelicula-minutos p) (caddr p))
; firma: cadena natural natural -> programa
(define (crea-serie titulo episodios duracion) (list 'serie titulo episodios duracion))
; firma: programa -> cadena
(define (serie-titulo p) (cadr p))
; firma: programa -> natural
(define (serie-episodios p) (caddr p))
; firma: programa -> natural
(define (serie-duracion p) (cadddr p))

; E.
; firma: programa -> natural
(define (minutos-de-programa p)
  (case (etiqueta p)
    ((pelicula) (pelicula-minutos p))
    ((serie) (* (serie-episodios p) (serie-duracion p)))))

; firma: natural historia -> historia
(define (crea-recorte porcentaje anterior) (list 'recorte porcentaje anterior))
; firma: a -> booleano
(define (recorte? x) (and (pair? x) (eq? (car x) 'recorte)))
; firma: historia -> natural
(define (recorte-porcentaje h) (cadr h))
; firma: historia -> historia
(define (recorte-anterior h) (caddr h))
; firma: natural historia -> historia
(define (crea-ascenso aumento anterior) (list 'ascenso aumento anterior))
; firma: a -> booleano
(define (ascenso? x) (and (pair? x) (eq? (car x) 'ascenso)))
; firma: historia -> natural
(define (ascenso-aumento h) (cadr h))
; firma: historia -> historia
(define (ascenso-anterior h) (caddr h))

; El número no tiene etiqueta: por eso cond, y number? primero. Cada
; variante compuesta recurre sobre su historia anterior.
; firma: historia -> numero
(define (sueldo-actual h)
  (cond ((number? h) h)
        ((recorte? h)
         (* (sueldo-actual (recorte-anterior h))
            (/ (- 100 (recorte-porcentaje h)) 100)))
        ((ascenso? h)
         (+ (sueldo-actual (ascenso-anterior h)) (ascenso-aumento h)))))
;;; alternativa sin-auxiliares
; firma: a -> simbolo
(define (etiqueta x) (car x))

; firma: natural -> animal
(define (crea-elefante volumen) (list 'elefante volumen))
; firma: animal -> natural
(define (elefante-volumen a) (cadr a))
; firma: natural natural -> animal
(define (crea-boa largo grosor) (list 'boa largo grosor))
; firma: animal -> natural
(define (boa-largo a) (cadr a))
; firma: animal -> natural
(define (boa-grosor a) (caddr a))
; firma: natural -> animal
(define (crea-tortuga caparazon) (list 'tortuga caparazon))
; firma: animal -> natural
(define (tortuga-caparazon a) (cadr a))

; A. Cada cláusula compara por su cuenta.
; firma: animal natural -> booleano
(define (cabe? a jaula)
  (case (etiqueta a)
    ((elefante) (<= (elefante-volumen a) jaula))
    ((boa) (<= (* (boa-largo a) (boa-grosor a) (boa-grosor a)) jaula))
    ((tortuga) (<= (expt (tortuga-caparazon a) 3) jaula))))

; firma: cadena natural -> vehiculo
(define (crea-auto patente pasajeros) (list 'auto patente pasajeros))
; firma: cadena natural -> vehiculo
(define (crea-camioneta patente carga) (list 'camioneta patente carga))
; firma: cadena natural -> vehiculo
(define (crea-colectivo patente linea) (list 'colectivo patente linea))

; B. memq devuelve una lista o #f; if lo vuelve booleano.
; firma: a -> booleano
(define (animal? x)
  (if (and (pair? x) (memq (car x) '(elefante boa tortuga))) #t #f))

; firma: a -> booleano
(define (vehiculo? x)
  (if (and (pair? x) (memq (car x) '(auto camioneta colectivo))) #t #f))

; firma: a -> booleano
(define (programa? x)
  (if (and (pair? x) (memq (car x) '(pelicula serie))) #t #f))

(define piso 1000)
(define rebaja-anual 300)
; firma: cadena natural natural -> pelicula
(define (crea-comun titulo precio-base estreno) (list 'comun titulo precio-base estreno))
; firma: pelicula -> cadena
(define (comun-titulo p) (cadr p))
; firma: pelicula -> natural
(define (comun-precio-base p) (caddr p))
; firma: pelicula -> natural
(define (comun-estreno p) (cadddr p))
; firma: cadena natural -> pelicula
(define (crea-clasica titulo precio) (list 'clasica titulo precio))
; firma: pelicula -> cadena
(define (clasica-titulo p) (cadr p))
; firma: pelicula -> natural
(define (clasica-precio p) (caddr p))

; C. Con let, el precio rebajado tiene nombre, y el piso se pregunta con if.
; firma: pelicula natural -> natural
(define (precio-de-pelicula p actual)
  (case (etiqueta p)
    ((comun)
     (let ((rebajado (- (comun-precio-base p)
                        (* rebaja-anual (- actual (comun-estreno p))))))
       (if (< rebajado piso) piso rebajado)))
    ((clasica) (clasica-precio p))))

; firma: cadena -> mensaje
(define (crea-escrito contenido) (list 'escrito contenido))
; firma: mensaje -> cadena
(define (escrito-contenido m) (cadr m))
; firma: cadena -> mensaje
(define (crea-saludo nombre) (list 'saludo nombre))
; firma: mensaje -> cadena
(define (saludo-nombre m) (cadr m))
; firma: natural natural -> mensaje
(define (crea-foto ancho alto) (list 'foto ancho alto))
; firma: mensaje -> natural
(define (foto-ancho m) (cadr m))
; firma: mensaje -> natural
(define (foto-alto m) (caddr m))

; firma: mensaje -> cadena
(define (texto-de-mensaje m)
  (case (etiqueta m)
    ((escrito) (escrito-contenido m))
    ((saludo) (string-append "¡Hola, " (saludo-nombre m) "!"))
    ((foto) (string-append "[foto de " (number->string (foto-ancho m))
                           "x" (number->string (foto-alto m)) "]"))))

(define casos-de-texto-de-mensaje
  (list (list (crea-escrito "llego tarde") "llego tarde")
        (list (crea-saludo "Iván") "¡Hola, Iván!")
        (list (crea-foto 1 1) "[foto de 1x1]")))

; firma: cadena natural -> programa
(define (crea-pelicula titulo minutos) (list 'pelicula titulo minutos))
; firma: programa -> cadena
(define (pelicula-titulo p) (cadr p))
; firma: programa -> natural
(define (pelicula-minutos p) (caddr p))
; firma: cadena natural natural -> programa
(define (crea-serie titulo episodios duracion) (list 'serie titulo episodios duracion))
; firma: programa -> cadena
(define (serie-titulo p) (cadr p))
; firma: programa -> natural
(define (serie-episodios p) (caddr p))
; firma: programa -> natural
(define (serie-duracion p) (cadddr p))

; E.
; firma: programa -> natural
(define (minutos-de-programa p)
  (if (eq? (etiqueta p) 'pelicula)
      (pelicula-minutos p)
      (* (serie-episodios p) (serie-duracion p))))

; firma: natural historia -> historia
(define (crea-recorte porcentaje anterior) (list 'recorte porcentaje anterior))
; firma: a -> booleano
(define (recorte? x) (and (pair? x) (eq? (car x) 'recorte)))
; firma: historia -> natural
(define (recorte-porcentaje h) (cadr h))
; firma: historia -> historia
(define (recorte-anterior h) (caddr h))
; firma: natural historia -> historia
(define (crea-ascenso aumento anterior) (list 'ascenso aumento anterior))
; firma: a -> booleano
(define (ascenso? x) (and (pair? x) (eq? (car x) 'ascenso)))
; firma: historia -> natural
(define (ascenso-aumento h) (cadr h))
; firma: historia -> historia
(define (ascenso-anterior h) (caddr h))

; Restar el porcentaje es lo mismo que multiplicar por lo que queda.
; firma: historia -> numero
(define (sueldo-actual h)
  (cond ((number? h) h)
        ((recorte? h)
         (let ((antes (sueldo-actual (recorte-anterior h))))
           (- antes (/ (* antes (recorte-porcentaje h)) 100))))
        (else
         (+ (sueldo-actual (ascenso-anterior h)) (ascenso-aumento h)))))
;;; pruebas
(probar "A: un elefante justo" (cabe? (crea-elefante 40) 40) #t)
(probar "A: un elefante que no cabe" (cabe? (crea-elefante 41) 40) #f)
(probar "A: una boa que cabe" (cabe? (crea-boa 300 4) 5000) #t)
(probar "A: una boa demasiado gruesa" (cabe? (crea-boa 300 5) 5000) #f)
(probar "A: una tortuga justa" (cabe? (crea-tortuga 3) 27) #t)
(probar "A: una tortuga que no cabe" (cabe? (crea-tortuga 3) 26) #f)

(probar "B: un animal" (animal? (crea-boa 2 1)) #t)
(probar "B: un vehículo no es un animal" (animal? (crea-auto "AB 123 CD" 5)) #f)
(probar "B: un número no es un animal" (animal? 7) #f)
(probar "B: la lista vacía no es un animal" (animal? '()) #f)
(probar "B: una camioneta" (vehiculo? (crea-camioneta "AA 001 ZZ" 800)) #t)
(probar "B: un colectivo" (vehiculo? (crea-colectivo "AC 555 BB" 60)) #t)
(probar "B: una cadena no es un vehículo" (vehiculo? "auto") #f)
(probar "B: un elefante no es un vehículo" (vehiculo? (crea-elefante 40)) #f)
(probar "B: una serie" (programa? (crea-serie "Puerto" 8 45)) #t)
(probar "B: una película" (programa? (crea-pelicula "Niebla" 100)) #t)
(probar "B: un símbolo no es un programa" (programa? 'serie) #f)

(probar "C: una común del año" (precio-de-pelicula (crea-comun "Brasa" 5000 2026) 2026) 5000)
(probar "C: una común de seis años" (precio-de-pelicula (crea-comun "Niebla" 5000 2020) 2026) 3200)
(probar "C: una común vieja llega al piso" (precio-de-pelicula (crea-comun "Niebla" 5000 2000) 2026) 1000)
(probar "C: justo en el piso" (precio-de-pelicula (crea-comun "Muelle" 2500 2021) 2026) 1000)
(probar "C: una clásica no se rebaja" (precio-de-pelicula (crea-clasica "Arrabal" 4000) 2026) 4000)

(define (texto-de-referencia m)
  (case (car m)
    ((escrito) (cadr m))
    ((saludo) (string-append "¡Hola, " (cadr m) "!"))
    ((foto) (string-append "[foto de " (number->string (cadr m)) "x" (number->string (caddr m)) "]"))
    (else #f)))
(define (casos-bien? casos)
  (or (null? casos)
      (and (equal? (texto-de-referencia (car (car casos))) (cadr (car casos)))
           (casos-bien? (cdr casos)))))
(define (alguno-de? variante casos)
  (and (pair? casos)
       (or (eq? (car (car (car casos))) variante)
           (alguno-de? variante (cdr casos)))))

(probar "D: los resultados están bien" (casos-bien? casos-de-texto-de-mensaje) #t)
(probar "D: hay un escrito" (alguno-de? 'escrito casos-de-texto-de-mensaje) #t)
(probar "D: hay un saludo" (alguno-de? 'saludo casos-de-texto-de-mensaje) #t)
(probar "D: hay una foto" (alguno-de? 'foto casos-de-texto-de-mensaje) #t)

(probar "E: una película" (minutos-de-programa (crea-pelicula "Niebla" 100)) 100)
(probar "E: una serie" (minutos-de-programa (crea-serie "Puerto" 8 45)) 360)
(probar "E: una miniserie" (minutos-de-programa (crea-serie "Faro" 1 50)) 50)
(probar "E: el sueldo de ingreso" (sueldo-actual 500000) 500000)
(probar "E: un recorte" (sueldo-actual (crea-recorte 15 300000)) 255000)
(probar "E: un ascenso después de un recorte"
        (sueldo-actual (crea-ascenso 50000 (crea-recorte 10 500000)))
        500000)
(probar "E: un recorte después de un ascenso"
        (sueldo-actual (crea-recorte 10 (crea-ascenso 50000 500000)))
        495000)
(probar "E: tres pasos"
        (sueldo-actual (crea-ascenso 20000 (crea-ascenso 30000 (crea-recorte 50 400000))))
        250000)
