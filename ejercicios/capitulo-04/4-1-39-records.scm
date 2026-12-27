; fuentes: 6090-Q1-8, P2-12, MITP-ps4prs-8
;;; propuesto
; Parte A. El balance de un equipo es el registro (balance ganados
; perdidos), ya escrito. Un partido es el símbolo ganado o perdido.
; Escribir:
; - porcentaje-de-victorias: qué porcentaje de los partidos ganó, como
;   número exacto, o 0 si no jugó ninguno;
; - balance-con-partido: el balance con un partido más;
; - balance-de-partidos: el balance de una lista de partidos.
; Parte B. Tres amigos anotan cada día si van al club (va) o no (falta):
; tres historiales, listas del mismo largo, un día por elemento. El
; cuadro del primero dice qué hizo él según cuántos de los otros dos
; fueron ese día: ambos, uno o ninguno. Es un registro con registros
; adentro: (cuadro ambos uno ninguno), cada campo una cuenta, (cuenta
; fue falto),
; con cuántas veces fue y cuántas faltó. Los dos registros ya están
; escritos. Escribir cuadro-de-historiales, que recibe los historiales
; del primero, del segundo y del tercero.
; (porcentaje-de-victorias (crea-balance 3 1)) ; ⇒ 75
; (cuadro-de-historiales '(va falta) '(va falta) '(va va))
; ; ⇒ (cuadro (cuenta 1 0) (cuenta 0 1) (cuenta 0 0))

; firma: natural natural -> balance
(define (crea-balance ganados perdidos)
  (list 'balance ganados perdidos))

; firma: balance -> natural
(define (balance-ganados b)
  (cadr b))

; firma: balance -> natural
(define (balance-perdidos b)
  (caddr b))

; firma: balance -> numero
(define (porcentaje-de-victorias b)
  ...)

; firma: balance simbolo -> balance
(define (balance-con-partido b partido)
  ...)

; firma: (lista-de simbolo) -> balance
(define (balance-de-partidos partidos)
  ...)

; firma: natural natural -> cuenta
(define (crea-cuenta fue falto)
  (list 'cuenta fue falto))

; firma: cuenta -> natural
(define (cuenta-fue c)
  (cadr c))

; firma: cuenta -> natural
(define (cuenta-falto c)
  (caddr c))

; firma: cuenta cuenta cuenta -> cuadro
(define (crea-cuadro ambos uno ninguno)
  (list 'cuadro ambos uno ninguno))

; firma: cuadro -> cuenta
(define (cuadro-ambos c)
  (cadr c))

; firma: cuadro -> cuenta
(define (cuadro-uno c)
  (caddr c))

; firma: cuadro -> cuenta
(define (cuadro-ninguno c)
  (cadddr c))

; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> cuadro
(define (cuadro-de-historiales h0 h1 h2)
  ...)
;;; solucion
; firma: natural natural -> balance
(define (crea-balance ganados perdidos)
  (list 'balance ganados perdidos))

; firma: balance -> natural
(define (balance-ganados b)
  (cadr b))

; firma: balance -> natural
(define (balance-perdidos b)
  (caddr b))

; firma: balance -> numero
(define (porcentaje-de-victorias b)
  (let ((jugados (+ (balance-ganados b) (balance-perdidos b))))
    (if (= jugados 0)
        0
        (/ (* 100 (balance-ganados b)) jugados))))

; firma: balance simbolo -> balance
(define (balance-con-partido b partido)
  (if (eq? partido 'ganado)
      (crea-balance (+ 1 (balance-ganados b)) (balance-perdidos b))
      (crea-balance (balance-ganados b) (+ 1 (balance-perdidos b)))))

; firma: (lista-de simbolo) -> balance
(define (balance-de-partidos partidos)
  (if (null? partidos)
      (crea-balance 0 0)
      (balance-con-partido (balance-de-partidos (cdr partidos)) (car partidos))))

; firma: natural natural -> cuenta
(define (crea-cuenta fue falto)
  (list 'cuenta fue falto))

; firma: cuenta -> natural
(define (cuenta-fue c)
  (cadr c))

; firma: cuenta -> natural
(define (cuenta-falto c)
  (caddr c))

; firma: cuenta cuenta cuenta -> cuadro
(define (crea-cuadro ambos uno ninguno)
  (list 'cuadro ambos uno ninguno))

; firma: cuadro -> cuenta
(define (cuadro-ambos c)
  (cadr c))

; firma: cuadro -> cuenta
(define (cuadro-uno c)
  (caddr c))

; firma: cuadro -> cuenta
(define (cuadro-ninguno c)
  (cadddr c))

; Un nivel por función. cuenta-con-dia atiende una cuenta.
; firma: cuenta simbolo -> cuenta
(define (cuenta-con-dia c dia)
  (if (eq? dia 'va)
      (crea-cuenta (+ 1 (cuenta-fue c)) (cuenta-falto c))
      (crea-cuenta (cuenta-fue c) (+ 1 (cuenta-falto c)))))

; cuantos-van: cuántos de los dos días dicen va.
; firma: simbolo simbolo -> natural
(define (cuantos-van d1 d2)
  (+ (if (eq? d1 'va) 1 0) (if (eq? d2 'va) 1 0)))

; cuadro-con-dia atiende el cuadro: elige la cuenta según cuántos otros
; fueron, y la cambia; las otras dos se copian.
; firma: cuadro simbolo simbolo simbolo -> cuadro
(define (cuadro-con-dia c d0 d1 d2)
  (let ((otros (cuantos-van d1 d2)))
    (cond ((= otros 2)
           (crea-cuadro (cuenta-con-dia (cuadro-ambos c) d0) (cuadro-uno c) (cuadro-ninguno c)))
          ((= otros 1)
           (crea-cuadro (cuadro-ambos c) (cuenta-con-dia (cuadro-uno c) d0) (cuadro-ninguno c)))
          (else
           (crea-cuadro (cuadro-ambos c) (cuadro-uno c) (cuenta-con-dia (cuadro-ninguno c) d0))))))

; firma: cuadro
(define cuadro-vacio
  (crea-cuadro (crea-cuenta 0 0) (crea-cuenta 0 0) (crea-cuenta 0 0)))

; La recursión recorre los tres historiales a la vez.
; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> cuadro
(define (cuadro-de-historiales h0 h1 h2)
  (if (null? h0)
      cuadro-vacio
      (cuadro-con-dia (cuadro-de-historiales (cdr h0) (cdr h1) (cdr h2))
                      (car h0) (car h1) (car h2))))
;;; alternativa con-acumulador
; firma: natural natural -> balance
(define (crea-balance ganados perdidos)
  (list 'balance ganados perdidos))

; firma: balance -> natural
(define (balance-ganados b)
  (cadr b))

; firma: balance -> natural
(define (balance-perdidos b)
  (caddr b))

; firma: balance -> numero
(define (porcentaje-de-victorias b)
  (if (= (balance-ganados b) 0)
      0
      (* 100 (/ (balance-ganados b) (+ (balance-ganados b) (balance-perdidos b))))))

; firma: balance simbolo -> balance
(define (balance-con-partido b partido)
  (case partido
    ((ganado) (crea-balance (+ 1 (balance-ganados b)) (balance-perdidos b)))
    ((perdido) (crea-balance (balance-ganados b) (+ 1 (balance-perdidos b))))))

; El balance viaja de un partido al siguiente.
; firma: (lista-de simbolo) -> balance
(define (balance-de-partidos partidos)
  (let recorrer ((resto partidos) (b (crea-balance 0 0)))
    (if (null? resto)
        b
        (recorrer (cdr resto) (balance-con-partido b (car resto))))))

; firma: natural natural -> cuenta
(define (crea-cuenta fue falto)
  (list 'cuenta fue falto))

; firma: cuenta -> natural
(define (cuenta-fue c)
  (cadr c))

; firma: cuenta -> natural
(define (cuenta-falto c)
  (caddr c))

; firma: cuenta cuenta cuenta -> cuadro
(define (crea-cuadro ambos uno ninguno)
  (list 'cuadro ambos uno ninguno))

; firma: cuadro -> cuenta
(define (cuadro-ambos c)
  (cadr c))

; firma: cuadro -> cuenta
(define (cuadro-uno c)
  (caddr c))

; firma: cuadro -> cuenta
(define (cuadro-ninguno c)
  (cadddr c))

; firma: cuenta simbolo -> cuenta
(define (cuenta-con-dia c dia)
  (if (eq? dia 'va)
      (crea-cuenta (+ 1 (cuenta-fue c)) (cuenta-falto c))
      (crea-cuenta (cuenta-fue c) (+ 1 (cuenta-falto c)))))

; firma: cuadro simbolo simbolo simbolo -> cuadro
(define (cuadro-con-dia c d0 d1 d2)
  (cond ((and (eq? d1 'va) (eq? d2 'va))
         (crea-cuadro (cuenta-con-dia (cuadro-ambos c) d0) (cuadro-uno c) (cuadro-ninguno c)))
        ((or (eq? d1 'va) (eq? d2 'va))
         (crea-cuadro (cuadro-ambos c) (cuenta-con-dia (cuadro-uno c) d0) (cuadro-ninguno c)))
        (else
         (crea-cuadro (cuadro-ambos c) (cuadro-uno c) (cuenta-con-dia (cuadro-ninguno c) d0)))))

; El cuadro viaja de un día al siguiente.
; firma: (lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> cuadro
(define (cuadro-de-historiales h0 h1 h2)
  (let recorrer ((a h0) (b h1) (c h2)
                 (cuadro (crea-cuadro (crea-cuenta 0 0) (crea-cuenta 0 0) (crea-cuenta 0 0))))
    (if (null? a)
        cuadro
        (recorrer (cdr a) (cdr b) (cdr c) (cuadro-con-dia cuadro (car a) (car b) (car c))))))
;;; pruebas
(define vacio (crea-cuadro (crea-cuenta 0 0) (crea-cuenta 0 0) (crea-cuenta 0 0)))

(probar "tres de cuatro" (porcentaje-de-victorias (crea-balance 3 1)) 75)
(probar "un porcentaje no entero" (porcentaje-de-victorias (crea-balance 2 1)) 200/3)
(probar "sin partidos" (porcentaje-de-victorias (crea-balance 0 0)) 0)
(probar "todos perdidos" (porcentaje-de-victorias (crea-balance 0 5)) 0)
(probar "todos ganados" (porcentaje-de-victorias (crea-balance 4 0)) 100)
(probar "un partido ganado" (balance-con-partido (crea-balance 3 1) 'ganado) '(balance 4 1))
(probar "un partido perdido" (balance-con-partido (crea-balance 3 1) 'perdido) (crea-balance 3 2))
(probar "el balance original no cambia"
        (let ((b (crea-balance 3 1)))
          (list (balance-ganados (balance-con-partido b 'ganado)) (balance-ganados b)))
        '(4 3))
(probar "el balance de ningún partido" (balance-de-partidos '()) (crea-balance 0 0))
(probar "el balance de una temporada"
        (balance-de-partidos '(ganado ganado perdido ganado perdido ganado))
        (crea-balance 4 2))
(probar "el porcentaje de una temporada"
        (porcentaje-de-victorias (balance-de-partidos '(ganado perdido perdido perdido perdido)))
        20)

(probar "el cuadro de ningún día" (cuadro-de-historiales '() '() '()) vacio)
(probar "un día con los dos otros en el club"
        (cuadro-de-historiales '(va) '(va) '(va))
        (crea-cuadro (crea-cuenta 1 0) (crea-cuenta 0 0) (crea-cuenta 0 0)))
(probar "el ejemplo del enunciado"
        (cuadro-de-historiales '(va falta) '(va falta) '(va va))
        '(cuadro (cuenta 1 0) (cuenta 0 1) (cuenta 0 0)))
(probar "cuatro días"
        (cuadro-de-historiales '(va falta va va) '(va va falta falta) '(va falta falta va))
        (crea-cuadro (crea-cuenta 1 0) (crea-cuenta 1 1) (crea-cuenta 1 0)))
(probar "faltar cuando nadie va"
        (cuenta-falto (cuadro-ninguno (cuadro-de-historiales '(falta falta va) '(falta falta falta) '(falta falta falta))))
        2)
(probar "ir cuando va uno de los dos"
        (cuadro-uno (cuadro-de-historiales '(va va va) '(falta va falta) '(va falta va)))
        (crea-cuenta 3 0))
