; fuentes: CA-6.16, CA-6.17, CA-6.19
;;; propuesto
; La interfaz del juego y dos estrategias, como en el ejemplo
; 5-1-estrategias-de-nim.
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; Una estrategia-con-azar recibe un estado no terminado y una semilla, y
; devuelve el par (jugada . semilla-nueva). El azar sale de
; (aleatorio semilla n), que da el par (k . semilla-siguiente), con k
; entre 0 y n - 1.

; A. una-al-azar: una ficha de un montón no vacío elegido al azar.
; firma: estado natural -> (par-de jugada natural)
(define (una-al-azar estado semilla)
  ...)

; B. jugada-al-azar: el montón y la cantidad, al azar; siempre una jugada
;    válida.
; firma: estado natural -> (par-de jugada natural)
(define (jugada-al-azar estado semilla)
  ...)

; C. mezcla-al-azar: recibe dos estrategias simples y devuelve la
;    estrategia-con-azar que en cada turno juega con una de las dos,
;    elegida al azar.
; firma: (estado -> jugada) (estado -> jugada) -> estrategia-con-azar
(define (mezcla-al-azar e1 e2)
  ...)

; D. con-semilla: la estrategia simple vista como estrategia-con-azar:
;    juega lo mismo y devuelve la semilla sin tocar.
; firma: (estado -> jugada) -> estrategia-con-azar
(define (con-semilla estrategia)
  ...)

;    estados-de-la-partida-con-azar: como estados-de-la-partida, con dos
;    estrategias-con-azar; la semilla que devuelve cada jugada es la que
;    recibe la siguiente.
; firma: estado estrategia-con-azar estrategia-con-azar natural -> (lista-de estado)
(define (estados-de-la-partida-con-azar estado juega espera semilla)
  ...)
;;; solucion
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; firma: estado natural -> (par-de jugada natural)
(define (una-al-azar estado semilla)
  (cond ((= (fichas-en estado 1) 0) (cons (crea-jugada 1 2) semilla))
        ((= (fichas-en estado 2) 0) (cons (crea-jugada 1 1) semilla))
        (else (let ((tirada (aleatorio semilla 2)))
                (cons (crea-jugada 1 (+ 1 (car tirada)))
                      (cdr tirada))))))

; El montón, como lo elige una-al-azar; la cantidad, entre 1 y las fichas
; de ese montón.
; firma: estado natural -> (par-de jugada natural)
(define (jugada-al-azar estado semilla)
  (let* ((eleccion (una-al-azar estado semilla))
         (monton (jugada-monton (car eleccion)))
         (tirada (aleatorio (cdr eleccion) (fichas-en estado monton))))
    (cons (crea-jugada (+ 1 (car tirada)) monton)
          (cdr tirada))))

; firma: (estado -> jugada) (estado -> jugada) -> estrategia-con-azar
(define (mezcla-al-azar e1 e2)
  (lambda (estado semilla)
    (let ((tirada (aleatorio semilla 2)))
      (cons (if (= (car tirada) 0) (e1 estado) (e2 estado))
            (cdr tirada)))))

; firma: (estado -> jugada) -> estrategia-con-azar
(define (con-semilla estrategia)
  (lambda (estado semilla)
    (cons (estrategia estado) semilla)))

; firma: estado estrategia-con-azar estrategia-con-azar natural -> (lista-de estado)
(define (estados-de-la-partida-con-azar estado juega espera semilla)
  (if (terminado? estado)
      (list estado)
      (let ((eleccion (juega estado semilla)))
        (cons estado
              (estados-de-la-partida-con-azar (estado-siguiente estado (car eleccion))
                                              espera
                                              juega
                                              (cdr eleccion))))))
;;; alternativa todas-las-jugadas
; firma: natural natural -> estado
(define (crea-estado a b)
  (cons a b))

; firma: estado natural -> natural
(define (fichas-en estado monton)
  (if (= monton 1)
      (car estado)
      (cdr estado)))

; firma: estado natural natural -> estado
(define (estado-sin-fichas estado cantidad monton)
  (if (= monton 1)
      (crea-estado (- (fichas-en estado 1) cantidad) (fichas-en estado 2))
      (crea-estado (fichas-en estado 1) (- (fichas-en estado 2) cantidad))))

; firma: estado -> natural
(define (total-de-fichas estado)
  (+ (fichas-en estado 1) (fichas-en estado 2)))

; firma: estado -> booleano
(define (terminado? estado)
  (= (total-de-fichas estado) 0))

; firma: natural natural -> jugada
(define (crea-jugada fichas monton)
  (list 'jugada fichas monton))

; firma: jugada -> natural
(define (jugada-fichas j)
  (cadr j))

; firma: jugada -> natural
(define (jugada-monton j)
  (caddr j))

; firma: estado jugada -> estado
(define (estado-siguiente estado jugada)
  (estado-sin-fichas estado (jugada-fichas jugada) (jugada-monton jugada)))

; firma: estado -> jugada
(define (una-del-primero estado)
  (if (> (fichas-en estado 1) 0)
      (crea-jugada 1 1)
      (crea-jugada 1 2)))

; firma: estado -> jugada
(define (todas-del-mayor estado)
  (if (>= (fichas-en estado 1) (fichas-en estado 2))
      (crea-jugada (fichas-en estado 1) 1)
      (crea-jugada (fichas-en estado 2) 2)))

; Los montones vacíos no se miran aparte: con (aleatorio semilla 2) y un
; montón vacío, se tira de nuevo con la semilla nueva hasta caer en uno
; que tenga fichas.
; firma: estado natural -> (par-de jugada natural)
(define (una-al-azar estado semilla)
  (let* ((tirada (aleatorio semilla 2))
         (monton (+ 1 (car tirada))))
    (if (> (fichas-en estado monton) 0)
        (cons (crea-jugada 1 monton) (cdr tirada))
        (una-al-azar estado (cdr tirada)))))

; Hay a + b jugadas válidas: sacar 1, 2, ..., a del primero y 1, 2, ...,
; b del segundo. Se numeran de 0 a a + b - 1 y se elige una sola vez, de
; modo que todas son igual de probables.
; firma: estado natural -> (par-de jugada natural)
(define (jugada-al-azar estado semilla)
  (let* ((a (fichas-en estado 1))
         (tirada (aleatorio semilla (total-de-fichas estado)))
         (k (car tirada)))
    (cons (if (< k a)
              (crea-jugada (+ k 1) 1)
              (crea-jugada (+ (- k a) 1) 2))
          (cdr tirada))))

; La mezcla elige con un número de 0 a 9 y usa la primera con 0 a 4.
; firma: (estado -> jugada) (estado -> jugada) -> estrategia-con-azar
(define (mezcla-al-azar e1 e2)
  (lambda (estado semilla)
    (let ((tirada (aleatorio semilla 10)))
      (cons ((if (< (car tirada) 5) e1 e2) estado)
            (cdr tirada)))))

; firma: (estado -> jugada) -> estrategia-con-azar
(define (con-semilla estrategia)
  (lambda (estado semilla)
    (cons (estrategia estado) semilla)))

; firma: estado estrategia-con-azar estrategia-con-azar natural -> (lista-de estado)
(define (estados-de-la-partida-con-azar estado juega espera semilla)
  (if (terminado? estado)
      (list estado)
      (let* ((eleccion (juega estado semilla))
             (siguiente (estado-siguiente estado (car eleccion))))
        (cons estado
              (estados-de-la-partida-con-azar siguiente espera juega (cdr eleccion))))))
;;; pruebas
; ¿Es j una jugada válida en el estado?
(define (valida-de-prueba? estado j)
  (and (pair? j)
       (eq? (car j) 'jugada)
       (or (= (jugada-monton j) 1) (= (jugada-monton j) 2))
       (integer? (jugada-fichas j))
       (>= (jugada-fichas j) 1)
       (<= (jugada-fichas j) (fichas-en estado (jugada-monton j)))))

; Las n jugadas que da la estrategia desde el mismo estado, pasando cada
; semilla nueva a la llamada siguiente.
(define (jugadas-de-prueba estrategia estado semilla n)
  (if (= n 0)
      '()
      (let ((r (estrategia estado semilla)))
        (cons (car r) (jugadas-de-prueba estrategia estado (cdr r) (- n 1))))))

(define (todas-validas-de-prueba? estado jugadas)
  (or (null? jugadas)
      (and (valida-de-prueba? estado (car jugadas))
           (todas-validas-de-prueba? estado (cdr jugadas)))))

(define (aparecen-de-prueba? buscadas jugadas)
  (or (null? buscadas)
      (and (member (car buscadas) jugadas)
           (aparecen-de-prueba? (cdr buscadas) jugadas))))

(define (solo-de-prueba? permitidas jugadas)
  (or (null? jugadas)
      (and (member (car jugadas) permitidas)
           (solo-de-prueba? permitidas (cdr jugadas)))))

(define (cuantas-de-prueba j jugadas)
  (cond ((null? jugadas) 0)
        ((equal? j (car jugadas)) (+ 1 (cuantas-de-prueba j (cdr jugadas))))
        (else (cuantas-de-prueba j (cdr jugadas)))))

; Cada estado tiene menos fichas que el anterior y sale de él por una
; jugada válida.
(define (bien-jugada-de-prueba? estados)
  (or (null? (cdr estados))
      (let ((a (car estados)) (b (cadr estados)))
        (and (or (valida-de-prueba? a (crea-jugada (- (fichas-en a 1) (fichas-en b 1)) 1))
                 (valida-de-prueba? a (crea-jugada (- (fichas-en a 2) (fichas-en b 2)) 2)))
             (or (= (fichas-en a 1) (fichas-en b 1)) (= (fichas-en a 2) (fichas-en b 2)))
             (bien-jugada-de-prueba? (cdr estados))))))

; Elige el montón por la paridad de la semilla y devuelve la semilla más 1.
(define (por-paridad-de-prueba estado semilla)
  (cons (if (or (= (fichas-en estado 2) 0)
                (and (even? semilla) (> (fichas-en estado 1) 0)))
            (crea-jugada 1 1)
            (crea-jugada 1 2))
        (+ semilla 1)))

(define jugadas-a (jugadas-de-prueba una-al-azar (crea-estado 3 5) 7 40))
(define jugadas-b (jugadas-de-prueba jugada-al-azar (crea-estado 3 5) 11 200))
(define mezcladas (jugadas-de-prueba (mezcla-al-azar una-del-primero todas-del-mayor) (crea-estado 3 5) 5 200))

(probar "A: devuelve un par con una semilla entera"
        (let ((r (una-al-azar (crea-estado 3 5) 7))) (and (pair? r) (integer? (cdr r)) (exact? (cdr r))))
        #t)
(probar "A: cuarenta jugadas válidas" (todas-validas-de-prueba? (crea-estado 3 5) jugadas-a) #t)
(probar "A: siempre una ficha, de los dos montones" (solo-de-prueba? '((jugada 1 1) (jugada 1 2)) jugadas-a) #t)
(probar "A: los dos montones aparecen" (aparecen-de-prueba? '((jugada 1 1) (jugada 1 2)) jugadas-a) #t)
(probar "A: el primero vacío" (jugadas-de-prueba una-al-azar (crea-estado 0 4) 3 5) '((jugada 1 2) (jugada 1 2) (jugada 1 2) (jugada 1 2) (jugada 1 2)))
(probar "A: el segundo vacío" (jugadas-de-prueba una-al-azar (crea-estado 6 0) 8 5) '((jugada 1 1) (jugada 1 1) (jugada 1 1) (jugada 1 1) (jugada 1 1)))

(probar "B: doscientas jugadas válidas" (todas-validas-de-prueba? (crea-estado 3 5) jugadas-b) #t)
(probar "B: aparecen las cantidades de los extremos"
        (aparecen-de-prueba? '((jugada 1 1) (jugada 3 1) (jugada 1 2) (jugada 5 2)) jugadas-b) #t)
(probar "B: aparecen cantidades del medio" (aparecen-de-prueba? '((jugada 2 1) (jugada 3 2)) jugadas-b) #t)
(probar "B: nunca de un montón vacío" (todas-validas-de-prueba? (crea-estado 0 6) (jugadas-de-prueba jugada-al-azar (crea-estado 0 6) 4 60)) #t)
(probar "B: una sola jugada posible" (jugadas-de-prueba jugada-al-azar (crea-estado 1 0) 9 3) '((jugada 1 1) (jugada 1 1) (jugada 1 1)))
(probar "B: válidas con montones grandes" (todas-validas-de-prueba? (crea-estado 40 2) (jugadas-de-prueba jugada-al-azar (crea-estado 40 2) 21 100)) #t)

(probar "C: el resultado es un procedimiento" (procedure? (mezcla-al-azar una-del-primero todas-del-mayor)) #t)
(probar "C: solo las jugadas de las dos" (solo-de-prueba? '((jugada 1 1) (jugada 5 2)) mezcladas) #t)
(probar "C: aparecen las dos" (aparecen-de-prueba? '((jugada 1 1) (jugada 5 2)) mezcladas) #t)
(probar "C: cada una, entre 60 y 140 veces de 200"
        (let ((n (cuantas-de-prueba '(jugada 1 1) mezcladas))) (and (>= n 60) (<= n 140)))
        #t)
(probar "C: con dos lambda"
        (solo-de-prueba? '((jugada 1 1) (jugada 2 1))
                         (jugadas-de-prueba (mezcla-al-azar (lambda (e) (crea-jugada 1 1)) (lambda (e) (crea-jugada 2 1)))
                                            (crea-estado 4 4) 3 30))
        #t)

(probar "D: con-semilla no toca la semilla" ((con-semilla todas-del-mayor) (crea-estado 3 5) 42) '((jugada 5 2) . 42))
(probar "D: la partida del ejemplo, sin azar"
        (estados-de-la-partida-con-azar (crea-estado 3 5) (con-semilla una-del-primero) (con-semilla todas-del-mayor) 1)
        '((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)))
(probar "D: la semilla pasa de jugada en jugada"
        (estados-de-la-partida-con-azar (crea-estado 2 2) por-paridad-de-prueba por-paridad-de-prueba 0)
        '((2 . 2) (1 . 2) (1 . 1) (0 . 1) (0 . 0)))
(probar "D: de a una ficha, nueve estados"
        (length (estados-de-la-partida-con-azar (crea-estado 3 5) una-al-azar una-al-azar 13))
        9)
(probar "D: al azar contra la mezcla, bien jugada"
        (let ((estados (estados-de-la-partida-con-azar (crea-estado 6 9) jugada-al-azar
                                                       (mezcla-al-azar una-del-primero todas-del-mayor) 17)))
          (and (equal? (car estados) '(6 . 9))
               (equal? (car (reverse estados)) '(0 . 0))
               (bien-jugada-de-prueba? estados)))
        #t)
(probar "D: con otra semilla, también"
        (bien-jugada-de-prueba? (estados-de-la-partida-con-azar (crea-estado 12 4) jugada-al-azar jugada-al-azar 2024))
        #t)
