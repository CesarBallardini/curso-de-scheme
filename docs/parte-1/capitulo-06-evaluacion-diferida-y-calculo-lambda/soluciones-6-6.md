---
search: false
---

# Soluciones de la sección 6.6

Soluciones de los ejercicios de la sección «[6.6 Codificar datos](./seccion-6-6.md)» del
[capítulo 6](./index.md): el ★ del texto y los de su [práctica](./practica-6-6.md), en el orden de la
práctica.

## Ejercicio 6-6-01 — Repetidores {#ejercicio-6-6-01}

**Ejemplos primero.** Un numeral se mira aplicándolo a una función que deje rastro. Con la que
agrega `eco` al frente de una lista, a partir de la lista vacía, el rastro es la cantidad de ecos;
con la que suma uno, a partir de 0, es directamente el número:

| Expresión | Valor | Por qué |
|---|---|---|
| `((cero (lambda (l) (cons 'eco l))) '())` | `()` | el cero no aplica la función |
| `((uno (lambda (l) (cons 'eco l))) '())` | `(eco)` | una vez |
| `((dos (lambda (k) (+ k 1))) 0)` | `2` | dos veces, a partir de 0 |
| `(como-natural (sucesor dos))` | `3` | una vez más que `dos` |
| `(como-natural (como-numeral 4))` | `4` | ida y vuelta |

**A. `cero` y `uno`, por el patrón.** `dos` es `(lambda (f) (lambda (x) (f (f x))))`: la `f`
aparece aplicada dos veces. El uno la aplica una vez, `(f x)`, y el cero ninguna: devuelve `x` tal
como llegó. Por eso `((cero car) 'intacto)` da `intacto`, aunque `car` de un símbolo sería un error:
el cero nunca llama a `car`.

**B. `como-natural`, contando.** Un numeral no tiene adentro ningún número: solo sabe repetir. Para
saber cuántas veces repite, se le da la función que suma uno y el punto de partida 0, como en el
ejemplo 6-6-numerales. El cuerpo es una aplicación del numeral, no una recursión: el que repite es
el numeral.

**C. `sucesor`, una vez más.** El diseño en cuatro pasos, con `(sucesor dos)`:

1. **Un ejemplo:** `(sucesor dos)` debe aplicar `f` tres veces: `(f (f (f x)))`.
2. **Su estructura:** el resultado es un numeral, así que tiene la forma
   `(lambda (f) (lambda (x) …))`, como `dos`.
3. **El resultado sobre las partes:** `((n f) x)`, con `n` igual a `dos`, ya es `(f (f x))`: las
   dos veces que aplica el numeral que se recibió.
4. **Cómo se combina:** falta una aplicación de `f`, alrededor: `(f ((n f) x))`.

Un primer intento frecuente aplica `f` al numeral, en lugar de al resultado de repetir:

```scheme sin-ejecutar
(define sucesor
  (lambda (n)
    (lambda (f) (lambda (x) (f (n x))))))   ; (n x) trata a x como la función que se repite
```

`(n x)` le pasa al numeral el punto de partida en el lugar de la función, y devuelve una
función: con la que suma uno da un error, porque no se le puede sumar 1 a una función. El orden de los argumentos de un
numeral importa: primero la función, `(n f)`, y después el punto de partida, `((n f) x)`.

**D. `como-numeral`, por recursión sobre el natural.** Es la plantilla de los naturales de la
sección 2.5: el caso base es 0, que da `cero`, y el caso recursivo arma el numeral de $k - 1$ y le
toma el sucesor. Es el camino inverso de `como-natural`: aquella cuenta las veces que un numeral
repite, y esta arma el numeral que repite $k$ veces.

::: solucion 6-6-01
:::

**Ambigüedades del enunciado.** `dos` está escrito en el bloque, y `uno` también se pide aunque se
podría obtener como `(sucesor cero)`: la fuente, el laboratorio 8 del curso CS2500 de Northeastern,
pide los dos primeros a mano para ver el patrón antes de escribir el sucesor. `como-numeral` de un
número negativo no termina: el enunciado habla de naturales, y las pruebas no lo prueban.

**Lo que Verificar no ve.** Las pruebas aplican los numerales a funciones y comparan los valores
que resultan: un `cero` escrito `(lambda (f) (lambda (x) ((dos (lambda (y) x)) x)))` también las
pasa, porque se comporta igual. Tampoco ven si `como-numeral` usa `sucesor`.

**Otras soluciones.** El sucesor puede aplicar la vez de más al principio, antes de que el numeral
repita: `((n f) (f x))`. Las dos versiones dan el mismo valor con cualquier `f`, porque aplicar `f`
una vez y después $n$ veces es aplicarla $n + 1$ veces, en cualquier orden:

::: solucion 6-6-01 aplica-primero
:::

`como-numeral` también se puede escribir con un acumulador, como las iteraciones de la sección 1.8:
el numeral se arma de abajo hacia arriba, desde el cero, con un sucesor por vuelta.

::: solucion 6-6-01 con-acumulador
:::

Y sin `sucesor`: el numeral de $k$ es una función de `f` y `x` cuyo cuerpo hace la recursión, y
aplica `f` al resultado del numeral de $k - 1$. Cada vez que se usa, recorre de nuevo la recursión
sobre $k$, en lugar de armar el numeral una sola vez.

::: solucion 6-6-01 sin-sucesor
:::

**Referencias.** Como términos, $\mathsf{CERO} = \lambda f.\lambda x.x$ y
$\mathsf{SUCESOR} = \lambda n.\lambda f.\lambda x.(f\;((n\;f)\;x))$, los de la tabla de la
sección, que en el material de la cátedra se llaman igual. Un numeral es `repetida` de la sección
5.8 con el número incorporado: `((dos f) x)` es `((repetida f 2) x)`. El ejercicio 6-6-09
reduce el sucesor como término, y el 6-6-12 escribe el producto, la potencia y el predecesor.

## Ejercicio 6-6-02 — Disyunción e igualdad de booleanos {#ejercicio-6-6-02}

**Ejemplos primero.** Las dos tablas de verdad, con los valores que da `como-booleano`:

| `p` | `q` | `(como-booleano ((o p) q))` | `(como-booleano ((booleanos-iguales? p) q))` |
|---|---|---|---|
| `verdadero` | `verdadero` | `#t` | `#t` |
| `verdadero` | `falso` | `#t` | `#f` |
| `falso` | `verdadero` | `#t` | `#f` |
| `falso` | `falso` | `#f` | `#t` |

**Los casos salen del primer argumento.** Un booleano codificado elige: `((p a) b)` da `a` si `p` es
verdadero y `b` si es falso. Las dos funciones se escriben, entonces, preguntando qué debe dar cada
una en cada caso de `p`, como la conjunción `y` del ejemplo:

1. **Un ejemplo:** `((o falso) verdadero)` debe dar `verdadero`.
2. **Su estructura:** el resultado es `((p …) …)`: el primer hueco es lo que se da si `p` es
   verdadero, y el segundo, si es falso.
3. **Cada caso:** si `p` es verdadero, la disyunción es verdadera sin mirar `q`; si es falso, vale
   lo que valga `q`.
4. **Cómo se combina:** `((p verdadero) q)`.

Un primer intento frecuente pone los huecos al revés, `((p q) verdadero)`:

```scheme sin-ejecutar
(define o
  (lambda (p) (lambda (q) ((p q) verdadero))))   ; si p es falso, da verdadero
```

Con `p` falso da `verdadero`, sea cual sea `q`, y la prueba «falso o falso» falla. Esa función
tampoco es inútil: su tabla es la de la **implicación**, «si `p`, entonces `q`», que solo es falsa
cuando `p` es verdadero y `q` falso.

La igualdad sigue el mismo plan. Si `p` es verdadero, `p` y `q` son iguales cuando `q` es verdadero:
el resultado es `q` mismo. Si `p` es falso, son iguales cuando `q` es falso: el resultado es
`(no q)`. Queda `((p q) (no q))`.

::: solucion 6-6-02
:::

**La primera tabla.** La reducción de $((\mathsf{O}\;\mathsf{FALSO})\;\mathsf{VERDADERO})$, con los
nombres en lugar de los términos para que se lea:

$$
\begin{aligned}
((\mathsf{O}\;\mathsf{FALSO})\;\mathsf{VERDADERO})
&\to_\beta (\lambda q.((\mathsf{FALSO}\;\mathsf{VERDADERO})\;q)\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\mathsf{FALSO}\;\mathsf{VERDADERO})\;\mathsf{VERDADERO}) \\
&\to_\beta (\lambda y.y\;\;\mathsf{VERDADERO}) \\
&\to_\beta \mathsf{VERDADERO}
\end{aligned}
$$

Es la prueba que pide MacLennan para su disyunción: reducir «falso o verdadero» y llegar a
verdadero. En el primer paso el término entero no es un redex, porque su operador es una aplicación;
el redex es ese operador, $(\mathsf{O}\;\mathsf{FALSO})$.

**Las demás propiedades, con una variable.** Una reducción con una variable cubre todos los casos de
una vez, como la de $((\mathsf{Y}\;\mathsf{FALSO})\;q)$ en la sección. Con la disyunción, la
verdadera absorbe a cualquier $q$:

$$
\begin{aligned}
((\mathsf{O}\;\mathsf{VERDADERO})\;q)
&\to_\beta (\lambda q.((\mathsf{VERDADERO}\;\mathsf{VERDADERO})\;q)\;\;q) \\
&\to_\beta ((\mathsf{VERDADERO}\;\mathsf{VERDADERO})\;q) \\
&\to_\beta (\lambda y.\mathsf{VERDADERO}\;\;q) \\
&\to_\beta \mathsf{VERDADERO}
\end{aligned}
$$

No todas las propiedades salen así. La variable tiene que estar en un lugar que el booleano conocido
descarte. Con la variable adelante, la reducción se detiene:

$$
((\mathsf{Y}\;x)\;\mathsf{FALSO}) \twoheadrightarrow ((x\;\mathsf{FALSO})\;\mathsf{FALSO})
$$

y $((x\;\mathsf{FALSO})\;\mathsf{FALSO})$ está en forma normal: nadie sabe qué hace $x$ con sus
argumentos. La propiedad $x \wedge \mathsf{falso} = \mathsf{falso}$ vale para todo **booleano**
$x$, y no para cualquier término: se demuestra **por casos**, como la ley del `if` de la sección
2.7. Si $x$ es $\mathsf{VERDADERO}$, elige el primer $\mathsf{FALSO}$; si es $\mathsf{FALSO}$, el
segundo. En los dos casos queda $\mathsf{FALSO}$.

La doble negación también va por casos. Con una variable, $(\mathsf{NO}\;(\mathsf{NO}\;p))$ se
detiene en $((((p\;\mathsf{FALSO})\;\mathsf{VERDADERO})\;\mathsf{FALSO})\;\mathsf{VERDADERO})$, y con
cada booleano:

$$
\begin{aligned}
(\mathsf{NO}\;(\mathsf{NO}\;\mathsf{VERDADERO}))
&\twoheadrightarrow (\mathsf{NO}\;\mathsf{FALSO}) \twoheadrightarrow \mathsf{VERDADERO} \\
(\mathsf{NO}\;(\mathsf{NO}\;\mathsf{FALSO}))
&\twoheadrightarrow (\mathsf{NO}\;\mathsf{VERDADERO}) \twoheadrightarrow \mathsf{FALSO}
\end{aligned}
$$

La ley de De Morgan, $((\mathsf{O}\;p)\;q) = (\mathsf{NO}\;((\mathsf{Y}\;(\mathsf{NO}\;p))\;(\mathsf{NO}\;q)))$,
pide los casos de $p$:

- si $p$ es $\mathsf{VERDADERO}$, el lado izquierdo da $\mathsf{VERDADERO}$ (la reducción de arriba);
  a la derecha, $(\mathsf{NO}\;\mathsf{VERDADERO})$ da $\mathsf{FALSO}$, la conjunción da
  $\mathsf{FALSO}$ sin mirar el segundo, y su negación, $\mathsf{VERDADERO}$;
- si $p$ es $\mathsf{FALSO}$, el lado izquierdo da $q$; a la derecha, $(\mathsf{NO}\;\mathsf{FALSO})$
  da $\mathsf{VERDADERO}$, la conjunción da $(\mathsf{NO}\;q)$, y queda
  $(\mathsf{NO}\;(\mathsf{NO}\;q))$, que es $q$ por la doble negación, si $q$ es un booleano.

**La segunda y la tercera tabla.** Una fila de la segunda no depende de cómo se escribió
$\mathsf{IGUALES}$: cualquier igualdad correcta reduce $((\mathsf{IGUALES}\;\mathsf{VERDADERO})\;\mathsf{FALSO})$
a $\mathsf{FALSO}$. En la tercera, cada término es una expresión con booleanos sin variables, y su
forma normal es $\mathsf{VERDADERO}$ o $\mathsf{FALSO}$: la tabla compara esas formas normales.

**Ambigüedades del enunciado.** El nombre: la fuente lo llama *equal*, y aquí se nombra por el valor
que da, una respuesta a «¿son booleanos iguales?», con el `?` de las preguntas aunque devuelva un
booleano codificado y no uno de Scheme. En Scheme, `o` calcula sus dos argumentos antes de elegir
(orden aplicativo, sección 6.1); en el cálculo, en orden normal, $q$ ni se mira cuando $p$ es
verdadero. Con booleanos que ya son valores no cambia nada.

**Lo que Verificar no ve.** Las pruebas recorren las cuatro combinaciones de cada tabla y miran que el
resultado sea un booleano que elige: probar las dos funciones con todos sus argumentos posibles
alcanza para saber que son las pedidas, porque hay solo dos booleanos. La tercera tabla compara
formas normales: un término que escribe $\mathsf{VERDADERO}$ directamente también da ✓, aunque no
use $\mathsf{NO}$ ni $\mathsf{Y}$.

**Otras soluciones.** La disyunción por la ley de De Morgan, y la igualdad con la ecuación que
MacLennan da en su contrato de los booleanos, «los dos verdaderos o los dos falsos»:

::: solucion 6-6-02 de-morgan
:::

Si `p` es verdadero, el resultado de la disyunción es `verdadero`, y `verdadero` es `p` mismo: `p`
puede elegirse a sí mismo. La igualdad, con los papeles de `p` y `q` cambiados:

::: solucion 6-6-02 elige-p
:::

**Referencias.** Los ejercicios 8.11 a 8.13 de MacLennan piden la disyunción, la igualdad y las
propiedades de su contrato de los booleanos; los ejercicios del capítulo 3 de Michaelson agregan la
implicación (el intento fallido de arriba) y la equivalencia, que es la igualdad, y De Morgan y la
triple negación, que salen de la doble.

## Ejercicio 6-6-03 — La derecha de un par {#ejercicio-6-6-03}

**La primera tabla.** La segunda ley se demuestra como la primera, con $\mathsf{FALSO}$ en lugar de
$\mathsf{VERDADERO}$. Con los nombres en lugar de los términos:

$$
\begin{aligned}
(\mathsf{DERECHA}\;((\mathsf{PAR}\;m)\;n))
&\to_\beta (((\mathsf{PAR}\;m)\;n)\;\;\mathsf{FALSO}) \\
&\to_\beta ((\lambda b.\lambda s.((s\;m)\;b)\;\;n)\;\;\mathsf{FALSO}) \\
&\to_\beta (\lambda s.((s\;m)\;n)\;\;\mathsf{FALSO}) \\
&\to_\beta ((\mathsf{FALSO}\;m)\;n) \\
&\to_\beta (\lambda y.y\;\;n) \\
&\to_\beta n
\end{aligned}
$$

En el primer paso, el par entra sin reducir en lugar de $p$: el orden normal reduce primero el redex
de más afuera, y el de más afuera es el término entero. Ninguna sustitución renombra nada: $b$, $s$
e $y$ no aparecen en $m$ ni en $n$. Con $m$ y $n$ variables, la reducción vale para cualquier par
de términos: es la ley, y no un ejemplo.

**La segunda tabla.** Las dos maneras de escribir una función de un par dan lo mismo con cualquier
par. La que pasa un selector se reduce, con un par $((\mathsf{PAR}\;M)\;N)$ cualquiera, así:

$$
\begin{aligned}
(\lambda p.(p\;\lambda a.\lambda b.E)\;\;((\mathsf{PAR}\;M)\;N))
&\to_\beta (((\mathsf{PAR}\;M)\;N)\;\;\lambda a.\lambda b.E) \\
&\twoheadrightarrow ((\lambda a.\lambda b.E\;\;M)\;N) \\
&\twoheadrightarrow [N/b][M/a]E
\end{aligned}
$$

La que usa los selectores tiene $(\mathsf{IZQUIERDA}\;p)$ en lugar de $a$ y $(\mathsf{DERECHA}\;p)$ en
lugar de $b$; aplicada al mismo par, cada uno se reduce a $M$ y a $N$ por las dos leyes. Las dos
llegan a $E$ con $M$ y $N$ en lugar de las componentes: coinciden **en los pares**. Con tres
componentes pasa lo mismo, un nivel más adentro: `total-con-selectores` busca el precio con
`(izquierda (derecha t))`, y `total-con-un-selector` nombra `resto` a la derecha y le pasa otro
selector. Son las dos definiciones de una función de tres argumentos sin currificar que MacLennan
compara: una toma cada componente con una cadena de selectores, y la otra desarma el par anidado
de a un nivel.

La sexta fila arma el par a mano, sin `par`: cualquier función que le aplique el selector a dos
componentes se comporta como un par. La última muestra el límite: con un dato que no tiene la forma
pedida, `((par 3) 4)`, las dos fallan, porque las leyes solo hablan de pares.

**`pares-iguales?`, ejemplos primero.** Con `numeros-iguales?` en los dos lugares:

| `p` | `q` | Resultado | Por qué |
|---|---|---|---|
| `((par 1) 2)` | `((par 1) 2)` | `#t` | las dos componentes son iguales |
| `((par 1) 2)` | `((par 1) 3)` | `#f` | las derechas son distintas |
| `((par 1) 2)` | `((par 2) 1)` | `#f` | las mismas componentes, en otro lugar |

**Por qué recibe las igualdades.** Un primer intento compara los pares directamente:

```scheme sin-ejecutar
(define pares-iguales?
  (lambda (igual-izquierda)
    (lambda (igual-derecha)
      (lambda (p)
        (lambda (q) (if (equal? p q) verdadero falso))))))   ; compara procedimientos
```

Un par codificado es un procedimiento, y cada aplicación de `par` arma una clausura nueva. Comparar
dos procedimientos no dice si se comportan igual: con `((par 1) 2)` y otro `((par 1) 2)`, el informe
R5RS no dice qué da `equal?`, y una respuesta `#t` tampoco serviría con dos pares armados de otra
manera, como el de la sexta fila de la segunda tabla. En el cálculo lambda tampoco hay manera de
preguntar si dos funciones son iguales. Por eso la fuente supone que se tienen las igualdades de las
componentes, y el par se compara componente por componente. El diseño:

1. **Un ejemplo:** `((par 1) 2)` y `((par 1) 2)` deben dar `verdadero`.
2. **Su estructura:** un par se desarma con `izquierda` y `derecha`.
3. **Cada parte:** `((igual-izquierda (izquierda p)) (izquierda q))` compara las izquierdas, y lo mismo
   con las derechas; las dos dan booleanos codificados.
4. **Cómo se combina:** los pares son iguales si las dos comparaciones dan verdadero: la conjunción
   `y` de la sección.

::: solucion 6-6-03
:::

**El orden de los argumentos.** Las igualdades van primero a propósito: `((pares-iguales? igual)
igual)` ya es una igualdad de pares, currificada, que se puede pasar como igualdad de una componente.
Así se comparan pares de pares, como en la prueba con `((par 1) ((par 2) 3))`, sin escribir nada más.

**Lo que Verificar no ve.** Las pruebas convierten el resultado con `como-booleano` y miran que elija.
No miran cómo se combinan las comparaciones: una solución que las convierte a booleanos de Scheme y
usa `if` también pasa, aunque se aleja de la idea de la sección, donde todo es función.

**Otras soluciones.** La igualdad de las izquierdas es un booleano, y elige: si es verdadera, el
resultado es la igualdad de las derechas, y si no, `falso`. Es la conjunción escrita en el lugar:

::: solucion 6-6-03 la-izquierda-elige
:::

Sin `izquierda` ni `derecha`: cada par recibe un selector que nombra sus componentes, como
`diferencia-con-un-selector` de la segunda tabla.

::: solucion 6-6-03 con-selectores
:::

**Referencias.** Los ejercicios 8.14, 8.15 y 8.19 de MacLennan piden la segunda ley, la igualdad de
pares a partir de las de sus componentes y la equivalencia de las dos definiciones de una función
sin currificar. Las leyes son las de la sección 2.7 con otros nombres, y la función de un par que
recibe un selector ya apareció en la segunda tabla del ejercicio 6-5-04. El ejercicio 6-6-06 vuelve
sobre el contrato del par entero.

## Ejercicio 6-6-04 — Los naturales de MacLennan {#ejercicio-6-6-04}

**Las tablas primero.** Para la primera tabla, cada nombre se reemplaza por su término y se
reducen los redex que quedan, hasta que no haya ninguno. $\mathsf{CERO}$ es
$((\mathsf{PAR}\;\mathsf{VERDADERO})\;\mathsf{VERDADERO})$: dos pasos β ponen
$\mathsf{VERDADERO}$ en lugar de $a$ y de $b$ en $\lambda a.\lambda b.\lambda s.((s\;a)\;b)$, y
queda $\lambda s.((s\;\mathsf{VERDADERO})\;\mathsf{VERDADERO})$, una abstracción cuyo cuerpo ya no
tiene redex. Las operaciones son abstracciones cuyo cuerpo tiene un redex: en
$\lambda n.(\mathsf{IZQUIERDA}\;n)$, el cuerpo $(\lambda p.(p\;\mathsf{VERDADERO})\;\;n)$ da
$(n\;\mathsf{VERDADERO})$. La forma normal de $\mathsf{CERO?}$ le pasa al natural el selector de la
izquierda, y la de $\mathsf{PREDECESOR}$, el de la derecha.

La segunda tabla aplica las operaciones. En orden normal, el redex de más afuera a la izquierda en
cada paso:

$$
\begin{aligned}
(\mathsf{CERO?}\;\mathsf{CERO})
&\to_\beta (\mathsf{IZQUIERDA}\;\mathsf{CERO}) \\
&\to_\beta (\mathsf{CERO}\;\mathsf{VERDADERO})
  = (((\mathsf{PAR}\;\mathsf{VERDADERO})\;\mathsf{VERDADERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\lambda b.\lambda s.((s\;\mathsf{VERDADERO})\;b)\;\;\mathsf{VERDADERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta (\lambda s.((s\;\mathsf{VERDADERO})\;\mathsf{VERDADERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\mathsf{VERDADERO}\;\mathsf{VERDADERO})\;\mathsf{VERDADERO}) \\
&\twoheadrightarrow \mathsf{VERDADERO}
\end{aligned}
$$

$$
\begin{aligned}
(\mathsf{CERO?}\;\mathsf{UNO})
&\to_\beta (\mathsf{IZQUIERDA}\;\mathsf{UNO}) \\
&\to_\beta (\mathsf{UNO}\;\mathsf{VERDADERO})
  = ((\mathsf{SUCESOR}\;\mathsf{CERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta (((\mathsf{PAR}\;\mathsf{FALSO})\;\mathsf{CERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\lambda b.\lambda s.((s\;\mathsf{FALSO})\;b)\;\;\mathsf{CERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta (\lambda s.((s\;\mathsf{FALSO})\;\mathsf{CERO})\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\mathsf{VERDADERO}\;\mathsf{FALSO})\;\mathsf{CERO}) \\
&\twoheadrightarrow \mathsf{FALSO}
\end{aligned}
$$

El último renglón son los dos pasos con que $\mathsf{VERDADERO}$ elige, de la sección. En la
segunda reducción, el $\mathsf{CERO}$ de la derecha nunca se reduce: el orden normal lo descarta tal
como está escrito. $(\mathsf{PREDECESOR}\;\mathsf{DOS})$ hace lo mismo con $\mathsf{FALSO}$ y da el
$\mathsf{UNO}$: tomar el predecesor es elegir una componente, sin ninguna cuenta. Con los
numerales de Church, en cambio, el predecesor era difícil.

::: solucion 6-6-04
:::

**Ejemplos primero.** Con los naturales escritos con `natural-codificado` y leídos con
`como-natural`:

| Llamada | Valor |
|---|---|
| `(como-natural (suma (natural-codificado 3) (natural-codificado 2)))` | `5` |
| `(como-natural (suma (natural-codificado 4) (natural-codificado 0)))` | `4` |
| `(como-natural (suma (natural-codificado 0) (natural-codificado 4)))` | `4` |

**Los casos.** Un natural de MacLennan es el cero o el sucesor de otro, y `cero?` dice cuál. La
recursión es sobre el segundo argumento, `n`, en cuatro pasos:

1. **Un ejemplo.** Tres más dos es cinco.
2. **Su estructura.** Dos no es el cero: es el sucesor de uno, `(predecesor n)`.
3. **El resultado sobre la parte.** Tres más uno es cuatro: `(suma m (predecesor n))`.
4. **Cómo combinar.** Cinco es el sucesor de cuatro: `(sucesor (suma m (predecesor n)))`.

El caso base es la otra variante: si `n` es el cero, la suma es `m`. Es la suma del ejercicio
4-1-42, escrita ahora con un `si` codificado en lugar de `if`.

**Una versión intermedia que falla.** La traducción directa pone las dos ramas como argumentos de
`si`:

```scheme sin-ejecutar
(define (suma m n)
  (((si (cero? n))
    m)
   (sucesor (suma m (predecesor n)))))
```

No termina nunca, con ningún argumento. `si` es una función, y Scheme calcula sus argumentos antes
de llamarla (sección 6.1): la rama del sucesor se calcula también cuando `n` es el cero, y esa rama
llama otra vez a `suma`. Además, el predecesor del cero no es un natural: es la derecha del par del
cero, `verdadero`, y la recursión sigue con datos que no son naturales, sin llegar a ningún caso
base.

**La solución.** Cada rama va adentro de una `lambda` sin parámetros, que no calcula nada hasta que
se la llama. `si` elige una de las dos `lambda`, y el par de paréntesis de afuera llama solo a la
elegida. Es la misma demora del ejemplo 6-6-booleanos y de la sección 6.5, que imitaba el orden
normal.

**Sumar tres y dos.** Con $\mathsf{s}$ por `sucesor`, la recursión deja un sucesor pendiente por
cada unidad de `n`. Es la cuenta que pide el ejercicio 8.31 de MacLennan:

$$
\begin{aligned}
\mathit{suma}(3, 2) &= \mathsf{s}(\mathit{suma}(3, 1)) \\
&= \mathsf{s}(\mathsf{s}(\mathit{suma}(3, 0))) \\
&= \mathsf{s}(\mathsf{s}(3)) = 5
\end{aligned}
$$

**La promesa de la sección 4.1.** El ejercicio 4-1-42 escribió los naturales como listas: el dos es
`(() ())`, una lista vacía por unidad. Su solución anunciaba que la sección 6.6 volvería a los
naturales sin números, con el cero, el sucesor y el predecesor escritos solo con `lambda`. Son
estos. La interfaz es la misma; cambia de qué está hecho un natural:

| Operación | Naturales como listas (4-1-42) | Naturales de MacLennan |
|---|---|---|
| el cero | `'()` | `((par verdadero) verdadero)` |
| ¿es el cero? | `(null? n)` | `(izquierda n)`, un booleano codificado |
| el sucesor | `(cons '() n)` | `((par falso) n)` |
| el predecesor | `(cdr n)` | `(derecha n)` |

`suma` usa solo la interfaz, y por eso se escribe igual en las dos representaciones: solo cambia
`if` por `si`, porque `cero?` devuelve ahora un booleano codificado. El dos de MacLennan también
tiene una unidad por sucesor, un par con `falso` por cada una, y el cero en el fondo, como la lista
vacía al final de `(() ())`.

**Otras soluciones.** `si` solo le pasa las dos ramas a la condición. El booleano que da
`(cero? n)` ya elige, y se puede aplicar directamente a las ramas:

::: solucion 6-6-04 sin-si
:::

En lugar de dejar un sucesor pendiente por cada unidad, se puede pasar una unidad de `n` a `m` en
cada llamada: tres más dos es cuatro más uno, que es cinco más cero. La llamada recursiva queda en
posición de cola, como en la sección 3.7, y como en la alternativa de 4-1-42:

::: solucion 6-6-04 pasando-unidades
:::

**Ambigüedades del enunciado.** La derecha del cero no importa: MacLennan pone `verdadero`, y podría
ser cualquier valor. El predecesor del cero, entonces, no es un natural, y `suma` no lo pide nunca:
solo llama a `predecesor` en la rama del sucesor, que se calcula cuando `n` no es el cero.

**Lo que Verificar no ve.** Las pruebas comparan números de Scheme, y no miran cómo se eligió: una
`suma` escrita con `if` y `como-booleano` pasa, aunque mezcle la codificación con los booleanos de
Scheme. Las tablas comparan los términos salvo el nombre de las variables ligadas:
`'(λ m (m (λ a (λ b a))))` vale por la forma normal de $\mathsf{CERO?}$.

**Referencias.** MacLennan arma estos naturales en la sección 8.13 como un tipo con dos variantes,
el cero y el sucesor de un natural, con la suma directa de su sección 8.10: la izquierda del par es
la etiqueta y la derecha el valor. La suma recursiva es la suya. Que la suma sea conmutativa se
demuestra por inducción en el ejercicio 6-8-35. Aquí `suma` se llama a sí misma por su nombre, y el
cálculo lambda no tiene nombres: la sección 6.7 muestra cómo se escribe sin ellos. El ejercicio
6-6-10 sigue con la resta, el producto y las comparaciones.

## Ejercicio 6-6-05 — Comparar sin condicionales {#ejercicio-6-6-05}

**Ejemplos primero.** Con `natural-codificado` para escribir los naturales y `como-booleano` para
leer la respuesta (se abrevia `(natural-codificado 5)` como 5):

| Llamada | Valor |
|---|---|
| `(distinto? 3 3)`, `(distinto? 2 5)` | `#f`, `#t` |
| `(mayor? 5 2)`, `(mayor? 4 4)` | `#t`, `#f` |
| `(menor-o-igual? 4 4)`, `(menor-o-igual? 5 2)` | `#t`, `#f` |
| `(mayor-o-igual? 0 0)`, `(mayor-o-igual? 2 5)` | `#t`, `#f` |

**Cada comparación, en palabras.** Sin condicionales ni recursión, cada una se escribe como una
frase sobre las dos que ya están:

- $m \neq n$ es «no $m = n$»: `(no (igual? m n))`;
- $m > n$ es $n < m$: `(menor? n m)`, con los argumentos al revés;
- $m \le n$ es «$m < n$ o $m = n$»: `((o (menor? m n)) (igual? m n))`, con la `o` currificada;
- $m \ge n$ es «no $m < n$»: `(no (menor? m n))`, porque entre dos naturales siempre uno de los dos
  es menor que el otro, o son iguales.

Todo el trabajo lo hacen `igual?` y `menor?`, que sí son recursivas; las cuatro nuevas solo
combinan sus respuestas con los conectivos, que son booleanos codificados como ellas.

::: solucion 6-6-05
:::

**Una versión intermedia que falla.** Escribir $m \ge n$ como «$m > n$ o $m = n$», con la `or` de
Scheme:

```scheme sin-ejecutar
(define (mayor-o-igual? m n)
  (or (mayor? m n) (igual? m n)))
```

`mayor?` devuelve un procedimiento, `verdadero` o `falso`, y para `or` todo procedimiento es
verdadero, porque en Scheme solo `#f` es falso. `or` devuelve siempre la respuesta de `mayor?`, sin
mirar `igual?`: `(mayor-o-igual? 5 2)` y `(mayor-o-igual? 2 5)` dan bien por casualidad, pero
`(mayor-o-igual? 4 4)` da `falso`. Con datos codificados, los conectivos también tienen que ser los
codificados.

**Otras soluciones.** Sin `igual?`, alcanza con `menor?`, `no` y `o`: dos naturales son distintos
si uno es menor que el otro, y $m \le n$ es que $n$ no sea menor que $m$.

::: solucion 6-6-05 solo-con-menor
:::

También se puede escribir cada comparación con las anteriores: `menor-o-igual?` es «no mayor», y
`mayor-o-igual?` es `menor-o-igual?` con los argumentos al revés.

::: solucion 6-6-05 unas-con-otras
:::

**Lo que Verificar no ve.** El enunciado prohíbe `si`, `if` y la recursión, y Verificar no mira el
código: una versión que recorre los naturales con `si`, como `menor?`, pasa las mismas pruebas. Lo
que pide el ejercicio es ver que, con una comparación y la igualdad, las demás salen de la lógica,
sin volver a recorrer los números.

**Referencias.** Es el ejercicio 8.46 de MacLennan, que pide las cuatro relaciones con las funciones
sobre naturales ya definidas, sin condicionales ni recursión. La `o` es la del ejercicio 6-6-02, e
`igual?` y `menor?`, las del ejercicio 6-6-10.

## Ejercicio 6-6-06 — Operadores sobre tuplas {#ejercicio-6-6-06}

**Cómo se decide cada ecuación.** Como en el ejercicio 6-5-05: se reduce cada lado hasta su forma
normal. Si las dos formas normales son el mismo término, salvo el nombre de las variables ligadas,
la ecuación se cumple; si son distintas, no, porque por el teorema de Church-Rosser dos términos
convertibles se reducen a uno común, y una forma normal solo se reduce a sí misma.

**Las dos primeras leyes se cumplen siempre.** Con $m$ y $n$ variables, las reducciones de la
sección y del ejercicio 6-6-03 valen para cualquier par de términos. La quinta fila lo lleva al
extremo: $\Omega$ no tiene forma normal, y aun así
$(\mathsf{IZQUIERDA}\;((\mathsf{PAR}\;m)\;\Omega)) = m$, porque en orden normal el selector descarta
$\Omega$ sin reducirlo nunca. En Scheme, con orden aplicativo, una segunda componente que no termina
no deja que el par llegue a armarse (sección 6.1): la ecuación vale en el cálculo, no en
cualquier estrategia.

**La ley del rearmado, con cuidado.** Con $p$ una variable, el lado izquierdo se reduce así:

$$
\begin{aligned}
((\mathsf{PAR}\;(\mathsf{IZQUIERDA}\;p))\;(\mathsf{DERECHA}\;p))
&\twoheadrightarrow \lambda s.((s\;(\mathsf{IZQUIERDA}\;p))\;(\mathsf{DERECHA}\;p)) \\
&\twoheadrightarrow \lambda s.((s\;(p\;\mathsf{VERDADERO}))\;(p\;\mathsf{FALSO}))
\end{aligned}
$$

y ahí se detiene: nadie sabe qué hace $p$ con un selector. Es una forma normal distinta de $p$, así
que la ecuación **no** vale para cualquier término. Tampoco vale para términos concretos que no son
pares: con $p = \mathsf{VERDADERO}$, el lado izquierdo llega a
$\lambda s.((s\;\lambda y.\mathsf{VERDADERO})\;\lambda y.\mathsf{FALSO})$, que no es
$\mathsf{VERDADERO}$. Pero si $p$ es un par, $((\mathsf{PAR}\;m)\;n)$, las dos primeras leyes
convierten el lado izquierdo en $((\mathsf{PAR}\;m)\;n)$, que es $p$, y la ecuación vale.

No es una falla de la codificación. La ley de la sección 2.7 ya decía «si `p` es un par»: con `'()`,
`(cons (car '()) (cdr '()))` es un error. El contrato de MacLennan habla de los valores del tipo
producto, y en el cálculo sin tipos «ser un par» quiere decir ser convertible a
$((\mathsf{PAR}\;M)\;N)$ para algunos $M$ y $N$. Para esos términos, la ley del rearmado vale; para
los demás, el contrato no promete nada.

**Las otras filas.** $(\mathsf{IZQUIERDA}\;p) = (p\;\mathsf{VERDADERO})$ es un paso β, para cualquier
$p$: $\mathsf{IZQUIERDA}$ no pregunta si recibió un par. El par no es conmutativo: con $m$ y $n$
variables distintas, $\lambda s.((s\;m)\;n)$ y $\lambda s.((s\;n)\;m)$ son formas normales
distintas. Y los pares anidados se recorren con las leyes, una vez por nivel.

**El código, ejemplos primero.**

| Expresión | Valor |
|---|---|
| `(como-booleano (y-de-un-par ((par verdadero) falso)))` | `#f` |
| `(como-booleano (o-de-un-par ((par verdadero) falso)))` | `#t` |
| `(como-booleano (y-de-una-terna ((par verdadero) ((par verdadero) verdadero))))` | `#t` |

**Una función de un par.** MacLennan escribe $\lambda(x, y).E$ para la función que recibe un par y
llama $x$ e $y$ a sus componentes, y la define como abreviatura de
$\lambda p.((\lambda x.\lambda y.E\;\;(\mathsf{IZQUIERDA}\;p))\;(\mathsf{DERECHA}\;p))$. Con
$E = ((\mathsf{Y}\;x)\;y)$, la conjunción de un par es la conjunción currificada aplicada a las dos
componentes, una por vez. Un primer intento frecuente vuelve a escribir la currificada:

```scheme sin-ejecutar
(define y-de-un-par
  (lambda (a) (lambda (b) ((y a) b))))   ; espera dos argumentos, de a uno
```

Aplicada a un par, `(y-de-un-par ((par verdadero) falso))` devuelve la `lambda` de `b`, que espera
el segundo booleano: no es un booleano codificado, y `como-booleano` le pasa `#t` como si lo fuera.
La conjunción termina aplicando ese `#t` como selector del par, y da un error.
La función pedida recibe **un** argumento, el par, y le saca las dos componentes.

**La terna, por partes.** `((par a) ((par b) c))` es un par cuya derecha es otro par. La conjunción
de los tres es la de `a` con la conjunción de `b` y `c`, y esa última es `y-de-un-par` de la
derecha. No hace falta escribir `(izquierda (derecha t))`: la función de dos ya sabe desarmar el
par de adentro.

::: solucion 6-6-06
:::

**Lo que Verificar no ve.** Las pruebas pasan pares armados con `par`, y uno armado a mano, y
convierten el resultado con `como-booleano`. No miran si el código usa los conectivos currificados o
una conversión a booleanos de Scheme con `if`. La tabla no se ejecuta: cada respuesta se justifica
con una reducción en el papel.

**Otras soluciones.** El par le aplica el selector a sus dos componentes, y el conectivo currificado
es un selector: `(p y)` da `((y a) b)`. Sacar las componentes no hace falta, como en la segunda tabla
del ejercicio 6-6-03:

::: solucion 6-6-06 pasando-el-conectivo
:::

La versión sin currificar de cualquier función currificada de dos argumentos se puede escribir una
vez. `descurrificada` recibe la currificada y devuelve la que recibe el par; con ella, cada conectivo
es una línea. Es la idea de `descurrificar` del ejercicio 5-3-04, con el par codificado en lugar de
una `lambda` de dos parámetros:

::: solucion 6-6-06 descurrificando
:::

**Referencias.** El ejercicio 8.16 de MacLennan pide demostrar que su par cumple el contrato del
producto, y el 8.17, completar los booleanos con los operadores sin currificar; la igualdad y la
desigualdad de su contrato salen igual, con `(descurrificada booleanos-iguales?)`. La convertibilidad
y el teorema de Church-Rosser son los de la sección 6.5.

## Ejercicio 6-6-07 — Un par que responde mensajes {#ejercicio-6-6-07}

**Llamadas concretas.** Con `(define dos-letras (par-por-mensajes 'a (par-por-mensajes 'b '())))`:

| Expresión | Valor |
|---|---|
| `(dos-letras 'primero)` | `a` |
| `(dos-letras 'resto)` | un procedimiento: el par de `b` y `()` |
| `((dos-letras 'resto) 'primero)` | `b` |
| `(dos-letras 'segundo)` | `b`, lo mismo que la fila anterior |
| `(dos-letras 'ultimo)` | `mensaje-desconocido` |

**A. El mensaje `segundo`.** La tabla lo dice: el segundo es lo que responde el resto cuando se le
pide su primero. Adentro de la `lambda` del mensaje, el resto está a mano, es `y`, así que la
cláusula nueva del `case` le manda a `y` el mensaje `primero`: `((segundo) (y 'primero))`. El par
no sabe cómo está hecho su resto: solo sabe que responde mensajes. Es la misma idea que en
`(cadr l)`, que es `(car (cdr l))`.

**B. De una lista de Scheme a pares por mensajes.** Es una recursión sobre la lista, como las de la
sección 1.8, en cuatro pasos:

1. un ejemplo: `(lista-por-mensajes '(7 8 9))` tiene que responder como
   `(par-por-mensajes 7 (par-por-mensajes 8 (par-por-mensajes 9 '())))`;
2. su estructura: el primero, `7`, y el resto, `(8 9)`;
3. el resultado sobre el resto: `(lista-por-mensajes '(8 9))` da los dos pares de adentro;
4. cómo se combina: `par-por-mensajes` junta el `7` con eso.

La lista vacía queda como está, `()`: es lo que tiene el último par como resto.

::: solucion 6-6-07
:::

**Una ambigüedad.** ¿Qué hace `segundo` en un par cuyo resto es `()`? La fuente pide no ocuparse de
ese caso, y la solución no lo hace: `(y 'primero)` aplica `()` como si fuera un procedimiento, y da
un error. Verificar lo comprueba con una prueba que espera un error. Otra decisión posible es
responder un símbolo, como `mensaje-desconocido`, preguntando antes con `procedure?`.

**Comparar con las secuencias por mensajes.** El ejemplo
[5-7-secuencias-por-mensajes](../capitulo-05-funciones-de-orden-superior/seccion-5-7.md) usa la
misma técnica para una secuencia de enteros consecutivos, guardada solo por sus extremos: la
secuencia responde `primero`, `resto`, `vacia?` y `largo`, y su `resto` **calcula** una secuencia
nueva. Aquí el resto está guardado, ya hecho. En los dos casos, quien usa el dato no ve cómo está
hecho por dentro, y en los dos se puede escribir una interfaz, un procedimiento por mensaje, para
no escribir los símbolos.

**Y los pares de la sección 6.6.** El par de la sección le pasa a un **selector**, una función, sus
dos componentes, y el selector elige; el par por mensajes recibe un **símbolo** y elige él. En el
cálculo lambda no hay símbolos ni `case`: por eso el par del cálculo recibe una función. Las dos
maneras son la idea de la sección 2.7: un dato es lo que responde.

**Lo que Verificar no ve.** Las pruebas preguntan qué responde cada par; no miran si `segundo` se
escribió con `case`, con `cond` o pidiéndole el resto al propio par.

**Otras soluciones.** La forma de la fuente, con `cond` y `eq?`:

::: solucion 6-6-07 con-cond
:::

Con `letrec`, el par tiene un nombre adentro de sí mismo, y el mensaje `segundo` se arma con los
otros dos: el par se pide su propio resto, y le pide al resto su primero. Así se podrían agregar
todas las combinaciones, como `tercero`, sin repetir código:

::: solucion 6-6-07 preguntandose-a-si-mismo
:::

**Referencias.** La fuente es un problema de examen final del curso CS61A de Berkeley, que construye
el par con `make-pair`, los mensajes `car` y `cdr`, y pide agregar `cadr`. Los nombres del curso
nombran el valor que responde cada mensaje.

## Ejercicio 6-6-08 — Listas codificadas {#ejercicio-6-6-08}

**Llamadas concretas.** Lo que tiene que dar cada operación, visto con `como-lista` y
`como-booleano`:

| Expresión | Valor |
|---|---|
| `(como-lista lista-vacia)` | `()` |
| `(como-booleano (vacia? lista-vacia))` | `#t` |
| `(como-lista ((con-primero 'a) lista-vacia))` | `(a)` |
| `(primero ((con-primero 'a) ((con-primero 'b) lista-vacia)))` | `a` |
| `(como-lista (resto ((con-primero 'a) ((con-primero 'b) lista-vacia))))` | `(b)` |

**Los dos casos, de la forma del dato.** Una lista es vacía o no vacía, y la etiqueta, a la
izquierda del par, dice cuál. La lista vacía no tiene nada que guardar: es la etiqueta `verdadero`
con cualquier cosa a la derecha. La no vacía guarda dos cosas, su primero y su resto, y como un par
tiene lugar para una sola a la derecha, se las junta en otro par. Una lista de dos elementos es, por
eso, un par de pares de pares:

```scheme sin-ejecutar
((con-primero 'a) ((con-primero 'b) lista-vacia))
; es el par de falso y del par de a y
;           el par de falso y del par de b y
;                      el par de verdadero y verdadero
```

**Cada operación es un selector, o dos.** Con ese dibujo, cada operación se lee:

1. `vacia?` es la etiqueta: `(izquierda l)`;
2. `con-primero` arma la etiqueta `falso` y, a la derecha, el par de `x` y `l`;
3. `primero` va a la derecha, al par de adentro, y toma su izquierda;
4. `resto` va a la derecha y toma la derecha.

Una versión intermedia que falla: escribir `primero` como `(izquierda l)` da la etiqueta, `falso`,
en lugar del elemento. Verificar lo muestra: el primero de `((con-primero 'a) …)` da un
procedimiento, y no `a`.

::: solucion 6-6-08
:::

**Lo que la reducción demuestra.** Las pruebas de Scheme miran listas
concretas; con los términos se demuestran las propiedades para **cualquier** elemento $x$ y
cualquier lista $l$. Basta con las dos leyes del par, $(\mathsf{IZQUIERDA}\;((\mathsf{PAR}\;M)\;N))
\twoheadrightarrow M$ (sección 6.6) y $(\mathsf{DERECHA}\;((\mathsf{PAR}\;M)\;N))
\twoheadrightarrow N$ (ejercicio 6-6-03):

$$
\begin{aligned}
(\mathsf{PRIMERO}\;((\mathsf{CON\text{-}PRIMERO}\;x)\;l))
&\twoheadrightarrow (\mathsf{IZQUIERDA}\;(\mathsf{DERECHA}\;((\mathsf{PAR}\;\mathsf{FALSO})\;((\mathsf{PAR}\;x)\;l)))) \\
&\twoheadrightarrow (\mathsf{IZQUIERDA}\;((\mathsf{PAR}\;x)\;l)) \\
&\twoheadrightarrow x
\end{aligned}
$$

Del mismo modo, $(\mathsf{RESTO}\;((\mathsf{CON\text{-}PRIMERO}\;x)\;l)) \twoheadrightarrow l$,
$(\mathsf{VACIA?}\;((\mathsf{CON\text{-}PRIMERO}\;x)\;l)) \twoheadrightarrow \mathsf{FALSO}$ y
$(\mathsf{VACIA?}\;\mathsf{VACIA}) \twoheadrightarrow \mathsf{VERDADERO}$. Son las ecuaciones del
contrato de las listas, como las de la sección 2.7 para `cons`, `car` y `cdr`. Lo que el contrato
no dice es qué dan $\mathsf{PRIMERO}$ y $\mathsf{RESTO}$ de la lista vacía: la codificación da
$\lambda y.\mathsf{VERDADERO}$ y $\lambda y.\mathsf{FALSO}$, términos sin sentido como elemento o
como lista, en lugar de un error.

**El contrato de la suma.** Una suma de dos variantes tiene cuatro operaciones: armar
cada variante, preguntar cuál es y sacar el valor. MacLennan las escribe con el par:
$\mathsf{PRIMERA} = \lambda x.((\mathsf{PAR}\;\mathsf{VERDADERO})\;x)$,
$\mathsf{SEGUNDA} = \lambda y.((\mathsf{PAR}\;\mathsf{FALSO})\;y)$, la pregunta es
$\mathsf{IZQUIERDA}$ y el valor, $\mathsf{DERECHA}$. Las leyes del par dan las del contrato:
$(\mathsf{IZQUIERDA}\;(\mathsf{PRIMERA}\;x)) \twoheadrightarrow \mathsf{VERDADERO}$,
$(\mathsf{IZQUIERDA}\;(\mathsf{SEGUNDA}\;y)) \twoheadrightarrow \mathsf{FALSO}$, y
$\mathsf{DERECHA}$ devuelve $x$ o $y$. La lista es la suma de «nada» y «un par»: la alternativa
`con-sumas` la escribe así.

**La tabla de términos.** Cada fila se reduce en un papel, con las leyes del par a mano. La forma
normal de $\langle a\rangle$ es larga, pero tiene la forma del dibujo de arriba: la etiqueta
$\lambda x.\lambda y.y$ a la izquierda, y a la derecha el par de $a$ y de $\mathsf{VACIA}$. Cada
$\lambda s$ liga su propia $s$: que se repita el nombre no importa.

**La igualdad de listas.** MacLennan da la igualdad de los pares, pero no la de las
listas, y pregunta por qué. Comparar dos listas pide comparar los primeros y después, **otra vez**,
los restos, tantas veces como elementos haya: una función recursiva. Los términos del cálculo
lambda no tienen nombre con el que llamarse a sí mismos. La sección 6.7 lo resuelve con el combinador
Y, y el ejercicio 6-7-05 escribe esta igualdad.

**Lo que Verificar no ve.** Las pruebas miran las listas a través de `como-lista`, `primero` y
`como-booleano`, así que no ven qué hay a la derecha de la etiqueta de la lista vacía, ni si las
`lambda` tienen un solo parámetro. La tabla compara los términos salvo el nombre de las variables
ligadas.

**Otras soluciones.** Con la suma de MacLennan escrita primero, y las listas encima, solo con sus
cuatro operaciones:

::: solucion 6-6-08 con-sumas
:::

Sin etiqueta: una lista no vacía es directamente el par de su primero y su resto, y la vacía es una
función que responde `verdadero` a cualquier selector. `vacia?` le pasa a la lista un selector que
responde `falso`: un par se lo aplica a sus dos componentes y da `falso`; la vacía no lo usa, y da
`verdadero`. Es la codificación que usan muchos textos de cálculo lambda:

::: solucion 6-6-08 sin-etiqueta
:::

**Referencias.** Las listas son la sección 8.10 de MacLennan, que las arma como suma de «nada» y «un
par». *Types and Programming Languages*, de Pierce, propone otra codificación, por su plegado (la
lista es la función que la recorre, como `plegar-derecha` de la sección 5.6). El capítulo 9 usa
listas de Scheme para los términos: las codificadas son para entender, no para programar.

## Ejercicio 6-6-09 — Sumar numerales reduciendo {#ejercicio-6-6-09}

**Primera tabla: términos que valen lo pedido.** Basta escribir la aplicación, con los términos
enteros en lugar de los nombres: el DOS como $(\mathsf{SUCESOR}\;\mathsf{UNO})$, el TRES como
$((\mathsf{SUMA}\;\mathsf{UNO})\;\mathsf{DOS})$ y el CERO como
$((\mathsf{SUMA}\;\mathsf{CERO})\;\mathsf{CERO})$. La tabla compara las formas normales, así que
también vale $((\mathsf{SUMA}\;\mathsf{DOS})\;\mathsf{UNO})$, o el UNO escrito con otras variables,
$\lambda g.\lambda y.(g\;y)$.

**Segunda tabla: un paso por fila.** El orden normal reduce siempre el redex de más afuera a la
izquierda, el de la λ más a la izquierda en el texto. Con $\mathsf{UNO} = \lambda f.\lambda x.(f\;x)$:

$$
\begin{aligned}
((\mathsf{SUMA}\;\mathsf{UNO})\;\mathsf{UNO})
&\to_\beta (\lambda n.\lambda f.\lambda x.((\mathsf{UNO}\;f)\;((n\;f)\;x))\;\;\mathsf{UNO}) && \text{1: } \mathsf{UNO} \text{ en lugar de } m \\
&\to_\beta \lambda f.\lambda x.((\mathsf{UNO}\;f)\;((\mathsf{UNO}\;f)\;x)) && \text{2: } \mathsf{UNO} \text{ en lugar de } n \\
&\to_\beta \lambda f.\lambda x.(\lambda x.(f\;x)\;\;((\mathsf{UNO}\;f)\;x)) && \text{3: el primer } (\mathsf{UNO}\;f) \\
&\to_\beta \lambda f.\lambda x.(f\;((\mathsf{UNO}\;f)\;x)) && \text{4: el argumento entra sin calcular} \\
&\to_\beta \lambda f.\lambda x.(f\;(\lambda x.(f\;x)\;\;x)) && \text{5: el otro } (\mathsf{UNO}\;f) \\
&\to_\beta \lambda f.\lambda x.(f\;(f\;x)) && \text{6: la forma normal, el } \mathsf{DOS}
\end{aligned}
$$

En el primer paso, el término entero no es un redex, porque su operador,
$(\mathsf{SUMA}\;\mathsf{UNO})$, es una aplicación: el de más afuera es ese operador. En el tercero
pasa lo mismo con el cuerpo, $((\mathsf{UNO}\;f)\;((\mathsf{UNO}\;f)\;x))$, y el redex es su
operador. En el cuarto, el orden normal pone el argumento $((\mathsf{UNO}\;f)\;x)$ en el cuerpo
sin reducirlo antes, como en la sección 6.5. Ninguna sustitución renombra nada. En los dos primeros pasos entra
$\mathsf{UNO}$, que no tiene variables libres; en el tercero y el quinto entra la variable $f$,
que la $\lambda x$ del cuerpo no captura; y en el cuarto entra un término con $x$ libre, pero en un
cuerpo, $(f\;x)$, que no tiene ninguna λ.

**Tercera tabla: formas normales.** Cada suma se resuelve como la del texto: con $f$ y $x$, el
segundo numeral repite primero y el primero sigue desde ahí. $(\mathsf{CERO}\;f)$ es la
identidad, $\lambda x.x$: no agrega nada. Por eso $((\mathsf{SUMA}\;\mathsf{CERO})\;\mathsf{DOS})$
da $\mathsf{DOS}$ y $((\mathsf{SUMA}\;\mathsf{UNO})\;\mathsf{CERO})$ da $\mathsf{UNO}$. La última
fila tiene un solo argumento: la forma normal de $(\mathsf{SUMA}\;\mathsf{UNO})$ es

$$
(\mathsf{SUMA}\;\mathsf{UNO}) \to_\beta \lambda n.\lambda f.\lambda x.((\mathsf{UNO}\;f)\;((n\;f)\;x))
\twoheadrightarrow \lambda n.\lambda f.\lambda x.(f\;((n\;f)\;x)),
$$

que es $\mathsf{SUCESOR}$: sumar uno es tomar el sucesor.

::: solucion 6-6-09
:::

**Lo que Verificar no ve.** La primera tabla compara formas normales: no ve si la respuesta usa
$\mathsf{SUCESOR}$ o $\mathsf{SUMA}$, y el numeral escrito directamente también da ✓. Las otras dos
comparan el término exacto, salvo el nombre de las variables ligadas: un paso de más o de menos da
✗.

**Referencias.** La suma es la de la tabla de la sección y la del material de la cátedra. El
texto de Barendregt y Barendsen define la iteración $F^n(M)$ y, con ella, la suma, el producto y la
potencia de Rosser (sus puntos 2.14 y 2.15); el 6-6-12 escribe el producto y la potencia en Scheme. El reductor
del capítulo 9 hace estas reducciones solo, con la lista de los redex y un paso β por vez.

## Ejercicio 6-6-10 — Resta, producto, igualdad y menor {#ejercicio-6-6-10}

**Ejemplos primero.** Con `natural-codificado` para escribir los naturales y `como-natural` o
`como-booleano` para leer el resultado (se abrevia `(natural-codificado 5)` como 5):

| Llamada | Valor |
|---|---|
| `(resta 5 2)` | `3` |
| `(resta 2 5)` | `0`, truncada |
| `(producto 3 2)` | `6` |
| `(producto 5 0)` | `0` |
| `(igual? 3 3)`, `(igual? 0 2)` | `#t`, `#f` |
| `(menor? 2 5)`, `(menor? 4 4)` | `#t`, `#f` |

**La resta.** Quitarle $n$ a $m$ es quitarle una unidad a cada uno, $n$ veces: cinco menos dos es
cuatro menos uno, que es tres menos cero. Los casos salen de los dos naturales:

1. si $n$ es el cero, no hay nada que quitar: el resultado es $m$;
2. si $m$ es el cero y $n$ no, la resta no es un natural, y se trunca: el resultado es el cero;
3. si ninguno es el cero, $m - n = (m - 1) - (n - 1)$.

El orden de las preguntas importa poco aquí: con los dos en cero, los dos primeros casos dan el
cero. Cada `si` lleva sus ramas demoradas, también el de adentro, cuya rama recursiva no tiene que
calcularse cuando `m` es el cero.

**Una versión intermedia que falla.** Sin el segundo caso, la resta parece funcionar:

```scheme sin-ejecutar
(define (resta m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (resta (predecesor m) (predecesor n))))))
```

Da 3 para cinco menos dos, pero con dos menos cinco termina pidiendo el predecesor del cero, que es
la derecha de su par, `verdadero`: no es un natural. La recursión sigue sobre ese valor, y lo que
devuelve tampoco es un natural; `como-natural`, al leerlo, termina con un error. Un dato codificado
no avisa cuando se lo usa mal: con los naturales hechos de listas del ejercicio 4-1-42, el predecesor
del cero, `(cdr '())`, daría un error en ese mismo lugar, y aquí se sigue calculando con un valor
que no es un natural.

**El producto.** Multiplicar es sumar repetido: $m \times 0 = 0$ y
$m \times n = m + m \times (n - 1)$. El caso base es el cero, como pide MacLennan: con el uno como
caso base, `(producto 5 0)` no tendría respuesta. Tres por dos se despliega así:

$$
\begin{aligned}
\mathit{producto}(3, 2) &= 3 + \mathit{producto}(3, 1) \\
&= 3 + (3 + \mathit{producto}(3, 0)) \\
&= 3 + (3 + 0) = 6
\end{aligned}
$$

**La igualdad.** La pista de MacLennan: tomar el predecesor de los dos hasta que uno llegue al cero.
Si `m` es el cero, son iguales si `n` también lo es, y la respuesta es `(cero? n)`, un booleano
codificado que no hace falta armar. Si `m` no es el cero pero `n` sí, son distintos. Si ninguno lo
es, son iguales si sus predecesores lo son.

**Menor que.** Mismo recorrido, otra respuesta en los bordes. Si `n` es el cero, nadie es menor que
él: `falso`. Si `n` no es el cero pero `m` sí, `m` es menor: `verdadero`. Aquí el orden de las
preguntas sí importa. Preguntando primero por `m`:

```scheme sin-ejecutar
(define (menor? m n)
  ((((si (cero? m))
     (lambda () verdadero))
    (lambda ()
      ((((si (cero? n))
         (lambda () falso))
        (lambda () (menor? (predecesor m) (predecesor n)))))))))
```

`(menor? 0 0)` da `verdadero`, y también `(menor? 4 4)`, que llega a `(menor? 0 0)`: la versión
calcula «menor o igual». Las pruebas con números iguales la descubren.

::: solucion 6-6-10
:::

**Ambigüedades del enunciado.** MacLennan pide la resta sin decir qué hacer cuando $n > m$. Entre
los naturales no hay respuesta, y hay tres salidas: dar un error, dejar el resultado sin definir, o
truncar en cero. El enunciado elige truncar, como la resta acotada de la aritmética de Peano
(en inglés, *monus*), porque así la resta da siempre un natural y sirve para comparar, como en la primera de las
otras soluciones. El precio: `(resta 2 5)` y `(resta 3 3)` dan lo mismo.

**Otras soluciones.** MacLennan pregunta si hay una igualdad «más simple» que la de los predecesores.
Con la resta truncada, $m = n$ si las dos restas, $m - n$ y $n - m$, dan cero, y $m < n$ si
$n - m$ no da cero. `igual?` y `menor?` quedan sin recursión propia: la hace `resta`.

::: solucion 6-6-10 con-la-resta
:::

La resta también se puede escribir con la recursión de la suma: $m - n$ es el predecesor de
$m - (n - 1)$, con un predecesor que deja el cero en el cero. Ese `si` no necesita ramas demoradas:
las dos se calculan, pero ninguna llama a `resta`, y calcular el predecesor del cero no hace daño
si después se lo descarta.

::: solucion 6-6-10 con-predecesor-truncado
:::

**Lo que Verificar no ve.** Las pruebas comparan números y booleanos de Scheme: no miran si las
elecciones se hicieron con `si` o con `if` y `como-booleano`, ni si `igual?` es recursiva o usa la
resta.

**Referencias.** Son los ejercicios 8.34, 8.36, 8.39 y 8.40 de MacLennan. Las propiedades que él
pide demostrar sobre estas definiciones se demuestran por inducción en la sección 6.8: las de la
resta y de `menor?`, como $m - m = 0$, en el ejercicio 6-8-36, y las del producto en el 6-8-45. El ejercicio 6-6-05 arma las
demás comparaciones con `menor?` e `igual?`, sin recursión, y el 6-6-11 usa la resta y `menor?` para
dividir.

## Ejercicio 6-6-11 — Cociente y resto {#ejercicio-6-6-11}

**Ejemplos primero.** Dividir es restar el divisor mientras se pueda, y contar cuántas veces se
restó. El par se lee con un selector que convierte las dos componentes: `((cociente-y-resto m n)
(lambda (q) (lambda (r) (list (como-natural q) (como-natural r)))))`. Abreviando
`(natural-codificado 9)` como 9:

| Llamada | Valor leído |
|---|---|
| `(cociente-y-resto 9 2)` | `(4 1)` |
| `(cociente-y-resto 2 5)` | `(0 2)` |
| `(cociente-y-resto 8 8)` | `(1 0)` |
| `(cociente 9 4)` | `2` |
| `(resto-de-division 9 4)` | `1` |

**Los casos.** La recursión no sigue la forma del natural, cero o sucesor, sino la de la cuenta:

1. **Un ejemplo.** Nueve entre dos da cociente 4 y resto 1.
2. **Su estructura.** Nueve no es menor que dos: se le puede quitar un dos, y queda siete.
3. **El resultado sobre la parte.** Siete entre dos da cociente 3 y resto 1.
4. **Cómo combinar.** El cociente de nueve es uno más, 4, y el resto es el mismo, 1.

El caso base es $m < n$: no se puede quitar ningún $n$, el cociente es cero y todo $m$ es resto.
Nueve entre dos baja así: $9 \to 7 \to 5 \to 3 \to 1$, y $1 < 2$ da $(0, 1)$; al volver, cada
paso suma uno al cociente: $(1, 1)$, $(2, 1)$, $(3, 1)$, $(4, 1)$.

**Una versión intermedia que falla.** El cociente y el resto del paso anterior se sacan del mismo
par, y la primera idea es pedirlo dos veces:

```scheme sin-ejecutar
(define (cociente-y-resto m n)
  ((((si (menor? m n))
     (lambda () ((par cero) m)))
    (lambda ()
      ((par (sucesor (izquierda (cociente-y-resto (resta m n) n))))
       (derecha (cociente-y-resto (resta m n) n)))))))
```

Da el resultado correcto, pero cada llamada hace dos llamadas, cada una de esas dos más, y así:
con un cociente $q$ hay $2^q$ divisiones, en lugar de $q$. Con nueve entre uno son más de mil
llamadas en lugar de diez, cada una con su resta y su comparación. Un `let` guarda el par
del paso anterior y lo usa dos veces.

::: solucion 6-6-11
:::

**`cociente` y `resto-de-division`.** Cada uno toma una componente del par: la izquierda y la
derecha. El trabajo se hace una sola vez, en `cociente-y-resto`; pedir los dos por separado divide
dos veces, y por eso conviene la función que devuelve el par cuando se necesitan los dos.

**La tabla.** La división es más complicada que la suma, la resta y el producto por tres razones,
todas a la vista en el código: la llamada recursiva no recibe el predecesor de un argumento, sino
$m - n$; el caso base es una comparación, $m < n$, y no la pregunta por el cero; y con el divisor
cero la recursión no termina, porque $m - 0$ es $m$ y ningún natural es menor que cero. Por eso el
enunciado pide un divisor distinto de cero, y las pruebas no prueban la división entre cero: no da
un error, no termina. Que termina con cualquier otro divisor se ve en que $m$ baja en cada vuelta y
no puede bajar para siempre.

**Ambigüedades del enunciado.** El nombre `resto` ya lo usa el ejercicio 6-6-08 para el resto de una
lista codificada. Cada bloque es independiente, así que no chocarían, pero el curso prefiere
`resto-de-division` para que el nombre diga de qué es el resto.

**Otras soluciones.** La definición de MacLennan tiene un caso más, para el divisor uno, que da
$(m, 0)$ sin restar $m$ veces. No hace falta: con $n = 1$, el caso general llega al mismo par.

::: solucion 6-6-11 como-maclennan
:::

En lugar de esperar la vuelta de la recursión para sumar uno al cociente, se lo cuenta mientras se
resta, con un `let` con nombre: `q` empieza en cero y gana uno por cada `n` que se le quita a `r`.
La llamada queda en posición de cola, como en la sección 3.7.

::: solucion 6-6-11 con-acumulador
:::

**Lo que Verificar no ve.** Las pruebas leen el par con un selector propio, así que pasa cualquier
par hecho con `par`; no miran si las elecciones se hicieron con `si` o con `if`, ni si el par del
paso anterior se calcula una vez o dos, mientras termine a tiempo.

**Referencias.** Son los ejercicios 8.43, 8.45 y 8.38 de MacLennan. La propiedad que él pide
demostrar, que el dividendo es el divisor por el cociente más el resto, es el ejercicio 6-8-36, por
inducción. Con números de Scheme, la misma división de naturales la dan `quotient` y
`remainder`.

## Ejercicio 6-6-12 — Aritmética de Church {#ejercicio-6-6-12}

**Ejemplos primero.** Cada operación devuelve un numeral, y un numeral se mira contándolo con
`como-natural`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(como-natural ((producto dos) tres))` | `6` | dos veces «repetir tres veces» |
| `(como-natural ((producto tres) cero))` | `0` | repetir cero veces, tres veces |
| `(como-natural ((potencia dos) tres))` | `8` | $2^3$ |
| `(como-natural ((potencia tres) cero))` | `1` | $3^0$ |
| `(como-natural (predecesor tres))` | `2` | uno menos |
| `(como-natural (predecesor cero))` | `0` | no hay natural anterior al cero |
| `(como-natural ((resta (como-numeral 7)) tres))` | `4` | $7 - 3$ |
| `(como-natural ((resta tres) (como-numeral 7)))` | `0` | la resta se corta en cero |

Ninguna de las cuatro es recursiva: como en `suma`, el que repite es el numeral.

**A. El producto, repetir una repetición.** El diseño en cuatro pasos, con `((producto dos) tres)`:

1. **Un ejemplo:** el resultado tiene que aplicar `f` seis veces.
2. **Su estructura:** es un numeral, así que recibe `f`; `(tres f)` es la función que aplica `f`
   tres veces.
3. **El resultado sobre las partes:** `dos` aplicado a cualquier función la repite dos veces.
4. **Cómo se combina:** `(dos (tres f))` repite dos veces «aplicar `f` tres veces»: seis.

En general, `(m (n f))`: $m$ veces $n$ veces. La suma necesitaba `x` para encadenar dos
repeticiones, `((m f) ((n f) x))`; el producto no, porque `(m (n f))` ya es una función de `x`.

Un primer intento frecuente le pasa al numeral el otro numeral entero, en lugar de la función
repetida:

```scheme sin-ejecutar
(define producto
  (lambda (m)
    (lambda (n) (m n))))   ; ((producto dos) tres) da 9, no 6
```

`(dos tres)` no multiplica: repite dos veces la operación «repetir tres veces», y una repetición de
repeticiones aplica `f` $3 \cdot 3$ veces. Ese intento falla como producto, pero es la potencia.

**B. La potencia, un numeral aplicado a otro.** Es la respuesta a la pregunta del texto de la
sección. `(dos tres)` es `tres` compuesto consigo mismo: aplicado a `f`, `(tres (tres f))` repite
tres veces lo que repite `f` tres veces, $3^2 = 9$. Con `(tres dos)`, la composición tiene tres
`dos`, y $2^3 = 8$. En general, `(n m)` compone `m` consigo mismo $n$ veces, y repetir $m$ veces,
$n$ veces seguidas, es repetir $m^n$ veces: la base es el argumento, y el exponente es el numeral
que se aplica. Por eso `potencia` recibe `m` y `n` y da `(n m)`, al revés del orden de lectura.

Con exponente cero, `(cero m)` no aplica `m` ninguna vez y devuelve la identidad,
`(lambda (x) x)`. No es el término del uno, pero se comporta como el uno: aplicada a `f`, da `f`,
que aplica `f` una vez; `como-natural` cuenta 1.

::: solucion 6-6-12
:::

**C. El predecesor, contando de nuevo.** Un numeral sabe repetir hacia adelante, pero no sabe
deshacer una aplicación de `f`: de `(f (f (f x)))` no se puede quitar una `f`. La idea es contar de
nuevo desde cero, recordando siempre el número anterior. Se repite $n$ veces un paso sobre un par
(anterior, actual) que empieza en (0, 0):

| Vueltas | Par | Izquierda |
|---|---|---|
| 0 | (0, 0) | 0 |
| 1 | (0, 1) | 0 |
| 2 | (1, 2) | 1 |
| 3 | (2, 3) | 2 |

Cada paso corre el actual a la izquierda y le suma uno: de $(a, k)$ pasa a $(k, k + 1)$. Después
de $n$ vueltas, la derecha es $n$ y la izquierda es $n - 1$, salvo con cero vueltas, en que la
izquierda es el 0 del comienzo. Por eso el predecesor de `cero` es `cero` sin un caso aparte.

Una primera versión que parece más directa pasa por los números de Scheme:

```scheme sin-ejecutar
(define predecesor
  (lambda (n) (como-numeral (- (como-natural n) 1))))   ; no termina con cero
```

Con `tres` da el dos, pero con `cero` pide el numeral de $-1$, y `como-numeral` resta uno sin
llegar nunca a 0. Además, en el cálculo lambda no hay números de Scheme: el enunciado pide no usar
las conversiones porque el predecesor tiene que salir de los numerales solos.

**La resta.** Restar $n$ es tomar el predecesor $n$ veces, y un numeral repite: `((n predecesor) m)`.
Como el predecesor de cero es cero, la resta se corta en cero. Es lenta: cada predecesor cuenta de
nuevo desde cero, así que $m - n$ hace del orden de $m \cdot n$ pasos (sección 3.10).

**La tabla.** El SEIS es $((\mathsf{PRODUCTO}\;\mathsf{DOS})\;\mathsf{TRES})$, con
$\mathsf{PRODUCTO} = \lambda m.\lambda n.\lambda f.(m\;(n\;f))$:

$$
\begin{aligned}
((\mathsf{PRODUCTO}\;\mathsf{DOS})\;\mathsf{TRES})
&\to_\beta (\lambda n.\lambda f.(\mathsf{DOS}\;(n\;f))\;\;\mathsf{TRES}) \\
&\to_\beta \lambda f.(\mathsf{DOS}\;(\mathsf{TRES}\;f)) \\
&\to_\beta \lambda f.\lambda x.((\mathsf{TRES}\;f)\;((\mathsf{TRES}\;f)\;x)) \\
&\twoheadrightarrow \lambda f.\lambda x.(f\;(f\;(f\;(f\;(f\;(f\;x))))))
\end{aligned}
$$

El NUEVE es $(\mathsf{DOS}\;\mathsf{TRES})$. Su primer paso pone $\mathsf{TRES}$ en lugar de $f$, y
el segundo pone $(\mathsf{TRES}\;x)$, que tiene la $x$ libre, en lugar de la $f$ del otro
$\mathsf{TRES}$, que tiene una $\lambda x$ adentro: la regla 6 de la sustitución la renombra antes,
para no capturar la $x$ que entra. La forma normal es
el numeral del nueve escrito con otras variables, $\lambda x.\lambda z.(x\;(x\;\cdots(x\;z)))$, que
la tabla acepta porque compara salvo el nombre de las ligadas. El DOS es el predecesor de la
cátedra aplicado al TRES, el de la alternativa `catedra` de abajo; su reducción en orden normal
tarda once pasos.

**Ambigüedades del enunciado.** El orden de los argumentos de `potencia` es base y después
exponente, como en la lectura de $m^n$, aunque el cuerpo los use al revés. $0^0$ da 1, porque
`(cero cero)` es la identidad, la misma convención que `expt` de Scheme. La resta de un número
mayor da cero, porque los numerales no tienen negativos (el ejercicio 6-6-15 arma enteros con
signo, con los naturales de MacLennan).

**Lo que Verificar no ve.** Las pruebas cuentan los resultados con `como-natural`, y en dos los
aplican a la función que agrega `eco`: no ven si las funciones usan `como-natural` o
`como-numeral`, que el enunciado excluye. Una `potencia` que pase por los números de Scheme también
pasa. En la tabla, el numeral escrito directamente también da ✓, porque se comparan las formas
normales.

**Otras soluciones.** El predecesor de la cátedra no usa pares. Con
$G = \lambda g.\lambda h.(h\;(g\;f))$, que envuelve un resultado, el numeral repite $G$ a partir de
$\lambda u.x$, una envoltura que ignora lo que recibe. Reduciendo por partes, con el $\mathsf{DOS}$:

$$
\begin{aligned}
(G\;\lambda u.x) &\twoheadrightarrow \lambda h.(h\;(\lambda u.x\;\;f)) \to_\beta \lambda h.(h\;x) \\
(G\;\lambda h.(h\;x)) &\twoheadrightarrow \lambda h.(h\;(\lambda h.(h\;x)\;\;f)) \to_\beta \lambda h.(h\;(f\;x)) \\
(\lambda h.(h\;(f\;x))\;\;\lambda u.u) &\to_\beta (\lambda u.u\;\;(f\;x)) \to_\beta (f\;x)
\end{aligned}
$$

La primera vuelta pierde una aplicación de $f$, porque $\lambda u.x$ descarta la $f$ que recibe;
las demás la aplican, y la identidad del final saca el resultado de la envoltura. Con $n$ vueltas
quedan $n - 1$ aplicaciones de $f$, y con cero vueltas, $(\lambda u.x\;\;\lambda u.u)$ da $x$: el
cero.

::: solucion 6-6-12 catedra
:::

El producto y la potencia también se pueden escribir repitiendo la operación anterior, como en los
ejercicios 1-8-05 y 1-8-09, que multiplicaban con sumas y elevaban con productos: el producto suma
$m$, $n$ veces, a partir de cero, y la potencia multiplica por $m$, $n$ veces, a partir de uno. Es
la definición de *Types and Programming Languages* de Pierce.

::: solucion 6-6-12 repitiendo
:::

**Referencias.** El producto y la potencia son los términos de Rosser que cita el ejercicio 6-6-09.
Un numeral aplicado a otro da términos cortísimos con formas normales larguísimas:
$(((\mathsf{DOS}\;\mathsf{DOS})\;\mathsf{DOS})\;\mathsf{DOS})$ tiene una forma normal con
$2^{16} = 65\,536$ aplicaciones de $f$. El ejercicio 6-6-10 escribe la resta y el producto con los naturales de
MacLennan, donde el predecesor es un paso y las operaciones son recursivas; la sección 6.7 da la
recursión sin nombres que esas definiciones necesitan como términos.

## Ejercicio 6-6-13 — Un tipo de tres variantes {#ejercicio-6-6-13}

**Llamadas concretas.** El árbol del libro de MacLennan, con una variante de cada clase:

```scheme sin-ejecutar
(define arbol
  ((crea-binario ((crea-unario 5) (crea-hoja 3)))
   ((crea-binario (crea-hoja 0)) (crea-hoja 1))))
```

| Expresión | Valor |
|---|---|
| `(como-arbol arbol)` | `(binario (unario 5 (hoja 3)) (binario (hoja 0) (hoja 1)))` |
| `(como-booleano (binario? arbol))` | `#t` |
| `(como-arbol (rama-izquierda-de arbol))` | `(unario 5 (hoja 3))` |
| `(etiqueta-de (rama-izquierda-de arbol))` | `5` |
| `(suma-de-hojas arbol)` | `4`: las hojas son 3, 0 y 1; la etiqueta 5 no cuenta |

**La forma del dato.** Tres variantes no caben en una etiqueta booleana, que distingue dos. Se usan
dos sumas, una adentro de la otra: la de afuera dice «hoja o nodo», y la de adentro, solo en los
nodos, «unario o binario». Dibujadas como pares:

| Variante | Codificación |
|---|---|
| hoja de $n$ | (verdadero, $n$) |
| unario de $e$ y $h$ | (falso, (verdadero, ($e$, $h$))) |
| binario de $i$ y $d$ | (falso, (falso, ($i$, $d$))) |

**A y C. Constructores y selectores.** Los constructores arman esos pares. Los selectores los
desarman siguiendo el dibujo: en un nodo, dos veces `derecha` llevan al par de adentro, y ahí la
izquierda es la etiqueta o la rama izquierda, y la derecha, el hijo o la rama derecha. Por eso
`etiqueta-de` y `rama-izquierda-de` tienen el mismo cuerpo, y también `hijo-de` y
`rama-derecha-de`: solo cambia qué variante esperan.

**B. Las preguntas.** `hoja?` es la etiqueta de afuera. `unario?` tiene dos casos: si el árbol es
una hoja, la respuesta es falso; si no, es la etiqueta de adentro. La versión que parece natural
falla:

```scheme sin-ejecutar
(define unario?
  (lambda (a) ((y (no (hoja? a))) (izquierda (derecha a)))))

(unario? (crea-hoja 2))   ; ⇒ error
```

Con una hoja, `(derecha a)` es el número 2, e `(izquierda 2)` aplica 2 a `verdadero`: un error.
`y` no se salva de calcularlo, porque Scheme calcula sus dos argumentos antes de llamar. La
solución es la del ejemplo de los booleanos: la segunda rama va dentro de una `lambda` sin
parámetros, y solo se la llama si el árbol no es una hoja. `binario?` es igual, con `no` delante de
la etiqueta de adentro.

**D. La suma de las hojas.** Es una recursión sobre el árbol, como las de la sección 4.2, con un
caso por variante:

1. un ejemplo: la suma de `arbol` es 4;
2. su estructura: es un binario con las ramas `(unario 5 (hoja 3))` y `(binario (hoja 0) (hoja 1))`;
3. el resultado sobre las partes: 3 y 1;
4. cómo se combina: un binario suma las de sus dos ramas; un unario da la de su hijo, sin la
   etiqueta; una hoja da su número.

Tres casos piden dos `si`, uno adentro de la rama demorada del otro.

::: solucion 6-6-13
:::

**Los términos.** MacLennan pide escribir algunas expresiones de este tipo como términos
del cálculo lambda, sin codificar los números. Con la codificación de la solución:

$$
\begin{aligned}
\mathsf{HOJA}\;2 &= ((\mathsf{PAR}\;\mathsf{VERDADERO})\;2)
  \twoheadrightarrow \lambda s.((s\;\mathsf{VERDADERO})\;2) \\
\mathsf{UNARIO?} &= \lambda a.(((\mathsf{IZQUIERDA}\;a)\;\mathsf{FALSO})\;(\mathsf{IZQUIERDA}\;(\mathsf{DERECHA}\;a))) \\
\mathsf{BINARIO?} &= \lambda a.(((\mathsf{IZQUIERDA}\;a)\;\mathsf{FALSO})\;(\mathsf{NO}\;(\mathsf{IZQUIERDA}\;(\mathsf{DERECHA}\;a)))) \\
\mathsf{HIJO} &= \lambda a.(\mathsf{DERECHA}\;(\mathsf{DERECHA}\;(\mathsf{DERECHA}\;a)))
\end{aligned}
$$

En el cálculo, con orden normal, $\mathsf{UNARIO?}$ no necesita demorar nada: si $a$ es una hoja,
$\mathsf{FALSO}$ descarta la segunda rama sin reducirla. La demora es el precio del orden
aplicativo de Scheme. El nodo unario de MacLennan con etiqueta 5 y la hoja 3 es
$((\mathsf{PAR}\;\mathsf{FALSO})\;((\mathsf{PAR}\;\mathsf{VERDADERO})\;((\mathsf{PAR}\;5)\;(\mathsf{HOJA}\;3))))$.

**Una ambigüedad.** El enunciado propone una codificación, pero hay otras: tres etiquetas numéricas,
o dos etiquetas en todos los árboles, como la primera alternativa. Las pruebas solo miran el árbol a
través de las operaciones, así que cualquiera que las cumpla vale.

**Lo que Verificar no ve.** No ve si `suma-de-hojas` usa `si` con ramas demoradas, como pide el
enunciado, o un `cond` de Scheme, como la segunda alternativa. Tampoco ve qué devuelven los
selectores aplicados a la variante equivocada, como `etiqueta-de` de una hoja: el contrato no lo
dice.

**Otras soluciones.** Si todas las variantes llevan las dos etiquetas («¿es hoja?» y «¿es unario?»),
la hoja también tiene una etiqueta de adentro, y las preguntas leen las etiquetas sin elegir antes:
`binario?` es «ni hoja ni unario», con `y` y `no`, y nada se demora.

::: solucion 6-6-13 dos-etiquetas
:::

Con las preguntas convertidas a booleanos de Scheme, `cond` calcula solo la rama elegida, y
`suma-de-hojas` no necesita demoras. Es más corta, pero ya no es un término del cálculo lambda: usa
`cond`, que el cálculo no tiene. `unario?` y `binario?` muestran, además, que `si` no hace falta: el
booleano codificado elige él mismo entre las dos `lambda`.

::: solucion 6-6-13 suma-con-cond
:::

**Referencias.** Es el ejercicio 8.24 de MacLennan, que declara el tipo como una estructura con las
variantes *leaf*, *bind* y *couple*. En Haskell o ML se declara: `data Arbol = Hoja Int | Unario Int
Arbol | Binario Arbol Arbol`, y una función se escribe por casos, como en el recuadro de la sección
6.6. El evaluador de expresiones del capítulo 10 recorre árboles de varias variantes, hechos con
listas de Scheme.

## Ejercicio 6-6-14 — Binarios como listas de booleanos {#ejercicio-6-6-14}

**Ejemplos primero.** Una lista codificada se mira convirtiéndola: `como-natural-binario` da el
número, y `(map como-booleano (como-lista b))` da los bits, el menos significativo primero, con
`#t` para el 1:

| Expresión | Valor | Por qué |
|---|---|---|
| `(como-natural-binario (siguiente-binario lista-vacia))` | `1` | el siguiente del cero |
| `(map como-booleano (como-lista (siguiente-binario (binario-codificado 7))))` | `(#f #f #f #t)` | $111 + 1 = 1000$ |
| `(como-natural-binario (suma-binaria (binario-codificado 13) (binario-codificado 7)))` | `20` | $1101 + 111 = 10100$ |
| `(como-booleano (igual-binario? (binario-codificado 6) (binario-codificado 12)))` | `#f` | $110$ no es $1100$ |
| `(como-booleano (menor-binario? (binario-codificado 18) (binario-codificado 20)))` | `#t` | $10010 < 10100$ |

**Los casos, por la forma del dato.** Una lista de bits es vacía, el cero, o tiene un primer bit
$p$ y un resto $r$. Como el primero es el menos significativo, el número es $p + 2r$: el resto es
el número sin su último bit, la mitad entera. Es la misma lectura de `valor-binario` del ejercicio
3-4-27, que tenía los bits en el mismo orden, y la de `como-natural-binario`. Todas las funciones
recorren la lista con esa receta, y miran primero si es vacía.

**A. El siguiente.** El diseño en cuatro pasos, con el siete:

1. **Un ejemplo:** 7 es (1, 1, 1), y su siguiente, 8, es (0, 0, 0, 1).
2. **Su estructura:** el primer bit es 1, y el resto es (1, 1), el tres.
3. **El resultado sobre las partes:** el siguiente del resto es el cuatro, (0, 0, 1).
4. **Cómo se combina:** $7 + 1 = (1 + 2 \cdot 3) + 1 = 0 + 2 \cdot (3 + 1)$: un 0 delante del
   siguiente del resto. Es el acarreo: $1 + 1$ da 0 y lleva uno.

Si el primer bit es 0, $p + 2r + 1 = 1 + 2r$, y basta cambiarlo por 1, sin tocar el resto. Y el
siguiente del cero es la lista con un 1. Con `si` sin demorar, la versión parece directa:

```scheme sin-ejecutar
(define (siguiente-binario b)
  (((si (vacia? b))
    ((con-primero verdadero) lista-vacia))
   (((si (primero b))
     ((con-primero falso) (siguiente-binario (resto b))))
    ((con-primero verdadero) (resto b)))))   ; no termina
```

pero no termina con ningún dato. Scheme calcula los argumentos de `si` antes de elegir: también
`(siguiente-binario (resto b))`, aunque `b` sea vacía o empiece con 0. Y el resto de la lista
vacía no es un error: la lista vacía es un par de booleanos codificados, y sus selectores devuelven
procedimientos cualesquiera, así que la recursión sigue sin fin. Con las ramas demoradas en
`lambda` sin parámetros, solo se llama a la elegida.

**B. La suma, con un acarreo.** Se suma como en la escuela, columna por columna, del bit menos
significativo al más, con el acarreo que llega de la columna anterior. Con 13 y 7:

| Columna | Bit de 13 | Bit de 7 | Acarreo que llega | Bit de la suma | Acarreo que sigue |
|---|---|---|---|---|---|
| 1 | 1 | 1 | 0 | 0 | 1 |
| 2 | 0 | 1 | 1 | 0 | 1 |
| 3 | 1 | 1 | 1 | 1 | 1 |
| 4 | 1 | — | 1 | 0 | 1 |
| 5 | — | — | 1 | 1 | — |

El acarreo cambia de columna en columna, así que va como argumento de una función auxiliar,
`suma-con-acarreo`, como en `suma-grande` del ejercicio 3-4-32; `suma-binaria` la llama con el
acarreo `falso`. Con tres bits $p$, $q$ y $c$:

- **El bit de la suma** es 1 cuando hay uno o tres unos: la «o exclusiva» de los tres. La o
  exclusiva de dos bits es verdadera si son distintos, y se escribe con la elección del booleano:
  `((p (no q)) q)` da `(no q)` si `p` es 1 y `q` si es 0.
- **El acarreo que sigue** es 1 cuando hay al menos dos unos: $p$ y $q$, o bien $c$ y alguno de los
  dos.

Cuando una de las dos listas se acaba, el resultado es la otra, con el acarreo sumado si es 1: su
siguiente, la función de la parte A. Esa elección entre `(siguiente-binario b)` y `b` no se demora:
ninguna de las dos ramas vuelve a llamar a `suma-con-acarreo`, y calcular las dos termina.

**C. Las comparaciones, con ceros de más.** Si las dos listas no traen ceros de más, comparar bit
a bit alcanza. Pero (0, 0) también es el cero, y comparar dos listas de largos distintos tiene que
decir algo. Cuando una se acaba, la otra es igual al cero solo si todos sus bits son 0: es la
función auxiliar `cero-binario?`. Si las dos siguen, son iguales si los primeros bits son iguales
(la negación de la o exclusiva) y los restos también.

Para `menor-binario?`, los bits altos mandan, y están en el resto. Con $a = p + 2r$ y
$b = q + 2s$: si $r < s$, entonces $a \le 1 + 2r \le 2s - 1 < b$, sea cual sea el último bit. Si
$r = s$, decide el último bit: $a < b$ solo si $p$ es 0 y $q$ es 1. Si $r > s$, $a$ no es menor.
Cuando `a` se acaba, es el cero, y es menor si `b` no es cero; cuando se acaba `b`, nada es menor
que el cero.

::: solucion 6-6-14
:::

**Ambigüedades del enunciado.** El enunciado elige dejar que las listas traigan ceros de más, en
lugar de prohibirlos como `suma-grande` del ejercicio 3-4-32, cuya última cifra nunca era 0. Un
mismo número tiene entonces muchas listas, como la fracción $1/2$ y la $2/4$: la igualdad no puede
comparar las listas elemento por elemento, y por eso hace falta `cero-binario?`. La otra salida es
normalizar, quitar los ceros del final antes de comparar. `siguiente-binario` y `suma-binaria`
conservan los ceros de más que traen sus datos: la suma de (0, 0) y el uno es (1, 0). MacLennan pide
también la resta, el producto y la división; quedan fuera para que el ejercicio no crezca, y como
pista, `(con-primero falso)` multiplica por dos: el producto es una suma de copias desplazadas,
como en la escuela.

**Lo que Verificar no ve.** Las pruebas convierten los resultados a números o a listas de `#t` y
`#f`, y en cuatro casos miran la lista de bits, para ver que no hay ceros de más. No ven si
las funciones pasan por los números de Scheme, con `como-natural-binario` y `binario-codificado`,
que el enunciado excluye; tampoco si eligen con `si` o con el booleano mismo, ni cuántos pasos hacen.

**Otras soluciones.** `si` solo pasa sus dos ramas al booleano, así que `((si c) a)` y `(c a)`
eligen igual: el booleano mismo puede elegir. Es lo que muestra el ejercicio 4.3 del texto de
Felleisen y Flatt: el `si` aplicado solo a la condición se comporta como la condición. Como
términos, $(\mathsf{SI}\;c)$ se reduce a $\lambda a.\lambda b.((c\;a)\;b)$, que no es el mismo
término que $c$, pero aplicado a dos argumentos da lo mismo. Sin `si`, el código es más corto y
cuesta más leerlo:

::: solucion 6-6-14 sin-si
:::

`menor-binario?` llama a `igual-binario?` en cada bit, y cada llamada recorre de nuevo el resto:
para listas de $n$ bits hace del orden de $n^2$ pasos (sección 3.10). Una sola pasada alcanza si se
recorre de los bits bajos a los altos con un acumulador, `bajos`, que dice si `a` es menor que `b`
mirando solo los bits ya recorridos: un par de bits distintos manda sobre todo lo anterior, porque
es más alto. La igualdad sale entonces de la comparación: dos números son iguales si ninguno es
menor que el otro, como las relaciones del ejercicio 6-6-05 salen de `menor?` e `igual?`.

::: solucion 6-6-14 con-acumulador
:::

**Referencias.** Los bits en este orden y la suma con acarreo son los de los ejercicios 3-4-27 y
3-4-32, con listas de Scheme; la o exclusiva, la del ejercicio 1-6-04, con booleanos de Scheme. Los
naturales de MacLennan del ejercicio 6-6-04 son la misma idea en unario: una lista de largo $n$, que
gasta $n$ pares en lugar de unos $\log_2 n$. Como términos, estas funciones son recursivas y
necesitan la recursión sin nombres de la sección 6.7.

## Ejercicio 6-6-15 — Enteros con signo {#ejercicio-6-6-15}

**Ejemplos primero.** Cada entero, el par que lo codifica y lo que devuelven las conversiones y los
selectores:

| Entero | Par (signo, magnitud) | `(como-booleano (negativo? e))` | `(como-natural (magnitud e))` |
|---|---|---|---|
| $-3$ | ($\mathsf{VERDADERO}$, 3) | `#t` | `3` |
| $3$ | ($\mathsf{FALSO}$, 3) | `#f` | `3` |
| $0$ | ($\mathsf{FALSO}$, 0) | `#f` | `0` |

Y algunas cuentas, con su resultado como entero de Scheme:

| Expresión, con los enteros ya codificados | `como-entero` | Por qué |
|---|---|---|
| `(negado 5)` | `-5` | cambia el signo, la magnitud queda |
| `(suma-entera -4 -2)` | `-6` | mismo signo: se suman las magnitudes |
| `(suma-entera 5 -3)` | `2` | signos distintos: $5 - 3$, con el signo del 5 |
| `(suma-entera -5 3)` | `-2` | signos distintos: $5 - 3$, con el signo del $-5$ |
| `(resta-entera 2 5)` | `-3` | $2 + (-5)$ |
| `(producto-entero -3 4)` | `-12` | signos distintos: negativo |

**A. La representación.** El enunciado fija qué significa cada lado del par. La izquierda responde
una pregunta, «¿es negativo?», como la izquierda de un natural de MacLennan responde «¿es cero?»:
`negativo?` es `izquierda` con otro nombre, y `magnitud` es `derecha`. Hay que decidir qué hacer con
el cero. Con la primera versión que viene a la mano, el par sin más, hay dos ceros:

```scheme sin-ejecutar
(define (crea-entero negativo m)
  ((par negativo) m))
(como-booleano (negativo? (crea-entero verdadero cero)))  ; da #t: un «menos cero»
```

$-0$ y $+0$ valen lo mismo, pero son pares distintos, y cada operación que mire el signo tiene que
recordar que un «negativo» puede ser el cero. Se evita **normalizando**: el constructor deja el
signo verdadero solo si se pidió negativo **y** la magnitud no es cero. Es una conjunción de
booleanos codificados, `((y negativo) (no (cero? m)))`, sin ningún `si`:

| `negativo` | `(cero? m)` | signo que queda |
|---|---|---|
| `verdadero` | `falso` | `verdadero` |
| `verdadero` | `verdadero` | `falso` |
| `falso` | cualquiera | `falso` |

Todas las operaciones arman sus resultados con `crea-entero`, así que ninguna puede devolver un
«menos cero».

**B. Las conversiones.** Son el puente con Scheme y pueden usar `if`: `entero-codificado` elige el
signo según `(< k 0)` y codifica el valor absoluto con `natural-codificado`; `como-entero` convierte
la magnitud y le cambia el signo si `negativo?` dice que sí.

**C. Las operaciones.** `negado` arma un entero con el signo contrario, `(no (negativo? e))`, y la
misma magnitud. Con el cero, `crea-entero` vuelve a poner el signo falso: `(negado cero)` es el cero.

El diseño de `suma-entera`, en cuatro pasos, con `(suma-entera 5 -3)`:

1. **Un ejemplo:** debe dar 2.
2. **Su estructura:** los dos enteros son pares (signo, magnitud): ($\mathsf{FALSO}$, 5) y
   ($\mathsf{VERDADERO}$, 3).
3. **El resultado sobre las partes:** con las magnitudes, 5 y 3, la aritmética de los naturales da
   la suma, 8, la resta truncada en los dos sentidos, 2 y 0, y la comparación: 3 es menor que 5.
4. **Cómo se combina:** como los signos son distintos, el resultado es la resta de la magnitud menor
   a la mayor, 2, con el signo del que tiene la magnitud mayor, el 5: positivo.

Son los casos de la suma con signo que se hace a mano:

- **mismo signo:** se suman las magnitudes y se conserva el signo;
- **signos distintos, la magnitud de `a` menor:** la resta `|b| - |a|`, con el signo de `b`;
- **signos distintos, si no:** la resta `|a| - |b|`, con el signo de `a`. Si las magnitudes son
  iguales, la resta es cero y `crea-entero` pone el signo falso.

«Mismo signo» es una pregunta con respuesta codificada, `mismo-signo?`: si `a` es negativo, la
respuesta es `(negativo? b)`; si no, `(no (negativo? b))`. La elección entre los casos se hace con
`si`, y aquí las ramas **no** se demoran: ninguna es recursiva, así que calcular las dos termina
siempre. Scheme hace de más (calcula la suma y las dos restas, y `si` se queda con una), pero
termina, y la resta truncada no falla cuando se la pide al revés: da cero. La recursión está adentro
de `suma`, `resta` y `menor?`, que ya demoran sus ramas.

`resta-entera` es la suma con el opuesto, como $a - b = a + (-b)$ en el contrato de MacLennan. En
`producto-entero`, la magnitud es el producto de las magnitudes, y el signo es negativo si los signos
son distintos: `(no (mismo-signo? a b))`. Cuando un factor es cero, ese signo puede salir verdadero,
y otra vez `crea-entero` lo corrige.

::: solucion 6-6-15
:::

**Cumplir el contrato.** MacLennan pide mostrar que la codificación cumple las leyes de los enteros.
Una, para cualquier entero $e = (s, m)$ ya normalizado: el negado del negado es $e$. Si $m$ es cero,
$s$ es $\mathsf{FALSO}$, y los dos negados dan ($\mathsf{FALSO}$, 0), que es $e$. Si no, la pregunta
«¿no es cero?» da $\mathsf{VERDADERO}$, y la conjunción con $\mathsf{VERDADERO}$ deja el otro
operando tal cual, $((\mathsf{Y}\;p)\;\mathsf{VERDADERO}) = p$:

$$
\begin{aligned}
\text{signo de } (\mathsf{NEGADO}\;(\mathsf{NEGADO}\;e))
&= ((\mathsf{Y}\;(\mathsf{NO}\;((\mathsf{Y}\;(\mathsf{NO}\;s))\;\mathsf{VERDADERO})))\;\mathsf{VERDADERO}) \\
&= (\mathsf{NO}\;(\mathsf{NO}\;s)) \\
&= s
\end{aligned}
$$

La doble negación $(\mathsf{NO}\;(\mathsf{NO}\;s)) = s$ vale para $s$ verdadero y para $s$ falso
(ejercicio 6-6-02), y la magnitud no cambió. Las pruebas de Verificar comprueban otras leyes en
casos sueltos: $a + (-a) = 0$, con un cero que no es negativo, y $a \times 0 = 0$.

**Ambigüedades del enunciado.** MacLennan deja elegir la representación entera. Las decisiones de
este ejercicio, y sus razones:

- **Qué significa `verdadero`.** Podría ser «es positivo» o «es no negativo»; aquí es «es
  negativo», como el bit de signo de una computadora, que vale 1 para los negativos. Con la otra
  lectura, todas las funciones cambian `negativo?` por su negación, y el cero pasa a tener el signo
  verdadero.
- **Los dos ceros.** Otra salida es dejarlos y escribir una igualdad de enteros que los
  identifique: `(igual-entero? a b)` respondería que sí si las dos magnitudes son cero, sin mirar
  los signos. Se puede, pero cada función que mira el signo tiene que tener en cuenta al «menos
  cero»; normalizar en un solo lugar, el constructor, es más simple.

**Lo que Verificar no ve.** Las pruebas convierten cada resultado con `como-entero`, `negativo?` y
`magnitud`, así que no ven cómo está hecho el par. Una solución que guardara el entero de Scheme
adentro de una `lambda` pasaría también: el ejercicio pide hacerlo con los naturales codificados.
Tampoco ven si `suma-entera` usa `if` de Scheme en lugar de `si`.

**Otras soluciones.** Rojas pide definir los enteros con pares de naturales. La lectura usual: el
par $(p, q)$ vale $p - q$. El 2 es $(2, 0)$, pero también $(5, 3)$ o $(9, 7)$: cada entero tiene infinitas
representaciones, como cada racional tiene infinitas fracciones. A cambio, las operaciones no
eligen nunca por el signo, y salen del álgebra:

$$
(p - q) + (r - s) = (p + r) - (q + s)
\qquad\qquad
(p - q) \times (r - s) = (pr + qs) - (ps + qr)
$$

`negado` da vuelta el par, `como-entero` resta las dos conversiones, y `negativo?` y `magnitud`
comparan y restan las dos componentes. Como la igualdad ya no es la de los pares, $(5, 3)$ y
$(2, 0)$ valen lo mismo, el cero tampoco es un problema: `negativo?` del par $(3, 3)$ da falso.

::: solucion 6-6-15 diferencia-de-naturales
:::

**Referencias.** Los enteros a partir de los naturales ya aparecieron con números de Scheme: el
ejercicio 1-8-05 suma y resta por sucesor y predecesor, y el 2-5-28 extiende esa suma a los enteros
mirando el signo, como aquí. Los naturales y su aritmética son los de los ejercicios 6-6-04 y
6-6-10. El ejercicio 6-6-17 usa estos enteros como numeradores de los racionales, que Rojas define
como pares de enteros. Para que `suma`, `resta`, `producto` y `menor?` sean términos del cálculo, sin
`define`, hace falta la recursión sin nombres de la sección 6.7.

## Ejercicio 6-6-16 — Cadenas codificadas {#ejercicio-6-6-16}

**Llamadas concretas.**

| Expresión | Valor |
|---|---|
| `(como-natural (primero (cadena-codificada "ok")))` | `111`, el código de `#\o` |
| `(como-cadena (cadena-codificada "hola"))` | `"hola"` |
| `(como-natural (largo (cadena-codificada "hola")))` | `4` |
| `(como-cadena (concatenada (cadena-codificada "sol") (cadena-codificada "es")))` | `"soles"` |

**Qué naturales.** Los caracteres se codifican con los naturales de MacLennan, y no con los
numerales de Church del ★ 6-6-01, por dos razones. Las listas codificadas son las de MacLennan, y
el ejercicio 8.50 de su libro, la fuente, pide usar «lo que ya se tiene»: sus naturales. Y en esos
naturales el predecesor es un paso, así que comparar dos caracteres por su código (un ejercicio que
queda propuesto abajo) es más simple. Los códigos son grandes, `#\a` es 97 pares encadenados, pero
`natural-codificado` y `como-natural` los recorren en un instante: la cadena más larga de las
pruebas tiene seis caracteres.

**A. De una cadena de Scheme a una codificada.** La cadena se desarma con `string->list`, como en
la sección 1.3, y la recursión sobre esa lista sigue los cuatro pasos:

1. un ejemplo: `"ok"` tiene que dar `((con-primero 111) ((con-primero 107) lista-vacia))`, con
   cada número como natural codificado;
2. su estructura: el primer carácter, `#\o`, y los demás, `(#\k)`;
3. el resultado sobre los demás: la cadena codificada de `"k"`;
4. cómo se combina: el código de `#\o`, `(natural-codificado (char->integer #\o))`, va adelante
   con `con-primero`.

La recursión es sobre la lista de caracteres, no sobre la cadena: por eso va en un `define`
interno, que recibe la lista.

**B y C. El largo y la concatenada.** Son las recursiones de la sección 3.1 sobre listas, escritas
con las operaciones codificadas. El largo de la vacía es `cero`, y el de una no vacía, el `sucesor`
del largo del resto. Para concatenar `c` y `d`, se recorre solo `c`: si está vacía, el resultado es
`d`; si no, el primero de `c` va adelante de la concatenada de su resto con `d`. Sin demorar las
ramas, la recursión no termina:

```scheme sin-ejecutar
(define (largo c)
  (((si (vacia? c)) cero) (sucesor (largo (resto c)))))
```

Scheme calcula `(sucesor (largo (resto c)))` antes de llamar a `si`, también cuando `c` está vacía,
y esa llamada a `largo` calcula a su vez la suya, sobre el resto de la vacía, un término sin sentido:
la recursión no se detiene nunca. Con las ramas en `lambda` sin parámetros, `si` elige una, y solo
esa se llama.

::: solucion 6-6-16
:::

**El contrato de las cadenas.** MacLennan pide mostrar que la codificación cumple el
contrato de las cadenas. Escritas con los nombres de la solución, para cadenas cualesquiera
$c$, $d$ y $e$ y un carácter $x$:

- `(concatenada lista-vacia d)` es `d`, y `(concatenada c lista-vacia)` es una cadena con los mismos
  caracteres que `c`;
- `(concatenada c (concatenada d e))` y `(concatenada (concatenada c d) e)` tienen los mismos
  caracteres;
- `(primero (concatenada ((con-primero x) c) d))` es `x`;
- `(largo (concatenada c d))` es la `suma` de los largos, y `(largo lista-vacia)` es `cero`.

Las que tienen a la vista `lista-vacia` o `con-primero` en el primer argumento (la primera mitad de
la primera, la tercera y el largo de la vacía) se ven desplegando una vez la definición. Las demás
piden inducción sobre el largo de $c$:
la sección 6.8 enseña a hacerla. Las pruebas de Verificar comprueban algunos casos de cada una,
no todos.

**Caracteres por su código.** Michaelson representa los caracteres por su código, como aquí, y
escribe con él la comparación y la igualdad de caracteres: `#\a` va antes que `#\b` porque 97 es
menor que 98. Con el `menor?` de los naturales (ejercicio 6-6-10) se comparan dos caracteres
codificados; con una recursión más, dos cadenas, en orden alfabético. Queda para probar.

**Lo que Verificar no ve.** Las pruebas no ven si `largo` y `concatenada` usan `si` con las ramas
demoradas, o un `if` con `como-booleano`. Tampoco ven cómo se codifica el carácter: miran el código
de algunos caracteres y la cadena que vuelve con `como-cadena`.

**Otras soluciones.** Sin pasar por la lista de caracteres: un `let` con nombre recorre las
posiciones de la cadena, de la última a la primera, con `string-ref`, y cada carácter va adelante de
lo ya codificado. El largo, con un acumulador que gana un `sucesor` por cada carácter, como el
`como-numeral` de la alternativa `con-acumulador` del ★ 6-6-01:

::: solucion 6-6-16 por-posiciones
:::

**Referencias.** Es el ejercicio 8.50 de MacLennan, la última de sus codificaciones, y el ejemplo de
los caracteres de Michaelson. En Haskell, una cadena es una lista de caracteres, `type String =
[Char]`, y `ord` y `chr` pasan de un carácter a su código y de vuelta, como `char->integer` e
`integer->char`.

## Ejercicio 6-6-17 — Aritmética de racionales {#ejercicio-6-6-17}

**Ejemplos primero.** Cada cuenta como fracciones sin simplificar, el par que queda y lo que da
`como-racional`, que sí simplifica:

| Cuenta | Fracción que queda | `como-racional` |
|---|---|---|
| $\frac{1}{2} + \frac{1}{3}$ | $\frac{1 \cdot 3 + 1 \cdot 2}{2 \cdot 3} = \frac{5}{6}$ | `5/6` |
| $\frac{1}{2} + \frac{1}{2}$ | $\frac{1 \cdot 2 + 1 \cdot 2}{2 \cdot 2} = \frac{4}{4}$ | `1` |
| $\frac{1}{2} - \frac{3}{4}$ | $\frac{1 \cdot 4 - 3 \cdot 2}{2 \cdot 4} = \frac{-2}{8}$ | `-1/4` |
| $\frac{-2}{3} \cdot \frac{3}{4}$ | $\frac{-6}{12}$ | `-1/2` |
| $\frac{1}{2} \div \frac{-1}{3}$ | $\frac{-3}{2}$ | `-3/2` |

**A. La representación.** Es la de los pares de la sección: `crea-racional` es `par` aplicado a
las dos componentes, `numerador` es `izquierda` y `denominador`, `derecha`. Los tipos de las dos
componentes son distintos: el numerador es un entero codificado, con signo, y el denominador un
natural codificado, sin signo. Así el signo de un racional está en un solo lugar, como el del cero
en el ejercicio 6-6-15.

**B. Las conversiones.** `racional-codificado` codifica cada parte con la conversión de su tipo,
`entero-codificado` y `natural-codificado`. `como-racional` hace al revés y divide con `/`: Scheme
calcula con racionales exactos (sección 1.2), y `(/ 4 4)` da `1`. Por eso las pruebas comparan con
el número de Scheme: $\frac{4}{4}$ y $\frac{2}{2}$ son pares distintos que valen lo mismo, y la
conversión los iguala.

**C. Las operaciones, por las fórmulas de las fracciones.** Con $r = \frac{a}{b}$ y
$s = \frac{c}{d}$:

$$
\frac{a}{b} + \frac{c}{d} = \frac{a d + c b}{b d}
\qquad
\frac{a}{b} - \frac{c}{d} = \frac{a d - c b}{b d}
\qquad
\frac{a}{b} \cdot \frac{c}{d} = \frac{a c}{b d}
\qquad
\frac{a}{b} \div \frac{c}{d} = \frac{a d}{b c}
$$

El diseño de `suma-racional`, en cuatro pasos, con $\frac{1}{2} + \frac{1}{3}$:

1. **Un ejemplo:** debe valer $\frac{5}{6}$.
2. **Su estructura:** dos pares, (1, 2) y (1, 3), cada uno con un entero y un natural.
3. **El resultado sobre las partes:** los productos cruzados $a d = 3$ y $c b = 2$, y el producto de
   los denominadores, $b d = 6$.
4. **Cómo se combina:** el numerador es la suma de los productos cruzados, 5, y el denominador, 6.

El tropiezo está en los tipos. $a$ es un entero y $d$ un natural, y no hay una operación que los
multiplique: `producto-entero` recibe dos enteros y `producto`, dos naturales. Escrito tal cual, el
producto cruzado mezcla los dos:

```scheme sin-ejecutar
(producto-entero (numerador r) (denominador s))   ; un natural donde va un entero
```

No da un error al llamarlo: un natural codificado es un par, como un entero, y `producto-entero` le
toma la izquierda como si fuera un signo. El natural 3 tiene `falso` a la izquierda, y se lee como un
entero positivo; pero su derecha es el predecesor, 2, y se lee como la magnitud. El resultado sale
mal sin ningún aviso: las codificaciones no llevan su tipo adentro, y nada impide mezclarlas. Hay
que convertir el natural en un entero no negativo, `(crea-entero falso d)`, que en la solución se
llama `entero-positivo`.

El producto no tiene productos cruzados: numerador por numerador con `producto-entero`, denominador
por denominador con `producto`. La resta es la suma con `resta-entera` en el numerador.

En el cociente aparece el otro problema. $\frac{a d}{b c}$ pone $c$, un entero que puede ser
negativo, en el denominador, que tiene que ser un natural. Se reparte: el **signo** de $c$ pasa al
numerador, multiplicado con $d$, y su **magnitud** va al denominador:

$$
\frac{a}{b} \div \frac{c}{d} = \frac{a \cdot (\pm d)}{b \cdot |c|}
$$

donde $\pm d$ es $d$ con el signo de $c$, `(crea-entero (negativo? (numerador s)) (denominador s))`.

::: solucion 6-6-17
:::

**El divisor cero.** El enunciado pide el divisor distinto de cero, y la solución no lo comprueba:
con $c = 0$, la magnitud de $c$ es cero, y el cociente queda con denominador cero. El par se arma
sin problema; el error aparece solo en `como-racional`, cuando Scheme divide por cero. Es lo que
prueba Verificar con `probar-error`. En el cálculo puro no hay errores: el término del cociente por
cero existe, pero no representa ningún racional.

**Ambigüedades del enunciado.** Rojas pide sumar, restar, multiplicar y dividir racionales definidos
como pares de enteros, y no dice nada del signo ni de la simplificación:

- **El denominador.** Con un par de enteros, $\frac{1}{-2}$ y $\frac{-1}{2}$ son dos
  representaciones del mismo número, como los dos ceros del ejercicio 6-6-15. Con el denominador
  natural, el signo vive solo en el numerador, y el precio es repartirlo en el cociente.
- **Simplificar.** Para dejar cada fracción reducida, como `crea-racional` del ejercicio 4-1-21,
  hace falta el máximo común divisor de dos naturales codificados, que pide la división (ejercicio
  6-6-11) y una recursión más. Sin simplificar, los números crecen: $\frac{1}{2} + \frac{1}{2}$ es
  $\frac{4}{4}$, y sumarle otro $\frac{1}{2}$ da $\frac{12}{8}$. En unario, cada número es una
  cadena de pares tan larga como su valor, y Verificar prueba con números chicos por eso.

**Lo que Verificar no ve.** Las pruebas miran los resultados a través de `como-racional`,
`numerador` y `denominador`: no ven si las operaciones usan las de los enteros codificados o si
convierten a Scheme, calculan con `+` y `*` y codifican de nuevo. Esa trampa pasaría, y no codifica
nada: la aritmética la haría Scheme.

**Otras soluciones.** La resta y el cociente se pueden escribir con dos operaciones de un solo
argumento, el **opuesto** y el **inverso**, como en el álgebra: $r - s = r + (-s)$ y
$r \div s = r \cdot s^{-1}$. El opuesto cambia el signo del numerador; el inverso da vuelta la
fracción, y es donde se reparte el signo. Con el divisor cero, el inverso queda con denominador cero,
y el error aparece en el mismo lugar.

::: solucion 6-6-17 con-opuesto-e-inverso
:::

**Referencias.** El ejercicio 4-1-21 escribe los mismos racionales con números de Scheme, con los
mismos nombres, y los simplifica. Los enteros son los del ejercicio 6-6-15, y los naturales, los de
6-6-04 y 6-6-10. Como las codificaciones no llevan su tipo, un natural pasa por un entero sin que
nada avise; con los datos declarados de Haskell o ML (el recuadro de la sección), el verificador de
tipos rechazaría esa mezcla antes de correr el programa.
