; fuentes: CS3-sp01-mt2-P2a, CS3-fa02-mt2-P1b, CS3-fa03-mt2-P1.9, SS-ej-tres-patrones
;;; contexto
; Una oración es una lista de símbolos, como (el perro ladra). letras: la
; cantidad de letras de una palabra.
; firma: simbolo -> natural
(define (letras palabra)
  (string-length (symbol->string palabra)))
;;; clasificar
; mapeo: el resultado tiene un elemento por cada elemento de la lista,
; y cada uno sale de su elemento solo. filtro: el resultado tiene
; algunos de los elementos, sin cambiar. combinación: todos los
; elementos se combinan en un solo valor. otro: ninguno de los tres
; patrones, o varios a la vez.
; opciones: mapeo, filtro, combinación, otro
(define (pegadas o)
  (if (null? o)
      ""
      (string-append (symbol->string (car o))
                     (pegadas (cdr o))))) ; ⇒ combinación
; Todas las palabras se juntan en una sola cadena, con string-append: (pegadas '(sin espacios)) es "sinespacios". El valor para la vacía es "", el neutro de string-append.
(define (como-cadenas o)
  (if (null? o)
      '()
      (cons (symbol->string (car o))
            (como-cadenas (cdr o))))) ; ⇒ mapeo
; Cada palabra da su cadena, y el resultado tiene una por palabra: es (map symbol->string o).
(define (largas o)
  (cond ((null? o) '())
        ((> (letras (car o)) 4) (cons (car o) (largas (cdr o))))
        (else (largas (cdr o))))) ; ⇒ filtro
; Las palabras de más de cuatro letras, sin cambiar, en el mismo orden: las otras se saltean. La pregunta del cond decide si la palabra queda.
(define (cantidad-de-palabras o)
  (if (null? o)
      0
      (+ 1 (cantidad-de-palabras (cdr o))))) ; ⇒ combinación
; Cada palabra aporta un 1, y los aportes se combinan con +. Que el aporte no dependa de la palabra no cambia el patrón.
(define (sin-che o)
  (cond ((null? o) '())
        ((eq? (car o) 'che) (sin-che (cdr o)))
        (else (cons (car o) (sin-che (cdr o)))))) ; ⇒ filtro
; Quedan las palabras que no son che. La pregunta está al revés que en largas: la palabra que la cumple es la que se saltea.
(define (ultima-diferencia l)
  (if (null? (cdr (cdr l)))
      (- (car (cdr l)) (car l))
      (ultima-diferencia (cdr l)))) ; ⇒ otro
; Recibe una lista de al menos dos números y devuelve el último menos el anteúltimo: (ultima-diferencia '(4 9 7 10)) es 3. Solo los dos últimos cuentan; los demás se recorren sin aportar nada.
(define (todas-largas? o)
  (if (null? o)
      #t
      (and (> (letras (car o)) 4)
           (todas-largas? (cdr o))))) ; ⇒ combinación
; Cada palabra aporta un booleano, y se combinan con and; el valor para la vacía es #t, el neutro de and. Que and deje de mirar en cuanto encuentra un #f no cambia el patrón.
(define (duplicadas o)
  (if (null? o)
      '()
      (cons (car o)
            (cons (car o) (duplicadas (cdr o)))))) ; ⇒ mapeo
; Cada palabra da dos copias de sí misma, sin mirar las otras: (duplicadas '(ja je)) es (ja ja je je). Con map saldría ((ja ja) (je je)); las copias se pegan, como en mapeo-aplanado.
(define (la-mas-larga o)
  (if (null? (cdr o))
      (car o)
      (let ((del-resto (la-mas-larga (cdr o))))
        (if (> (letras (car o)) (letras del-resto))
            (car o)
            del-resto)))) ; ⇒ combinación
; Recibe una oración no vacía. Cada palabra se compara con la más larga del resto: es el molde «máximo» de la sección 3.4, que combina todas en una.
(define (con-dobles o)
  (cond ((null? o) '())
        ((number? (car o)) (cons (* 2 (car o)) (con-dobles (cdr o))))
        (else (cons (car o) (con-dobles (cdr o)))))) ; ⇒ mapeo
; Tiene un cond como el de un filtro, pero ninguna rama saltea: un número da su doble y otra palabra se da a sí misma. El resultado tiene un elemento por elemento.
(define (suma-de-numeros o)
  (cond ((null? o) 0)
        ((number? (car o)) (+ (car o) (suma-de-numeros (cdr o))))
        (else (suma-de-numeros (cdr o))))) ; ⇒ otro
; Junta dos patrones: se queda con los números, como un filtro, y los suma, como una combinación. (suma-de-numeros '(llegaron 3 cartas y 12 paquetes)) es 15.
(define (primera-larga o)
  (cond ((null? o) #f)
        ((> (letras (car o)) 4) (car o))
        (else (primera-larga (cdr o))))) ; ⇒ otro
; Una búsqueda: devuelve la primera palabra de más de cuatro letras, o #f, y deja de recorrer cuando la encuentra. Las palabras siguientes no se miran.
