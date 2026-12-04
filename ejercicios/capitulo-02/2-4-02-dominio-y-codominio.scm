; fuentes: CS017-F17-HW1-2
;;; propuesto
; Escribir inicial, que recibe un nombre y devuelve su primera letra, y
; entre?, que responde si x está entre menor y mayor, los dos incluidos.
; Las firmas ya están escritas.
; (inicial "Rosario") ; ⇒ #\R
; (entre? 5 1 10) ; ⇒ #t

; firma: cadena -> caracter
(define (inicial nombre)
  ...)

; firma: numero numero numero -> booleano
(define (entre? x menor mayor)
  ...)
;;; solucion
; firma: cadena -> caracter
(define (inicial nombre)
  (string-ref nombre 0))

; firma: numero numero numero -> booleano
(define (entre? x menor mayor)
  (and (<= menor x) (<= x mayor)))
;;; alternativa con-una-comparacion
; firma: cadena -> caracter
(define (inicial nombre)
  (string-ref nombre 0))

; firma: numero numero numero -> booleano
(define (entre? x menor mayor)
  (<= menor x mayor))
;;; pruebas
(probar "(inicial \"Rosario\")" (inicial "Rosario") #\R)
(probar "un nombre de una letra" (inicial "O") #\O)
(probar "la inicial es un caracter, no una cadena" (char? (inicial "Paraná")) #t)
(probar "(entre? 5 1 10)" (entre? 5 1 10) #t)
(probar "en el borde de abajo" (entre? 1 1 10) #t)
(probar "en el borde de arriba" (entre? 10 1 10) #t)
(probar "por debajo" (entre? 0 1 10) #f)
(probar "por encima" (entre? 11 1 10) #f)
(probar "con negativos y racionales" (entre? -1/2 -1 0) #t)
;;; escribir
; ? La firma de la función que da el área de un círculo a partir de su
;   radio.
'(numero -> numero)
; Entra un número, el radio, y sale otro, el área. Que el radio no pueda ser negativo no está en la firma: es una condición, y la sección 2.8 la escribe aparte.
; ? La firma de inicial, la primera letra de un nombre, como dato.
'(cadena -> caracter)
; Es la firma del comentario, con un argumento solo y sin los paréntesis de los argumentos.
; ? La firma de la función que responde si un año es bisiesto.
'(numero -> booleano)
; Entra un año, que es un número, y sale una respuesta, verdadera o falsa. Una función que devuelve un booleano es un predicado, y su nombre termina en ?.
; ? La firma de la función que da la cantidad de letras de una palabra.
'(cadena -> numero)
; La palabra es una cadena, y la cantidad, un número: string-length tiene esta firma.
; ? La firma de entre?, como dato.
'((numero numero numero) -> booleano)
; Tres argumentos, así que van entre paréntesis, en el orden en que los recibe la función.
; ? La firma de la función que da el mayor número de una lista de números.
;   Una lista cuyos elementos son de tipo t se escribe (lista-de t).
'((lista-de numero) -> numero)
; Un solo argumento, la lista, cuyo tipo es (lista-de numero). Sale uno de sus elementos, un número.
; ? La firma de la función que da el largo de una lista, sea cual sea el
;   tipo de sus elementos.
'((lista-de a) -> numero)
; El largo no mira los elementos, así que sirven de cualquier tipo: una variable de tipo, a. Sale siempre un número.
; ? La firma de la función que da la distancia entre dos puntos del plano,
;   cada uno dado como un par (x . y). Un par se escribe (par-de t u).
'(((par-de numero numero) (par-de numero numero)) -> numero)
; Dos argumentos, cada uno un par de números, así que van los dos entre paréntesis. La distancia es un número.
