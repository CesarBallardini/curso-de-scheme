; fuentes: FT96-PS5-P1, ST97-PS5
;;; propuesto
; Una tostadería guarda sus cafés en una base: una lista de registros,
; cada uno con el nombre, el origen, el tueste y el precio por kilo.
; precio-de: el precio de un café de la base, o #f si no está.
; de-origen: los nombres de los cafés de ese origen, en el orden de la
; base.
; el-de-menor-precio: el nombre del café más barato de una base no vacía; si
; hay un empate, el primero de la base.
; cantidad-por-origen: la tabla que a cada origen le asigna cuántos
; cafés de la base son de ese origen.
; (precio-de cafes 'cumbre) ; ⇒ 6900
; (de-origen cafes 'brasil) ; ⇒ (brisa delta)
; (el-de-menor-precio cafes) ; ⇒ delta

; El constructor y los selectores de un registro ya están escritos.
; firma: simbolo simbolo simbolo natural -> cafe
(define (cafe nombre origen tueste precio)
  (list nombre origen tueste precio))

; firma: cafe -> simbolo
(define (cafe-nombre c)
  (car c))

; firma: cafe -> simbolo
(define (cafe-origen c)
  (car (cdr c)))

; firma: cafe -> simbolo
(define (cafe-tueste c)
  (car (cdr (cdr c))))

; firma: cafe -> natural
(define (cafe-precio c)
  (car (cdr (cdr (cdr c)))))

(define cafes
  (list (cafe 'aurora 'colombia 'medio 5200)
        (cafe 'brisa 'brasil 'claro 4100)
        (cafe 'cumbre 'etiopia 'claro 6900)
        (cafe 'delta 'brasil 'oscuro 3800)
        (cafe 'eden 'colombia 'oscuro 5600)))

; También están escritas valor-de, sobrescrita, anotada y frecuencias, de
; 3-9-frecuencias.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; firma: (lista-de cafe) simbolo -> natural, o #f
(define (precio-de base nombre)
  ...)

; firma: (lista-de cafe) simbolo -> (lista-de simbolo)
(define (de-origen base origen)
  ...)

; firma: (lista-de cafe) -> simbolo
(define (el-de-menor-precio base)
  ...)

; firma: (lista-de cafe) -> (tabla-de simbolo natural)
(define (cantidad-por-origen base)
  ...)
;;; solucion
; firma: simbolo simbolo simbolo natural -> cafe
(define (cafe nombre origen tueste precio)
  (list nombre origen tueste precio))

; firma: cafe -> simbolo
(define (cafe-nombre c)
  (car c))

; firma: cafe -> simbolo
(define (cafe-origen c)
  (car (cdr c)))

; firma: cafe -> simbolo
(define (cafe-tueste c)
  (car (cdr (cdr c))))

; firma: cafe -> natural
(define (cafe-precio c)
  (car (cdr (cdr (cdr c)))))

(define cafes
  (list (cafe 'aurora 'colombia 'medio 5200)
        (cafe 'brisa 'brasil 'claro 4100)
        (cafe 'cumbre 'etiopia 'claro 6900)
        (cafe 'delta 'brasil 'oscuro 3800)
        (cafe 'eden 'colombia 'oscuro 5600)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; firma: (lista-de a) -> (tabla-de a natural)
(define (frecuencias l)
  (if (null? l)
      '()
      (anotada (car l) (frecuencias (cdr l)))))

; El molde «buscar»: el nombre es la clave del registro.
; firma: (lista-de cafe) simbolo -> natural, o #f
(define (precio-de base nombre)
  (cond ((null? base) #f)
        ((equal? (cafe-nombre (car base)) nombre) (cafe-precio (car base)))
        (else (precio-de (cdr base) nombre))))

; El molde «filtrar», que guarda el nombre de cada registro que pasa.
; firma: (lista-de cafe) simbolo -> (lista-de simbolo)
(define (de-origen base origen)
  (cond ((null? base) '())
        ((equal? (cafe-origen (car base)) origen)
         (cons (cafe-nombre (car base)) (de-origen (cdr base) origen)))
        (else (de-origen (cdr base) origen))))

; el-registro-de-menor-precio: el molde «máximo», con el precio. Con <=, en
; un empate gana el de adelante.
; firma: (lista-de cafe) -> cafe
(define (el-registro-de-menor-precio base)
  (if (null? (cdr base))
      (car base)
      (let ((del-resto (el-registro-de-menor-precio (cdr base))))
        (if (<= (cafe-precio (car base)) (cafe-precio del-resto))
            (car base)
            del-resto))))

; firma: (lista-de cafe) -> simbolo
(define (el-de-menor-precio base)
  (cafe-nombre (el-registro-de-menor-precio base)))

; origenes: el origen de cada registro, con repetidos.
; firma: (lista-de cafe) -> (lista-de simbolo)
(define (origenes base)
  (if (null? base)
      '()
      (cons (cafe-origen (car base)) (origenes (cdr base)))))

; Contar los orígenes es la tabla de frecuencias de sus nombres.
; firma: (lista-de cafe) -> (tabla-de simbolo natural)
(define (cantidad-por-origen base)
  (frecuencias (origenes base)))
;;; alternativa con-acumulador
; firma: simbolo simbolo simbolo natural -> cafe
(define (cafe nombre origen tueste precio)
  (list nombre origen tueste precio))

; firma: cafe -> simbolo
(define (cafe-nombre c)
  (car c))

; firma: cafe -> simbolo
(define (cafe-origen c)
  (car (cdr c)))

; firma: cafe -> simbolo
(define (cafe-tueste c)
  (car (cdr (cdr c))))

; firma: cafe -> natural
(define (cafe-precio c)
  (car (cdr (cdr (cdr c)))))

(define cafes
  (list (cafe 'aurora 'colombia 'medio 5200)
        (cafe 'brisa 'brasil 'claro 4100)
        (cafe 'cumbre 'etiopia 'claro 6900)
        (cafe 'delta 'brasil 'oscuro 3800)
        (cafe 'eden 'colombia 'oscuro 5600)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: a (tabla-de a natural) -> (tabla-de a natural)
(define (anotada x tabla)
  (sobrescrita x (+ 1 (valor-de x tabla 0)) tabla))

; Con assoc: el registro es una lista cuyo car es el nombre, así que la
; base es una tabla del nombre al resto del registro.
; firma: (lista-de cafe) simbolo -> natural, o #f
(define (precio-de base nombre)
  (let ((registro (assoc nombre base)))
    (if registro
        (cafe-precio registro)
        #f)))

; firma: (lista-de cafe) simbolo -> (lista-de simbolo)
(define (de-origen base origen)
  (cond ((null? base) '())
        ((equal? (cafe-origen (car base)) origen)
         (cons (cafe-nombre (car base)) (de-origen (cdr base) origen)))
        (else (de-origen (cdr base) origen))))

; El más barato hasta ahora pasa de mano en mano: un proceso iterativo.
; Con <, en un empate se queda el que llegó primero.
; firma: cafe (lista-de cafe) -> cafe
(define (de-menor-precio-desde elegido resto)
  (cond ((null? resto) elegido)
        ((< (cafe-precio (car resto)) (cafe-precio elegido))
         (de-menor-precio-desde (car resto) (cdr resto)))
        (else (de-menor-precio-desde elegido (cdr resto)))))

; firma: (lista-de cafe) -> simbolo
(define (el-de-menor-precio base)
  (cafe-nombre (de-menor-precio-desde (car base) (cdr base))))

; Cada registro anota su origen en la tabla del resto.
; firma: (lista-de cafe) -> (tabla-de simbolo natural)
(define (cantidad-por-origen base)
  (if (null? base)
      '()
      (anotada (cafe-origen (car base)) (cantidad-por-origen (cdr base)))))
;;; pruebas
(probar "un precio" (precio-de cafes 'cumbre) 6900)
(probar "el primero" (precio-de cafes 'aurora) 5200)
(probar "un café que no está" (precio-de cafes 'fuego) #f)
(probar "dos de Brasil" (de-origen cafes 'brasil) '(brisa delta))
(probar "uno de Etiopía" (de-origen cafes 'etiopia) '(cumbre))
(probar "ninguno de Kenia" (de-origen cafes 'kenia) '())
(probar "el más barato" (el-de-menor-precio cafes) 'delta)
(probar "un solo café" (el-de-menor-precio (list (cafe 'solo 'peru 'medio 4500))) 'solo)
(probar "un empate"
        (el-de-menor-precio (list (cafe 'uno 'peru 'medio 4000)
                             (cafe 'dos 'peru 'claro 4000)
                             (cafe 'tres 'peru 'oscuro 4500)))
        'uno)
(probar "dos de Colombia" (valor-de 'colombia (cantidad-por-origen cafes) 0) 2)
(probar "uno de Etiopía, en la tabla" (valor-de 'etiopia (cantidad-por-origen cafes) 0) 1)
(probar "tres orígenes" (length (cantidad-por-origen cafes)) 3)
(probar "la base vacía" (cantidad-por-origen '()) '())
(probar-error "el más barato de la base vacía" (el-de-menor-precio '()))
