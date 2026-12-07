; fuentes: CS2500-S23-Lab7-4, CS2500-S23-Lab7-5, CS2500-S23-Lab7-6
;;; propuesto
; Un pronóstico del clima, como valor JSON del ejercicio 4-5-21. El
; objeto tiene la ciudad y una "lista" de puntos, de tres en tres horas;
; el primero es el clima actual. Cada punto tiene un objeto "principal",
; con las temperaturas y la humedad, y un arreglo "clima", con una o más
; descripciones.
(define pronostico
  '(objeto
    ("ciudad" . (objeto ("nombre" . "Santa Fe") ("pais" . "AR")))
    ("lista"
     . (arreglo
        (objeto ("hora" . "12:00")
                ("principal" . (objeto ("temperatura" . 29) ("minima" . 24)
                                       ("maxima" . 31) ("humedad" . 62)))
                ("clima" . (arreglo
                            (objeto ("id" . 500) ("principal" . "Lluvia")
                                    ("descripcion" . "lluvia ligera"))
                            (objeto ("id" . 741) ("principal" . "Niebla")
                                    ("descripcion" . "neblina")))))
        (objeto ("hora" . "15:00")
                ("principal" . (objeto ("temperatura" . 32) ("minima" . 27)
                                       ("maxima" . 33) ("humedad" . 51)))
                ("clima" . (arreglo
                            (objeto ("id" . 802) ("principal" . "Nubes")
                                    ("descripcion" . "nubes dispersas")))))
        (objeto ("hora" . "18:00")
                ("principal" . (objeto ("temperatura" . 27) ("minima" . 25)
                                       ("maxima" . 28) ("humedad" . 70)))
                ("clima" . (arreglo
                            (objeto ("id" . 800) ("principal" . "Despejado")
                                    ("descripcion" . "cielo claro")))))))))

; El valor del par llamado nombre en el primer nivel de un objeto, o #f.
; firma: cadena json -> json o #f
(define (valor-del-campo nombre objeto)
  (let ((par (assoc nombre (cdr objeto))))
    (if par
        (cdr par)
        #f)))

; La temperatura máxima de todo el pronóstico: la mayor "maxima".
; (temperatura-maxima pronostico) ; ⇒ 33
; firma: json -> numero
(define (temperatura-maxima datos)
  ...)

; El promedio de las humedades de todos los puntos.
; (humedad-promedio pronostico) ; ⇒ 61
; firma: json -> numero
(define (humedad-promedio datos)
  ...)

; Las descripciones del clima actual, el del primer punto, en orden.
; (descripciones-actuales pronostico) ; ⇒ ("lluvia ligera" "neblina")
; firma: json -> (lista-de cadena)
(define (descripciones-actuales datos)
  ...)
;;; solucion
; firma: cadena json -> json o #f
(define (valor-del-campo nombre objeto)
  (let ((par (assoc nombre (cdr objeto))))
    (if par
        (cdr par)
        #f)))

; Los puntos del pronóstico: los valores del arreglo "lista", sin la
; etiqueta.
; firma: json -> (lista-de json)
(define (puntos-del-pronostico datos)
  (cdr (valor-del-campo "lista" datos)))

; firma: json -> numero
(define (maxima-del-punto punto)
  (valor-del-campo "maxima" (valor-del-campo "principal" punto)))

; firma: json -> numero
(define (humedad-del-punto punto)
  (valor-del-campo "humedad" (valor-del-campo "principal" punto)))

; La mayor de las máximas de una lista de puntos no vacía.
; firma: (lista-de json) -> numero
(define (mayor-maxima puntos)
  (if (null? (cdr puntos))
      (maxima-del-punto (car puntos))
      (max (maxima-del-punto (car puntos))
           (mayor-maxima (cdr puntos)))))

; firma: json -> numero
(define (temperatura-maxima datos)
  (mayor-maxima (puntos-del-pronostico datos)))

; firma: (lista-de json) -> numero
(define (suma-de-humedades puntos)
  (if (null? puntos)
      0
      (+ (humedad-del-punto (car puntos))
         (suma-de-humedades (cdr puntos)))))

; firma: json -> numero
(define (humedad-promedio datos)
  (let ((puntos (puntos-del-pronostico datos)))
    (/ (suma-de-humedades puntos) (length puntos))))

; La "descripcion" de cada objeto de una lista de climas.
; firma: (lista-de json) -> (lista-de cadena)
(define (descripciones climas)
  (if (null? climas)
      '()
      (cons (valor-del-campo "descripcion" (car climas))
            (descripciones (cdr climas)))))

; firma: json -> (lista-de cadena)
(define (descripciones-actuales datos)
  (let ((actual (car (puntos-del-pronostico datos))))
    (descripciones (cdr (valor-del-campo "clima" actual)))))
;;; alternativa con-apply
; firma: cadena json -> json o #f
(define (valor-del-campo nombre objeto)
  (let ((par (assoc nombre (cdr objeto))))
    (if par
        (cdr par)
        #f)))

; firma: json -> (lista-de json)
(define (puntos-del-pronostico datos)
  (cdr (valor-del-campo "lista" datos)))

; El valor de un campo de "principal" en cada punto, en una lista.
; firma: cadena (lista-de json) -> (lista-de numero)
(define (valores-principales campo puntos)
  (if (null? puntos)
      '()
      (cons (valor-del-campo campo (valor-del-campo "principal" (car puntos)))
            (valores-principales campo (cdr puntos)))))

; firma: json -> numero
(define (temperatura-maxima datos)
  (apply max (valores-principales "maxima" (puntos-del-pronostico datos))))

; firma: json -> numero
(define (humedad-promedio datos)
  (let ((humedades (valores-principales "humedad" (puntos-del-pronostico datos))))
    (/ (apply + humedades) (length humedades))))

; firma: (lista-de json) -> (lista-de cadena)
(define (descripciones climas)
  (if (null? climas)
      '()
      (cons (valor-del-campo "descripcion" (car climas))
            (descripciones (cdr climas)))))

; firma: json -> (lista-de cadena)
(define (descripciones-actuales datos)
  (descripciones
   (cdr (valor-del-campo "clima" (car (puntos-del-pronostico datos))))))
;;; pruebas
(define pronostico
  '(objeto
    ("ciudad" . (objeto ("nombre" . "Santa Fe") ("pais" . "AR")))
    ("lista"
     . (arreglo
        (objeto ("hora" . "12:00")
                ("principal" . (objeto ("temperatura" . 29) ("minima" . 24)
                                       ("maxima" . 31) ("humedad" . 62)))
                ("clima" . (arreglo
                            (objeto ("id" . 500) ("principal" . "Lluvia")
                                    ("descripcion" . "lluvia ligera"))
                            (objeto ("id" . 741) ("principal" . "Niebla")
                                    ("descripcion" . "neblina")))))
        (objeto ("hora" . "15:00")
                ("principal" . (objeto ("temperatura" . 32) ("minima" . 27)
                                       ("maxima" . 33) ("humedad" . 51)))
                ("clima" . (arreglo
                            (objeto ("id" . 802) ("principal" . "Nubes")
                                    ("descripcion" . "nubes dispersas")))))
        (objeto ("hora" . "18:00")
                ("principal" . (objeto ("temperatura" . 27) ("minima" . 25)
                                       ("maxima" . 28) ("humedad" . 70)))
                ("clima" . (arreglo
                            (objeto ("id" . 800) ("principal" . "Despejado")
                                    ("descripcion" . "cielo claro")))))))))
; Otra ciudad, con dos puntos; los campos de cada objeto, en otro orden.
(define ushuaia
  '(objeto
    ("lista"
     . (arreglo
        (objeto ("clima" . (arreglo
                            (objeto ("descripcion" . "nieve") ("id" . 600))))
                ("principal" . (objeto ("humedad" . 80) ("maxima" . 3)
                                       ("minima" . -2))))
        (objeto ("principal" . (objeto ("maxima" . 5) ("humedad" . 75)))
                ("clima" . (arreglo
                            (objeto ("descripcion" . "nublado")))))))
    ("ciudad" . (objeto ("nombre" . "Ushuaia")))))
; Un solo punto, sin descripciones.
(define un-punto
  '(objeto ("lista" . (arreglo (objeto ("principal" . (objeto ("maxima" . -4)
                                                              ("humedad" . 90)))
                                       ("clima" . (arreglo)))))))
(probar "la máxima de Santa Fe" (temperatura-maxima pronostico) 33)
(probar "la máxima no es la del primer punto" (temperatura-maxima ushuaia) 5)
(probar "una sola máxima, bajo cero" (temperatura-maxima un-punto) -4)
(probar "la humedad promedio de Santa Fe" (humedad-promedio pronostico) 61)
(probar "un promedio que no es entero" (humedad-promedio ushuaia) 155/2)
(probar "la humedad de un solo punto" (humedad-promedio un-punto) 90)
(probar "dos descripciones actuales"
        (descripciones-actuales pronostico)
        '("lluvia ligera" "neblina"))
(probar "una descripción actual" (descripciones-actuales ushuaia) '("nieve"))
(probar "sin descripciones" (descripciones-actuales un-punto) '())
(probar "valor-del-campo dentro de otro objeto"
        (valor-del-campo "nombre" (valor-del-campo "ciudad" pronostico))
        "Santa Fe")
