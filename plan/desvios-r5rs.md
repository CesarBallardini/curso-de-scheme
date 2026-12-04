# Desvíos respecto del informe R5RS

Cada ejemplo y cada ejercicio de la Parte I se compara entre Racket 9.0 con R5RS, Hoot 0.9.0 y el
informe R5RS (ver [parte-1.md](parte-1.md), «Decisiones»). Aquí se registra cada desvío: un valor o
un error distinto entre Racket y Hoot, un comportamiento que el informe no especifica o deja a la
implementación, o algo que lo contradice.

`make racket` corre en los dos intérpretes cada programa que corren `make ejemplos` y
`make ejercicios`, y compara cada valor con `; ⇒`, cada fila de las tablas y cada prueba de cada
solución. Toda diferencia tiene que ser un desvío de esta tabla en un archivo que su fila lista: si
no, `make racket` falla e imprime el id para agregar a «Dónde», o la fila nueva lista para pegar.

- **Clave:** el nombre del tipo de desvío, en kebab-case y único. Cada clave que `make racket`
  reconoce tiene su regla en `src/core/deviations/rules.ts`. Las filas sin regla solo documentan:
  lo que el informe deja sin especificar y en lo que los dos intérpretes coinciden, o un desvío que
  el curso no muestra.
- **Forma:** la expresión mínima que muestra el desvío.
- **Racket R5RS** y **Hoot:** el valor como lo imprime cada uno, o el error.
- **R5RS:** la sección del informe y lo que dice.
- **Dónde:** cada archivo del curso donde aparece, con su id entre comillas invertidas
  (`` `1-5-hipotenusa` ``, `` `2-5-20` ``), y si el texto lo explica.

| Clave | Forma | Racket R5RS | Hoot 0.9.0 | R5RS | Dónde |
|---|---|---|---|---|---|
| `mayusculas` | `(eq? 'Hola 'hola)` | `#t` | `#f` | 2.1: los identificadores no distinguen mayúsculas | 1.2: `1-2-simbolos`, `1-2-09`; explicado; el código va en minúsculas |
| `cadenas-literales` | `(memv "mate" '("te" "mate" "cafe"))` | `("mate" "cafe")` | `#f` | 6.1: `eqv?` entre dos cadenas no está especificado; 4.1.2: un literal es una constante, que la implementación puede compartir (Racket lo hace, Hoot no) | 1.6: `1-6-case` (`(case "si" ...)`), `1-6-listas-de-asociacion` (`assv`), `1-6-pertenencia` (`memv`); explicado en `seccion-1-6.md` con los dos valores |
| `sqrt-negativa` | `(sqrt -4)` | `0+2i` | `+nan.0` | 6.2.6: `sqrt` puede devolver un complejo; los complejos son optativos (6.2.3) | 2.1: `2-1-cuadratica-sin-asignacion`; explicado |
| `complejos-exactos` | `2+3i`; `(inexact? 2+3i)` | `2+3i`; `#f` | `2.0+3.0i`; `#t` | 6.2.3: los complejos son optativos; 6.2.4: un literal sin punto ni exponente es exacto, y Hoot guarda todo complejo inexacto | 1.2: `1-2-torre-numerica` (`z` y `(inexact? z)`); el texto explica que el sitio escribe `2.0+3.0i`, pero no que DrRacket escribe `2+3i` ni que `(inexact? z)` da `#f` allí |
| `eq-procedimientos` | `(eq? (sumador 3) (sumador 3))` | `#f` | `#f` | 4.1.4, 6.1: sin especificar entre dos procedimientos distintos | 2.3: `2-3-el-mismo-sumador`; explicado. Sin regla: los dos dan `#f` |
| `cond-sin-else` | `(list (cond (#f 1)))`; en 2.5, `(list (no 7))` | `(#<void>)` | `(#<unspecified>)` | 4.2.1: si ninguna cláusula de un `cond` sin `else` se cumple, el valor no está especificado | 2.5, `2-5-por-enumeracion` (`no` fuera de su tabla); explicado en el texto. 2.6, `2-6-21` (fila `(cond (#f 1))` ⇒ `nada` en Hoot, `#<void>` en Racket); explicado en la nota de la fila y en `soluciones-2-6.md` |
| `sqrt-exacta` | `(sqrt 36)` | `6` | `6.0` | 6.2.6 y 6.2.2: se recomienda un resultado exacto cuando el argumento es exacto y la raíz también, pero no se exige | 1.1: `1-1-01`, `1-1-04` (filas de `predecir`: `(sqrt 49)` ⇒ `7.0`; explicado en `soluciones-1-1.md`). 1.2: `1-2-aritmetica` (`(expt 4 1/2)`), `1-2-exacto-e-inexacto` (`(sqrt 16)`), explicado. 1.5: `1-5-hipotenusa` (`5.0`; el texto remite a 1.2 sin dar el valor de Racket). 1.7: `1-7-area-de-heron` (`6.0`; ídem). 2.1: `2-1-cuadratica-sin-asignacion` (`(3.0 2.0)` y `(3 2)`; ídem). En pruebas con `probar-aprox`, que pasan en los dos y el estudiante no ve: `1-4-01` (también `0.5` y `1/2`), `1-5-03`, `1-5-27`, `1-5-32`, `1-5-36` (`(expt x 0)` es el exacto 1 en Racket), `1-6-12`, `1-6-41`, `1-6-50`, `1-6-51`, `1-6-52`, `1-7-09`, `1-7-14`, `1-7-15`, `1-8-14`. 2.5: `2-5-20` (Herón: `(area-por-vertices '(0 . 0) '(4 . 0) '(0 . 3))` da 6 en Racket y 6.0 en Hoot), `2-5-22`, `2-5-31`; las pruebas usan `probar-aprox` o comparan con `=`; explicado en `soluciones-2-5.md`. 2.6: `2-6-04` (`(sqrt 25)`, último paso de dos trazas: 5 en Racket y 5.0 en Hoot; la prueba compara con `=`); explicado en `soluciones-2-6.md` |
| `resultado-exacto` | `(* 0 1.5)`; `(cos 0)` | `0`; `1` | `0.0`; `1.0` | 6.2.2: una implementación puede dar un resultado exacto cuando la inexactitud de un argumento no lo cambia; 6.2.6 no exige que `cos` de un exacto sea inexacto | 1.5: `1-5-01` (`(area-circulo 0)`), `1-5-23` (`(velocidad-horizontal 20 0)`, con `(cos 0)`): pruebas con `probar-aprox`, que pasan en los dos y el estudiante no ve |
| `precision-inexacta` | `(expt 27 1/3)` | `3.0` | `2.9999999999999996` | 6.2.3 y 6.2.6: el resultado inexacto de una función trascendente es una aproximación, y el informe no fija sus últimas cifras | 1.5: `1-5-36` (Binet: `(fibonacci 10)` da `55.000000000000014` en Racket y `55.00000000000001` en Hoot). 1.6: `1-6-41` (raíz cúbica de 27). Pruebas con `probar-aprox`, que pasan en los dos y el estudiante no ve |
| `lectura-decimal` | `'1.9999999999999998` | `1.9999999999999998` | `2.0`; **corregido** el 3/12/2026 (parche de `hoot/Dockerfile`, prueba `v`): ahora `1.9999999999999998` | 6.2.6: lo que escribe `number->string` tiene que leerse como el mismo número; Hoot lee mal un literal que él mismo escribe (`(distancia '(0 . 0) (cons 1 (sqrt 3)))` da 1.9999999999999998 en los dos) | 2.5: la fila de `2-5-19` se cambió por `(* (sqrt 3) (sqrt 3))`, que se lee bien; explicado en `soluciones-2-5.md` |
| `exacto-a-inexacto` | `(exact->inexact (* 1000 (expt 101/100 69)))` | `1986.8944241538452` | `1986.8944241538454`; **corregido** el 3/12/2026 (parche, prueba `w`): ahora `1986.8944241538452` | 6.2.6: `exact->inexact` devuelve el inexacto más cercano; el de Racket es el correcto (Python da el mismo), y el de Hoot difiere en la última cifra | No aparece en el curso: se encontró al comprobar `2-5-14`, que usa racionales exactos y no convierte |
| `cero-negativo` | `(- 0.0)` | `-0.0` | `0.0` | 6.2.5: R5RS no habla del cero negativo (R7RS 6.2.6 sí: `-0.0`); Hoot calcula `(- x)` como `(- 0 x)` | no aparece en el curso; sin corregir |
| `gcd-con-cero` | `(gcd 9 0)` | `9` | `0` (también `(gcd 0 9)` y `(gcd 12 0)`; `(gcd 0 0)` da `0`, bien); **corregido** el 3/12/2026 (arreglo 12 de la copia de Hoot, ver `hoot/Dockerfile`; prueba `y`): ahora `9` | 6.2.5: `gcd` devuelve el máximo común divisor de sus argumentos, y el de 9 y 0 es 9 | 2.6: `2-6-mcd` compara `mcd` con `gcd` solo en pares sin 0 (sigue valiendo); el recuadro «gcd con 0» de `seccion-2-6.md` dice que Racket y el sitio coinciden; `2-6-03`, alternativa `con-gcd` (`(coprimos? 0 1)` da `#t` con `mcd` y con `gcd`), explicado en `soluciones-2-6.md` |
| `lcm-con-cero` | `(lcm 0 5)` | `0` | error «division by zero»; **corregido** el 3/12/2026 (por el arreglo 12, que corrige `gcd`: `lcm` divide por el `gcd`; prueba `z`): ahora `0` | 6.2.5: `lcm` devuelve el mínimo común múltiplo (no negativo); con 0 es 0 | 2.6: mencionado en `soluciones-2-6.md` (`2-6-18`), con el valor `0`; el curso no llama a `lcm` con 0 |
| `gcd-lcm-un-argumento` | `(gcd -7)`; `(lcm -7)` | `7`; `7` | `-7`; `-7`; **corregido** el 3/12/2026 (arreglo 13 de la copia de Hoot; pruebas `y` y `z`): ahora `7` y `7` | 6.2.5: el resultado de `gcd` y de `lcm` es siempre no negativo | No aparece en el curso: se encontró al comparar `gcd` y `lcm` con Racket para el arreglo 12 |
