; fuentes: HtDP2e-ej-78, HtDP2e-ej-82, HtDP1e-ext-3
;;; propuesto
; Una palabra de tres letras es (palabra a b c), y cada letra es un
; carácter o #f, un hueco: (palabra #\s #f #\l) es «s_l». El constructor
; y los selectores ya están escritos. Escribir:
; - coincidencias: la palabra que tiene, en cada lugar, la letra de p si
;   p y q tienen ahí la misma letra, y un hueco si no;
; - huecos: cuántos huecos tiene una palabra;
; - revelada: en el ahorcado, la palabra que ve quien juega después de
;   proponer una letra. Recibe la palabra secreta (sin huecos), la que
;   ve ahora y la letra propuesta: cada hueco cuya letra secreta es la
;   propuesta se descubre, y las letras ya descubiertas quedan.
; (coincidencias (crea-palabra #\s #\o #\l) (crea-palabra #\s #\a #\l))
; ; ⇒ (palabra #\s #f #\l)
; (revelada (crea-palabra #\o #\s #\o) (crea-palabra #f #f #f) #\o)
; ; ⇒ (palabra #\o #f #\o)

; firma: letra letra letra -> palabra
(define (crea-palabra a b c)
  (list 'palabra a b c))

; firma: palabra -> letra
(define (palabra-primera p)
  (cadr p))

; firma: palabra -> letra
(define (palabra-segunda p)
  (caddr p))

; firma: palabra -> letra
(define (palabra-tercera p)
  (cadddr p))

; firma: palabra palabra -> palabra
(define (coincidencias p q)
  ...)

; firma: palabra -> natural
(define (huecos p)
  ...)

; firma: palabra palabra caracter -> palabra
(define (revelada secreta vista letra)
  ...)
;;; solucion
; firma: letra letra letra -> palabra
(define (crea-palabra a b c)
  (list 'palabra a b c))

; firma: palabra -> letra
(define (palabra-primera p)
  (cadr p))

; firma: palabra -> letra
(define (palabra-segunda p)
  (caddr p))

; firma: palabra -> letra
(define (palabra-tercera p)
  (cadddr p))

; Lo que se hace en un lugar va en una función sobre letras; la función
; sobre palabras la aplica a los tres lugares y arma el resultado con el
; constructor. char=? solo recibe caracteres: se pregunta char? antes.
; firma: letra letra -> letra
(define (letra-comun a b)
  (if (and (char? a) (char? b) (char=? a b))
      a
      #f))

; firma: palabra palabra -> palabra
(define (coincidencias p q)
  (crea-palabra (letra-comun (palabra-primera p) (palabra-primera q))
                (letra-comun (palabra-segunda p) (palabra-segunda q))
                (letra-comun (palabra-tercera p) (palabra-tercera q))))

; firma: letra -> natural
(define (hueco-en l)
  (if (char? l) 0 1))

; firma: palabra -> natural
(define (huecos p)
  (+ (hueco-en (palabra-primera p))
     (hueco-en (palabra-segunda p))
     (hueco-en (palabra-tercera p))))

; Una letra ya vista queda; un hueco se descubre si la letra secreta de
; ese lugar es la propuesta.
; firma: caracter letra caracter -> letra
(define (letra-revelada secreta vista letra)
  (cond ((char? vista) vista)
        ((char=? secreta letra) secreta)
        (else #f)))

; firma: palabra palabra caracter -> palabra
(define (revelada secreta vista letra)
  (crea-palabra (letra-revelada (palabra-primera secreta) (palabra-primera vista) letra)
                (letra-revelada (palabra-segunda secreta) (palabra-segunda vista) letra)
                (letra-revelada (palabra-tercera secreta) (palabra-tercera vista) letra)))
;;; alternativa con-eqv
; firma: letra letra letra -> palabra
(define (crea-palabra a b c)
  (list 'palabra a b c))

; firma: palabra -> letra
(define (palabra-primera p)
  (cadr p))

; firma: palabra -> letra
(define (palabra-segunda p)
  (caddr p))

; firma: palabra -> letra
(define (palabra-tercera p)
  (cadddr p))

; eqv? compara cualquier par de datos: dos caracteres iguales dan #t, y
; un carácter con #f, #f. Pero dos huecos también son eqv?, y el and con
; a deja afuera ese caso (aunque el resultado, #f, sería el mismo).
; firma: letra letra -> letra
(define (letra-comun a b)
  (and a (eqv? a b) a))

; firma: palabra palabra -> palabra
(define (coincidencias p q)
  (crea-palabra (letra-comun (palabra-primera p) (palabra-primera q))
                (letra-comun (palabra-segunda p) (palabra-segunda q))
                (letra-comun (palabra-tercera p) (palabra-tercera q))))

; huecos con la lista de las tres letras: cuántas no son caracteres.
; firma: (lista-de letra) -> natural
(define (sin-caracter l)
  (cond ((null? l) 0)
        ((char? (car l)) (sin-caracter (cdr l)))
        (else (+ 1 (sin-caracter (cdr l))))))

; firma: palabra -> natural
(define (huecos p)
  (sin-caracter (list (palabra-primera p) (palabra-segunda p) (palabra-tercera p))))

; firma: caracter letra caracter -> letra
(define (letra-revelada secreta vista letra)
  (or vista (and (char=? secreta letra) secreta)))

; firma: palabra palabra caracter -> palabra
(define (revelada secreta vista letra)
  (crea-palabra (letra-revelada (palabra-primera secreta) (palabra-primera vista) letra)
                (letra-revelada (palabra-segunda secreta) (palabra-segunda vista) letra)
                (letra-revelada (palabra-tercera secreta) (palabra-tercera vista) letra)))
;;; pruebas
(define sol (crea-palabra #\s #\o #\l))
(define sal (crea-palabra #\s #\a #\l))
(define oso (crea-palabra #\o #\s #\o))
(define nada (crea-palabra #f #f #f))

(probar "coinciden dos letras" (coincidencias sol sal) (crea-palabra #\s #f #\l))
(probar "coinciden todas" (coincidencias sol sol) sol)
(probar "no coincide ninguna" (coincidencias sol oso) nada)
(probar "un hueco no coincide con una letra"
        (coincidencias (crea-palabra #f #\o #\l) sol)
        (crea-palabra #f #\o #\l))
(probar "dos huecos no son una letra común"
        (coincidencias (crea-palabra #f #\a #f) (crea-palabra #f #\a #\y))
        (crea-palabra #f #\a #f))
(probar "huecos de una palabra entera" (huecos sol) 0)
(probar "huecos de una con dos" (huecos (crea-palabra #f #\o #f)) 2)
(probar "huecos de la vacía" (huecos nada) 3)
(probar "revelar una letra repetida" (revelada oso nada #\o) (crea-palabra #\o #f #\o))
(probar "revelar la que falta" (revelada oso (crea-palabra #\o #f #\o) #\s) oso)
(probar "una letra que no está" (revelada oso (crea-palabra #\o #f #\o) #\a) (crea-palabra #\o #f #\o))
(probar "lo visto se conserva" (revelada sol (crea-palabra #\s #f #f) #\l) (crea-palabra #\s #f #\l))
(probar "proponer otra vez una letra vista" (revelada sol (crea-palabra #\s #f #f) #\s) (crea-palabra #\s #f #f))
(probar "una partida"
        (huecos (revelada sal (revelada sal (revelada sal nada #\a) #\e) #\l))
        1)
