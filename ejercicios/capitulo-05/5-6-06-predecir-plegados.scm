; fuentes: UA-P05-E3, CS3-fa91-mt2-P2, CS3-sp92-mt2-P3c, CS2500-S23-Lab9-3, HtDP2e-ej-283
;;; contexto
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; filtrar, de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; todos?, del ejemplo 5-6-plegar-derecha.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (plegar-derecha (lambda (x resto) (and (p x) resto)) #t l))

; Una función que devuelve la que une dos cadenas con sep en el medio.
; firma: cadena -> (cadena cadena -> cadena)
(define (unidora sep)
  (lambda (a b) (string-append a sep b)))

; Para las trazas: un nombre, una coma y lo que sigue.
; firma: cadena cadena -> cadena
(define (separados-por-coma nombre resto)
  (string-append nombre ", " resto))

; Lo mismo, con lo acumulado primero, para plegar-izquierda.
; firma: cadena cadena -> cadena
(define (antepuesto-con-coma hechos nombre)
  (string-append nombre ", " hechos))

(define pares '((4 . 9) (1 . 5) (12 . 2) (6 . 6)))

; firma: ...
(define (misterio ll)
  (todos? (lambda (n) (> n 10))
          (map (lambda (l) (plegar-derecha + 0 l))
               (filtrar pair? ll))))
;;; predecir
(map (lambda (x)
       (cond ((symbol? x) 'simbolo)
             ((number? x) (* x 2))
             ((boolean? x) (not x))
             (else 'otro)))
     '(5 #f mate (1 . 2) "te"))                ; ⇒ (10 #t simbolo otro otro)
; Un valor por elemento, en el mismo orden. El par y la cadena caen en el else.
(filtrar (lambda (s) (char=? (string-ref (symbol->string s) 0) #\m))
         '(mate pan miel te))                  ; ⇒ (mate miel)
; Quedan los símbolos cuya primera letra es la m, en su orden.
(plegar-derecha (lambda (dato resto) (string-append dato "-" resto))
                ""
                '("uno" "dos" "tres"))         ; ⇒ "uno-dos-tres-"
; Cada palabra va delante de un guion y de lo que dio el resto: el último guion queda pegado a la cadena vacía del final.
(plegar-derecha append '() '((1) (2 3) () (4)))  ; ⇒ (1 2 3 4)
; Las listas, unidas en una. La vacía del medio no agrega nada.
(plegar-izquierda (lambda (hecho par)
                    (string-append (symbol->string (car par))
                                   (symbol->string (cdr par))
                                   hecho))
                  ""
                  '((a . b) (sol . luna) (pan . queso))) ; ⇒ "panquesosollunaab"
; Por la izquierda, cada par se escribe delante de lo ya hecho: el último par queda primero.
(plegar-derecha (lambda (x par) (cons (+ (car par) x) (+ (cdr par) 1)))
                '(0 . 0)
                '(3 1 4 1 5))                  ; ⇒ (14 . 5)
; Lo acumulado es un par: la suma en el car y la cantidad en el cdr. Un solo recorrido calcula las dos.
(plegar-izquierda + 0 (map cdr '((a . 3) (b . 8) (c . 4)))) ; ⇒ 15
; Primero map toma los cdr, (3 8 4), y después el plegado los suma.
(plegar-izquierda min 100
                  (map car (filtrar (lambda (p) (> (car p) (cdr p)))
                                    '((3 . 1) (1 . 20) (5 . 2))))) ; ⇒ 3
; filtrar deja los pares con el car mayor que el cdr, map toma sus car, (3 5), y el plegado da el menor. El 100 hace de valor de partida: no cambia el resultado si todos son menores.
(map + '(1 2) '(10 20))                        ; ⇒ (11 22)
; Con dos listas, map llama a + con dos argumentos: uno de cada lista.
(plegar-derecha car '() '(1 2))                ; ⇒ error
; plegar-derecha llama a f con dos argumentos, (car 2 '()), y car recibe uno solo.
(plegar-derecha even? #t '(1 2 3))             ; ⇒ error
; La primera llamada que se hace es (even? 3 #t): even? recibe un argumento.
(filtrar (lambda (x tope) (< x tope)) '(3 8 1)) ; ⇒ error
; filtrar le pasa un solo argumento a su predicado, y la lambda espera dos. tope no tiene de dónde salir.
(plegar-izquierda (lambda (x) (* x 2)) 1 '())  ; ⇒ 1
; Con la lista vacía, f no se llama nunca: el resultado es el valor inicial, aunque f no tenga la aridad que hace falta.
(plegar-derecha max 0 '())                     ; ⇒ 0
;;; escribir
; ? Completar los huecos de
;   (filtrar ___ (___ (lambda (p) (+ (car p) (cdr p))) pares))
;   para obtener las sumas pares de cada par, y escribir la expresión
;   entera.
(filtrar even? (map (lambda (p) (+ (car p) (cdr p))) pares))
; El de adentro es map: transforma cada par en su suma, (13 6 14 12). El de afuera recibe un predicado: even?.
; ? Completar (filtrar ___ (map ___ pares)) para obtener los pares dados
;   vuelta cuyo car es mayor que su cdr.
(filtrar (lambda (p) (> (car p) (cdr p)))
         (map (lambda (p) (cons (cdr p) (car p))) pares))
; Primero se dan vuelta: ((9 . 4) (5 . 1) (2 . 12) (6 . 6)). Después quedan los que tienen el car mayor.
; ? Completar (plegar-derecha ___ '() (___ (lambda (p) (even? (+ (car p) (cdr p)))) pares))
;   para obtener los car de los pares de suma par.
(plegar-derecha (lambda (p resto) (cons (car p) resto))
                '()
                (filtrar (lambda (p) (even? (+ (car p) (cdr p)))) pares))
; El hueco de adentro es filtrar, por el predicado. El plegado con cons y '() rearma la lista, y la lambda cambia cada par por su car: es un map escrito con un plegado.
; ? Completar (plegar-izquierda ___ "pan" '("con" "queso")) con una
;   llamada a unidora, para obtener "pan con queso".
(plegar-izquierda (unidora " ") "pan" '("con" "queso"))
; (unidora " ") es una función de dos cadenas. Por la izquierda recibe primero lo hecho, "pan", y después "con".
; ? La firma de misterio, como lista citada (como en el ejercicio 5-1-17).
'((lista-de (lista-de numero)) -> booleano)
; filtrar pair? deja las listas no vacías, map cambia cada una por su suma (un número) y todos? pregunta por cada suma: el resultado es un booleano. Los elementos de ll son listas de números, porque se suman.
; ? La firma de (lambda (l) (plegar-derecha + 0 l)), como lista citada.
'((lista-de numero) -> numero)
; Recibe una lista y la suma.
; ? Traza A, (plegar-derecha separados-por-coma "etcétera" '("Ana" "Beto")).
;   Paso 1.
(separados-por-coma "Ana" (plegar-derecha separados-por-coma "etcétera" '("Beto")))
; La lista no es vacía: f se aplica al primero y al plegado del resto, que queda por hacer.
; ? Traza A, paso 2.
(separados-por-coma "Ana"
                    (separados-por-coma "Beto"
                                        (plegar-derecha separados-por-coma "etcétera" '())))
; Lo mismo con el resto. Las dos llamadas a separados-por-coma esperan.
; ? Traza A, paso 3.
(separados-por-coma "Ana" (separados-por-coma "Beto" "etcétera"))
; La lista vacía da el valor inicial.
; ? Traza A, paso 4.
(separados-por-coma "Ana" "Beto, etcétera")
; La primera cuenta que se hace es la del último nombre.
; ? Traza A, paso 5: el valor.
"Ana, Beto, etcétera"
; ? Traza B, (plegar-izquierda antepuesto-con-coma "etcétera" '("Ana" "Beto")).
;   Paso 1.
(plegar-izquierda antepuesto-con-coma (antepuesto-con-coma "etcétera" "Ana") '("Beto"))
; f junta lo acumulado, "etcétera", con el primero, y la llamada sigue con el resto. Nada queda pendiente afuera.
; ? Traza B, paso 2.
(plegar-izquierda antepuesto-con-coma "Ana, etcétera" '("Beto"))
; El argumento se evalúa antes de la llamada: antepuesto-con-coma pone el nombre delante.
; ? Traza B, paso 3.
(plegar-izquierda antepuesto-con-coma (antepuesto-con-coma "Ana, etcétera" "Beto") '())
; ? Traza B, paso 4.
(plegar-izquierda antepuesto-con-coma "Beto, Ana, etcétera" '())
; ? Traza B, paso 5: el valor.
"Beto, Ana, etcétera"
; Por la izquierda, el último nombre queda primero: la lista se lee al revés.
