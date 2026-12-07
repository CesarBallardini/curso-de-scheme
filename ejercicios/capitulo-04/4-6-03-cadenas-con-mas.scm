; fuentes: CS2500-F17-Ex2-4
;;; propuesto
; Un árbol de cadenas: las hojas son cadenas, y cada nodo interno, el
; operador +, que las une. Es la barrera de la sección con otra pregunta
; para las hojas: string? en lugar de number?.
; firma: simbolo cadena-con-mas cadena-con-mas -> cadena-con-mas
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: cadena-con-mas -> simbolo
(define (operador e)
  (car e))

; firma: cadena-con-mas -> cadena-con-mas
(define (primer-operando e)
  (cadr e))

; firma: cadena-con-mas -> cadena-con-mas
(define (segundo-operando e)
  (caddr e))

; firma: cadena-con-mas -> booleano
(define (constante? e)
  (string? e))

; cadena-unida: la cadena que resulta de pegar todas las hojas, de
; izquierda a derecha.
; (cadena-unida (crea-operacion '+ "ma" (crea-operacion '+ "te" "ína"))) ; ⇒ "mateína"
; firma: cadena-con-mas -> cadena
(define (cadena-unida e)
  ...)
;;; solucion
; firma: simbolo cadena-con-mas cadena-con-mas -> cadena-con-mas
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: cadena-con-mas -> simbolo
(define (operador e)
  (car e))

; firma: cadena-con-mas -> cadena-con-mas
(define (primer-operando e)
  (cadr e))

; firma: cadena-con-mas -> cadena-con-mas
(define (segundo-operando e)
  (caddr e))

; firma: cadena-con-mas -> booleano
(define (constante? e)
  (string? e))

; La plantilla de la sección: una hoja es su propia cadena; una
; operación une la cadena de su primer operando con la del segundo. El
; único operador es +, así que no hace falta preguntar cuál es.
; firma: cadena-con-mas -> cadena
(define (cadena-unida e)
  (if (constante? e)
      e
      (string-append (cadena-unida (primer-operando e))
                     (cadena-unida (segundo-operando e)))))
;;; alternativa sobre
; firma: simbolo cadena-con-mas cadena-con-mas -> cadena-con-mas
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: cadena-con-mas -> simbolo
(define (operador e)
  (car e))

; firma: cadena-con-mas -> cadena-con-mas
(define (primer-operando e)
  (cadr e))

; firma: cadena-con-mas -> cadena-con-mas
(define (segundo-operando e)
  (caddr e))

; firma: cadena-con-mas -> booleano
(define (constante? e)
  (string? e))

; Como posfija-sobre: unida-sobre pone la cadena de e delante de resto.
; Primero el segundo operando delante de resto, y después el primero
; delante de eso.
; firma: cadena-con-mas cadena -> cadena
(define (unida-sobre e resto)
  (if (constante? e)
      (string-append e resto)
      (unida-sobre (primer-operando e)
                   (unida-sobre (segundo-operando e) resto))))

; firma: cadena-con-mas -> cadena
(define (cadena-unida e)
  (unida-sobre e ""))
;;; pruebas
(probar "una hoja sola" (cadena-unida "dulce") "dulce")
(probar "una hoja vacía" (cadena-unida "") "")
(probar "una sola operación" (cadena-unida (crea-operacion '+ "pan" "queso")) "panqueso")
(probar "el ejemplo del enunciado"
        (cadena-unida (crea-operacion '+ "ma" (crea-operacion '+ "te" "ína")))
        "mateína")
(probar "anidada a la izquierda"
        (cadena-unida (crea-operacion '+ (crea-operacion '+ "a" "b") "c"))
        "abc")
(probar "de izquierda a derecha, no al revés"
        (cadena-unida (crea-operacion '+
                                      (crea-operacion '+ "so" "bre")
                                      (crea-operacion '+ "me" "sa")))
        "sobremesa")
(probar "con cadenas vacías en las hojas"
        (cadena-unida (crea-operacion '+ "" (crea-operacion '+ "luna" "")))
        "luna")
(probar "con espacios y tildes"
        (cadena-unida (crea-operacion '+
                                      (crea-operacion '+ "¿Qué " "tal")
                                      (crea-operacion '+ ", " "señor?")))
        "¿Qué tal, señor?")
; Otra representación: el operador en el medio, ("ma" + "te"). Cambian
; solo el constructor y dos selectores; cadena-unida tiene que seguir
; andando.
(define (crea-operacion op e1 e2)
  (list e1 op e2))
(define (operador e)
  (cadr e))
(define (primer-operando e)
  (car e))
(probar "con el operador en el medio: la expresión se escribe distinto"
        (crea-operacion '+ "ma" (crea-operacion '+ "te" "ína"))
        '("ma" + ("te" + "ína")))
(probar "con el operador en el medio: una operación"
        (cadena-unida (crea-operacion '+ "pan" "queso"))
        "panqueso")
(probar "con el operador en el medio: anidada"
        (cadena-unida (crea-operacion '+
                                      (crea-operacion '+ "so" "bre")
                                      (crea-operacion '+ "me" "sa")))
        "sobremesa")
