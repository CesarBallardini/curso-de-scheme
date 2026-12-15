; fuentes: TLS-9.92-9.124, L26-ej7, PLLC-ej-recursion-por-macro, MIC-ej-recursion-por-definicion
; Con define, el cuerpo de largo nombra a largo: así se llama a sí mismo.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

(largo '(sol luna estrella))                   ; ⇒ 3

; eternidad recibe un argumento y no termina nunca: aplica Ω, la
; autoaplicación aplicada a sí misma de la sección 6.5. No usa ningún
; nombre, ni siquiera el suyo.
; firma: a -> b
(define eternidad
  (lambda (x) ((lambda (f) (f f)) (lambda (f) (f f)))))

; El largo de las listas vacías. Con cualquier otra, llama a eternidad.
; firma: (lista-de a) -> natural
(define largo-hasta-0
  (lambda (l)
    (if (null? l)
        0
        (+ 1 (eternidad (cdr l))))))

(largo-hasta-0 '())                            ; ⇒ 0

; Hasta un elemento: en el lugar de eternidad va una copia entera de
; largo-hasta-0, que mide el resto.
; firma: (lista-de a) -> natural
(define largo-hasta-1
  (lambda (l)
    (if (null? l)
        0
        (+ 1 ((lambda (l)
                (if (null? l)
                    0
                    (+ 1 (eternidad (cdr l)))))
              (cdr l))))))

(largo-hasta-1 '())                            ; ⇒ 0
(largo-hasta-1 '(sol))                         ; ⇒ 1

; Las dos copias tienen la misma forma. La fábrica la escribe una vez:
; recibe un largo que sirve hasta n elementos y devuelve uno que sirve
; hasta n + 1.
; firma: ((lista-de a) -> natural) -> ((lista-de a) -> natural)
(define fabrica-de-largo
  (lambda (largo)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 (largo (cdr l)))))))

((fabrica-de-largo eternidad) '())             ; ⇒ 0
((fabrica-de-largo (fabrica-de-largo eternidad)) '(sol))   ; ⇒ 1
((fabrica-de-largo (fabrica-de-largo (fabrica-de-largo eternidad)))
 '(sol luna))                                  ; ⇒ 2

; Cada elemento más pide una fábrica más. En lugar de eternidad, la
; fábrica se recibe a sí misma, y la aplica a eternidad cuando necesita
; el largo del resto: sirve hasta un elemento.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 ((fabrica eternidad) (cdr l)))))))
 '(sol))                                       ; ⇒ 1

; Si en lugar de aplicarse a eternidad se aplica otra vez a sí misma,
; (fabrica fabrica) arma el largo siguiente cada vez que hace falta: no
; hay fondo, y sirve para cualquier lista.
; firma: (lista-de a) -> natural
(define largo-sin-nombre
  ((lambda (fabrica) (fabrica fabrica))
   (lambda (fabrica)
     (lambda (l)
       (if (null? l)
           0
           (+ 1 ((fabrica fabrica) (cdr l))))))))

(largo-sin-nombre '())                         ; ⇒ 0
(largo-sin-nombre '(sol luna estrella cometa)) ; ⇒ 4

; La misma expresión, sin el define: una sola expresión sin nombres.
(((lambda (fabrica) (fabrica fabrica))
  (lambda (fabrica)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 ((fabrica fabrica) (cdr l)))))))
 '(a b c d e f))                               ; ⇒ 6
