---
prev:
  text: "1.2 Datos simples"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-2
next:
  text: "1.4 Formas"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-4
---

# 1.3 Datos compuestos

Un dato **compuesto** se arma con otros datos, y se puede desarmar para recuperarlos. Esta sección
presenta cuatro: las **cadenas**, que reúnen caracteres; los **vectores**, que reúnen valores
cualesquiera en posiciones numeradas; los **pares**, que reúnen exactamente dos valores; y las
**listas**, que se arman con pares y son el dato central de todo el curso. Al final, unas
conversiones permiten pasar de un tipo a otro.

En la Parte I ningún dato se modifica después de construido. Las cadenas y los vectores de Scheme
admiten cambios, con procedimientos cuyo nombre termina en `!` (`string-set!`, `vector-set!`), pero
esos procedimientos son tema de la Parte II. Aquí, para obtener un dato distinto se construye otro.

## Cadenas

Una **cadena** es una sucesión de caracteres escrita entre comillas dobles. No hay que confundirla
con un símbolo: `"mate"` es una cadena de cuatro caracteres, que se puede recorrer y desarmar, y
`'mate` es un símbolo, un dato simple que solo se compara con otros.

::: ejemplo 1-3-cadenas Cadenas
<small>Fuentes: TYS-2.2.1-ej1, TYS-2.2.1-ej2, TYS-2.2.1-ej3, TYS-2.2.1-ej4, TYS-2.2.1-ej5,
TYS-2.2.1-ej6.</small>
:::

- **Autoevaluada.** Una cadena vale ella misma, como un número: `"Santa Fe" ⇒ "Santa Fe"`. Su
  predicado es `string?`.
- **El punto y coma.** Dentro de una cadena, `;` es un carácter más y no empieza un comentario. Por
  eso `aviso` vale `"Hoy; mate"`, y su largo es 9: tres letras, el punto y coma, un espacio y cuatro
  letras.
- **`string-ref`.** `(string-ref cadena i)` es el carácter de la posición `i`, y las posiciones se
  cuentan desde 0: la primera es la 0 y la última, el largo menos uno. En `aviso`, la posición 0 es
  `#\H`, la 3 es `#\;` y la 8, la última, es `#\e`.
- **Construir cadenas.** `string-append` une cadenas, todas las que reciba. `string` arma una cadena
  con los caracteres que recibe: `(string #\s #\o #\l) ⇒ "sol"`. `make-string` arma una cadena de un
  largo dado, repitiendo un carácter de relleno: `(make-string 4 #\z) ⇒ "zzzz"`. Sin el carácter de
  relleno, el contenido no está especificado. *Fixnum Days* la usa así porque después la llena con
  `string-set!`; el curso, que no modifica cadenas, le pasa siempre el relleno.
- **`substring`.** `(substring cadena desde hasta)` es la parte de la cadena que va de la posición
  `desde` hasta la anterior a `hasta`: `(substring "paradigmas" 0 4)` toma las posiciones 0, 1, 2 y
  3, y vale `"para"`. El largo del resultado es `hasta` menos `desde`.
- **Comparaciones.** `string=?` pregunta si dos cadenas tienen los mismos caracteres en el mismo
  orden, sin importar cómo se construyeron. `string<?` compara en el orden del diccionario, carácter
  por carácter: `"abeja"` va antes que `"abrigo"` porque, en la primera letra en que difieren, la
  `e` va antes que la `r`.
- **El error.** `aviso` tiene 9 caracteres, en las posiciones 0 a 8. `(string-ref aviso 9)` da el
  error `✗ valor fuera de rango: 9`.

A diferencia de los caracteres sueltos (sección 1.2), las cadenas con letras fuera del alfabeto
inglés se escriben tal cual: `"Programación"` aparece con su tilde.

Para probar una variante: preguntar el largo de `(string-append aviso aviso)`; obtener `"mate"` con
un `substring` de `aviso`; comparar `"Mate"` con `"mate"` usando `string=?` y `string-ci=?`.

## Vectores

Un **vector** es una sucesión de valores en posiciones numeradas desde 0, como una cadena, pero sus
elementos pueden ser de cualquier tipo, también otros vectores.

::: ejemplo 1-3-vectores Vectores
<small>Fuentes: TYS-2.2.2-ej1, TYS-2.2.2-ej2, TYS-2.2.2-ej3.</small>
:::

- **Construir.** `vector` arma un vector con sus argumentos, y el intérprete lo escribe con `#`
  delante de los paréntesis: `#(0 1 2 3 4)`. Un vector puede mezclar tipos, como el segundo, que
  tiene un símbolo, una cadena, un carácter y un decimal.
- **El literal citado.** `'#(10 20 30)` es un vector escrito como dato. R5RS exige la comilla; R7RS
  y el intérprete del sitio también aceptan el vector sin ella, pero el curso la escribe siempre.
- **`make-vector`.** Arma un vector de un largo dado, con un valor de relleno en cada posición:
  `(make-vector 3 0) ⇒ #(0 0 0)`. Como con `make-string`, sin relleno el contenido no está
  especificado.
- **Leer un vector.** `(vector-ref v i)` es el elemento de la posición `i`; `vector-length`, la
  cantidad de elementos; `vector?`, el predicado del tipo.
- **Un vector de vectores.** `tabla` tiene dos elementos, y cada uno es un vector de tres: es una
  tabla de dos filas y tres columnas. `(vector-ref tabla 1)` es la segunda fila, y
  `(vector-ref (vector-ref tabla 1) 0)` es el primer elemento de esa fila, el 4. Las llamadas se
  leen de adentro hacia afuera: primero la fila, después la columna.
- **El error.** `dias` tiene tres elementos, en las posiciones 0, 1 y 2: `(vector-ref dias 3)` da
  el error `✗ valor fuera de rango: 3`.

Un vector se lee en un solo paso en cualquier posición, mientras que una lista, como se ve más
abajo, se recorre desde el principio. Los vectores vuelven en la Parte II, donde se los modifica con
`vector-set!`; en la Parte I, las secuencias se representan casi siempre con listas.

Para probar una variante: armar con `vector` una tabla de tres filas y pedir el elemento del medio;
pedir `(vector-length (vector))`.

## Pares

Un **par** reúne dos valores cualesquiera, en orden. Se construye con `cons`, y sus dos partes se
llaman el **car** y el **cdr** (se lee «cúder»). Los nombres vienen de la primera computadora en la
que se implementó Lisp, y quedaron por costumbre.

::: ejemplo 1-3-pares Pares
<small>Fuentes: TYS-2.2.3-ej1, TYS-2.2.3-ej2, TYS-2.2.3-ej3, 61A-L4.1, TSPL-2.1-ej2,
L5-ej5, CA-ej-cajas-punteros-pares.</small>
:::

- **`cons`.** `(cons 1 #t)` arma un par cuyo car es `1` y cuyo cdr es `#t`. El intérprete lo
  escribe entre paréntesis, con un punto entre las dos partes: `(1 . #t)`. Por eso se lo llama
  también **par con punto**. Las dos partes pueden ser de cualquier tipo, como en
  `(mate . "amargo")`.
- **El par citado.** `'(1 . #t)` es el mismo par, escrito como dato.
- **`car` y `cdr`.** Son los **selectores**: `car` devuelve la primera parte del par y `cdr`, la
  segunda. `pair?` pregunta si un valor es un par.
- **Las dos reglas del par.** `cons`, `car` y `cdr` se definen juntos por dos igualdades, que valen
  para dos valores cualesquiera `a` y `b`:

  ```text
  (car (cons a b)) = a
  (cdr (cons a b)) = b
  ```

  `cons` es el **constructor** y `car` y `cdr` son los selectores. No hace falta saber cómo guarda
  el intérprete un par: alcanza con estas dos reglas para usarlo.
- **Un par dentro de otro.** El cdr de `y` es otro par, `(b . c)`, y `(car (cdr y))` llega a su
  car, `b`. Como un par acepta cualquier valor, también acepta pares: con pares de pares se arman
  estructuras de cualquier tamaño, como las listas que siguen.
- **Un par compartido.** `(define chico (cons 'b 'c))` arma un par, y
  `(define grande (cons 'a chico))` arma otro, cuyo cdr es el valor de `chico`. Se aplicó `cons`
  dos veces, y cada aplicación arma exactamente un par nuevo: hay dos pares, no tres. El cdr de
  `grande` no es una copia de `chico`, sino el mismo par. `grande ⇒ (a b . c)` se escribe igual
  que `y`, y `(eq? (cdr grande) chico) ⇒ #t`: `eq?`, que en la sección 1.2 comparaba símbolos,
  pregunta si dos valores son el mismo objeto, y lo son.
- **El error.** Sin la comilla, `(1 . #t)` no es un dato sino una forma que el intérprete intenta
  evaluar, y no es una combinación válida. El sitio responde con un error de sintaxis, en inglés:
  `source expression failed to match any pattern`.

Un par se dibuja como una caja de dos mitades: la izquierda guarda el car y la derecha, el cdr. Este
es el par `(1 . #t)`:

```dot cajas
digraph {
  par [label="<car> 1|<cdr> #t"]
}
```

Este dibujo se llama **diagrama de cajas y punteros**, y la [página de notación](../../notacion.md)
resume sus reglas. Cuando una parte del par es otro par, no se escribe dentro de la mitad: se dibuja
una flecha, un **puntero**, que sale del centro de la mitad y llega a la otra caja. Así se dibuja
`y`, cuyo cdr es el par `(b . c)`:

```dot cajas
digraph {
  { rank=same; y1 y2 }
  y1 [label="<car> a|<cdr> "]
  y2 [label="<car> b|<cdr> c"]
  y1:cdr:c -> y2
}
```

Sacar los pares de las mitades y señalarlos con flechas deja ver además qué se comparte. Si cada
par se dibujara con su contenido adentro, el cdr de `grande` sería una caja con `b` y `c` dentro de
otra caja, y `chico` una tercera caja igual: el dibujo mostraría tres pares donde hay dos. Con
punteros, los nombres `grande` y `chico` señalan cada uno su par, y la flecha del cdr de `grande`
llega a la misma caja que señala `chico`:

```dot cajas
digraph {
  { rank=same; g1 c1 }
  grande [shape=plaintext, label="grande"]
  chico [shape=plaintext, label="chico"]
  g1 [label="<car> a|<cdr> "]
  c1 [label="<car> b|<cdr> c"]
  grande -> g1 [dir=forward]
  chico -> c1 [dir=forward]
  g1:cdr:c -> c1
}
```

Para probar una variante: armar un par cuyo car sea un par, y pedir su car; aplicar `car` a un
número, y leer el error; definir `otro` como `(cons 'z chico)` y preguntar si comparte su cdr con
`grande`.

## Listas

Con pares se puede agrupar cualquier cantidad de valores, pero hay muchas maneras de anidarlos. Una
**lista** es una manera convenida: los valores se enlazan por el cdr, y la sucesión de pares termina
en un valor especial, la **lista vacía**.

::: ejemplo 1-3-listas Listas
<small>Fuentes: L5-ej10, L5-ej9, TYS-2.2.3-ej9, TYS-2.2.3-ej10, TYS-2.2.3-ej11, TYS-2.2.3-ej12,
TYS-2.2.3-ej13, TSPL-2.2-ej5.</small>
:::

- **Cuatro notas, dos agrupaciones.** Las notas 7, 9, 4 y 10 se pueden agrupar de dos en dos y
  juntar los dos pares, como en la primera forma, o encadenar cada nota con el par de las
  siguientes, como en la segunda. Las dos estructuras guardan los cuatro números, pero hay que
  conocer la forma de cada una para recorrerla. La primera es este árbol de tres pares:

  ```dot cajas
  digraph {
    { rank=same; q1 q2 }
    p [label="<car> |<cdr> "]
    q1 [label="<car> 7|<cdr> 9"]
    q2 [label="<car> 4|<cdr> 10"]
    p:car:c -> q1
    p:cdr:c -> q2
  }
  ```

  Una convención evita esa incertidumbre: todos los datos van en los car, encadenados por los cdr,
  y el último cdr es la lista vacía.
- **La lista vacía.** Se escribe `()`, y es un dato que no es un par: no tiene car ni cdr. No se
  evalúa a sí misma, así que se cita: `'()`. Sin la comilla, `()` es una forma sin operador, y el
  intérprete del sitio responde con el error `unexpected syntax`. `null?` pregunta si un valor es la
  lista vacía.
- **Una lista son pares.** `(cons 7 (cons 9 (cons 4 (cons 10 '()))))` encadena cuatro pares, y el
  cdr del último es `'()`. Es la lista de las cuatro notas, y el intérprete la escribe
  `(7 9 4 10)`: sin puntos y con un solo par de paréntesis. La forma con todos los puntos,
  `(7 . (9 . (4 . (10 . ()))))`, es la misma lista, y el intérprete la escribe de la manera corta.
  El diagrama muestra la cadena: el car de cada par guarda una nota, y el cdr señala el par
  siguiente. El cdr del último señala la lista vacía, que se dibuja como la conexión a tierra de un
  circuito, ⏚.

  ```dot cajas
  digraph {
    { rank=same; p1 p2 p3 p4 }
    p1 [label="<car> 7|<cdr> "]
    p2 [label="<car> 9|<cdr> "]
    p3 [label="<car> 4|<cdr> "]
    p4 [label="<car> 10|<cdr> ⏚"]
    p1:cdr:c -> p2
    p2:cdr:c -> p3
    p3:cdr:c -> p4
  }
  ```

- **`list` y la lista citada.** Encadenar pares a mano es largo. `list` arma la lista con todos sus
  argumentos, que se evalúan, y `'(7 9 4 10)` la escribe como dato. Las tres formas dan listas
  iguales, con los mismos elementos en el mismo orden (cada una arma sus propios pares). `(list)`,
  sin argumentos, es la lista vacía.
- **`car` y `cdr` de una lista.** El car de una lista es su primer elemento, y el cdr es la lista
  de los demás, el **resto**: `(cdr notas) ⇒ (9 4 10)`. El segundo elemento es el car del cdr,
  `(car (cdr notas)) ⇒ 9`.
- **`list-ref` y `list-tail`.** Cuentan desde 0, como `string-ref`. `(list-ref notas 3)` es el
  elemento de la posición 3, el último; `(list-tail notas 1)` es la lista que queda después de
  quitar 1 elemento, y `(list-tail notas 4)` quita los cuatro y deja `()`.
- **Agregar al frente.** `(cons 8 notas)` arma un par nuevo, cuyo car es 8 y cuyo cdr es la lista
  `notas`: es la lista `(8 7 9 4 10)`. `notas` no cambia, y sigue valiendo `(7 9 4 10)`. El
  diagrama lo muestra: el par nuevo señala el primer par de `notas`, y las dos listas comparten sus
  cuatro pares.

  ```dot cajas
  digraph {
    { rank=same; n p1 p2 p3 p4 }
    notas [label="notas"]
    n [label="<car> 8|<cdr> "]
    p1 [label="<car> 7|<cdr> "]
    p2 [label="<car> 9|<cdr> "]
    p3 [label="<car> 4|<cdr> "]
    p4 [label="<car> 10|<cdr> ⏚"]
    notas -> p1 [dir=forward]
    n:cdr:c -> p1
    p1:cdr:c -> p2
    p2:cdr:c -> p3
    p3:cdr:c -> p4
  }
  ```

- **Elementos de cualquier tipo.** Una lista puede guardar símbolos, cadenas, caracteres, otras
  listas y también la lista vacía. `(cons '(a b) '(c d))` agrega la lista `(a b)` como primer
  elemento: el resultado tiene tres elementos, no cuatro.
- **`length` y `append`.** `length` cuenta los elementos: `(length '((a b) c d)) ⇒ 3`, porque la
  sublista cuenta como uno. `append` arma una lista con los elementos de todas las que recibe, en
  orden; las listas vacías no agregan nada.
- **El error.** La lista vacía no es un par, así que `(car '())` da el error
  `✗ car: argumento de tipo incorrecto (se esperaba pair): ()`.

`cons`, `list` y `append` se confunden con facilidad, y la diferencia está en qué reciben.
`(cons x l)` agrega **un** elemento, `x`, al frente de la lista `l`. `(list x y …)` arma una lista
cuyos elementos son sus argumentos, sean lo que sean. `(append l1 l2 …)` recibe listas y junta sus
elementos.

| Expresión | Valor | Elementos |
|---|---|---|
| `(cons '(1 2) '(3 4))` | `((1 2) 3 4)` | 3 |
| `(list '(1 2) '(3 4))` | `((1 2) (3 4))` | 2 |
| `(append '(1 2) '(3 4))` | `(1 2 3 4)` | 4 |

Para probar una variante: pedir `(list-ref notas 4)` y leer el error; agregar al frente de `notas`
la lista `'(8)` con `cons` y con `append`, y comparar los resultados.

## Listas impropias

Una sucesión de pares enlazados por el cdr que no termina en la lista vacía no es una lista. Se la
llama **lista impropia**, y el intérprete la escribe con un punto antes del último cdr.

::: ejemplo 1-3-listas-impropias Listas impropias y predicados
<small>Fuentes: TYS-2.2.3-ej8, TYS-2.2.3-ej14, TSPL-2.2-ej6.</small>
:::

- **El punto al final.** `(cons 1 (cons 2 (cons 3 (cons 4 5))))` encadena cuatro pares, pero el cdr
  del último es `5`, no `'()`. El intérprete lo escribe `(1 2 3 4 . 5)`, que es la abreviatura de
  `(1 . (2 . (3 . (4 . 5))))`. Cuatro `cdr` seguidos llegan al 5.

  ```dot cajas
  digraph {
    { rank=same; p1 p2 p3 p4 }
    p1 [label="<car> 1|<cdr> "]
    p2 [label="<car> 2|<cdr> "]
    p3 [label="<car> 3|<cdr> "]
    p4 [label="<car> 4|<cdr> 5"]
    p1:cdr:c -> p2
    p2:cdr:c -> p3
    p3:cdr:c -> p4
  }
  ```

- **La regla de escritura.** El intérprete escribe cada par como `(car . cdr)`, con dos
  abreviaturas: si el cdr es otro par, omite el punto y los paréntesis de ese par, y si el cdr es
  `()`, lo omite. Por eso `'(a . (b . ()))` se escribe `(a b)` y `'(a . ())` se escribe `(a)`. El
  punto solo queda a la vista cuando el último cdr no es `()`.
- **Tres predicados.** `pair?` responde `#t` para cualquier par, sea o no el principio de una
  lista. `list?` responde `#t` para las listas propias, incluida la vacía, y `#f` para las
  impropias. `null?` responde `#t` solo para la lista vacía. La tabla resume los doce casos del
  bloque:

  | Valor | `pair?` | `list?` | `null?` |
  |---|---|---|---|
  | `(1 . 2)` | `#t` | `#f` | `#f` |
  | `(1 2)` | `#t` | `#t` | `#f` |
  | `(1 2 . 3)` | `#t` | `#f` | `#f` |
  | `()` | `#f` | `#t` | `#t` |

- **`list` arma siempre listas propias.** `(list 1 (cons 2 3))` es una lista de dos elementos; el
  segundo es un par, pero eso no cambia la cadena de la lista, que termina en `'()`.

En la Parte I, casi todos los programas trabajan con listas propias. Las listas impropias aparecen
cuando un `cons` recibe en su segundo argumento algo que no es una lista, muchas veces por error:
conviene reconocerlas por el punto.

Para probar una variante: preguntar `list?` y `pair?` de `(cons '() '())`; escribir con un solo
`cons` una lista impropia de dos elementos.

## Pares de pares y los c…r

El car de un par también puede ser un par. Para llegar a lo que guarda adentro se encadenan `car` y
`cdr`, y Scheme tiene abreviaturas para esas cadenas.

::: ejemplo 1-3-pares-anidados Pares de pares y los c…r
<small>Fuentes: TYS-2.2.3-ej5, TYS-2.2.3-ej6, TYS-2.2.3-ej7, UA-T2-3, 61A-L4.7.</small>
:::

- **Un par en el car.** `y` es `(cons (cons 1 2) 3)`: su car es el par `(1 . 2)` y su cdr es 3. El
  intérprete lo escribe `((1 . 2) . 3)`; aquí no hay abreviatura, porque el cdr no es un par ni
  `()`. En el diagrama, el par del car queda debajo, señalado desde la mitad izquierda:

  ```dot cajas
  digraph {
    y1 [label="<car> |<cdr> 3"]
    y2 [label="<car> 1|<cdr> 2"]
    y1:car:c -> y2
  }
  ```

  Para llegar al 1 hay que tomar el car de `y` y después el car de ese par: `(car (car y))`.
  Para llegar al 2, el cdr del car: `(cdr (car y))`.
- **Las abreviaturas.** `(car (car y))` se abrevia `(caar y)`, y `(cdr (car y))` se abrevia
  `(cdar y)`. Las letras entre la `c` y la `r` dicen qué selectores se aplican, y se leen **de
  derecha a izquierda**, en el orden en que se aplican: `cdar` es primero `car` (la `a` de la
  derecha) y después `cdr`. Las letras quedan en el mismo orden que los nombres en la forma larga:
  `(cdar y)` es `(cdr (car y))`, con la `d` primero y la `a` después.
- **Una lista con una sublista.** `z` es la lista `(a (b c) d)`: tres elementos, y el segundo es
  una lista de dos. Cada par de la lista principal guarda un elemento en su car; el car del segundo
  par señala la sublista, que es otra cadena de pares, debajo.

  ```dot cajas
  digraph {
    { rank=same; p1 p2 p3 }
    { rank=same; q1 q2 }
    p1 [label="<car> a|<cdr> "]
    p2 [label="<car> |<cdr> "]
    p3 [label="<car> d|<cdr> ⏚"]
    q1 [label="<car> b|<cdr> "]
    q2 [label="<car> c|<cdr> ⏚"]
    p1:cdr:c -> p2
    p2:cdr:c -> p3
    p2:car:c -> q1
    q1:cdr:c -> q2
  }
  ```

  Para leer una abreviatura sobre el diagrama, se recorren sus letras de derecha a izquierda: cada
  `d` avanza por la flecha del cdr y cada `a` toma el car del par al que se llegó. `(cadr z)` es el
  car del cdr: un paso por la flecha del cdr hasta el segundo par, y su car, la sublista `(b c)`.
  `(caadr z)` agrega un car más: el primer elemento de la sublista, `b`. `(cdadr z)` toma el cdr de
  la sublista, `(c)`, y `(cadadr z)`, su car, `c`. `(caddr z)` es el tercer elemento, `d`, y
  `(cdddr z)`, lo que queda después de tres cdr: `()`.
- **Hasta cuatro.** R5RS garantiza las abreviaturas con dos, tres y cuatro letras entre la `c` y la
  `r`: veintiocho en total, más `car` y `cdr`. `cadddr` es el cuarto elemento de una lista y
  `cddddr`, lo que queda después de quitar cuatro. No existe `caddddr`: para el quinto elemento se
  escribe `(car (cddddr l))`, o se usa `list-ref`.
- **El error.** `(caar z)` pide el car del car de `z`. El car de `z` es el símbolo `a`, que no es un
  par, y el error es `✗ car: argumento de tipo incorrecto (se esperaba pair): a`.

::: actividad
Antes de pulsar **Ejecutar**, dibujar en un papel el diagrama de cajas y punteros de cada valor, y
escribir lo que va a mostrar el intérprete. Después ejecutar y comparar. ¿Cuántos pares tiene cada
uno? ¿Cuáles son listas?

```scheme
(cons 1 (cons 2 '()))
(cons (cons 1 '()) '())
(list 1 (list 2 3))
(cons '() '())
(cons 1 (cons 2 3))
```

:::

## Conversiones entre tipos

Scheme tiene procedimientos que pasan un dato de un tipo a otro. Todos se llaman
`tipo-de-origen->tipo-de-destino`, con la flecha que anticipaba la sección 1.2.

::: ejemplo 1-3-conversiones Conversiones entre tipos
<small>Fuentes: TYS-2.2.4-ej1, TYS-2.2.4-ej2, TYS-2.2.4-ej3, TYS-2.2.4-ej4, TYS-2.2.4-ej5,
TYS-2.2.4-ej6.</small>
:::

- **Caracteres y números.** Cada carácter tiene un código numérico, y `char->integer` lo devuelve:
  `#\d` es el 100 y `#\D`, el 68. Las mayúsculas tienen códigos menores que las minúsculas, y por
  eso `char<?` las ordena primero (sección 1.2). `integer->char` hace el camino inverso:
  `(integer->char 50) ⇒ #\2`, el carácter del dígito 2, que no es el número 2. Sumar 1 al código de
  `#\a` da el código de la letra siguiente, `#\b`.
- **Cadenas y listas.** `string->list` desarma una cadena en la lista de sus caracteres, y
  `list->string` hace lo inverso. Entre las dos permiten usar con cadenas todo lo que se aplica a las
  listas: `(list->string (cdr (string->list "mate")))` quita la primera letra y vale `"ate"`.
- **Vectores y listas.** `vector->list` y `list->vector` cambian el tipo de la secuencia sin cambiar
  los elementos ni su orden.
- **Números y cadenas.** `number->string` escribe un número como cadena. `string->number` lee una
  cadena como número, y devuelve `#f` si la cadena no es la escritura de un número: así se puede
  preguntar si un texto es un número sin que haya un error. Con un segundo argumento, la base, lee
  en otra base: `"16"` en base 8 es una vez 8 más 6, 14.
- **Símbolos y cadenas.** `symbol->string` devuelve el nombre de un símbolo como cadena, y
  `string->symbol` devuelve el símbolo que tiene ese nombre. Un símbolo armado así es el mismo que
  se escribe con comilla: `(eq? (string->symbol "mate") 'mate) ⇒ #t`. Pasar por cadenas permite
  armar símbolos nuevos, como `yerba-mate`, con `string-append`.

| De | A | Procedimiento | Ejemplo |
|---|---|---|---|
| carácter | entero | `char->integer` | `(char->integer #\A) ⇒ 65` |
| entero | carácter | `integer->char` | `(integer->char 97) ⇒ #\a` |
| cadena | lista | `string->list` | `(string->list "ab") ⇒ (#\a #\b)` |
| lista | cadena | `list->string` | `(list->string (list #\a)) ⇒ "a"` |
| vector | lista | `vector->list` | `(vector->list '#(1 2)) ⇒ (1 2)` |
| lista | vector | `list->vector` | `(list->vector '(1 2)) ⇒ #(1 2)` |
| número | cadena | `number->string` | `(number->string 255 16) ⇒ "ff"` |
| cadena | número | `string->number` | `(string->number "ff" 16) ⇒ 255` |
| símbolo | cadena | `symbol->string` | `(symbol->string 'sol) ⇒ "sol"` |
| cadena | símbolo | `string->symbol` | `(string->symbol "sol") ⇒ sol` |

Para probar una variante: averiguar el código de `#\space` y el de `#\0`; pedir
`(string->number "1e3")` y `(string->number "tres")`.

::: haskell
Haskell separa lo que en Scheme hace el par. Una **tupla** reúne una cantidad fija de valores, de
tipos que pueden ser distintos, y una **lista** reúne cualquier cantidad de valores, todos del mismo
tipo. El constructor de listas es el operador `(:)`, que se lee «cons», y la lista vacía es `[]`.

```haskell
ghci> (1, True)
(1,True)
ghci> fst (1, True)
1
ghci> snd (1, True)
True
ghci> 7 : [9, 4, 10]
[7,9,4,10]
ghci> 7 : 9 : 4 : 10 : []
[7,9,4,10]
ghci> head [7, 9, 4, 10]
7
ghci> tail [7, 9, 4, 10]
[9,4,10]
ghci> "mate" == ['m', 'a', 't', 'e']
True
ghci> [1, 'a']
error: No instance for (Num Char) arising from the literal '1'
```

`fst` y `snd` son el car y el cdr de una tupla de dos; `head` y `tail`, los de una lista. Una cadena
de Haskell es una lista de caracteres, así que no hacen falta `string->list` ni `list->string`. Lo que
Haskell no admite es mezclar: una lista con un número y un carácter no tiene tipo, y se rechaza antes
de ejecutar. Tampoco hay listas impropias, porque el segundo argumento de `(:)` tiene que ser una
lista. OCaml, un dialecto de ML, usa `::` para el cons, `;` para separar los elementos y `List.hd` y
`List.tl` como selectores:

```ocaml
# 7 :: [9; 4; 10];;
- : int list = [7; 9; 4; 10]
# List.tl [7; 9; 4; 10];;
- : int list = [9; 4; 10]
# fst (1, true);;
- : int = 1
```

:::

Ejercicios de esta sección: [Práctica 1.3](./practica-1-3.md) (primero los ★).
