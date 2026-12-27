; fuentes: RFSE-ej-entorno-sin-captura
;;; contexto
; Dos evaluadores de gran paso para el lenguaje de la etapa que no
; sustituyen: llevan un entorno, una lista de asociación de cada
; variable a su valor. Una variable sin valor es un error de Scheme: el
; cdr de #f.
(define (valor-de-operacion signo a b)
  (cond ((eq? signo '+) (+ a b))
        ((eq? signo '-) (- a b))
        ((eq? signo '*) (* a b))
        ((= a b) 1)
        (else 0)))
(define (operacion? t)
  (pair? (memq (car t) '(+ - * =))))
; Con clausuras: el valor de (λ x m) es (clausura x m entorno), la
; abstracción junto con el entorno del lugar donde está escrita. Al
; aplicarla, el cuerpo se evalúa en ese entorno, con x agregada.
(define (valor-con-entorno t entorno)
  (cond ((number? t) t)
        ((symbol? t) (cdr (assq t entorno)))
        ((eq? (car t) 'λ) (list 'clausura (cadr t) (caddr t) entorno))
        ((operacion? t)
         (valor-de-operacion (car t)
                             (valor-con-entorno (cadr t) entorno)
                             (valor-con-entorno (caddr t) entorno)))
        ((eq? (car t) 'si0)
         (if (= (valor-con-entorno (cadr t) entorno) 0)
             (valor-con-entorno (caddr t) entorno)
             (valor-con-entorno (cadddr t) entorno)))
        (else
         (let ((f (valor-con-entorno (car t) entorno))
               (a (valor-con-entorno (cadr t) entorno)))
           (valor-con-entorno (caddr f)
                              (cons (cons (cadr f) a) (cadddr f)))))))
(define (valor-con-clausuras t)
  (valor-con-entorno t '()))
; Sin clausuras: el valor de (λ x m) es la misma lista (λ x m). Al
; aplicarla, el cuerpo se evalúa en el entorno de la llamada, con x
; agregada.
(define (valor-con-entorno-de-la-llamada t entorno)
  (cond ((number? t) t)
        ((symbol? t) (cdr (assq t entorno)))
        ((eq? (car t) 'λ) t)
        ((operacion? t)
         (valor-de-operacion (car t)
                             (valor-con-entorno-de-la-llamada (cadr t) entorno)
                             (valor-con-entorno-de-la-llamada (caddr t) entorno)))
        ((eq? (car t) 'si0)
         (if (= (valor-con-entorno-de-la-llamada (cadr t) entorno) 0)
             (valor-con-entorno-de-la-llamada (caddr t) entorno)
             (valor-con-entorno-de-la-llamada (cadddr t) entorno)))
        (else
         (let ((f (valor-con-entorno-de-la-llamada (car t) entorno))
               (a (valor-con-entorno-de-la-llamada (cadr t) entorno)))
           (valor-con-entorno-de-la-llamada (caddr f)
                                            (cons (cons (cadr f) a) entorno))))))
(define (valor-sin-clausuras t)
  (valor-con-entorno-de-la-llamada t '()))
; Tres programas. El evaluador por sustitución de la etapa da 12, 1 y 1.
(define doble-dos-veces '((λ f (f (f 3))) (λ n (* n 2))))
(define la-primera-de-dos '(((λ x (λ y x)) 1) 2))
(define la-x-de-afuera '((λ x ((λ f ((λ x (f 0)) 2)) (λ y x))) 1))
;;; predecir
(valor-con-clausuras doble-dos-veces)       ; ⇒ 12
; Ninguna abstracción del programa tiene variables libres: cada cuerpo usa solo su parámetro, que está en el entorno con cualquiera de los dos evaluadores.
(valor-sin-clausuras doble-dos-veces)       ; ⇒ 12
; Lo mismo: sin variables libres en los cuerpos, no importa en qué entorno se evalúan.
(valor-con-clausuras la-primera-de-dos)     ; ⇒ 1
; La clausura de λy.x guarda el entorno donde x vale 1. Al aplicarla a 2, el cuerpo x se busca ahí.
(valor-sin-clausuras la-primera-de-dos)     ; ⇒ error
; El valor de λy.x es la lista sola: cuando la llamada de afuera la aplica a 2, el entorno es el del programa, vacío, más y. La x ya no está: assq da #f y cdr falla.
(valor-con-clausuras la-x-de-afuera)        ; ⇒ 1
; f es la clausura de λy.x con x en 1. La λx de adentro agrega otra x, en 2, al entorno de la llamada, que la clausura no mira.
(valor-sin-clausuras la-x-de-afuera)        ; ⇒ 2
; Aquí no hay error, y es peor: la x del cuerpo de f se busca en el entorno de la llamada, donde la x más cercana es la de adentro, que vale 2. Es una captura: la λx de adentro capturó a la x libre de λy.x.
;;; clasificar
; Sobre los dos evaluadores del contexto y el de sustitución de la
; etapa. Cada frase es verdadera o falsa.
; opciones: verdadera, falsa
"Un evaluador con entorno no cambia el cuerpo de la función: anota el valor del argumento y lo busca cuando llega a la variable." ; ⇒ verdadera
; Es la diferencia con la sustitución, que arma un cuerpo nuevo en cada aplicación.
"Como no sustituye, un evaluador con entorno no necesita elegir nombres nuevos ni renombrar." ; ⇒ verdadera
; No hay ningún término que entre debajo de una λ. Es lo que observa McCarthy al presentar su eval con una lista de asociación.
"Sin clausuras, una variable libre del cuerpo de una función se busca en el entorno del lugar donde se llama a la función." ; ⇒ verdadera
; El cuerpo se evalúa en el entorno de la llamada con el parámetro agregado: ahí se busca todo lo demás.
"Cuando el evaluador sin clausuras da un número, es el mismo que da la sustitución." ; ⇒ falsa
; En la-x-de-afuera da 2, y la sustitución da 1. Que no haya error no quiere decir que el valor sea el correcto.
"Los dos evaluadores del contexto dan lo mismo en los programas cuyas abstracciones no tienen variables libres." ; ⇒ verdadera
; Si cada cuerpo usa solo su parámetro, el resto del entorno no se consulta nunca, y da lo mismo cuál sea.
"El evaluador con clausuras da en los tres programas lo que da la sustitución." ; ⇒ verdadera
; 12, 1 y 1. Guardar el entorno del lugar donde está escrita la abstracción equivale a haber sustituido sus variables libres por los valores que tenían ahí.
"En el evaluador con clausuras, el entorno de la llamada no se usa para evaluar el cuerpo de la función." ; ⇒ verdadera
; Se usa para evaluar el operador y el operando; el cuerpo se evalúa en el entorno guardado en la clausura, con el parámetro agregado.
"El resultado de la-x-de-afuera sin clausuras es una captura de variable, como las de la etapa 9.3." ; ⇒ verdadera
; La x libre de λy.x quedó ligada por una λx que no era la suya. En la etapa 9.3 la evitaba el renombre; aquí, la clausura.
