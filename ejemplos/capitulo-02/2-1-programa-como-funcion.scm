; fuentes: FRSF-intro, UA-T2-1.2.5, DP-Q1.1-3, DP-Q1.1-8, DP-Q4.1-8, DP-Q5.1-2, DP-Q6.1-1, DP-Q7.1-1, MIC-ej-orden-de-ejecucion
; El control de un invernadero: de la lectura de un sensor a una orden,
; con cuatro funciones compuestas.

; La lectura cruda está en décimas de grado, de 0 a 500; un pico
; eléctrico puede dar un número fuera de ese rango.
(define (lectura-acotada lectura)
  (max 0 (min 500 lectura)))

(define (temperatura lectura)
  (/ lectura 10))

(define (clase-termica grados)
  (cond ((< grados 12) 'frio)
        ((> grados 30) 'caluroso)
        (else 'templado)))

(define (orden clase)
  (case clase
    ((frio) 'encender-calefactor)
    ((caluroso) 'abrir-ventilacion)
    (else 'sin-cambios)))

; El programa entero es una función más: la composición de las cuatro.
(define (orden-para-lectura lectura)
  (orden (clase-termica (temperatura (lectura-acotada lectura)))))

; De a una función por vez, con la lectura 650.
(lectura-acotada 650)                          ; ⇒ 500
(temperatura 500)                              ; ⇒ 50
(clase-termica 50)                             ; ⇒ caluroso
(orden 'caluroso)                              ; ⇒ abrir-ventilacion

; De una vez.
(orden-para-lectura 650)                       ; ⇒ abrir-ventilacion
(orden-para-lectura 230)                       ; ⇒ sin-cambios
(orden-para-lectura 85)                        ; ⇒ encender-calefactor

; La misma entrada da siempre la misma salida.
(map orden-para-lectura '(85 230 650 -3 230))
; ⇒ (encender-calefactor sin-cambios abrir-ventilacion encender-calefactor sin-cambios)
