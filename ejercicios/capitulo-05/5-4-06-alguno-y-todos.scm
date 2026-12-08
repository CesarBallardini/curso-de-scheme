; fuentes: HtDP2e-ej-271, HtDP2e-ej-289, HtDP2e-ej-404, FRBA-G4-OSL1
;;; propuesto
; Sin recursión: con alguno? y todos?, que el bloque trae escritos.
; A. alguno-empieza-con?: si algún nombre de la lista empieza con el
;    prefijo (o es igual a él). Con empieza-con, de la sección 5.3.
; B. todos-empiezan-con?: si todos los nombres empiezan con la inicial,
;    una cadena de una letra.
; C. todos-los-pares?: si el predicado de dos argumentos r se cumple en
;    cada par de elementos correspondientes de a y b, dos listas del
;    mismo largo. Con map de dos listas.
; D. multiplo-de-alguno?: si n es múltiplo de alguno de los números de
;    la lista. Con multiplo?, del ejercicio 1-6-01.
; (alguno-empieza-con? "Mar" '("Ana" "Mariela" "Luis"))   ; ⇒ #t
; (todos-empiezan-con? "A" '("Ana" "Abel" "Luis"))         ; ⇒ #f
; (todos-los-pares? < '(1 2 3) '(4 5 6))                   ; ⇒ #t
; (multiplo-de-alguno? 21 '(2 5 7))                        ; ⇒ #t

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; empieza-con, currificada: recibe un prefijo y devuelve el predicado
; «la cadena empieza con ese prefijo».
; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

; Del ejercicio 1-6-01: si a es múltiplo de b.
; firma: entero entero -> booleano
(define (multiplo? a b)
  (= (remainder a b) 0))

; firma: cadena (lista-de cadena) -> booleano
(define (alguno-empieza-con? prefijo nombres)
  ...)

; firma: cadena (lista-de cadena) -> booleano
(define (todos-empiezan-con? inicial nombres)
  ...)

; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (todos-los-pares? r a b)
  ...)

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n l)
  ...)
;;; solucion
; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; empieza-con, currificada: recibe un prefijo y devuelve el predicado
; «la cadena empieza con ese prefijo».
; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

; Del ejercicio 1-6-01: si a es múltiplo de b.
; firma: entero entero -> booleano
(define (multiplo? a b)
  (= (remainder a b) 0))

; (empieza-con prefijo) ya es la pregunta que alguno? necesita.
; firma: cadena (lista-de cadena) -> booleano
(define (alguno-empieza-con? prefijo nombres)
  (alguno? (empieza-con prefijo) nombres))

; firma: cadena (lista-de cadena) -> booleano
(define (todos-empiezan-con? inicial nombres)
  (todos? (empieza-con inicial) nombres))

; map de dos listas da la respuesta de r para cada par; todos? pregunta
; si todas son verdaderas.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (todos-los-pares? r a b)
  (todos? (lambda (respuesta) respuesta) (map r a b)))

; La pregunta para cada divisor d: ¿n es múltiplo de d?
; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n l)
  (alguno? (lambda (d) (multiplo? n d)) l))
;;; alternativa con-lambda
; Cada pregunta escrita con una lambda, sin empieza-con.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: entero entero -> booleano
(define (multiplo? a b)
  (= (remainder a b) 0))

; firma: cadena (lista-de cadena) -> booleano
(define (alguno-empieza-con? prefijo nombres)
  (alguno? (lambda (s)
             (and (<= (string-length prefijo) (string-length s))
                  (string=? prefijo (substring s 0 (string-length prefijo)))))
           nombres))

; Una inicial es una cadena de una letra: se compara su único carácter
; con el primero de cada nombre, si lo tiene.
; firma: cadena (lista-de cadena) -> booleano
(define (todos-empiezan-con? inicial nombres)
  (todos? (lambda (s)
            (and (> (string-length s) 0)
                 (char=? (string-ref s 0) (string-ref inicial 0))))
          nombres))

; todos? recorre los pares (x . y) que arma map con cons.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (todos-los-pares? r a b)
  (todos? (lambda (par) (r (car par) (cdr par))) (map cons a b)))

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n l)
  (alguno? (lambda (d) (= (remainder n d) 0)) l))
;;; alternativa de-primer-orden
; Las recursiones, sin alguno? ni todos?: or para «alguno», and para
; «todos», con los valores de la vacía de la sección.
; firma: cadena -> (cadena -> booleano)
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

; firma: entero entero -> booleano
(define (multiplo? a b)
  (= (remainder a b) 0))

; firma: cadena (lista-de cadena) -> booleano
(define (alguno-empieza-con? prefijo nombres)
  (if (null? nombres)
      #f
      (or ((empieza-con prefijo) (car nombres))
          (alguno-empieza-con? prefijo (cdr nombres)))))

; firma: cadena (lista-de cadena) -> booleano
(define (todos-empiezan-con? inicial nombres)
  (if (null? nombres)
      #t
      (and ((empieza-con inicial) (car nombres))
           (todos-empiezan-con? inicial (cdr nombres)))))

; Las dos listas avanzan juntas.
; firma: (a b -> booleano) (lista-de a) (lista-de b) -> booleano
(define (todos-los-pares? r a b)
  (if (null? a)
      #t
      (and (r (car a) (car b))
           (todos-los-pares? r (cdr a) (cdr b)))))

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n l)
  (if (null? l)
      #f
      (or (multiplo? n (car l))
          (multiplo-de-alguno? n (cdr l)))))
;;; pruebas
(probar "A: un nombre lo extiende" (alguno-empieza-con? "Mar" '("Ana" "Mariela" "Luis")) #t)
(probar "A: un nombre es igual" (alguno-empieza-con? "Luis" '("Ana" "Luis")) #t)
(probar "A: ninguno" (alguno-empieza-con? "Mar" '("Ana" "Omar" "Ma")) #f)
(probar "A: la vacía" (alguno-empieza-con? "A" '()) #f)
(probar "A: el prefijo vacío" (alguno-empieza-con? "" '("Ana")) #t)
(probar "A: mayúsculas y minúsculas son distintas" (alguno-empieza-con? "ana" '("Ana")) #f)

(probar "B: todos" (todos-empiezan-con? "A" '("Ana" "Abel" "Alma")) #t)
(probar "B: uno no" (todos-empiezan-con? "A" '("Ana" "Abel" "Luis")) #f)
(probar "B: la vacía" (todos-empiezan-con? "A" '()) #t)
(probar "B: otra inicial" (todos-empiezan-con? "L" '("Luis" "Lola")) #t)
(probar "B: el primero no" (todos-empiezan-con? "L" '("Ana" "Lola")) #f)

(probar "C: menores, par a par" (todos-los-pares? < '(1 2 3) '(4 5 6)) #t)
(probar "C: un par no cumple" (todos-los-pares? < '(1 7 3) '(4 5 6)) #f)
(probar "C: las vacías" (todos-los-pares? = '() '()) #t)
(probar "C: iguales" (todos-los-pares? equal? '(a (b) "c") '(a (b) "c")) #t)
(probar "C: una lambda, cada uno el doble"
        (todos-los-pares? (lambda (x y) (= y (* 2 x))) '(1 5 -3) '(2 10 -6))
        #t)
(probar "C: el largo de cada palabra"
        (todos-los-pares? (lambda (s n) (= (string-length s) n)) '("sol" "luna") '(3 5))
        #f)

(probar "D: múltiplo de 7" (multiplo-de-alguno? 21 '(2 5 7)) #t)
(probar "D: de ninguno" (multiplo-de-alguno? 22 '(3 4 5)) #f)
(probar "D: la vacía" (multiplo-de-alguno? 10 '()) #f)
(probar "D: el primero" (multiplo-de-alguno? 12 '(4 5)) #t)
(probar "D: alguno? no llega al 0" (multiplo-de-alguno? 6 '(3 0)) #t)
(probar-error "D: el 0 primero divide por cero" (multiplo-de-alguno? 6 '(0 3)))
