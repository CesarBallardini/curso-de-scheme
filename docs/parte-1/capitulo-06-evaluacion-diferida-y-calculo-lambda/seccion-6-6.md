---
prev:
  text: "6.5 Reducción y formas normales"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-5
next:
  text: "6.7 Recursión sin nombres"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-7
---

# 6.6 Codificar datos

El cálculo lambda de las secciones 6.4 y 6.5 tiene variables, abstracciones y aplicaciones, y nada
más: ni booleanos, ni pares, ni números. Sin embargo, alcanza para escribir cualquier programa de
Scheme. Esta sección muestra el primer paso para convencerse: los datos se pueden **codificar** con
funciones. La idea es la de la sección 2.7: lo que importa de un dato es lo que se hace con él, y no
cómo está hecho. Un booleano sirve para elegir, un par para recuperar sus dos componentes, un
número natural para contar cuántas veces se hace algo. Una función que hace eso es tan buena como
el dato.

Cada codificación se escribe dos veces. Como `lambda` de Scheme, se ejecuta, y para ver qué
representa se la convierte en un valor de Scheme. Como término, se reduce a mano con la regla β de
la sección 6.5, un paso por renglón. Como las dos anteriores, la sección supone solo el capítulo 1,
la sección 2.6 y las secciones 6.4 y 6.5. El enfoque es el del capítulo 8 de *Functional
Programming: Practice and Theory*, de Bruce MacLennan. La cátedra de Paradigmas de Programación de
la UTN Santa Fe trae estas codificaciones en un material extra, que marca como fuera del examen: la
sección es para entender por qué el cálculo lambda alcanza, no un tema más para el examen.

::: actividad Antes de empezar
Calcular a mano, con la regla de aplicación de la sección 2.6, `(((lambda (x) (lambda (y) x)) 'a)
'b)` y `(((lambda (x) (lambda (y) y)) 'a) 'b)`. ¿Qué hace cada una de las dos funciones con los
dos valores que recibe? ¿Qué forma de Scheme hace lo mismo con un booleano y dos valores?
:::

## Booleanos que eligen

Un booleano se usa para elegir entre dos alternativas: `(if c a b)` da `a` si `c` es verdadero y
`b` si es falso. Codificado, el booleano **es** la elección. $\mathsf{VERDADERO}$ es la función que
recibe dos valores y se queda con el primero, y $\mathsf{FALSO}$, la que se queda con el segundo:

$$
\mathsf{VERDADERO} = \lambda x.\lambda y.x
\qquad\qquad
\mathsf{FALSO} = \lambda x.\lambda y.y
$$

Los nombres en mayúsculas abrevian términos, como en la cátedra: no son variables del cálculo,
sino una manera de no escribir el término entero cada vez. Aplicados a dos términos cualesquiera,
$M$ y $N$, eligen en dos pasos β:

$$
\begin{aligned}
((\mathsf{VERDADERO}\;M)\;N) &= ((\lambda x.\lambda y.x\;\;M)\;N) \to_\beta (\lambda y.M\;\;N) \to_\beta M \\
((\mathsf{FALSO}\;M)\;N) &= ((\lambda x.\lambda y.y\;\;M)\;N) \to_\beta (\lambda y.y\;\;N) \to_\beta N
\end{aligned}
$$

En el primer renglón, el segundo paso descarta $N$: $y$ no aparece en $M$ (si apareciera, la regla 6
de la sustitución la renombraría antes, y el resultado sería el mismo). El «si … entonces … si no»
ya está hecho: con un booleano codificado $c$, la aplicación $((c\;M)\;N)$ da $M$ o $N$. La cátedra
lo escribe

$$
\mathsf{IF}\;c\;\mathsf{THEN}\;M\;\mathsf{ELSE}\;N \;=\; ((c\;M)\;N),
$$

y MacLennan define un $\mathsf{SI} = \lambda c.\lambda a.\lambda b.((c\;a)\;b)$, que solo pasa sus
dos ramas al booleano, para que el programa se lea mejor.

Los conectivos se escriben con esa elección. La negación elige al revés: si $p$ es verdadero, da
$\mathsf{FALSO}$, y si no, $\mathsf{VERDADERO}$. La conjunción mira el primero: si es verdadero, el
resultado es el segundo, y si es falso, el resultado es falso sin mirar el segundo.

$$
\mathsf{NO} = \lambda p.((p\;\mathsf{FALSO})\;\mathsf{VERDADERO})
\qquad\qquad
\mathsf{Y} = \lambda p.\lambda q.((p\;q)\;\mathsf{FALSO})
$$

Que $\mathsf{NO}$ cumpla su tabla de verdad se **demuestra** reduciendo. Como $\mathsf{FALSO}$ y
$\mathsf{VERDADERO}$ no tienen variables libres, ninguna sustitución renombra nada:

$$
\begin{aligned}
(\mathsf{NO}\;\mathsf{VERDADERO})
&\to_\beta ((\mathsf{VERDADERO}\;\mathsf{FALSO})\;\mathsf{VERDADERO}) && \text{regla } \beta \\
&\to_\beta (\lambda y.\mathsf{FALSO}\;\;\mathsf{VERDADERO}) && \text{regla } \beta \\
&\to_\beta \mathsf{FALSO} && \text{regla } \beta
\end{aligned}
$$

Con $\mathsf{Y}$ se puede ir más lejos y demostrar una propiedad para **cualquier** $q$, sin saber si
$q$ es verdadero o falso:

$$
\begin{aligned}
((\mathsf{Y}\;\mathsf{FALSO})\;q)
&\to_\beta (\lambda q.((\mathsf{FALSO}\;q)\;\mathsf{FALSO})\;\;q) \\
&\to_\beta ((\mathsf{FALSO}\;q)\;\mathsf{FALSO}) \\
&\to_\beta (\lambda y.y\;\;\mathsf{FALSO}) \to_\beta \mathsf{FALSO}
\end{aligned}
$$

$\mathsf{FALSO}$ descarta $q$ sin mirarlo. Una prueba con ejemplos cubre los casos que se prueban;
una reducción con una variable los cubre a todos.

En Scheme, los mismos términos son `lambda` de un parámetro cada una, currificadas, como en la
sección 6.4.

::: ejemplo 6-6-booleanos Verdadero y falso como funciones que eligen
<small>Fuentes: ML-8-ej7, FRSF-lambda-extra, ROJ-3-booleanos, ROJ-3.1-conectivos, BB-2.10, BB-3.1,
TAPL-5.2-booleanos, TAPL-5.2.6, PLLC-ej-relaciones-y-clausuras, PLLC-1.2, PLLC-ej-booleanos,
MIC-ej-condicional, MIC-ej-not, MIC-ej-and, MIC-ej-lambda-en-scheme.</small>
:::

- **Elegir.** `((verdadero 'lluvia) 'sol)` aplica `verdadero` a `lluvia`, que da una función de un
  parámetro que siempre devuelve `lluvia`, y la aplica a `sol`: el resultado es `lluvia`. Son los
  dos pasos β de arriba, hechos por Scheme.
- **Ver un booleano codificado.** `verdadero` es un procedimiento, y Scheme lo escribe
  `#<procedure>`, sin mostrar cuál es. `como-booleano` le hace elegir entre `#t` y `#f`: el
  booleano de Scheme que corresponde. Es la manera de probar una codificación: convertir el
  resultado a un valor que Scheme sabe escribir y comparar.
- **`si`, `no` e `y`.** Son los términos de arriba, con los nombres en minúsculas. El nombre `y`
  queda tomado por la conjunción, así que los parámetros de las `lambda` se llaman `a`, `b`, `p` y
  `q`. La tabla de verdad de `y` se arma con dos `map` anidados, uno por argumento: una fila por
  cada valor de `p`, una columna por cada valor de `q`.
- **Los términos.** Las listas citadas son los mismos booleanos escritos como datos, como en la
  sección 6.4. En ese dato, `y` es la variable del término, no la conjunción de Scheme: está citada.
- **Las dos ramas.** `(((si verdadero) 1) (car '()))` da un error, aunque `si` elegiría el 1:
  Scheme calcula los argumentos antes de llamar, en orden aplicativo, y `(car '())` falla antes de
  que `si` reciba nada. En el cálculo lambda, con orden normal, la rama descartada no se reduce
  nunca. Para imitarlo, como en la sección 6.5, cada rama va dentro de una `lambda` sin
  parámetros: `si` elige una de las dos `lambda`, y solo la elegida se llama, con el par de
  paréntesis de afuera.

Para probar una variante: escribir `o`, la disyunción, que si el primero es verdadero da verdadero
y si no da el segundo, y armar su tabla de verdad con los dos `map`; cambiar el 1 de la última
forma por otro `(car '())` y predecir qué pasa.

Quien leyó el capítulo 5 ya conoce a `verdadero`: es la función `constante` de la sección 5.7, que
recibe un valor y devuelve la función que lo da siempre. `falso` es la función constante que siempre
da la `identidad`. Y la sección 5.7 armaba también construcciones condicionales con funciones: aquí
la condición misma es una función.

## Pares hechos de funciones

Un par junta dos valores y deja sacar cualquiera de los dos. La sección 2.7 lo dijo con dos leyes:
la primera componente de un par hecho con $a$ y $b$ es $a$, y la segunda es $b$. Cualquier cosa que
cumpla esas leyes es un par. Codificado, el par es la función que recibe un **selector** y se lo
aplica a las dos componentes, y los selectores son los booleanos, que eligen una de dos:

$$
\mathsf{PAR} = \lambda a.\lambda b.\lambda s.((s\;a)\;b)
\qquad
\mathsf{IZQUIERDA} = \lambda p.(p\;\mathsf{VERDADERO})
\qquad
\mathsf{DERECHA} = \lambda p.(p\;\mathsf{FALSO})
$$

El par de $M$ y $N$, $((\mathsf{PAR}\;M)\;N)$, se reduce a $\lambda s.((s\;M)\;N)$: es la forma
que usó el ejercicio 6-5-04. La primera ley se demuestra reduciendo en orden normal, el redex de
más afuera a la izquierda en cada paso (las variables $b$, $s$ e $y$ no aparecen libres en $M$ ni en
$N$, así que no hay nada que renombrar):

$$
\begin{aligned}
(\mathsf{IZQUIERDA}\;((\mathsf{PAR}\;M)\;N))
&\to_\beta (((\mathsf{PAR}\;M)\;N)\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\lambda b.\lambda s.((s\;M)\;b)\;\;N)\;\;\mathsf{VERDADERO}) \\
&\to_\beta (\lambda s.((s\;M)\;N)\;\;\mathsf{VERDADERO}) \\
&\to_\beta ((\mathsf{VERDADERO}\;M)\;N) \\
&\twoheadrightarrow M
\end{aligned}
$$

El último renglón usa la flecha doble de la sección 6.5, varios pasos de una vez: son los dos que
ya se hicieron con los booleanos. La segunda ley, con $\mathsf{DERECHA}$, es el ejercicio 6-6-03. La
cátedra llama a estos términos $\mathsf{CONS}$, $\mathsf{PRIMERO}$ y $\mathsf{RESTO}$, con el
parámetro $f$ en lugar de $s$; MacLennan los llama *pair*, *left* y *right*, que el curso traduce.

::: ejemplo 6-6-pares Pares hechos de funciones
<small>Fuentes: ML-8-ej8, 61A-L4.6c, ROJ-3.3-predecesor, TAPL-5.2-pares, SICP-ej-pares-procedurales,
PLLC-ej-pares, MIC-ej-seleccionar-primero, MIC-ej-seleccionar-segundo, MIC-ej-hacer-par,
MIC-2.4.</small>
:::

- **Un par que recuerda.** `((par 'pan) 'queso)` devuelve la `lambda` de `s`, con `a` ligada a `pan`
  y `b` a `queso`. Es una clausura, como el `mas-cinco` del ejemplo 1-7-sumador, que recordaba su
  `n`: el par no guarda sus componentes en ninguna otra parte. `izquierda` le pasa `verdadero`, que
  elige `pan`.
- **Pares de pares.** Una componente puede ser otro par: `punto` es el par de 3 y el par de 4 y 5,
  y para llegar al 4 se toma la derecha y después la izquierda, como `(car (cdr l))` en una lista.
- **Funciones de un par.** `suma-de-cuadrados` recibe **un** argumento, el par, y saca las
  componentes con los selectores. Es la manera del cálculo lambda de escribir una función de dos
  argumentos sin currificarla. MacLennan abrevia $\lambda p.E$, con $E$ escrito con
  $(\mathsf{IZQUIERDA}\;p)$ y $(\mathsf{DERECHA}\;p)$, como $\lambda(x, y).E$.
- **Otros selectores.** Un par acepta cualquier función de dos parámetros currificada, no solo los
  booleanos. Con la que resta, el par de 10 y 4 da 6, sin sacar las componentes una por una.
- **Con dos parámetros.** `crea-par`, `primera-componente` y `segunda-componente` son la misma idea
  con `lambda` de dos parámetros, como el `cons` que construye *Structure and Interpretation of
  Computer Programs* con procedimientos: el par recibe una función de dos argumentos y se la aplica
  a sus componentes. En el cálculo lambda no hay `lambda` de dos parámetros, y por eso
  $\mathsf{PAR}$ está currificado.

Para probar una variante: escribir `intercambiado`, que recibe un par y devuelve el par con las
componentes al revés, usando solo `par`, `izquierda` y `derecha`; armar la lista `(3 4 5)` de
Scheme a partir de `punto`.

## Números que repiten

Un número natural sirve para contar cuántas veces se hace algo. El **numeral de Church** de $n$ es
la función que recibe una función $f$ y devuelve la que aplica $f$ $n$ veces:

$$
\mathsf{DOS} = \lambda f.\lambda x.(f\;(f\;x))
\qquad
\mathsf{TRES} = \lambda f.\lambda x.(f\;(f\;(f\;x)))
$$

El número es la repetición, sin cifras ni marcas: en $\mathsf{DOS}$, la $f$ aparece aplicada dos
veces. Quien leyó la sección 5.8 lo reconoce: `(dos f)` es `(repetida f 2)`, con el número incorporado
en la función. Para ver de qué número se trata, en Scheme se le pide repetir algo que se
pueda contar.

::: ejemplo 6-6-numerales Numerales de Church: repetir n veces
<small>Fuentes: BB-3.15, TAPL-5.2-representacion, PLLC-4.8, PLLC-14.4,
MIC-ej-repeticion-y-recursion.</small>
:::

- **Cualquier función.** `dos` aplicada a la función que multiplica por 10 da la que multiplica por
  100: `700` a partir de 7. `tres` repite un `cons` tres veces, o un `string-append`. El numeral no
  sabe nada de la función que recibe: solo la aplica.
- **Contar.** Con la función que suma uno, a partir de 0, cada aplicación suma uno, y el resultado
  es la cantidad de veces que se aplicó: el número de Scheme que el numeral representa.
- **La suma.** Sumar $m$ y $n$ es repetir $n$ veces y después $m$ veces más. `suma` recibe los dos
  numerales, uno por vez, y devuelve el numeral que, con $f$ y $x$, aplica primero `(n f)` a $x$ y
  después `(m f)` al resultado. `cinco` es `((suma dos) tres)`, y repite cualquier función cinco
  veces.
- **Los términos.** El dos y la suma, como listas.

Para probar una variante: definir `cuatro` como `((suma dos) dos)` y contarlo; aplicar `dos` a
`dos` y contar lo que da, `(((dos dos) (lambda (k) (+ k 1))) 0)`, y lo mismo con `(tres dos)`
y `(dos tres)`: ¿qué operación hace un numeral aplicado a otro?

La suma, como término, compone las dos repeticiones:

$$
\mathsf{SUMA} = \lambda m.\lambda n.\lambda f.\lambda x.((m\;f)\;((n\;f)\;x))
$$

Para sumar uno y dos con la regla β, el primer paso pone $\mathsf{UNO} = \lambda f.\lambda x.(f\;x)$
en lugar de $m$, y el segundo, $\mathsf{DOS}$ en lugar de $n$. Los demás reducen las dos
repeticiones, $(\mathsf{UNO}\;f)$ y $(\mathsf{DOS}\;f)$, que el resultado tiene adentro:

$$
\begin{aligned}
((\mathsf{SUMA}\;\mathsf{UNO})\;\mathsf{DOS})
&\to_\beta (\lambda n.\lambda f.\lambda x.((\mathsf{UNO}\;f)\;((n\;f)\;x))\;\;\mathsf{DOS}) \\
&\to_\beta \lambda f.\lambda x.((\mathsf{UNO}\;f)\;((\mathsf{DOS}\;f)\;x)) \\
&\twoheadrightarrow \lambda f.\lambda x.(f\;((\mathsf{DOS}\;f)\;x)) \\
&\twoheadrightarrow \lambda f.\lambda x.(f\;(f\;(f\;x))) \;=\; \mathsf{TRES}
\end{aligned}
$$

La forma normal es el término del tres, y no otro que se le parece: por el teorema de
Church-Rosser de la sección 6.5, cualquier orden de reducción que termine llega al mismo.

::: ejercicio 6-6-01 Repetidores
★ **(2)** Escribir en Scheme `cero` y `uno`, que aplican la función cero veces y una vez;
`como-natural`, que da el número de Scheme que representa un numeral; `sucesor`, que recibe un
numeral y devuelve el que aplica la función una vez más; y `como-numeral`, que recibe un natural
de Scheme y devuelve su numeral, por recursión sobre el natural, como en la sección 1.8.

<small>Fuentes: CS2500-S23-Lab8-14, CS2500-S23-Lab8-15, CS2500-S23-Lab8-16, CS2500-S23-Lab8-17,
ROJ-2-sucesor, BB-3.14, TAPL-5.2.2, TAPL-5.2-enriquecer, TAPL-5.2.10, PLLC-4.6, PLLC-4.10.</small>
:::

[Solución del ejercicio 6-6-01](./soluciones-6-6.md#ejercicio-6-6-01)

Con el cero y el sucesor del ejercicio se llega a cualquier natural, como con el `0` y el `(+ n 1)`
de la sección 2.5. Como términos:

$$
\mathsf{CERO} = \lambda f.\lambda x.x
\qquad
\mathsf{SUCESOR} = \lambda n.\lambda f.\lambda x.(f\;((n\;f)\;x))
$$

Preguntar si un numeral es el cero también se hace repitiendo. $\mathsf{ES\text{-}CERO?}$ le da al
numeral la función constante que siempre devuelve $\mathsf{FALSO}$, y como punto de partida
$\mathsf{VERDADERO}$. El cero no aplica la función ninguna vez y deja el punto de partida; cualquier
otro numeral la aplica al menos una vez, y da $\mathsf{FALSO}$:

$$
\mathsf{ES\text{-}CERO?} = \lambda n.((n\;\lambda z.\mathsf{FALSO})\;\mathsf{VERDADERO})
$$

El predecesor es mucho más difícil: un numeral sabe repetir hacia adelante, pero no deshacer una
repetición. La solución más conocida, que el ejercicio 6-6-12 propone como desafío, cuenta de nuevo
desde cero, con un par que lleva el número anterior. La cátedra trae otra, sin pares:

$$
\mathsf{PRED} = \lambda n.\lambda f.\lambda x.(((n\;\lambda g.\lambda h.(h\;(g\;f)))\;\lambda u.x)\;\lambda u.u)
$$

## Otra manera de contar

Los numerales de Church no son la única codificación de los naturales. MacLennan arma otra con los
pares, que se parece a los naturales de la sección 4.1 hechos con listas: un natural es un par cuya
izquierda dice si es el cero, y cuya derecha es su predecesor. El cero es un par con
$\mathsf{VERDADERO}$ a la izquierda (la derecha no importa); el sucesor de $n$, un par con
$\mathsf{FALSO}$ a la izquierda y $n$ a la derecha. Preguntar si es cero y tomar el predecesor son,
entonces, los dos selectores del par, y el predecesor, que con los numerales de Church es difícil,
aquí es un paso.

Con esta codificación, las operaciones se definen por recursión, como en el capítulo 2: la suma de
$m$ y $n$ es $m$ si $n$ es cero, y si no, el sucesor de la suma de $m$ y el predecesor de $n$. El
ejercicio 6-6-04 escribe sus términos y los reduce, y el 6-6-10 escribe la resta, el producto y las
comparaciones. Para que una función como la suma se llame a sí misma hace falta un nombre, y el
cálculo lambda no tiene nombres: la sección 6.7 muestra cómo se resuelve.

En Scheme, una recursión sobre naturales codificados choca otra vez con las dos ramas de `si`:
Scheme calcula ambas, aunque solo use una. Si la rama del caso recursivo se calcula también
cuando el número es cero, la recursión no termina nunca. La salida es la del ejemplo de los
booleanos: las ramas van demoradas en `lambda` sin parámetros, y se llama a la elegida.

## Las codificaciones, en una tabla

| Dato | Término | En Scheme | En la cátedra |
|---|---|---|---|
| verdadero | $\lambda x.\lambda y.x$ | `(lambda (a) (lambda (b) a))` | $\mathsf{TRUE}$ |
| falso | $\lambda x.\lambda y.y$ | `(lambda (a) (lambda (b) b))` | $\mathsf{FALSE}$ |
| negación | $\lambda p.((p\;\mathsf{FALSO})\;\mathsf{VERDADERO})$ | `(lambda (p) ((p falso) verdadero))` | $\mathsf{NOT}$ |
| conjunción | $\lambda p.\lambda q.((p\;q)\;\mathsf{FALSO})$ | `(lambda (p) (lambda (q) ((p q) falso)))` | $\mathsf{AND}$ |
| par | $\lambda a.\lambda b.\lambda s.((s\;a)\;b)$ | `(lambda (a) (lambda (b) (lambda (s) ((s a) b))))` | $\mathsf{CONS}$ |
| izquierda | $\lambda p.(p\;\mathsf{VERDADERO})$ | `(lambda (p) (p verdadero))` | $\mathsf{PRIMERO}$ |
| derecha | $\lambda p.(p\;\mathsf{FALSO})$ | `(lambda (p) (p falso))` | $\mathsf{RESTO}$ |
| cero | $\lambda f.\lambda x.x$ | `(lambda (f) (lambda (x) x))` | $\mathsf{CERO}$ |
| dos | $\lambda f.\lambda x.(f\;(f\;x))$ | `(lambda (f) (lambda (x) (f (f x))))` | $\mathsf{DOS}$ |
| sucesor | $\lambda n.\lambda f.\lambda x.(f\;((n\;f)\;x))$ | `(lambda (n) (lambda (f) (lambda (x) (f ((n f) x)))))` | $\mathsf{SUCESOR}$ |
| suma | $\lambda m.\lambda n.\lambda f.\lambda x.((m\;f)\;((n\;f)\;x))$ | `(lambda (m) (lambda (n) (lambda (f) (lambda (x) ((m f) ((n f) x))))))` | $\mathsf{SUMA}$ |

La práctica sigue con la disyunción y la igualdad de booleanos, la otra ley de los pares, los
naturales de MacLennan con su aritmética, las listas, los enteros y las cadenas codificadas, y el
producto y la potencia de los numerales de Church.

::: haskell
**Los tipos de una codificación.** En Haskell, un numeral de Church es una función que recibe una
función de un tipo en sí mismo y un valor de ese tipo: tiene el tipo `(a -> a) -> a -> a`. Un
booleano codificado elige entre dos valores del mismo tipo: `a -> a -> a`.

```haskell
dos :: (a -> a) -> a -> a
dos f = f . f                     -- aplicar f dos veces

comoNatural :: ((Integer -> Integer) -> Integer -> Integer) -> Integer
comoNatural n = n (+ 1) 0         -- comoNatural dos  da  2
```

**Datos declarados.** Haskell y ML no necesitan codificar: un tipo se **declara** nombrando sus
valores, y una función se escribe por casos sobre ellos.

```haskell
data Booleano = Verdadero | Falso

si :: Booleano -> a -> a -> a
si Verdadero a _ = a
si Falso     _ b = b

data Natural = Cero | Sucesor Natural   -- como los naturales de MacLennan
```

En ML, `datatype natural = Cero | Sucesor of natural`. La función `si` de Haskell, además, no
calcula la rama que descarta (sección 6.2): no hace falta demorarla, como en Scheme.
:::

## Lo que viene

Las codificaciones muestran que el cálculo lambda tiene los datos que necesita un programa. Le
falta la recursión: una función que se llame a sí misma sin tener nombre. La sección 6.7 la
consigue con un término que se aplica a sí mismo, el **combinador Y**. El reductor del capítulo 9
puede reducir todos los términos de esta sección, y comprobar las cuentas que aquí se hicieron a
mano.

Ejercicios de esta sección: [Práctica 6.6](./practica-6-6.md).
