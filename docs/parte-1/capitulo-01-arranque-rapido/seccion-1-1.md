---
prev:
  text: "Capítulo 1 — Arranque rápido"
  link: /parte-1/capitulo-01-arranque-rapido/
next:
  text: "1.2 Datos simples"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-2
---

# 1.1 El intérprete

Para empezar a programar en Scheme no hace falta escribir un programa completo: alcanza con una
expresión. El **intérprete** de Scheme, también llamado REPL (por *read-eval-print loop*, el ciclo
de leer, evaluar y escribir), repite tres pasos:

1. **lee** una forma, es decir, un texto completo de Scheme: un número, un nombre, una cadena o una
   lista entre paréntesis;
2. la **evalúa**, es decir, calcula su valor;
3. **escribe** ese valor, y vuelve a leer.

En este curso, cada bloque de código hace de intérprete. Al pulsar **Ejecutar**, el bloque lee sus
formas en orden, evalúa cada una y escribe su valor debajo, precedido de `⇒`. En DrRacket, el
entorno que usa la cátedra, la ventana de interacciones hace lo mismo después del indicador `>`.

## El saludo como valor

El primer programa que se escribe en casi cualquier lenguaje muestra un saludo en la pantalla. En
Scheme el saludo no necesita mostrarse: basta con escribirlo, y el intérprete responde con su valor.

::: ejemplo 1-1-hola-mundo El saludo como valor
<small>Fuentes: TYS-1-ej6, TYS-1-ej1, TYS-1-ej4.</small>
:::

El bloque tiene tres formas, y cada una muestra algo distinto.

- `"¡Hola, mundo!"` es una **cadena**: un texto entre comillas dobles. Una cadena es un valor que
  se evalúa a sí mismo, de modo que el intérprete escribe la misma cadena, con sus comillas. Las
  comillas no son un adorno: dicen que lo que se ve es un valor de tipo cadena.
- Desde aquí, el curso escribe `E ⇒ v` para decir «la expresión `E` vale `v`»; por ejemplo,
  `"¡Hola, mundo!" ⇒ "¡Hola, mundo!"`. En los bloques de ejemplo, el valor esperado aparece como un
  comentario `; ⇒ v` después de cada forma. El punto y coma empieza un **comentario**: el intérprete
  ignora todo lo que sigue, hasta el final de la línea.
- `(string-append "¡Hola, " "mundo!")` es una **combinación**: una lista entre paréntesis cuyo
  primer elemento es el **operador**, `string-append`, y los demás son los **operandos**. El
  intérprete evalúa el operador, que es un procedimiento predefinido que une cadenas, y los
  operandos, que son dos cadenas; después aplica el procedimiento a los dos valores. El resultado
  es una cadena igual a la de la primera forma: dos expresiones distintas pueden tener el mismo
  valor.
- `(string-length "¡Hola, mundo!") ⇒ 13` cuenta los caracteres de la cadena. El signo `¡`, la coma
  y el espacio cuentan, cada uno, como un carácter; las comillas no cuentan, porque no son parte
  del texto sino de la forma de escribirlo.

*Teach Yourself Scheme in Fixnum Days* empieza con un programa que escribe el saludo con `display`
y `newline`, agrupados en un `begin`. Ese programa no calcula nada que importe: lo que se ve en la
pantalla es un **efecto lateral**, algo que ocurre además de calcular un valor. La Parte I del curso
no usa efectos laterales —ni `display`, ni `newline`, ni `begin`— porque todo lo que interesa de un
programa funcional está en su valor; el capítulo 2 explica por qué. La salida por pantalla aparece
en la Parte II.

Para probar una variante: reemplazar `"mundo!"` por un nombre propio en la segunda forma; pasarle a
`string-append` tres cadenas en lugar de dos; preguntar el largo de la cadena vacía, `""`.

## Cuatro clases de expresiones

Todo lo que lee el intérprete pertenece a una de cuatro clases, y cada clase tiene su propia regla
de evaluación. Una de las formas especiales, `define`, no es una expresión sino una **definición**:
no se evalúa para obtener un valor, sino para dar un nombre a uno.

| Clase | Ejemplos | Cómo se evalúa |
|---|---|---|
| Autoevaluada | `1024`, `3/4`, `2.5`, `"Scheme"`, `#t`, `#\a` | su valor es ella misma |
| Nombre | `+`, `cons`, `lado` | su valor es el que tiene ligado; si no tiene ninguno, da un error |
| Combinación | `(+ 7 8)`, `(* lado lado)` | se evalúan el operador y los operandos, y se aplica el valor del operador a los valores de los operandos |
| Forma especial | `(define lado 12)`, `(lambda (n) (* 2 n))`, `(if (> 5 2) 1 2)`, `'(1 2 3)` | cada una tiene su propia regla; hasta aquí, `define`, `lambda`, `if` y `quote` |

Una forma especial se reconoce por su primera palabra: `define`, `lambda`, `if` o `quote` (que se
abrevia con la comilla `'`). Se parece a una combinación, pero no lo es: sus partes no se evalúan
todas, ni todas de la misma manera.

::: ejemplo 1-1-valores-y-nombres Valores, nombres y procedimientos
<small>Fuentes: L1-ej3, TSPL-2.1-ej1, L1-ej6, TYS-2.3-ej1; V-1A, como clase complementaria;
CA-ej-diccionario, para el párrafo del diccionario.</small>
:::

El bloque recorre las cuatro clases.

- **Autoevaluadas.** `1024` es un entero; `3/4` es un número racional exacto, que Scheme conserva
  como fracción; `2.5` es un número decimal; `"Scheme"` es una cadena, y `#t` es el booleano
  verdadero (el falso es `#f`). La sección 1.2 presenta cada uno de estos datos en detalle.
- **Combinaciones.** El operador va primero: `(+ 7 8)` es lo que en matemática se escribe 7 + 8.
  Esta notación, llamada **prefija**, tiene dos ventajas. No hay precedencias que recordar, porque
  los paréntesis dicen qué se aplica a qué. Y un mismo operador puede recibir más de dos operandos,
  cuando su procedimiento lo admite, como `+` y `*`: `(+ 1 2 3 4) ⇒ 10`. Para evaluar `(* 6 7)`, el
  intérprete evalúa `*`, que es un nombre cuyo valor es el procedimiento de multiplicar, y `6` y
  `7`, que son autoevaluados; después aplica la multiplicación a 6 y 7.
- **Una lista citada.** `'(1 2 3)` lleva una comilla delante. La comilla dice «esto es un dato, no
  una combinación»: sin ella, el intérprete intentaría aplicar `1` como si fuera un procedimiento,
  y fallaría. La comilla abrevia la forma especial `quote`, que se estudia en la sección 1.4. Por
  ahora alcanza con saber que un símbolo o una lista escritos con `'` delante se toman tal cual.
- **Nombres.** `+` no es un signo especial del lenguaje: es un nombre como cualquier otro, y su
  valor es el procedimiento de sumar. El intérprete del sitio escribe un procedimiento como
  `#<procedure>` (DrRacket, `#<procedure:+>`), porque un procedimiento no tiene una forma escrita
  que se pueda leer de vuelta; solo informa qué clase de valor es. Lo mismo pasa con `cons`, el
  procedimiento que construye pares (sección 1.3). Que los operadores sean nombres con un
  procedimiento como valor es lo que permite, en el capítulo 5, pasar un procedimiento como
  argumento de otro.
- **`define`.** `(define lado 12)` liga el nombre `lado` al valor 12. Es una forma especial: no
  evalúa `lado`, que todavía no tiene valor, sino solo su segundo operando. El valor de un `define`
  no está especificado en R5RS, el informe que define el lenguaje: cada implementación decide qué
  responde (DrRacket no escribe nada, otras escriben el nombre), y el sitio no escribe nada. Por eso
  el curso nunca escribe el valor de un `define` con `⇒`, y los ejercicios nunca lo preguntan.
  Después del `define`, `lado ⇒ 12` y `(* lado lado) ⇒ 144`.
- **Un error.** `(lado 2)` es una combinación cuyo operador es `lado`. El valor de `lado` es 12, que
  no es un procedimiento, y el intérprete responde `✗ no es un procedimiento: 12`. **Ejecutar** se
  detiene en el primer error: las formas que siguen no se evalúan. El comentario `; ⇒ error` del
  archivo dice que el error es el esperado.

Para probar una variante: escribir `superficie`, un nombre que no se definió, y ejecutar (el
intérprete responde `variable no definida: superficie`); después definirlo con
`(define superficie (* lado lado))` antes de usarlo. También se puede cambiar `(+ 1 2 3 4)` por
`(+ 1)` y por `(+)`.

**Evaluar no necesita una computadora.** Calcular el valor de `(* lado lado)` es un **proceso de
cómputo**, y un proceso de cómputo puede hacerse con papel. Quien busca «quebracho» en un
diccionario impreso abre por la pestaña de la q. Como casi todas las palabras con q siguen con u,
mira la tercera letra, la e, que está entre las primeras del alfabeto, y abre cerca del principio de
esa parte. Desde ahí avanza o retrocede una entrada por vez hasta dar con la palabra. Esa
descripción no depende del papel ni de cómo se pasan las hojas: la pestaña importa solo porque lleva
directo a las palabras de una inicial, y un diccionario guardado en una computadora podría ofrecer
lo mismo con otra estructura. Así se miran los programas en este curso: por los pasos que llevan a
un valor, no por la máquina que los sigue.

::: actividad
Antes de pulsar **Ejecutar** en el bloque siguiente, escribir en un papel el valor de cada forma.
Después ejecutar y comparar. ¿Qué diferencia hay entre la tercera, la cuarta y la quinta forma?

```scheme
(+ 2 (* 3 4))
(* (+ 2 3) 4)
"(+ 2 3)"
'(+ 2 3)
(+ 2 3)
```

:::

::: haskell
Haskell y ML también se usan desde un intérprete. En GHCi, el de Haskell, una expresión se escribe
después del indicador y el intérprete responde con su valor; con `:t` responde su **tipo**, algo
que Scheme no calcula antes de evaluar (sección 1.2).

```haskell
ghci> "¡Hola, mundo!"
"¡Hola, mundo!"
ghci> 7 + 8
15
ghci> (+) 7 8
15
ghci> :t (+)
(+) :: Num a => a -> a -> a
```

Haskell escribe los operadores entre los operandos, pero `(+)`, entre paréntesis, es el nombre de
la función de sumar, y se aplica como en Scheme: primero la función, después los argumentos. En
OCaml, un dialecto de ML, el intérprete responde el tipo y el valor juntos:

```ocaml
# 7 + 8;;
- : int = 15
# ( + ) 7 8;;
- : int = 15
```

:::

## Un recorrido de la cátedra

La cátedra de Paradigmas de Programación de FRSF empieza la práctica de Scheme con un repaso de
cinco ideas: el operador va primero, `define` nombra un valor, `lambda` crea un procedimiento, un
procedimiento se puede aplicar sin nombre, y una lista se arma y se recorre con `cons`, `car` y
`cdr`. El bloque siguiente las reúne con datos propios. Es un adelanto: cada forma se presenta en
detalle más adelante (las listas en la sección 1.3, `lambda` en la 1.5), y aquí alcanza con leerlas
una vez y ejecutarlas.

::: ejemplo 1-1-primer-recorrido Un recorrido de la cátedra
<small>Fuente: FRSF-rkt01-repaso.</small>
:::

- `(* 2 (+ 5 6))` es una combinación anidada. Para multiplicar, el intérprete necesita el valor
  de cada operando, así que primero evalúa `(+ 5 6)`. Paso a paso:

  ```text
  (* 2 (+ 5 6))
  = (* 2 11)
  = 22
  ```

  El signo `=` entre dos líneas dice que las dos expresiones valen lo mismo; `⇒` queda para el
  valor que escribe el intérprete.

- `(define e-aprox 2.718)` da nombre a un valor, y desde ahí `e-aprox ⇒ 2.718`. Un nombre de
  Scheme puede llevar guiones: el curso escribe los nombres compuestos en minúsculas y separados
  con guiones, como `e-aprox`.
- `(lambda (n) (* 2 n))` es un **procedimiento** con un parámetro, `n`, y un cuerpo, `(* 2 n)`.
  `lambda` es una forma especial: no evalúa el cuerpo, sino que construye un procedimiento que lo
  evaluará cada vez que se aplique. El `define` le da el nombre `doble`. Para evaluar `(doble 21)`,
  se reemplaza `n` por 21 en el cuerpo y se evalúa el resultado:

  ```text
  (doble 21)
  = (* 2 21)
  = 42
  ```

  Este reemplazo es el **modelo de sustitución**, la regla con la que el curso explica cómo se
  evalúa una aplicación (capítulos 2 y 6).
- `((lambda (a b) (- a b)) 10 3)` muestra que el operador de una combinación puede ser cualquier
  expresión cuyo valor sea un procedimiento, aunque no tenga nombre. Se reemplazan `a` por 10 y `b`
  por 3 en el cuerpo: `(- 10 3) ⇒ 7`.
- `'()` es la **lista vacía**. `(cons 0 '(1 2))` agrega el 0 adelante de la lista `(1 2)`;
  `(car '(a b c))` es el primer elemento, `a`, y `(cdr '(a b c))` es el resto, `(b c)`. `null?`
  pregunta si una lista está vacía y responde `#t` o `#f`. Por convención, el nombre de un
  procedimiento que responde sí o no termina en `?`.

Para probar una variante: definir `triple` a la manera de `doble`, con `(* 3 n)` en el cuerpo, y
aplicarlo a 7; aplicar `doble` a `e-aprox`; pedir el segundo elemento de `'(a b c)` con
`(car (cdr '(a b c)))`.

Ejercicios de esta sección: [Práctica 1.1](./practica-1-1.md) (primero los ★).
