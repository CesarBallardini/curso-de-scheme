; fuentes: TYS-4-ej1, TYS-4-ej2, CA-ej-impuesto-con-umbral
; if: una condición, una consecuencia y una alternativa.
(if (> 5 3) 'mayor 'no-mayor)              ; ⇒ mayor
(if (> 3 5) 'mayor 'no-mayor)              ; ⇒ no-mayor

; La condición puede usar un nombre definido antes.
(define presion 80)
(if (> presion 70) 'segura 'insegura)      ; ⇒ segura
(if (< presion 60) 'baja 'normal)          ; ⇒ normal

; Todo valor distinto de #f cuenta como verdadero.
(if 0 'verdadero 'falso)                   ; ⇒ verdadero
(if '() 'verdadero 'falso)                 ; ⇒ verdadero
(if "" 'verdadero 'falso)                  ; ⇒ verdadero
(if #f 'verdadero 'falso)                  ; ⇒ falso

; Un if es una expresión: vale lo que vale la rama elegida.
(+ 1 (if (> presion 70) 10 20))            ; ⇒ 11
(if (even? 7) "par" 'impar)                ; ⇒ impar

; En el cuerpo de un procedimiento, la condición depende del argumento.
(define (estado-del-neumatico medida)
  (if (> medida 70)
      'segura
      'insegura))
(estado-del-neumatico 80)                  ; ⇒ segura
(estado-del-neumatico 65)                  ; ⇒ insegura
(estado-del-neumatico presion)             ; ⇒ segura

; Una tasa que no se cobra por debajo de un umbral: solo se evalúa la
; rama elegida.
(define (tasa-municipal valuacion)
  (if (< valuacion 20000)
      0
      (* 3/100 valuacion)))
(tasa-municipal 15000)                     ; ⇒ 0
(tasa-municipal 50000)                     ; ⇒ 1500
